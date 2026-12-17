@echo off
setlocal

:: 生成 geoip.dat 的 MD5
certutil -hashfile "geoip.dat" MD5 | find /i /v "certutil" | find /i /v "MD5" > "geoip.dat.md5"

:: 生成 geosite.dat 的 MD5
certutil -hashfile "geosite.dat" MD5 | find /i /v "certutil" | find /i /v "MD5" > "geosite.dat.md5"

echo MD5 文件生成完成
pause