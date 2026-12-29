//
// ka_boot.cpp — Kennedy Approach boot driver for VC64Core 5.3.1
//
// Phase 1: boot the real game from the reconstructed D64:
//   - MEGA65 OpenROMs for BASIC/KERNAL/CHAR
//   - real DOS 1541 ROM for the drive (MCU must not run wild)
//   - slow, scan-safe typing via KeyboardAPI::press(key, delay, duration)
//   - warp mode to accelerate disk loads
//   - per-phase screenshots + full RAM/color-RAM/VIC dumps
//
#include "VirtualC64.h"
#include "Memory.h"
#include "Drive.h"
#include <iostream>
#include <fstream>
#include <cstring>
#include <cstdlib>
#include <thread>
#include <chrono>

using namespace vc64;

static VirtualC64 *gc64 = nullptr;
static std::string outDir = "/tmp/ka_run";

// Quiet message listener (log only what matters)
static void process(const void *listener, Message msg)
{
    switch (msg.type) {
        case Msg::RSH_ERROR:
            std::cout << "[RSH_ERROR] value=" << msg.value << std::endl;
            break;
        case Msg::CPU_JAMMED:
            std::cout << "[CPU_JAMMED] pc=" << std::hex
                      << gc64->cpu.getInfo().pc0 << std::dec << std::endl;
            break;
        case Msg::ABORT:
            std::cout << "[ABORT]" << std::endl;
            break;
        default:
            break;
    }
}

// Scan-safe typing: 0.3 s per char, shift pressed first, held 0.15 s
static void typeSlow(VirtualC64 &c64, const std::string &text)
{
    static double t = 0.0; // emulated seconds from now
    t = 0.2;
    for (char c : text) {
        if (c == '\n') {
            c64.keyboard.press(C64Key::ret, t, 0.20);
            t += 0.45;
            continue;
        }
        auto keys = C64Key::translate(c);
        // press shift-type keys first (translate puts shift last)
        double d = 0.0;
        for (auto it = keys.rbegin(); it != keys.rend(); ++it) {
            c64.keyboard.press(*it, t + d, 0.20);
            d += 0.10;
        }
        t += 0.45;
    }
    // Wait until typing is done (caller sleeps in wall time; this only
    // matters at native speed — 0.3 s/char emulated)
    std::this_thread::sleep_for(
        std::chrono::milliseconds(int(t * 1000) + 300));
}


// Read the "ENTER COMPUTER ACCESS CODE nn" number from screen RAM.
// Screen codes there: 1='A'..26='Z', digits are PETSCII-direct (0x30..).
static int readAccessNumber(VirtualC64 &c64)
{
    const u8 *ram = c64.mem.mem->ram;
    const u8 pat[6] = {1, 3, 3, 5, 0x13, 0x13}; // ACCESS
    for (int i = 0x4C00; i < 0x4C00 + 1000 - 24; i++) {
        bool m = true;
        for (int k = 0; k < 6; k++) if (ram[i + k] != pat[k]) { m = false; break; }
        if (!m) continue;
        for (int j = i + 6; j < i + 24; j++) {
            if (ram[j] >= 0x30 && ram[j] <= 0x39) {
                int n = ram[j] - 0x30;
                if (ram[j + 1] >= 0x30 && ram[j + 1] <= 0x39)
                    n = n * 10 + (ram[j + 1] - 0x30);
                return n;
            }
        }
    }
    return -1;
}

