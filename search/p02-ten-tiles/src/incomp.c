#define _POSIX_C_SOURCE 200809L
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>
#include <signal.h>
#include <inttypes.h>
#include <limits.h>

/* Integer, axis-aligned boxes. See README.md for proofs and format. */
typedef uint64_t U;
typedef struct { int s[3], v, np, p[6][3]; } Shape;
typedef struct { int x,y,z,a,b,c,id; } Piece;
static int dim=3, X,Y,Z=1,V,ns,nw,sym=1,prvol=1,prfit=1,mutant=0,first=0;
static int exactly_k=0;
static int split=-1, job=-1,jobs=1, replay=0,shape_first=0,stopped=0;
static const char *manifest=NULL,*prefix_file=NULL;
static double limit=0,start;
static Shape *sh;
static U *compat,*board,*root;
static Piece *path;
static uint64_t nodes,tilings,prunes,sets,manifest_id;
static volatile sig_atomic_t interrupted=0;
static int perm[6][3]={{0,1,2},{0,2,1},{1,0,2},{1,2,0},{2,0,1},{2,1,0}};
static double now(void){struct timespec t;clock_gettime(CLOCK_MONOTONIC,&t);return t.tv_sec+t.tv_nsec*1e-9;}
static void die(const char*s){fprintf(stderr,"error: %s\n",s);exit(2);}
static void sig(int s){(void)s;interrupted=1;}
static int tick(void){nodes++;if(interrupted || ((nodes&4095)==0 && limit>0 && now()-start>=limit)){stopped=1;return 0;}return 1;}
static int le(const int*a,const int*b){return a[0]<=b[0]&&a[1]<=b[1]&&(dim==2||a[2]<=b[2]);}
static int same(const int*a,const int*b){return a[0]==b[0]&&a[1]==b[1]&&a[2]==b[2];}
static int cmpvol(const void*a,const void*b){const Shape*x=a,*y=b; if(x->v!=y->v)return x->v-y->v;for(int j=0;j<3;j++)if(x->s[j]!=y->s[j])return x->s[j]-y->s[j];return 0;}
static U mask(int x,int a){return (a==64?~(U)0:(((U)1<<a)-1))<<x;}
static int anchor(void){U full=mask(0,X);for(int r=0;r<Y*Z;r++){U f=~board[r]&full;if(f)return r*X+__builtin_ctzll(f);}return V;}
static int fits(Piece p){
 if(p.x<0||p.y<0||p.z<0||p.a<1||p.b<1||p.c<1||p.x+p.a>X||p.y+p.b>Y||p.z+p.c>Z)return 0;
 if(!prfit){for(int z=p.z;z<p.z+p.c;z++)for(int y=p.y;y<p.y+p.b;y++)for(int x=p.x;x<p.x+p.a;x++)if(board[z*Y+y]&((U)1<<x))return 0;return 1;}
 U m=mask(p.x,p.a);for(int z=p.z;z<p.z+p.c;z++)for(int y=p.y;y<p.y+p.b;y++)if(board[z*Y+y]&m)return 0;return 1;
}
static void flip(Piece p){U m=mask(p.x,p.a);for(int z=p.z;z<p.z+p.c;z++)for(int y=p.y;y<p.y+p.b;y++)board[z*Y+y]^=m;}
static int reachable(const U*av,int rem){
 if(!prvol||mutant||rem==0)return 1;
 int wn=rem/64+1;U dp[wn];memset(dp,0,sizeof dp);dp[0]=1;
 int total=0;for(int w=0;w<nw;w++){U bits=av[w];while(bits){int i=w*64+__builtin_ctzll(bits);bits&=bits-1;int v=sh[i].v;if(v>rem)continue;total+=v;int q=v/64,r=v%64;
 for(int j=wn-1;j>=q;j--){U t=dp[j-q]<<r;if(r&&j>q)t|=dp[j-q-1]>>(64-r);dp[j]|=t;}
 if(dp[rem/64]&((U)1<<(rem%64)))return 1;
 }}return total>=rem && (dp[rem/64]&((U)1<<(rem%64)));
}
static void pieces_out(int d){putchar('[');for(int i=0;i<d;i++){Piece p=path[i];printf("%s[%d,%d,%d,%d,%d,%d]",i?",":"",p.x,p.y,p.z,p.a,p.b,p.c);}putchar(']');}
static void found(int d){if(d<2 || (exactly_k && d!=exactly_k))return;tilings++;int nt=0;for(int i=0;i<d;i++)if(path[i].a<X&&path[i].b<Y&&(dim==2||path[i].c<Z))nt=1;
 printf("{\"type\":\"tiling\",\"dimension\":%d,\"container\":[%d,%d,%d],\"piece_count\":%d,\"nontrivial\":%s,\"pieces\":",dim,X,Y,Z,d,nt?"true":"false");pieces_out(d);puts("}");fflush(stdout);
 if(first)stopped=1;
}
static void emit_prefix(int d){printf("{\"type\":\"prefix\",\"id\":%"PRIu64",\"pieces\":",manifest_id++);pieces_out(d);puts("}");}
static void search(int d,int rem,const U*av,int gen){
 if(stopped||!tick())return;
 if(gen && (d>=split||rem==0)){emit_prefix(d);return;}
 if(rem==0){found(d);return;}
 if(exactly_k && d>=exactly_k)return;
 if(!gen&&!reachable(av,rem)){prunes++;return;}
 int pos=anchor(),x=pos%X,y=pos/X%Y,z=pos/(X*Y),children=0;
 U next[nw];
 for(int w=0;w<nw&&!stopped;w++){U bits=av[w];while(bits&&!stopped){int i=w*64+__builtin_ctzll(bits);bits&=bits-1;Shape*s=&sh[i];if(s->v>rem)continue;
 for(int o=0;o<s->np&&!stopped;o++){int*a=s->p[o];if(d==0&&sym&&(a[0]>a[1]||(dim==3&&a[1]>a[2])))continue;
 Piece p={x,y,z,a[0],a[1],a[2],i};if(!fits(p))continue;children++;path[d]=p;flip(p);
 for(int j=0;j<nw;j++)next[j]=mutant?av[j]:av[j]&compat[i*nw+j];
 search(d+1,rem-s->v,next,gen);flip(p);
 }}}
 if(gen&&!children&&!stopped)emit_prefix(d);
}
static void choose_sets(int low,int total,int count,U*av,U*selected){
 if(stopped||!tick())return;
 if(total==V){if(count>=2){sets++;search(0,V,selected,0);}return;}
 if(exactly_k && count>=exactly_k)return;
 if(!reachable(av,V-total))return;
 U next[nw];
 for(int i=low;i<ns&&!stopped;i++){if(!(av[i/64]&((U)1<<(i%64))))continue;if(total+sh[i].v>V)continue;
 for(int j=0;j<nw;j++)next[j]=av[j]&compat[i*nw+j];
 for(int j=0;j<i/64;j++)next[j]=0;next[i/64]&= i%64==63?0:~(((U)1<<(i%64+1))-1);
 selected[i/64]|=(U)1<<(i%64);choose_sets(i+1,total+sh[i].v,count+1,next,selected);selected[i/64]&=~((U)1<<(i%64));
 }
}
static void init(void){
 int cap=128;sh=calloc(cap,sizeof*sh);int mx=X>Y?X:Y;if(Z>mx)mx=Z;
 for(int a=1;a<=mx;a++)for(int b=a;b<=mx;b++)for(int c=(dim==2?1:b);c<=(dim==2?1:mx);c++){
 long long volume=(long long)a*b*c;if(volume>V)continue;Shape s={.s={a,b,c},.v=(int)volume};
 for(int k=0;k<(dim==2?2:6);k++){int q[3];if(dim==2){q[0]=k?b:a;q[1]=k?a:b;q[2]=1;}else for(int j=0;j<3;j++)q[j]=s.s[perm[k][j]];
 if(q[0]>X||q[1]>Y||q[2]>Z)continue;int dup=0;for(int j=0;j<s.np;j++)if(same(q,s.p[j]))dup=1;if(!dup)memcpy(s.p[s.np++],q,sizeof q);
 }if(s.np){if(ns==cap){cap*=2;sh=realloc(sh,cap*sizeof*sh);}sh[ns++]=s;}}
 qsort(sh,ns,sizeof*sh,cmpvol);nw=(ns+63)/64;compat=calloc((size_t)ns*nw,sizeof(U));root=calloc(nw,sizeof(U));board=calloc(Y*Z,sizeof(U));path=calloc(V+1,sizeof*path);
 if(!sh||!compat||!root||!board||!path)die("allocation failed");
 for(int i=0;i<ns;i++){root[i/64]|=(U)1<<(i%64);for(int j=0;j<ns;j++)if(!le(sh[i].s,sh[j].s)&&!le(sh[j].s,sh[i].s))compat[i*nw+j/64]|=(U)1<<(j%64);}
}
static int load_pieces(char*line,Piece*out){char*p=strstr(line,"\"pieces\"");if(!p)die("missing pieces");p=strchr(p,'[');if(!p)die("bad pieces");p++;int n=0;
 while(*p){while(*p==' '||*p==','||*p=='\n'||*p=='\r')p++;if(*p==']')return n;if(*p++!='[')die("bad piece array");int a[6];for(int j=0;j<6;j++){while(*p==' '||*p==',')p++;char*end;long v=strtol(p,&end,10);if(end==p||v<0||v>INT_MAX)die("bad integer");a[j]=(int)v;p=end;}while(*p==' ')p++;if(*p++!=']'||n>=V)die("bad piece");out[n++]=(Piece){a[0],a[1],a[2],a[3],a[4],a[5],-1};}die("unterminated pieces");return 0;
}
static void run_prefix(Piece*pp,int n,int do_replay){
 U av[nw];memcpy(av,root,nw*sizeof(U));int rem=V;memset(board,0,Y*Z*sizeof(U));
 for(int k=0;k<=n;k++){
 if(!reachable(av,rem)){if(do_replay)die("prefix fails volume pruning");memset(board,0,Y*Z*sizeof(U));return;}
 if(k==n)break;Piece p=pp[k];int pos=anchor();if(p.x+p.y*X+p.z*X*Y!=pos)die("prefix is not corner-first");
 if(!fits(p))die("prefix fails fit");if(k==0&&sym&&(p.a>p.b||(dim==3&&p.b>p.c)))die("prefix fails origin symmetry");
 int q[3]={p.a,p.b,p.c};for(int i=0;i<dim;i++)for(int j=i+1;j<dim;j++)if(q[i]>q[j]){int t=q[i];q[i]=q[j];q[j]=t;}
 int id=-1;for(int i=0;i<ns;i++)if(same(sh[i].s,q))id=i;if(id<0||!(av[id/64]&((U)1<<(id%64))))die("prefix contains forbidden shape");
 p.id=id;path[k]=p;flip(p);rem-=p.a*p.b*p.c;if(!mutant)for(int j=0;j<nw;j++)av[j]&=compat[id*nw+j];
 }
 if(do_replay){fprintf(stderr,"{\"type\":\"replay\",\"prefixes_checked\":%d,\"remaining\":%d,\"ok\":true}\n",n+1,rem);}else search(n,rem,av,0);
 memset(board,0,Y*Z*sizeof(U));
}
static void selftest(void){int tested=0;for(int d=2;d<=3;d++){dim=d;for(int a=1;a<=5;a++)for(int b=a;b<=5;b++)for(int c=(d==2?1:b);c<=(d==2?1:5);c++)for(int x=1;x<=5;x++)for(int y=x;y<=5;y++)for(int z=(d==2?1:y);z<=(d==2?1:5);z++){
 int u[3]={a,b,c},v[3]={x,y,z},fits_any=0;for(int k=0;k<(d==2?2:6);k++){int q[3];if(d==2){q[0]=k?y:x;q[1]=k?x:y;q[2]=1;}else for(int j=0;j<3;j++)q[j]=v[perm[k][j]];if(le(u,q))fits_any=1;}if(le(u,v)!=fits_any)die("comparison selftest failed");tested++;}}
 printf("{\"comparison_tests\":%d,\"ok\":true}\n",tested);
}
int main(int argc,char**argv){
 int sides[3],nside=0;for(int i=1;i<argc;i++){
 if(!strcmp(argv[i],"--dim")&&i+1<argc)dim=atoi(argv[++i]);
 else if(!strcmp(argv[i],"--no-symmetry"))sym=0;
 else if(!strcmp(argv[i],"--no-prune")){prvol=prfit=0;if(i+1<argc&&(!strcmp(argv[i+1],"volume")||!strcmp(argv[i+1],"fit")||!strcmp(argv[i+1],"all"))){char*s=argv[++i];prvol=!strcmp(s,"fit");prfit=!strcmp(s,"volume");}}
 else if(!strcmp(argv[i],"--no-volume-prune"))prvol=0;
 else if(!strcmp(argv[i],"--no-fit-prune"))prfit=0;
 else if(!strcmp(argv[i],"--exactly-k")&&i+1<argc){exactly_k=atoi(argv[++i]);if(exactly_k<2)die("exactly-k must be at least 2");}
 else if(!strcmp(argv[i],"--first"))first=1;
 else if(!strcmp(argv[i],"--count-all"))first=0;
 else if(!strcmp(argv[i],"--mutant"))mutant=1;
 else if(!strcmp(argv[i],"--shape-set-first"))shape_first=1;
 else if(!strcmp(argv[i],"--seconds")&&i+1<argc)limit=atof(argv[++i]);
 else if(!strcmp(argv[i],"--prefix-split")&&i+1<argc)split=atoi(argv[++i]);
 else if(!strcmp(argv[i],"--job")&&i+1<argc){if(sscanf(argv[++i],"%d/%d",&job,&jobs)!=2||jobs<1||job<0||job>=jobs)die("--job is zero-based K/N");}
 else if(!strcmp(argv[i],"--manifest")&&i+1<argc)manifest=argv[++i];
 else if((!strcmp(argv[i],"--replay")||!strcmp(argv[i],"--prefix-file"))&&i+1<argc){replay=!strcmp(argv[i],"--replay");prefix_file=argv[++i];}
 else if(!strcmp(argv[i],"--self-test")){selftest();return 0;}
 else if(argv[i][0]!='-'&&nside<3)sides[nside++]=atoi(argv[i]);
 else die("usage: incomp --dim 2|3 A B [C] [--exactly-k K] [--first|--count-all] [--no-symmetry] [--no-prune [volume|fit|all]] [--prefix-split D [--manifest FILE --job K/N]] [--replay FILE|--prefix-file FILE] [--seconds S] [--shape-set-first] [--mutant]");
 }
 if((dim!=2&&dim!=3)||nside!=dim)die("provide exactly dimension container sides");X=sides[0];Y=sides[1];Z=dim==3?sides[2]:1;
 if(X<1||X>64||Y<1||Z<1||(long long)X*Y*Z>4096)die("supported: X<=64 and volume<=4096");V=X*Y*Z;
 if(X!=Y||(dim==3&&Y!=Z))sym=0;
 if(split< -1)die("bad split depth");if(job>=0&&!manifest)die("workers require independent --manifest");if(shape_first&&(mutant||prefix_file||manifest||split>=0))die("incompatible shape-set options");
 signal(SIGINT,sig);signal(SIGTERM,sig);start=now();init();
 if(prefix_file){FILE*f=fopen(prefix_file,"r");if(!f)die("open prefix file");char*line=NULL;size_t cap=0;if(getline(&line,&cap,f)<0)die("read prefix");Piece pp[V+1];int n=load_pieces(line,pp);run_prefix(pp,n,replay);free(line);fclose(f);}
 else if(manifest){FILE*f=fopen(manifest,"r");if(!f)die("open manifest");char*line=NULL;size_t cap=0;uint64_t expected=0,done=0;int header=0;
 while(!stopped&&getline(&line,&cap,f)>=0){if(strstr(line,"\"manifest\"")){int d,a,b,c,s,depth;if(sscanf(line,"{\"type\":\"manifest\",\"dimension\":%d,\"container\":[%d,%d,%d],\"symmetry\":%d,\"depth\":%d",&d,&a,&b,&c,&s,&depth)!=6||d!=dim||a!=X||b!=Y||c!=Z||s!=sym||(split>=0&&split!=depth))die("manifest header mismatch");header=1;continue;}
 if(!header)die("manifest header required");char*p=strstr(line,"\"id\"");if(!p)die("manifest id missing");uint64_t id=strtoull(strchr(p,':')+1,NULL,10);if(id!=expected++)die("manifest ids not consecutive");if(job>=0&&id%(unsigned)jobs!=(unsigned)job)continue;
 Piece pp[V+1];int n=load_pieces(line,pp);uint64_t before=nodes,tbefore=tilings;double t=now();
 /* Independent manifests deliberately retain volume-impossible prefixes. */
 run_prefix(pp,n,0);
 fprintf(stderr,"{\"type\":\"job\",\"id\":%"PRIu64",\"status\":\"%s\",\"nodes\":%"PRIu64",\"tilings\":%"PRIu64",\"seconds\":%.6f}\n",id,stopped?"incomplete":"done",nodes-before,tilings-tbefore,now()-t);fflush(stderr);done++;
 }free(line);fclose(f);fprintf(stderr,"{\"type\":\"manifest_read\",\"entries_seen\":%"PRIu64",\"jobs_processed\":%"PRIu64"}\n",expected,done);}
 else if(shape_first){U selected[nw];memset(selected,0,sizeof selected);choose_sets(0,0,0,root,selected);}
 else {if(split>=0)printf("{\"type\":\"manifest\",\"dimension\":%d,\"container\":[%d,%d,%d],\"symmetry\":%d,\"depth\":%d}\n",dim,X,Y,Z,sym,split);search(0,V,root,split>=0);}
 double elapsed=now()-start;fprintf(stderr,"{\"type\":\"stats\",\"dimension\":%d,\"container\":[%d,%d,%d],\"symmetry\":%d,\"volume_prune\":%d,\"fit_prune\":%d,\"mutant\":%d,\"nodes\":%"PRIu64",\"tilings\":%"PRIu64",\"volume_prunes\":%"PRIu64",\"shape_sets\":%"PRIu64",\"seconds\":%.6f,\"nodes_per_second\":%.2f,\"status\":\"%s\"}\n",dim,X,Y,Z,sym,prvol,prfit,mutant,nodes,tilings,prunes,sets,elapsed,nodes/elapsed,stopped?(first&&tilings?"first":"incomplete"):"done");
 return stopped&&!(first&&tilings)?3:0;
}
