#pragma once
#include "common.h"
#include <d2d1.h>
#include <dwrite.h>
static const float HEADF=15.5f;  // 목록 머리글 글꼴. 목록 본문(13.2)보다 10% 크다
static const float RD=5;      // 모든 사각 도형의 모서리 반지름
namespace g{
bool init(HWND h); void resize(u32 w,u32 h,float dpi); bool begin(RECT& dirty); void scale(float z); void layer(const wstring& key,const std::function<void()>& draw); bool iconsReady(); void setMoving(bool b); void end(HDC dc,const RECT& dirty); void release();
void rr(float x,float y,float w,float h,float r,u32 rgb,float a=1);
void grad(float x,float y,float w,float h,float r,u32 c0,float a0,u32 c1,float a1,bool horiz=false,bool diag=false);
void line(float x,float y,float w,float h,float r,u32 rgb,float a=1,float sw=1);     // 테두리
void hl(float x,float y,float w,u32 rgb,float a); void vl(float x,float y,float h,u32 rgb,float a);
void dot(float cx,float cy,float r,u32 rgb,bool fill);
void seg(float x0,float y0,float x1,float y1,u32 rgb,float a,float sw);
void shadow(float x,float y,float w,float h,float r,float str);
// 글자: align 0 왼쪽 1 가운데 2 오른쪽
void text(const wstring& s,float x,float y,float w,float h,float size,int weight,u32 rgb,int align=0,float a=1);
float wrap(const wstring& s,float x,float y,float w,float size,int weight,u32 rgb,bool draw=true);
float width(const wstring& s,float size,int weight);
void path(const char* d,float x,float y,float scale,u32 rgb,float a,bool fill,float sw=1);
void pathG(const char* d,float x,float y,float scale,u32 c0,float a0,u32 c1,float a1,u32 c2,float a2,bool fill,float sw=1);
void tile(const char* icon,int color,float x,float y,float s,float op=1);
void appIcon(const wstring& path,float x,float y,float s,bool whiteTile,float op,const char* fallback,int fbColor);
void ribbon(const char* name,float x,float y,float s,u32 a,u32 b,u32 c,float op);
void graph(const std::deque<float>& v,float mx,float x,float y,float w,float h,float r,u32 rgb,bool grid,bool area=true,bool box=true);
void clip(float x,float y,float w,float h,float r=0); void unclip();
void background(int theme,float w,float h);
bool save(const wstring& png);
}
enum{ T_BLUE,T_GREEN,T_GOLD,T_VIOLET,T_TEAL,T_RED,T_PINK,T_SLATE };
