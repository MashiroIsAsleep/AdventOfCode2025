import Foundation

struct P {
    let x: Int64
    let y: Int64
    let z: Int64
}

struct E {
    let u: Int
    let v: Int
    let d: Int64
}

final class DSU {
    var p: [Int]
    var sz: [Int]

    init(_ n: Int) {
        p = Array(0..<n)
        sz = Array(repeating: 1, count: n)
    }

    func find(_ x: Int) -> Int {
        var x = x
        while p[x] != x {
            p[x] = p[p[x]]
            x = p[x]
        }
        return x
    }

    func unite(_ a: Int, _ b: Int) {
        var a = find(a), b = find(b)
        if a == b { return }
        if sz[a] < sz[b] { swap(&a, &b) }
        p[b] = a
        sz[a] += sz[b]
    }
}

var pts: [P] = []
while let s = readLine() {
    let t = s.trimmingCharacters(in: .whitespacesAndNewlines)
    if t.isEmpty { continue }
    let sp = t.split(separator: ",")
    if sp.count != 3 { continue }
    if let x = Int64(sp[0]), let y = Int64(sp[1]), let z = Int64(sp[2]) {
        pts.append(P(x: x, y: y, z: z))
    }
}

let n = pts.count
if n == 0 {
    print(0)
    exit(0)
}

var edges: [E] = []
edges.reserveCapacity(n * (n - 1) / 2)
for i in 0..<n {
    for j in (i + 1)..<n {
        let dx = pts[i].x - pts[j].x
        let dy = pts[i].y - pts[j].y
        let dz = pts[i].z - pts[j].z
        let d = dx * dx + dy * dy + dz * dz
        edges.append(E(u: i, v: j, d: d))
    }
}

edges.sort { $0.d < $1.d }

let dsu = DSU(n)
let K = 1000
var used = 0
var idx = 0
while used < K && idx < edges.count {
    let e = edges[idx]
    dsu.unite(e.u, e.v)
    used += 1
    idx += 1
}

var cnt: [Int: Int] = [:]
for i in 0..<n {
    let r = dsu.find(i)
    cnt[r, default: 0] += 1
}

var v = Array(cnt.values)
v.sort(by: >)
if v.count < 3 {
    var res: Int64 = 1
    for x in v { res *= Int64(x) }
    print(res)
} else {
    let res = Int64(v[0]) * Int64(v[1]) * Int64(v[2])
    print(res)
}
