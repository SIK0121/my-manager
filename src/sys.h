#pragma once
#include "common.h"
// ---- 프로세스
struct Proc{ wstring key,name,exe,path,company,desc,why,status,aumid; wchar_t kind=L'b'; bool hung=false,idle=false,self=false; float cpu=0; u64 mem=0,start=0; double io=0; int conns=0; vector<DWORD> pids; vector<wstring> svc; };
struct NetRow{ wstring key,name,path,svcName,proto,port,peer,use,desc,why,status,ports; wchar_t kind=L'c'; bool blocked=false,active=false; double down=0,up=0; vector<DWORD> pids; int rport=0; };
struct DiskPerf{ int n; wstring label; float active=0; double rd=0,wr=0; };
struct NetIf{ wstring name,ip,gateway,dns,dhcp,desc; bool wifi=false,up=false; double down=0,up_=0; };
struct Snap{ vector<Proc> procs; float cpu=0,mem=0; u64 memUsed=0,memTotal=0,memCache=0,commit=0,commitMax=0; int nproc=0,threads=0,handles=0; double mhz=0; vector<DiskPerf> disks; NetIf net; vector<NetRow> rows; bool hasRows=false; int blockedCount=0; };
extern std::atomic<int> gTab; extern std::atomic<bool> gVisible; extern std::atomic<int> gPeriod;
void samplerStart(HWND h); void samplerStop(); std::shared_ptr<const Snap> snapGet(); void samplerKick();
u64 idleSeconds(const wstring& key); bool growing(const wstring& key,u64& firstMem);
struct Know{ const wchar_t*exe,*name,*use,*why; }; const Know* know(const wstring& exeLower);
wstring portUse(int port,bool listen); 
int signState(const wstring& path);                          // 0 확인 중, 1 정상, 2 서명 없음
void fileInfo(const wstring& path,wstring& desc,wstring& company);
// ---- 종료·다시 실행·기록
struct Hist{ wstring stamp,name,how,dur,path,cmd,cwd,svc,aumid; bool elev=false; bool relaunched=false; };
bool endProc(const Proc& p,bool force,const wchar_t* how,Hist& h,wstring& err);
bool relaunch(const Hist& h,wstring& err);
vector<Hist> histLoad(); void histSave(const vector<Hist>&);
bool runAsUser(const wstring& path,const wstring& args,const wstring& cwd);
// ---- 네트워크 차단
bool netBlock(const NetRow& r,bool block,wstring& err); void netUnblockAll();
struct NetCtx; vector<NetRow> netCollect(const vector<Proc>& procs,const NetIf& nif); void netConns(map<DWORD,int>& out);
void etwStart(); void etwStop();
int wifiState();                                              // -1 장치 없음, 0 꺼짐, 1 켜짐
bool wifiSet(bool on,wstring& err);
void netIfGet(NetIf& n);
// ---- 디스크
struct Vol{ wstring id,name,letter,fs,why,use; int disk=-1; u64 size=0,free=0; wchar_t kind=L'm'; bool prot=false,fsKnown=false; u64 offset=0; };
struct DiskInfo{ int n; wstring model,kind; u64 size=0; bool ssd=false,removable=false; wstring health,temp,hours; };
struct DiskAll{ vector<DiskInfo> disks; vector<Vol> vols; }; DiskAll diskCollect(); bool diskEject(const Vol& v,int disk,wstring& err);
void diskPerf(vector<DiskPerf>& out);
// ---- 파일 스캔
struct FileRow{ wstring name,dir; u64 size=0,time=0; int type=7; bool prot=false; };
struct ScanRes{ u64 cnt[8]={}; u64 sz[8]={}; map<wchar_t,std::array<u64,8>> byDrive,cntDrive; std::shared_ptr<struct FoldRes> top[27]; u64 total=0; map<wchar_t,std::pair<u64,u64>> cap; wstring stamp; };
// 폴더 하나를 빠짐없이 담는 결과. 파일이 수십만 개여도 메모리를 적게 쓰도록 이름은 한곳에 이어 붙인다
struct FItem{ u32 nm,dir; u64 size,time; BYTE type,fl; };      // fl 1 삭제 금지, 2 PC에 저장되지 않은 클라우드 파일, 4 시스템 속성, 8 앱 데이터·숨김, 16 Windows 폴더, 32 가상 메모리 같은 큰 시스템 파일
enum{ V_SUM,V_ALL,V_VID,V_DOC,V_MUS,V_IMG,V_BIG,V_OLD }; bool inView(const FItem&f,int v); static const size_t CAP=10000;   // 파일 탭의 보기와 드라이브 스캔에서 보기마다 담는 최대 개수
struct FoldRes{ bool capped=false; vector<u32> lists[8]; wstring root; vector<wstring> dirs; vector<wchar_t> names; vector<FItem> it; u64 cnt[8]={},sz[8]={}; u32 unread=0,links=0; wstring stamp; const wchar_t* name(u32 i)const{return &names[it[i].nm];} wstring dir(u32 i)const{ auto&d=dirs[it[i].dir]; return d.empty()?root:root.empty()?d:root+L"\\"+d; } wstring path(u32 i)const{return dir(i)+L"\\"+name(i);} };
struct ScanProg{ std::atomic<u64> files{0}; std::atomic<int> pct{0}; std::atomic<bool> stop{false}; std::atomic<wchar_t> drive{L'C'}; };
std::shared_ptr<ScanRes> scanRun(ScanProg& p,const vector<wchar_t>& drives); std::shared_ptr<FoldRes> foldRun(ScanProg& p,const wstring& root,wstring& err); bool toTrash(const FileRow& f,HWND h,wstring& err);
extern const wchar_t* const kTypeName[8]; extern const wchar_t* const kTypeExt[8]; extern const wchar_t* const kTypeDesc[8];
// ---- 시작 프로그램
struct Boot{ wstring id,name,company,cmd,path,loc,desc,why; wchar_t kind=L'u'; bool on=true; int impact=0; double cpuMs=-1; int src=0; wstring regName; };
vector<Boot> bootCollect(); bool bootSet(const Boot& b,bool on,wstring& err); vector<float> bootTimes();
// ---- 설치된 앱
struct App{ wstring id,name,company,ver,date,loc,icon,uninst,pkg,key,why; u64 size=0,last=0; wchar_t kind=L'u'; int src=0; bool guess=false; };      // kind u 직접 설치, s Store, c 구성 요소, d 드라이버와 보안
vector<App> appCollect(); bool appThere(const App&); int appRemove(const App& a,const std::atomic<bool>& quit);
// ---- 서비스
struct Svc{ wstring id,name,desc,path,company,why; wchar_t kind=L'u'; bool run=false,delayed=false; DWORD start=3,pid=0; };   // kind x 서명 없음, u 설치한 프로그램, w Windows, s 시스템 보호
vector<Svc> svcCollect(bool& pend); bool svcRun(const wstring& id,bool on,wstring& err); bool svcStart(const wstring& id,int start,bool delayed,wstring& err);
// ---- 공간 정리
struct ClStat{ u64 size=0,later=0; u64 n=0,skip=0; }; ClStat cleanItem(int id,bool del);      // 0 임시 파일 1 업데이트 2 미리 보기 3 오류 보고 4 휴지통
// ---- PC 정보
struct Part{ wstring id,title,sub,spec,status; const char*icon; int color; wchar_t group; bool bad=false; vector<std::pair<wstring,wstring>> facts; };
struct PcInfo{ wstring name,type,os,group; vector<Part> parts; }; PcInfo pcCollect(); wstring pcText(const PcInfo&);
