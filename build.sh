#!/bin/bash
# 사용: ./build.sh [test]
UPDATE_URL="${UPDATE_URL-https://raw.githubusercontent.com/SIK0121/my-manager/main/version.txt}"   # 업데이트 확인 주소
set -e; cd "$(dirname "$0")"; T=x86_64-w64-mingw32; X=""; O=build; [ "$1" = test ] && { X="-DTESTING"; O=buildt; }; mkdir -p $O; cp -r fonts $O/
CF="-std=c++17 -Os -ffunction-sections -fdata-sections -fno-strict-aliasing -municode -DNDEBUG $X -Wno-cast-function-type"
for r in app upd; do $T-windres -I res -c 65001 res/$r.rc -o $O/$r.res.o; done
for f in util lang gfx know proc net disk files apps services cleanup startup pcinfo report main updater; do [ $O/$f.o -nt src/$f.cpp ] && [ $O/$f.o -nt src/sys.h ] && [ $O/$f.o -nt src/common.h ] && [ $O/$f.o -nt src/gfx.h ] || echo $f; done | xargs -r -P2 -I{} $T-g++-posix $CF -c src/{}.cpp -o $O/{}.o
LF="-municode -mwindows -static -Wl,--gc-sections -s -Wl,--dynamicbase,--nxcompat,--high-entropy-va"
$T-g++-posix $LF -Wl,-Map=$O/MyManager.map -o $O/MyManager.exe $O/{util,lang,gfx,know,proc,net,disk,files,apps,services,cleanup,startup,pcinfo,report,main,app.res}.o -ld2d1 -lwindowscodecs -ldwrite -ldwmapi -lole32 -loleaut32 -luuid -lshell32 -lshlwapi -lcomdlg32 -lgdi32 -ladvapi32 -lpsapi -lwintrust -lpowrprof -liphlpapi -lws2_32 -lsetupapi -lcfgmgr32 -ltaskschd -lwevtapi -lnetapi32 -lwinspool -lversion -lntdll
$T-g++-posix $LF -o $O/MyManagerUpdate.exe $O/{util,lang,updater,upd.res}.o -lwinhttp -lbcrypt -lcomctl32 -lole32 -lshell32 -lshlwapi -lgdi32 -ladvapi32 -luuid

[ "$1" = test ] || { mkdir -p dist; (cd installer; makensis -V2 -INPUTCHARSET UTF8 -DVER=$(grep -oP 'APP_VER\s+L"\K[0-9.]+' ../src/common.h) ${UPDATE_URL:+-DUPDATE_URL="$UPDATE_URL"} setup.nsi); ls -la dist; }
ls -la $O/*.exe
