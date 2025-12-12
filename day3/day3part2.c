#include <stdio.h>
#include <string.h>

char s[2000005], st[32];

int main() {
    FILE *f = fopen("input.txt","r");
    if (!f) return 0;
    unsigned long long ans = 0;
    while (fgets(s, sizeof(s), f)) {
        int n = strcspn(s, "\r\n");
        if (!n) continue;
        int k = 12;
        if (n < k) k = n;
        int top = 0;
        for (int i = 0; i < n; i++) {
            char c = s[i];
            while (top && st[top-1] < c && top-1 + (n - i) >= k) top--;
            if (top < k) st[top++] = c;
        }
        unsigned long long v = 0;
        for (int i = 0; i < k; i++) v = v*10u + (unsigned)(st[i]-'0');
        ans += v;
    }
    printf("%llu\n", ans);
    return 0;
}