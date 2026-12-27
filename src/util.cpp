#include "common.h"
#include <cstdarg>
wstring fmt(const wchar_t* f,...){ wchar_t b[2048]; va_list a; va_start(a,f); _vsnwprintf(b,2047,f,a); b[2047]=0; va_end(a); return b; }
wstring lower(wstring s){ if(!s.empty())CharLowerBuffW(&s[0],(DWORD)s.size()); return s; }
wstring trim(const wstring& s){ size_t a=0,b=s.size(); while(a<b&&(iswspace(s[a])||!s[a]))a++; while(b>a&&(iswspace(s[b-1])||!s[b-1]))b--; return s.substr(a,b-a); }
bool has(const wstring& s,const wstring& q){ return q.empty()||lower(s).find(lower(q))!=wstring::npos; }
bool starts(const wstring& s,const wchar_t* p){ size_t n=wcslen(p); return s.size()>=n&&_wcsnicmp(s.c_str(),p,n)==0; }
wstring comma(u64 n){ wstring s=std::to_wstring(n); for(int i=(int)s.size()-3;i>0;i-=3)s.insert(i,L","); return s; }
wstring fmtBytes(double b){ const double K=1024; if(b>=K*K*K*1000)return fmt(L"%.2f TB",b/K/K/K/K); if(b>=K*K*K)return b>=100*K*K*K?fmt(L"%.0f GB",b/K/K/K):fmt(L"%.1f GB",b/K/K/K); if(b>=K*K)return fmt(L"%.0f MB",b/K/K); if(b>=K)return fmt(L"%.0f KB",b/K); return fmt(L"%.0f B",b); }
wstring fmtMem(u64 b){ u64 m=(b+524288)/1048576; return comma(m?m:(b?1:0))+L" MB"; }
wstring fmtRate(double v){ v*=8; if(v>=1e9)return fmt(L"%.1f Gbps",v/1e9); if(v>=1e5)return fmt(L"%.1f Mbps",v/1e6); if(v>=1)return fmt(L"%.0f Kbps",std::max(1.0,v/1e3)); return L"0 Kbps"; }
wstring fmtMBs(double v){ v/=1048576; return v>=.05?fmt(TR(L"%.1f MB/초"),v):wstring(TR(L"0 MB/초")); }
wstring fmtDur(u64 s){ if(s<60)return fmt(TR(L"%d초"),(int)s); if(s<3600)return fmt(TR(L"%d분"),(int)(s/60)); if(s<86400){int m=(int)(s%3600/60);return m?fmt(TR(L"%d시간 %d분"),(int)(s/3600),m):fmt(TR(L"%d시간"),(int)(s/3600));} return fmt(TR(L"%d일 %d시간"),(int)(s/86400),(int)(s%86400/3600)); }
wstring nowStamp(){ SYSTEMTIME t; GetLocalTime(&t); return fmt(L"%04d-%02d-%02d %02d:%02d:%02d",t.wYear,t.wMonth,t.wDay,t.wHour,t.wMinute,t.wSecond); }
wstring dayLabel(const wstring& s){ if(s.size()<19)return s; wstring d=s.substr(0,10),h=s.substr(11,8); SYSTEMTIME t; GetLocalTime(&t); FILETIME f; wstring td=fmt(L"%04d-%02d-%02d",t.wYear,t.wMonth,t.wDay); if(d==td)return TR(L"오늘 ")+h; SystemTimeToFileTime(&t,&f); u64 u=ftU64(f)-864000000000ULL; f.dwLowDateTime=(DWORD)u; f.dwHighDateTime=(DWORD)(u>>32); FileTimeToSystemTime(&f,&t); if(d==fmt(L"%04d-%02d-%02d",t.wYear,t.wMonth,t.wDay))return TR(L"어제 ")+h; return d.substr(5)+L" "+h.substr(0,5); }
wstring dirOf(const wstring& p){ size_t i=p.find_last_of(L"\\/"); return i==wstring::npos?L"":p.substr(0,i); }
wstring baseOf(const wstring& p){ size_t i=p.find_last_of(L"\\/"); return i==wstring::npos?p:p.substr(i+1); }
wstring exeDir(){ wchar_t b[MAX_PATH*2]; GetModuleFileNameW(nullptr,b,MAX_PATH*2); return dirOf(b); }
wstring winDir(){ static wstring w; if(w.empty()){ wchar_t b[MAX_PATH]; GetWindowsDirectoryW(b,MAX_PATH); w=lower(b);} return w; }
wstring dataDir(){ static wstring d; if(d.empty()){ wchar_t b[MAX_PATH]=L""; SHGetFolderPathW(nullptr,CSIDL_LOCAL_APPDATA,nullptr,0,b); d=wstring(b)+L"\\" APP_DIRNAME; SHCreateDirectoryExW(nullptr,d.c_str(),nullptr);} return d; }
string toU8(const wstring& w){ if(w.empty())return ""; int n=WideCharToMultiByte(CP_UTF8,0,w.data(),(int)w.size(),nullptr,0,nullptr,nullptr); string s(n,0); WideCharToMultiByte(CP_UTF8,0,w.data(),(int)w.size(),&s[0],n,nullptr,nullptr); return s; }
wstring fromU8(const string& s){ if(s.empty())return L""; int n=MultiByteToWideChar(CP_UTF8,0,s.data(),(int)s.size(),nullptr,0); wstring w(n,0); MultiByteToWideChar(CP_UTF8,0,s.data(),(int)s.size(),&w[0],n); return w; }
bool writeFile(const wstring& p,const string& d){ Handle h(CreateFileW(p.c_str(),GENERIC_WRITE,0,nullptr,CREATE_ALWAYS,FILE_ATTRIBUTE_NORMAL,nullptr)); if(!h.ok())return false; DWORD n; return WriteFile(h,d.data(),(DWORD)d.size(),&n,nullptr)&&n==d.size(); }
string readFile(const wstring& p){ Handle h(CreateFileW(p.c_str(),GENERIC_READ,FILE_SHARE_READ|FILE_SHARE_WRITE|FILE_SHARE_DELETE,nullptr,OPEN_EXISTING,0,nullptr)); if(!h.ok())return ""; DWORD z=GetFileSize(h,nullptr),n=0; if(z==INVALID_FILE_SIZE||z>32u<<20)return ""; string s(z,0); if(z)ReadFile(h,&s[0],z,&n,nullptr); s.resize(n); return s; }
wstring regStr(HKEY r,const wchar_t* k,const wchar_t* v){ wchar_t b[2048]; DWORD n=sizeof b; if(RegGetValueW(r,k,v,RRF_RT_REG_SZ|RRF_SUBKEY_WOW6464KEY,nullptr,b,&n)!=ERROR_SUCCESS)return L""; return trim(b); }
DWORD regDw(HKEY r,const wchar_t* k,const wchar_t* v,DWORD d){ DWORD x,n=4; return RegGetValueW(r,k,v,RRF_RT_REG_DWORD|RRF_SUBKEY_WOW6464KEY,nullptr,&x,&n)==ERROR_SUCCESS?x:d; }
vector<wstring> split(const wstring& s,wchar_t c){ vector<wstring> o; size_t i=0; for(;;){ size_t j=s.find(c,i); o.push_back(s.substr(i,j==wstring::npos?j:j-i)); if(j==wstring::npos)break; i=j+1;} return o; }
u64 ftU64(const FILETIME& f){ return ((u64)f.dwHighDateTime<<32)|f.dwLowDateTime; }
wstring dayShort(const wstring& s){ wstring d=dayLabel(s); size_t a=d.find(L':'),b=d.rfind(L':'); return a!=b?d.substr(0,b):d; }
void logLine(const wstring& s){ static std::mutex m; std::lock_guard<std::mutex> l(m); wstring p=dataDir()+L"\\error.log"; string old=readFile(p); if(old.size()>60000)old=old.substr(old.size()-30000); writeFile(p,old+toU8(nowStamp()+L"  "+s+L"\r\n")); }
