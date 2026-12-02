@echo off
chcp 65001 >nul
echo Yazdirma kuyrugu ve takili isler temizleniyor...

schtasks /run /tn "SpoolerTemizle" >nul
timeout /t 4 /nobreak >nul

echo.
echo Islem tamamlandi! Pencereyi kapatmak icin bir tusa basin...
pause >nul