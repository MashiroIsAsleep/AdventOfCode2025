cur = 50
ans = 0

for s in open("input.txt"):
    s = s.strip()
    if not s:
        continue
    x = int(s[1:])
    cur = (cur - x if s[0] == 'L' else cur + x) % 100
    ans += (cur == 0)

print(ans)
