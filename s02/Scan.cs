using System;
using System.IO;
public class Scan {
 const long D=5077565;
 static int[] w=new int[17];
 static long[] b=new long[17];
 static StreamWriter o;
 static long C(long x){
   x=Math.Abs(x); if(x==0)return long.MaxValue;
   x/=x&-x; while(x%3==0)x/=3;return x;
 }
 static int idx(int i){return i%17;}
 static void rec(int i,int excess){
  if(i==17){
   if(excess!=0)return;
   for(int a=1;a<17;a++)for(int j=0;j<17;j++){
    int c=w[j]-w[idx(a+j)];if(c>0)return;if(c<0)break;
   }
   check();return;
  }
  for(int j=0;j<=excess;j++){w[i]=1+j;rec(i+1,excess-j);}
 }
 public static void Run(){
  using(o=new StreamWriter("s02/classes.csv")){
   o.WriteLine("word,mask,p,i,j,t,u,v,h,raw,order,quad");
   rec(0,10);
  }
 }
 static void check(){
  long lo=long.MaxValue,hi=0;
  for(int i=0;i<17;i++){
   long x=0;int a=0;
   for(int j=0;j<17;j++){x=3*x+(1L<<a);a+=w[idx(i+j)];}
   b[i]=x;lo=Math.Min(lo,x);hi=Math.Max(hi,x);
  }
  long p=long.MaxValue,t=p,raw=p;int I=0,J=0,U=0,V=0,H=0;
  bool[] f=new bool[13];f[0]=b[0]%5!=0;f[1]=lo<=D||hi-lo<32*D;
  for(int i=0;i<17;i++){
   bool bal=true;int s=0;
   for(int j=0;j<17;j++){bal &= s==27*j/17;s+=w[idx(i+j)];}
   f[4]|=bal;
   for(int j=i+1;j<17;j++){
    long d=Math.Abs(b[i]-b[j]),c=C(d);
    if(c<p){p=c;I=i;J=j;}
    f[3]|=d>0&&d<2*D;
    int a=0,n=0;
    for(int r=0;r<16;r++){
     a+=w[idx(i+r)]-w[idx(j+r)];
     if(a!=0){if(Math.Abs(a)>1||++n>2){n=3;break;}}
    }
    f[5]|=n==1;f[6]|=n==1;f[7]|=n==2&&c<D;
    for(int h=0;h<17;h++)if(h!=i&&h!=j){
     long z=Math.Abs(b[i]+b[j]-2*b[h]);
     if(z>0&&z<raw)raw=z;
     long y=C(z);if(y<t){t=y;U=i;V=j;H=h;}
    }
   }
  }
  f[8]=p<D;f[9]=raw<2*D;f[10]=t<D;
  int order=0;
  long[] m=(long[])b.Clone();
  for(int r=1;r<=16&&order==0;r++){
   long x=m[0];
   for(int i=0;i<17;i++){
    m[i]=(i==16?x:m[i+1])-m[i];
    if(r>=3&&C(m[i])<D){order=r;break;}
   }
  }
  f[11]=order>0;
  string quad="";
  for(int i=0;i<17&&!f[12];i++)for(int j=i+1;j<17&&!f[12];j++)
   for(int h=i+1;h<17&&!f[12];h++)if(h!=j)for(int l=h+1;l<17;l++)if(l!=j&&C(b[i]+b[j]-b[h]-b[l])<D){f[12]=true;quad=string.Join("-",i,j,h,l);break;}
  string word="",mask="";
  foreach(int a in w)word+=a.ToString("X");
  foreach(bool a in f)mask+=a?"1":"0";
  o.WriteLine(string.Join(",",word,mask,p,I,J,t,U,V,H,raw,order,quad));
 }
}
