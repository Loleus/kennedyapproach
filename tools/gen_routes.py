#!/usr/bin/env python3
"""gen_routes.py — extract entry gates + corridor routes per board from
game/src/port/board_data.json (the same data the port renders):
  - gates: letter clusters printed on the board (city codes at corridor
    ends), excluding the board's own airport label/area;
  - corridors: cells whose color-RAM nibble is 7 (the printed airway
    lines; the color cells are dashed, so routing uses Dijkstra over all
    radar cells with corridor cells costing 1 and background 8 — paths
    follow the printed lines and bridge the color gaps straight);
  - route per gate: gate label centre -> airport ground point, simplified
    to corner waypoints (screen px, ground-point space: x = col*8+4,
    y = row*8+4 matching record b0*2 / b1).
Output: game/src/port/routes.ts  (BOARD_ROUTES) — imported by sim.ts.
"""
import heapq, json
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
bd = json.load(open(REPO / 'game/src/port/board_data.json'))

# airport icon-centre px (from assets.ts RADARS; NYC from $40-$43 glyphs)
AIRPORTS = {'ATL': (132, 124), 'FTW': (100, 124), 'DEN': (163, 91),
            'DCA': (84, 100), 'NYC': (148, 156)}

def gates_of(ap):
    codes = bd['airports'][ap]['codes']
    out = []
    for r in range(5, 25):
        c = 0
        while c < 40:
            v = codes[r * 40 + c]
            if 1 <= v <= 26:
                s, cc = '', c
                while cc < 40 and 1 <= codes[r * 40 + cc] <= 26:
                    s += chr(64 + codes[r * 40 + cc]); cc += 1
                if len(s) >= 2:
                    out.append((s, r, c, len(s)))
                c = cc
            else:
                c += 1
    return out

def corridor_cells(ap):
    colors = bd['airports'][ap]['colors']
    return {(r, c) for r in range(5, 25) for c in range(40) if colors[r * 40 + c] == 7}

def dijkstra(cells, start, goal):
    dist = {start: 0}; prev = {}
    pq = [(0, start)]
    while pq:
        d, u = heapq.heappop(pq)
        if u == goal: break
        if d > dist.get(u, 1 << 30): continue
        r, c = u
        for dr in (-1, 0, 1):
            for dc in (-1, 0, 1):
                if not dr and not dc: continue
                v = (r + dr, c + dc)
                if not (5 <= v[0] <= 24 and 0 <= v[1] <= 39): continue
                w = 1 if v in cells else 100
                nd = d + w * (1.42 if dr and dc else 1.0)
                if nd < dist.get(v, 1 << 30):
                    dist[v] = nd; prev[v] = u; heapq.heappush(pq, (nd, v))
    if goal not in prev: return None
    path = [goal]
    while path[-1] != start: path.append(prev[path[-1]])
    return path[::-1]

def simplify(path):
    if len(path) <= 2: return path
    out = [path[0]]
    for i in range(1, len(path) - 1):
        d1 = (path[i][0] - path[i-1][0], path[i][1] - path[i-1][1])
        d2 = (path[i+1][0] - path[i][0], path[i+1][1] - path[i][1])
        s1 = ((d1[0] > 0) - (d1[0] < 0), (d1[1] > 0) - (d1[1] < 0))
        s2 = ((d2[0] > 0) - (d2[0] < 0), (d2[1] > 0) - (d2[1] < 0))
        if s1 != s2: out.append(path[i])
    out.append(path[-1])
    return out

def cell_px(rc): return [rc[1] * 8 + 4, rc[0] * 8 + 4]

result = {}
for ap in ['ATL', 'FTW', 'DEN', 'DCA', 'NYC']:
    ax, ay = AIRPORTS[ap]
    agx, agy = ax, ay + 17           # airport ground point at cruise trim
    cells = corridor_cells(ap)
    grow, gcol = (agy - 4) // 8, (agx - 4) // 8
    goal = min(cells, key=lambda rc: (rc[0] - grow) ** 2 + (rc[1] - gcol) ** 2)
    gates, routes = [], {}
    for label, r, c, ln in gates_of(ap):
        gx, gy = (c + ln / 2) * 8, r * 8 + 4
        if label == ap: continue
        if abs(gx - ax) < 30 and abs(gy - ay) < 30: continue  # home airport area
        start = (r, int(gx // 8))
        path = dijkstra(cells, start, goal)
        if path is None:
            print(f'  !! {ap} gate {label}: NO PATH'); continue
        pts = [cell_px(rc) for rc in simplify(path)] + [[agx, agy]]
        pts = [p for i, p in enumerate(pts) if i == 0 or p != pts[i - 1]]
        gates.append({'label': label, 'x': gx, 'y': gy})
        routes[label] = pts
    if ap == 'DCA':
        # bitmap-verified: ATL gate joins the SE diagonal (23,22)->(17,28)
        # then shares MIA's tail into the row-12 band (color-RAM cells of
        # the col-20 vertical are not color 7, so Dijkstra missed them)
        routes['ATL'] = [[164, 196], [180, 188], [228, 140], [220, 140],
                         [196, 116], [188, 116], [180, 108], [172, 108],
                         [164, 100], [84, 100], [84, 117]]
        # vertical WSH label printed at col24 rows16-18 (cluster scan is
        # horizontal-only); joins MIA's tail at (220,140)
        if not any(g['label'] == 'WSH' for g in gates):
            gates.append({'label': 'WSH', 'x': 196, 'y': 140})
            routes['WSH'] = [[196, 140], [220, 140], [196, 116], [188, 116],
                             [180, 108], [172, 108], [164, 100], [84, 100], [84, 117]]
    # entry gates live on the board BORDER only; interior letter
    # clusters (DAL/WSH/LGA...) are neighbouring airports printed on
    # the board — arrivals must never pop in mid-scope there
    gates = [g for g in gates if g['x'] <= 20 or g['x'] >= 300 or g['y'] <= 48 or g['y'] >= 192]
    result[ap] = {'airportGround': [agx, agy], 'gates': gates, 'routes': routes}
    print(f'{ap}: airport=({ax},{ay}) gates={[g["label"] for g in gates]}')
    for g in gates: print(f'    {g["label"]:4s} wp={len(routes[g["label"]])} {routes[g["label"]]}')

ts = ("// BOARD_ROUTES — entry gates + corridor routes extracted from\n"
      "// board_data.json by tools/gen_routes.py (gate labels printed on\n"
      "// each board; corridors = color-7 cells, routed with Dijkstra).\n"
      "// Points are screen px in ground-point space (x=b0*2, y=b1).\n"
      "// routes[gate] runs gate -> airport; outbound flights reverse it.\n"
      "export interface BoardRouteData {\n"
      "  airportGround: [number, number];\n"
      "  gates: { label: string; x: number; y: number }[];\n"
      "  routes: Record<string, [number, number][]>;\n"
      "}\n\n"
      "export const BOARD_ROUTES: Record<string, BoardRouteData> = " +
      json.dumps(result, indent=1) + ";\n")
out = REPO / 'game/src/port/routes.ts'
out.write_text(ts)
print(f'wrote {out} ({out.stat().st_size} bytes)')
