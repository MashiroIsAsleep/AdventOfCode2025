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

    @discardableResult
    func unite(_ a: Int, _ b: Int) -> Bool {
        var a = find(a), b = find(b)
        if a == b { return false }
        if sz[a] < sz[b] { swap(&a, &b) }
        p[b] = a
        sz[a] += sz[b]
        return true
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
if n <= 1 {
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
var comp = n
for e in edges {
    if dsu.unite(e.u, e.v) {
        comp -= 1
        if comp == 1 {
            let ans = pts[e.u].x * pts[e.v].x
            print(ans)
            exit(0)
        }
    }
}

print(0)
