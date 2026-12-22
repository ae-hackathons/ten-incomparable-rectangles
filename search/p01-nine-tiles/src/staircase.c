#define _POSIX_C_SOURCE 200809L
/* Independent 2D set-first cross-check. See README for completeness proof.
 * Only strict staircase ordering, area overshoot, and the piece-count cap
 * constrain shape selection. Geometry is checked only by the packer. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>
#include <inttypes.h>
typedef struct {int a,b;} Shape;
typedef struct {int x,y,w,h;} Rect;
static int n,k=0,first=0,sym=1,stop=0,ns;
static double start,seconds=120;
static uint64_t nodes,sets,solutions,board[64],used;
static Shape shapes[64];
static Rect placed[64];
static double now(void){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec+t.tv_nsec*1e-9;}
static int tick(void){nodes++;if((nodes&4095)==0 && now()-start>=seconds)stop=1;return !stop;}
static uint64_t mask(int x,int w){return (w==64?UINT64_MAX:((UINT64_C(1)<<w)-1))<<x;}
static void found(void){
 solutions++;
 printf("{\"type\":\"tiling\",\"dimension\":2,\"container\":[%d,%d,1],\"pieces\":[",n,n);
 for(int i=0;i<ns;i++){Rect r=placed[i];printf("%s[%d,%d,0,%d,%d,1]",i?",":"",r.x,r.y,r.w,r.h);}
 puts("]}");fflush(stdout);if(first)stop=1;
}
static void pack(int depth){
 if(!tick())return;
 if(depth==ns){found();return;}
 uint64_t full=mask(0,n);int y=0;while(y<n && board[y]==full)y++;
 if(y==n)return;
 int x=__builtin_ctzll(~board[y]&full);
 for(int i=0;i<ns && !stop;i++)if(!(used&(UINT64_C(1)<<i))){
  Shape s=shapes[i];
  for(int turn=0;turn<2 && !stop;turn++){
   if(turn && s.a==s.b)continue;
   int w=turn?s.b:s.a,h=turn?s.a:s.b;
   if(depth==0 && sym && w>h)continue;
   if(x+w>n || y+h>n)continue;
   uint64_t m=mask(x,w);int legal=1;
   for(int yy=y;yy<y+h;yy++)if(board[yy]&m){legal=0;break;}
   if(!legal)continue;
   for(int yy=y;yy<y+h;yy++)board[yy]|=m;
   used|=UINT64_C(1)<<i;placed[depth]=(Rect){x,y,w,h};pack(depth+1);used^=UINT64_C(1)<<i;
   for(int yy=y;yy<y+h;yy++)board[yy]^=m;
  }
 }
}
static void choose(int depth,int prev_a,int prev_b,int area){
 if(!tick())return;
 if(area==n*n){if(depth>=2 && (!k || depth==k)){ns=depth;sets++;pack(0);}return;}
 if(k && depth>=k)return;
 for(int a=prev_a+1;a<prev_b && !stop;a++){
  for(int b=a;b<prev_b && !stop;b++){
   int next=area+a*b;if(next>n*n)continue;
   shapes[depth]=(Shape){a,b};choose(depth+1,a,b,next);
  }
 }
}
int main(int argc,char**argv){
 if(argc<2)return 2;n=atoi(argv[1]);
 for(int i=2;i<argc;i++){
  if(!strcmp(argv[i],"--exactly-k")&&i+1<argc){k=atoi(argv[++i]);if(k<2)return 2;}
  else if(!strcmp(argv[i],"--seconds")&&i+1<argc)seconds=atof(argv[++i]);
  else if(!strcmp(argv[i],"--first"))first=1;
  else if(!strcmp(argv[i],"--no-symmetry"))sym=0;
  else return 2;
 }
 if(n<1||n>64||seconds<=0)return 2;
 start=now();choose(0,0,n+1,0);
 fprintf(stderr,"{\"type\":\"stats\",\"n\":%d,\"k\":%d,\"symmetry\":%d,\"nodes\":%"PRIu64",\"shape_sets\":%"PRIu64",\"tilings\":%"PRIu64",\"seconds\":%.6f,\"status\":\"%s\"}\n",n,k,sym,nodes,sets,solutions,now()-start,stop?(first&&solutions?"first":"incomplete"):"done");
 return stop&&!(first&&solutions)?3:0;
}