static void dumpState(VirtualC64 &c64, int i)
{
    char path[256];
    snprintf(path, sizeof(path), "%s/ram_%02d.bin", outDir.c_str(), i);
    std::ofstream r(path, std::ios::binary);
    r.write((const char *)c64.mem.mem->ram, 65536);
    r.close();

    snprintf(path, sizeof(path), "%s/color_%02d.bin", outDir.c_str(), i);
    std::ofstream c(path, std::ios::binary);
    c.write((const char *)c64.mem.mem->colorRam, 1024);
    c.close();

    const VICIIInfo &vic = c64.vicii.getInfo();
    snprintf(path, sizeof(path), "%s/vic_%02d.json", outDir.c_str(), i);
    std::ofstream v(path);
    v << "{\n"
      << "  \"screen\": " << vic.screenMemoryAddr << ",\n"
      << "  \"charset\": " << vic.charMemoryAddr << ",\n"
      << "  \"bank\": " << (vic.memSelect & 3) << ",\n"
      << "  \"ctrl1\": " << (int)vic.ctrl1 << ",\n"
      << "  \"ctrl2\": " << (int)vic.ctrl2 << ",\n"
      << "  \"border\": " << (int)vic.borderColor << ",\n"
      << "  \"bg\": [" << (int)vic.bgColor0 << "," << (int)vic.bgColor1
      << "," << (int)vic.bgColor2 << "," << (int)vic.bgColor3 << "],\n"
      << "  \"mcm\": " << ((vic.displayMode == DisplayMode::MULTICOLOR_TEXT || vic.displayMode == DisplayMode::MULTICOLOR_BITMAP) ? 1 : 0)
      << ",\n  \"sprites\": [\n";
    for (int s = 0; s < 8; s++) {
        const SpriteInfo si = c64.vicii.getSpriteInfo(s);
        v << "    {\"x\":" << si.x << ",\"y\":" << (int)si.y
          << ",\"on\":" << (si.enabled ? 1 : 0)
          << ",\"mc\":" << (si.multicolor ? 1 : 0)
          << ",\"ex\":" << (si.expandX ? 1 : 0)
          << ",\"ey\":" << (si.expandY ? 1 : 0)
          << ",\"prio\":" << (si.priority ? 1 : 0)
          << ",\"col\":" << (int)si.color
          << ",\"c1\":" << (int)si.extraColor1
          << ",\"c2\":" << (int)si.extraColor2 << "}"
          << (s < 7 ? "," : "") << "\n";
    }
    v << "  ],\n";
    v << "  \"dd00\": " << (int)c64.mem.mem->peek(0xDD00, MemType::IO) << ",\n";
    v << "  \"regs\": {";
    const int regaddrs[] = {0xD015,0xD01B,0xD01C,0xD01D,0xD01E,0xD027,0xD028,0xD029,0xD02A,0xD02B,0xD02C,0xD02D,0xD02E};
    for (int ri = 0; regaddrs[ri]; ri++) {
        if (ri) v << ",";
        char rb[16]; snprintf(rb, sizeof(rb), "%X", regaddrs[ri]);
        v << "\"" << rb << "\":" << (int)c64.mem.mem->peek((u16)regaddrs[ri], MemType::IO);
    }
    v << "}\n}\n";
    v.close();

    // Drive DOS RAM dump (sector buffers live in $0500-$05FF etc.)
    snprintf(path, sizeof(path), "%s/drieram_%02d.bin", outDir.c_str(), i);
    std::ofstream dr(path, std::ios::binary);
    dr.write((const char *)c64.drive8.drive->mem.ram, 0xA000);
    dr.close();
    {
        const DriveInfo &di = c64.drive8.getInfo();
        std::cout << "drive: halftrack=" << di.halftrack
                  << " hasDisk=" << di.hasDisk
                  << " driveCpuPc=" << std::hex
                  << c64.drive8.drive->cpu.getInfo().pc0 << std::dec
                  << std::endl;
    }

    c64.videoPort.lockTexture();
    isize nr = 0, w = 0, h = 0;
    const u32 *px = c64.videoPort.getTexture(&nr, &w, &h);
    if (px) {
        snprintf(path, sizeof(path), "%s/shot_%02d.raw", outDir.c_str(), i);
        std::ofstream os(path, std::ios::binary);
        os.write((const char *)px, w * h * sizeof(u32));
        os.close();
    }
    c64.videoPort.unlockTexture();
    std::cout << "dump " << i << ": screen=" << std::hex << vic.screenMemoryAddr
              << " charset=" << vic.charMemoryAddr << std::dec
              << " frame=" << c64.c64.getInfo().frame << std::endl;
}

