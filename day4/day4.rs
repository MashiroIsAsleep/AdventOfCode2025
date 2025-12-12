use std::fs::read_to_string;

fn main() {
    let s = read_to_string("input.txt").unwrap();
    let g: Vec<Vec<u8>> = s.lines().map(|l| l.as_bytes().to_vec()).collect();
    let n = g.len();
    if n == 0 { println!("0"); return; }
    let mut ans: i64 = 0;
    for i in 0..n {
        let m = g[i].len();
        for j in 0..m {
            if g[i][j] != b'@' { continue; }
            let mut c = 0;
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
            if c < 4 { ans += 1; }
        }
    }
    println!("{}", ans);
}