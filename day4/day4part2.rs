use std::fs::read_to_string;

fn main() {
    let s = read_to_string("input.txt").unwrap();
    let g: Vec<Vec<u8>> = s.lines().map(|l| l.as_bytes().to_vec()).collect();
    let n = g.len();
    if n == 0 { println!("0"); return; }

    let mut deg: Vec<Vec<u8>> = g.iter().map(|r| vec![0; r.len()]).collect();
    let mut rem: Vec<Vec<bool>> = g.iter().map(|r| vec![false; r.len()]).collect();

    for i in 0..n {
        let m = g[i].len();
        for j in 0..m {
            if g[i][j] != b'@' { continue; }
            let mut c = 0u8;
            for di in -1i32..=1 {
                for dj in -1i32..=1 {
                    if di == 0 && dj == 0 { continue; }
                    let ni = i as i32 + di;
                    let nj = j as i32 + dj;
                    if ni < 0 || nj < 0 { continue; }
                    let (ni, nj) = (ni as usize, nj as usize);
                    if ni >= n || nj >= g[ni].len() { continue; }
                    if g[ni][nj] == b'@' { c += 1; }
                }
            }
            deg[i][j] = c;
        }
    }

    let mut q: Vec<(usize,usize)> = Vec::new();
    for i in 0..n {
        let m = g[i].len();
        for j in 0..m {
            if g[i][j] == b'@' && deg[i][j] < 4 { q.push((i,j)); }
        }
    }

    let mut h = 0usize;
    let mut ans = 0i64;
    while h < q.len() {
        let (i,j) = q[h]; h += 1;
        if rem[i][j] || g[i][j] != b'@' || deg[i][j] >= 4 { continue; }
        rem[i][j] = true;
        ans += 1;
        for di in -1i32..=1 {
            for dj in -1i32..=1 {
                if di == 0 && dj == 0 { continue; }
                let ni = i as i32 + di;
                let nj = j as i32 + dj;
                if ni < 0 || nj < 0 { continue; }
                let (ni, nj) = (ni as usize, nj as usize);
                if ni >= n || nj >= g[ni].len() { continue; }
                if g[ni][nj] != b'@' || rem[ni][nj] { continue; }
                let d = &mut deg[ni][nj];
                if *d > 0 {
                    *d -= 1;
                    if *d == 3 { q.push((ni,nj)); }
                }
            }
        }
    }

    println!("{}", ans);
}