static void convertShot(int i)
{
    char raw[256], png[256];
    snprintf(raw, sizeof(raw), "%s/shot_%02d.raw", outDir.c_str(), i);
    snprintf(png, sizeof(png), "%s/shot_%02d.png", outDir.c_str(), i);
    std::ifstream in(raw, std::ios::binary);
    if (!in.is_open()) return;
    std::string d((std::istreambuf_iterator<char>(in)),
                  std::istreambuf_iterator<char>());
    in.close();
    const int w = 520, h = 312;
    if ((int)d.size() < w * h * 4) return;
    std::string rows;
    rows.reserve(h * (1 + w * 3));
    for (int y = 0; y < h; y++) {
        rows += '\0';
        for (int x = 0; x < w; x++) {
            const u8 *p = (const u8 *)d.data() + (y * w + x) * 4;
            rows += (char)p[0]; rows += (char)p[1]; rows += (char)p[2];
        }
    }
    auto chunk = [](const char *type, const std::string &data) {
        std::string out;
        u32 len = (u32)data.size();
        out += (char)(len >> 24); out += (char)(len >> 16);
        out += (char)(len >> 8);  out += (char)len;
        out += type; out += data;
        // CRC32
        static u32 table[256]; static bool init = false;
        if (!init) {
            for (u32 n = 0; n < 256; n++) {
                u32 c = n;
                for (int k = 0; k < 8; k++)
                    c = (c & 1) ? 0xEDB88320u ^ (c >> 1) : c >> 1;
                table[n] = c;
            }
            init = true;
        }
        std::string buf = std::string(type) + data;
        u32 crc = 0xFFFFFFFFu;
        for (char ch : buf) crc = table[(crc ^ (u8)ch) & 0xFF] ^ (crc >> 8);
        crc ^= 0xFFFFFFFFu;
        out += (char)(crc >> 24); out += (char)(crc >> 16);
        out += (char)(crc >> 8);  out += (char)crc;
        return out;
    };
    std::string ihdr;
    ihdr += (char)0; ihdr += (char)0; ihdr += (char)(w >> 8); ihdr += (char)w;
    ihdr += (char)0; ihdr += (char)(h >> 8); ihdr += (char)h;
    ihdr += (char)8; ihdr += (char)2; ihdr += (char)0; ihdr += (char)0;
    ihdr += (char)0;
    u32 len = 13;
    std::string ih = std::string() + (char)(len >> 24) + (char)(len >> 16)
                   + (char)(len >> 8) + (char)len + "IHDR" + ihdr;
    // reuse chunk for CRC
    std::string pngData = "\x89PNG\r\n\x1a\n"
        + chunk("IHDR", ihdr)
        + chunk("IDAT", [&]{ std::string z;
              // zlib stream with stored compression? use raw deflate via
              // zlib header + stored blocks is complex; use a simple
              // uncompressed zlib stream
              u32 n = (u32)rows.size();
              z += (char)0x78; z += (char)0x01;
              u32 pos = 0;
              while (pos < n) {
                  u32 blk = std::min((u32)65535, n - pos);
                  bool last = (pos + blk >= n);
                  z += last ? (char)0x01 : (char)0x00;
                  z += (char)(blk & 0xFF); z += (char)(blk >> 8);
                  z += (char)(~blk & 0xFF); z += (char)((~blk >> 8) & 0xFF);
                  z += rows.substr(pos, blk);
                  pos += blk;
              }
              u32 a = 1, b = 0;
              for (char ch : rows) { a = (a + (u8)ch) % 65521; b = (b + a) % 65521; }
              u32 ad = (b << 16) | a;
              z += (char)(ad >> 24); z += (char)(ad >> 16);
              z += (char)(ad >> 8); z += (char)ad;
              return z; }())
        + chunk("IEND", "");
    std::ofstream os(png, std::ios::binary);
    os.write(pngData.data(), pngData.size());
    os.close();
}

