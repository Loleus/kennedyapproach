/**
 * C64 Random Number Generator
 * Based on Locomotion's implementation
 */

export class C64Random {
  private rngA: number = 0x5A;
  private rngB: number = 0x35;

  constructor(seedA = 0x5A, seedB = 0x35) {
    this.rngA = seedA;
    this.rngB = seedB;
  }

  /**
   * Generate next random byte (0-255)
   * Uses C64's RND function algorithm
   */
  next(): number {
    // C64 RND algorithm
    this.rngA = (this.rngA * 13 + 7) & 0xFF;
    this.rngB = (this.rngB * 251 + 17) & 0xFF;
    return (this.rngA ^ this.rngB) & 0xFF;
  }

  /**
   * Generate random float between 0 and 1
   */
  nextFloat(): number {
    return this.next() / 256;
  }

  /**
   * Generate random integer between min and max (inclusive)
   */
  nextInt(min: number, max: number): number {
    return min + Math.floor(this.nextFloat() * (max - min + 1));
  }

  reset() {
    this.rngA = 0x5A;
    this.rngB = 0x35;
  }
}
