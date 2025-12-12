#include <stdio.h>
#include <string.h>

typedef long long ll;
char s[2000005], mx[2000005];

int main() {
    FILE *f=fopen("input.txt","r");
    if(!f) return 0;
    ll ans=0;
    while (fscanf(f,"%s",s)==1) {
        int n=strlen(s);
        if(n<2) continue;
        mx[n-1]=s[n-1];
        for(int i=n-2;i>=0;i--) mx[i]=s[i]>mx[i+1]?s[i]:mx[i+1];
        int best=0;
        for(int i=0;i<n-1;i++) {
            int v=10*(s[i]-'0') + (mx[i+1]-'0');
            if(v>best) best=v;
        }
        ans+=best;
    }
    printf("%lld\n",ans);
    return 0;
}