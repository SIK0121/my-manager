#pragma once
#ifndef UNICODE
#define UNICODE
#endif
#ifndef _UNICODE
#define _UNICODE
#endif
#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#define _WIN32_WINNT 0x0A00
#define WINVER 0x0A00
#define NTDDI_VERSION 0x0A000006
#include <winsock2.h>
#include <windows.h>
#include <windowsx.h>
#include <shellapi.h>
#include <shlobj.h>
#include <shlwapi.h>
#include <string>
#include <vector>
#include <map>
#include <set>
#include <deque>
#include <memory>
#include <functional>
#include <algorithm>
#include <mutex>
#include <atomic>
#include <array>
#include <thread>
#include <cmath>
#include <cstdint>
using std::wstring; using std::string; using std::vector; using std::map; using std::set;
typedef uint64_t u64; typedef uint32_t u32; typedef int64_t i64;

#define APP_NAME L"My Manager"
#define APP_VER  L"1.1.4"
#define APP_DIRNAME L"My Tools\\My Manager"
#define APP_REG L"Software\\My Tools\\My Manager"
#define APP_SITE L"https://github.com/SIK0121"

// ---- util
wstring fmt(const wchar_t* f, ...);
wstring lower(wstring s);
wstring trim(const wstring& s);
bool has(const wstring& s, const wstring& sub);            // 대소문자 구분 없음
bool starts(const wstring& s, const wchar_t* p);
wstring comma(u64 n);
wstring fmtBytes(double b);                                  // 저장장치 크기
wstring fmtMem(u64 b);                                       // 메모리(MB)
wstring fmtRate(double bytesPerSec);                         // 통신 속도(bps)
wstring fmtMBs(double bytesPerSec);
wstring fmtDur(u64 sec);
int langId(); const wchar_t* langTag(); const wchar_t* trs(const wchar_t*s); inline const wchar_t* tr2(const wchar_t*ko,const wchar_t*key){return langId()?trs(key):ko;} wstring loc(const wstring&s); wstring locDur(const wstring&s);   // 화면 언어
#define TR(s) trs(s)
wstring nowStamp(); wstring dayShort(const wstring& stamp); wstring dayLabel(const wstring& stamp);
wstring dirOf(const wstring& p); wstring baseOf(const wstring& p);
wstring dataDir();                                           // %LOCALAPPDATA%\My Tools\My Manager
wstring exeDir();
string  toU8(const wstring& w); wstring fromU8(const string& s);
bool writeFile(const wstring& path, const string& data);
string readFile(const wstring& path);
wstring regStr(HKEY root, const wchar_t* key, const wchar_t* val);
DWORD regDw(HKEY root, const wchar_t* key, const wchar_t* val, DWORD def);
vector<wstring> split(const wstring& s, wchar_t c);
wstring winDir();
void logLine(const wstring& s);                              // PC 안에만 남는 오류 기록
u64 ftU64(const FILETIME& f);

struct Handle{ HANDLE h; Handle(HANDLE x=nullptr):h(x){} ~Handle(){ if(h&&h!=INVALID_HANDLE_VALUE)CloseHandle(h);} operator HANDLE()const{return h;} bool ok()const{return h&&h!=INVALID_HANDLE_VALUE;} Handle(const Handle&)=delete; Handle& operator=(const Handle&)=delete; };
template<class T> struct Com{ T* p=nullptr; Com(){} ~Com(){ if(p)p->Release(); } T* operator->()const{return p;} T** operator&(){return &p;} operator T*()const{return p;} Com(const Com&)=delete; Com& operator=(const Com&)=delete; };

// 작업 스레드에서 fn 실행 → 돌려준 함수를 화면 스레드에서 실행
void runAsync(std::function<std::function<void()>()> fn);
void postUi(std::function<void()> f);
extern HWND gWnd;
