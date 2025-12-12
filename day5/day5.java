import java.io.*;
import java.util.*;

public class day5 {
    public static void main(String[] args) throws Exception {
        BufferedReader br = new BufferedReader(new FileReader("input.txt"));
        String line;
        List<long[]> segs = new ArrayList<>();
        List<Long> ids = new ArrayList<>();
        boolean second = false;
        while ((line = br.readLine()) != null) {
            line = line.trim();
            if (line.isEmpty()) { second = true; continue; }
            if (!second) {
                String[] p = line.split("-");
                long a = Long.parseLong(p[0]), b = Long.parseLong(p[1]);
                segs.add(new long[]{a,b});
            } else {
                ids.add(Long.parseLong(line));
            }
        }
        br.close();

        Collections.sort(segs, (u,v) -> u[0] < v[0] ? -1 : u[0] > v[0] ? 1 : Long.compare(u[1], v[1]));
        List<long[]> merged = new ArrayList<>();
        for (long[] s : segs) {
            if (merged.isEmpty()) merged.add(new long[]{s[0], s[1]});
            else {
                long[] last = merged.get(merged.size()-1);
                if (s[0] <= last[1]) {
                    if (s[1] > last[1]) last[1] = s[1];
                } else merged.add(new long[]{s[0], s[1]});
            }
        }

        long ans = 0;
        for (long x : ids) {
            int lo = 0, hi = merged.size() - 1;
            boolean ok = false;
            while (lo <= hi) {
                int mid = (lo + hi) >>> 1;
                long[] seg = merged.get(mid);
                if (x < seg[0]) hi = mid - 1;
                else if (x > seg[1]) lo = mid + 1;
                else { ok = true; break; }
            }
            if (ok) ans++;
        }
        System.out.println(ans);
    }
}