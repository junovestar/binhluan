@echo off
chcp 65001 >nul
echo ========================================
echo  UPLOAD DỰ ÁN LÊN VPS UBUNTU
echo ========================================
echo.

set /p VPS_IP="Nhập IP của VPS: "
set /p VPS_USER="Nhập username (thường là root): "

if "%VPS_USER%"=="" set VPS_USER=root

echo.
echo 🚀 Đang upload dự án lên VPS...
echo 📁 IP: %VPS_IP%
echo 👤 User: %VPS_USER%
echo.

REM Tạo thư mục trên VPS
echo 📂 Tạo thư mục trên VPS...
ssh %VPS_USER%@%VPS_IP% "mkdir -p /root/binhluanclip"

REM Upload toàn bộ dự án
echo 📤 Upload dự án...
scp -r . %VPS_USER%@%VPS_IP%:/root/binhluanclip/

echo.
echo ✅ Upload hoàn thành!
echo.
echo 🔧 Bước tiếp theo:
echo 1. SSH vào VPS: ssh %VPS_USER%@%VPS_IP%
echo 2. Di chuyển vào thư mục: cd /root/binhluanclip
echo 3. Cấp quyền: chmod +x DEPLOY-UBUNTU.sh
echo 4. Chạy deploy: sudo ./DEPLOY-UBUNTU.sh
echo.
pause
