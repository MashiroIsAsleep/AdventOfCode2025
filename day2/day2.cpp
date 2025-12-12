#include <stdio.h>

typedef __int128 i128;

int main() {
    FILE *f=fopen("input.txt","r");
    if(!f) return 0;
    static char s[1<<20];
    int n=fread(s,1,sizeof(s)-1,f);
    fclose(f);
    s[n]=0;

    long long p10[20]; p10[0]=1;
    for(int i=1;i<19;i++) p10[i]=p10[i-1]*10;

    i128 ans=0;
    char *c=s;
    while(*c) {
        while(*c==','||*c=='\n'||*c=='\r'||*c==' '||*c=='\t') c++;
        if(!*c) break;
        long long a=0,b=0;
        while(*c>='0'&&*c<='9') a=a*10+(*c++-'0');
        if(*c=='-') c++;
        while(*c>='0'&&*c<='9') b=b*10+(*c++-'0');

        for(int L=1;L<=9;L++) {
            long long base=p10[L], p=base+1;
            long long lo=(a+p-1)/p, hi=b/p;
            if(lo<p10[L-1]) lo=p10[L-1];
            if(hi>base-1) hi=base-1;
            if(lo<=hi) {
                long long cnt=hi-lo+1;
                i128 t=(i128)(lo+hi)*cnt;
                t/=2;
                t*=p;
                ans+=t;
            }
        }
    }

    if(ans==0){ puts("0"); return 0; }
    char out[64]; int sz=0;
    if(ans<0){ out[sz++]='-'; ans=-ans; }
    char buf[64]; int bs=0;
    while(ans>0){
        int d=(int)(ans%10);
        buf[bs++]='0'+d;
        ans/=10;
    }
    for(int i=0;i<sz;i++) putchar(out[i]);
    for(int i=bs-1;i>=0;i--) putchar(buf[i]);
    putchar('\n');
    return 0;
}
