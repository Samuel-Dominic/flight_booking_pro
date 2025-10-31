@echo off
title SkyBook Launcher
cd C:\Users\jeffi\flight_booking_pro
echo Starting SkyBook local server...
start "" cmd /k "flutter pub global run dhttpd --path build/web --port 5000"
timeout /t 3 >nul
echo Opening SkyBook in Chrome...
start "" "C:\Program Files\Google\Chrome\Application\chrome.exe" http://localhost:5000
exit