int main(int argc, char *argv[])
{
    outDir = argc > 1 ? argv[1] : "/tmp/ka_run";
    system(("mkdir -p " + outDir).c_str());

    VirtualC64 c64;
    gc64 = &c64;

    // ROM setup: genuine C64 BASIC/KERNAL/CHAR (VICE dumps) + real 1541 DOS
    c64.c64.loadRom("/home/user/kennedyapproach/analysis/memory/c64basic.rom");
    c64.c64.loadRom("/home/user/kennedyapproach/analysis/memory/c64kernal.rom");
    c64.c64.loadRom("/home/user/kennedyapproach/analysis/memory/c64chargen.rom");
    c64.c64.loadRom("/home/user/kennedyapproach/analysis/memory/dos1541.rom");

    c64.launch(nullptr, process);
    c64.powerOn();
    c64.run();
    std::this_thread::sleep_for(std::chrono::seconds(2));

    // Insert the game disk
    auto *disk = MediaFile::make(
        "/home/user/kennedyapproach/analysis/memory/kennedy_approach.d64");
    if (!disk) { std::cerr << "D64 parse failed" << std::endl; return 1; }
    c64.drive8.insertMedia(*disk, false);
    std::this_thread::sleep_for(std::chrono::seconds(1));

    // ---- Phase A (TAPE): poke KENNEDYtape.prg payload at $0801, SYS2061 ----
    {
        std::ifstream tf("/home/user/kennedyapproach/tape_prg/KENNEDYtape.prg", std::ios::binary);
        std::vector<char> tdata((std::istreambuf_iterator<char>(tf)), std::istreambuf_iterator<char>());
        int loadAddr = (unsigned char)tdata[0] | ((unsigned char)tdata[1] << 8);
        std::cout << "tape payload size=" << tdata.size() - 2 << " loadAddr=" << std::hex << loadAddr << std::dec << std::endl;
        for (size_t i = 2; i < tdata.size(); i++)
            c64.mem.mem->ram[(loadAddr + i - 2) & 0xFFFF] = (u8)tdata[i];
    }
    typeSlow(c64, "sys2061\n");
    c64.warpOn(1);
    std::this_thread::sleep_for(std::chrono::seconds(15));
    c64.warpOff(1);
    std::this_thread::sleep_for(std::chrono::seconds(1));

    // ---- Phase B: F loads L,R,H (title) at native speed ----
    std::this_thread::sleep_for(std::chrono::seconds(12));
    dumpState(c64, 0);
    convertShot(0);
    std::this_thread::sleep_for(std::chrono::seconds(4));
    dumpState(c64, 1);
    convertShot(1);

    // ---- Phase C: warp through G + remaining files into the engine ----
    c64.warpOn(1);
    std::this_thread::sleep_for(std::chrono::seconds(20));
    c64.warpOff(1);
    std::this_thread::sleep_for(std::chrono::seconds(2));

    // ---- Phase D: OPTIONS menu -> REAL GAME (skill 2) ----
    typeSlow(c64, "2");
    std::this_thread::sleep_for(std::chrono::seconds(1));
    typeSlow(c64, "\n");
    std::this_thread::sleep_for(std::chrono::seconds(2));
    c64.warpOn(1);
    std::this_thread::sleep_for(std::chrono::seconds(15));
    c64.warpOff(1);
    std::this_thread::sleep_for(std::chrono::seconds(2));

    // JOB OFFERS screen: choose offer 1 (ATLANTA)
    typeSlow(c64, std::string(1, char(49 + (argc > 2 ? atoi(argv[2]) - 1 : 0))));
    std::this_thread::sleep_for(std::chrono::seconds(2));
    c64.warpOn(1);
    std::this_thread::sleep_for(std::chrono::seconds(7));
    c64.warpOff(1);
    {
        static const char *codes[17] = {"", "DME","VOR","ATC","FAR","IAP","GCA","FSS","HAT",
            "VFR","STAR","SID","IFR","TDZ","PAR","NDB","ELT"};
        int num = readAccessNumber(c64);
        std::cout << "access code number: " << num << std::endl;
        if (num >= 1 && num <= 16) {
            std::string word = codes[num];
            for (auto &ch : word) ch = tolower(ch);
            typeSlow(c64, word + "\n");
        }
    }
    std::this_thread::sleep_for(std::chrono::seconds(2));
    c64.warpOn(1);
    std::this_thread::sleep_for(std::chrono::seconds(20));
    c64.warpOff(1);
    std::this_thread::sleep_for(std::chrono::seconds(2));

    // ---- Phase E: F-key tour (select aircraft views) ----
    dumpState(c64, 2); convertShot(2);
    if (argc > 3) { c64.halt(); return 0; }
    c64.keyboard.press(C64Key::F1F2, 0.2, 0.3);   // F1
    std::this_thread::sleep_for(std::chrono::seconds(3));
    dumpState(c64, 3); convertShot(3);
    c64.keyboard.press(C64Key::F3F4, 0.2, 0.3);   // F3
    std::this_thread::sleep_for(std::chrono::seconds(3));
    dumpState(c64, 4); convertShot(4);
    // warp: let aircraft get close to airports (approach views)
    c64.warpOn(1);
    std::this_thread::sleep_for(std::chrono::seconds(30));
    c64.warpOff(1);
    std::this_thread::sleep_for(std::chrono::seconds(2));
    dumpState(c64, 5); convertShot(5);
    c64.keyboard.press(C64Key::F1F2, 0.2, 0.3);
    std::this_thread::sleep_for(std::chrono::seconds(3));
    dumpState(c64, 6); convertShot(6);
    c64.keyboard.press(C64Key::F5F6, 0.2, 0.3);
    std::this_thread::sleep_for(std::chrono::seconds(3));
    dumpState(c64, 7); convertShot(7);
    c64.warpOn(1);
    std::this_thread::sleep_for(std::chrono::seconds(20));
    c64.warpOff(1);
    std::this_thread::sleep_for(std::chrono::seconds(2));
    dumpState(c64, 8); convertShot(8);
    c64.keyboard.press(C64Key::F1F2, 0.2, 0.3);
    std::this_thread::sleep_for(std::chrono::seconds(3));
    dumpState(c64, 9); convertShot(9);

    c64.halt();
    return 0;
}
