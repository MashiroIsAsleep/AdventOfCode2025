import java.io.*;
import java.util.*;

public class day5part2 {
    public static void main(String[] args) throws Exception {
        BufferedReader br = new BufferedReader(new FileReader("input.txt"));
        String line;
        List<long[]> segs = new ArrayList<>();
        while ((line = br.readLine()) != null) {
            line = line.trim();
            if (line.isEmpty()) break;          // stop at blank line
            String[] p = line.split("-");
            long a = Long.parseLong(p[0]), b = Long.parseLong(p[1]);
            segs.add(new long[]{a, b});
        }
        br.close();

        Collections.sort(segs, (u, v) ->
                u[0] < v[0] ? -1 : u[0] > v[0] ? 1 : Long.compare(u[1], v[1]));

        List<long[]> merged = new ArrayList<>();
        for (long[] s : segs) {
            if (merged.isEmpty()) merged.add(new long[]{s[0], s[1]});
            else {
                long[] last = merged.get(merged.size() - 1);
                if (s[0] <= last[1]) {
                    if (s[1] > last[1]) last[1] = s[1];
                } else merged.add(new long[]{s[0], s[1]});
            }
        }

        long ans = 0;
        for (long[] t : merged) ans += t[1] - t[0] + 1;
        System.out.println(ans);
    }
}