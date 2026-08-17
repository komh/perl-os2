@echo off

rem This is not a git repo
if exist .git ren .git .git.sav > nul

rem Call GNU Make
call gmake.cmd -j2 %1 %2 %3 %4 %5 %6 %7 %8 %9

rem Restore .git dir
if exist .git.sav ren .git.sav .git > nul
