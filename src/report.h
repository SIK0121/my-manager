#pragma once
#include "common.h"
struct RCol{ wstring t; float w; int al; }; struct RSec{ wstring title,note; vector<RCol> cols; vector<vector<wstring>> rows; set<int> red; };
struct RDoc{ wstring pc,when; vector<std::pair<wstring,wstring>> info; vector<RSec> secs; };
bool repPdf(const RDoc&,const wstring& path,wstring& err); bool repHtml(const RDoc&,const wstring&); bool repCsv(const RDoc&,const wstring&);
void repRender(const RDoc&,HDC dc,int page,int dpi,int pw,int ph,int& pages);   // 한 쪽 그리기(점검용)
