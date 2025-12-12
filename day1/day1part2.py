cur = 50
ans1 = ans2 = 0

for s in open("input.txt"):
    if not (s := s.strip()):
        continue
    x = int(s[1:])
    dir = 1 if s[0] == 'R' else -1

    k = (-cur * dir) % 100 or 100
    if x >= k:
        ans2 += 1 + (x - k) // 100

    cur = (cur + dir * x) % 100
    ans1 += (cur == 0)

print(ans2)
