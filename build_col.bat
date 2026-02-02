@echo off
echo Setting up VC++ 2003 environment...

set VCROOT=D:\Civ4Col\Compiler\VC7
set PSDK=D:\Civ4Col\Compiler\PSDK

set PATH=%VCROOT%\bin;%PSDK%\Bin;%PATH%		
set INCLUDE=%VCROOT%\include;%PSDK%\Include;D:\Civ4Col\CvGameCoreDLL\Boost-1.32.0\include;D:\Civ4Col\CvGameCoreDLL\Python24\include;.
set LIB=%VCROOT%\lib;%PSDK%\Lib;D:\Civ4Col\CvGameCoreDLL\Python24\libs;D:\Civ4Col\CvGameCoreDLL;D:\Civ4Col\CvGameCoreDLL\Boost-1.32.0\libs
echo.
echo Compiling CvGameCoreDLL...
echo.

if not exist "Final Release" mkdir "Final Release"

cl /O2 /EHsc /MT /DWIN32 /DNDEBUG /D_USRDLL /D_CRT_SECURE_NO_DEPRECATE ^
 /I . ^
 /I "D:\Civ4Col\CvGameCoreDLL\Boost-1.32.0\include" ^
 /I "D:\Civ4Col\CvGameCoreDLL\Python24\include" ^
 /c *.cpp

echo.
echo Linking...
echo.

link /DLL /OUT:"Final Release\CvGameCoreDLL.dll" *.obj ^
 libcmt.lib msvcprt.lib oldnames.lib ^
 kernel32.lib user32.lib gdi32.lib winmm.lib advapi32.lib shell32.lib ws2_32.lib ^
 zlib.lib

echo.
echo Cleaning up object files...
del *.obj

echo.
echo Build complete. DLL is in Final Release\