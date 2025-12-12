#include <stdio.h>

typedef unsigned long long ull;
typedef __int128 i128;
typedef unsigned __int128 u128;

int main(){
    FILE *f=fopen("input.txt","r");
    if(!f) return 0;
    static char buf[1<<20];
    int n=fread(buf,1,sizeof(buf)-1,f);
    fclose(f);
    buf[n]=0;

    ull A[10000],B[10000]; int rn=0;
    char *c=buf;
    while(*c){
        while(*c==' '||*c=='\n'||*c=='\r'||*c=='\t'||*c==',') c++;
        if(!*c) break;
        ull a=0,b=0;
        while(*c>='0'&&*c<='9'){ a=a*10+(*c-'0'); c++; }
        if(*c=='-') c++;
        while(*c>='0'&&*c<='9'){ b=b*10+(*c-'0'); c++; }
        A[rn]=a; B[rn]=b; rn++;
    }
    if(!rn){ puts("0"); return 0; }

    ull maxB=0;
    for(int i=0;i<rn;i++) if(B[i]>maxB) maxB=B[i];
    int Dmax=0; { ull t=maxB; if(!t) Dmax=1; else while(t){ Dmax++; t/=10; } }

    ull p10[32]; p10[0]=1;
    for(int i=1;i<=Dmax;i++) p10[i]=p10[i-1]*10ULL;

    int Mmax=Dmax;
    u128 S[32]={0},T[32]={0};

    for(int m=2;m<=Mmax;m++){
        u128 tot=0;
        for(int L=1;L<=Dmax;L++){
            if(L*m>Dmax) break;
            ull step=p10[L],R=0,pw=1;
            for(int i=0;i<m;i++){ R+=pw; pw*=step; }

            for(int j=0;j<rn;j++){
                ull a=A[j],b=B[j];
                u128 tmp=(u128)a + (R-1);
                ull lo=(ull)(tmp/R);
                ull hi=b/R;
                if(lo<p10[L-1]) lo=p10[L-1];
                ull lim=p10[L]-1;
                if(hi>lim) hi=lim;
                if(lo<=hi){
                    ull cnt=hi-lo+1;
                    u128 s=((u128)(lo+hi)*cnt)>>1;
                    tot += (u128)R*s;
                }
            }
        }
        S[m]=tot;
    }

    for(int r=Mmax;r>=2;r--){
        u128 s=S[r];
        for(int k=2;r*k<=Mmax;k++) s-=T[r*k];
        T[r]=s;
    }

    u128 ans=0;
    for(int r=2;r<=Mmax;r++) ans+=T[r];

    if(!ans){ puts("0"); return 0; }
    char out[64]; int pos=0;
    while(ans){
        int d=(int)(ans%10);
        out[pos++]='0'+d;
        ans/=10;
    }
    for(int i=pos-1;i>=0;i--) putchar(out[i]);
    putchar('\n');
    return 0;
}