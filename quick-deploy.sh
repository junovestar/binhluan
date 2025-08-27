#!/bin/bash

# ========================================
# QUICK DEPLOY - UPDATE NHANH
# ========================================
# Dùng để update dự án đã deploy trước đó

set -e

# Màu sắc
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

PROJECT_DIR="/var/www/binh-luan-generate"
BACKEND_PORT=3004

echo -e "${YELLOW}🚀 QUICK DEPLOY - UPDATE NHANH${NC}"
echo "========================================"

# Kiểm tra thư mục dự án
if [ ! -d "$PROJECT_DIR" ]; then
    echo -e "${RED}❌ Không tìm thấy thư mục dự án: $PROJECT_DIR${NC}"
    echo -e "${YELLOW}💡 Hãy chạy DEPLOY-UBUNTU.sh trước${NC}"
    exit 1
fi

# Backup
echo -e "${YELLOW}📦 Tạo backup...${NC}"
BACKUP_DIR="/var/www/backup-$(date +%Y%m%d-%H%M%S)"
cp -r $PROJECT_DIR $BACKUP_DIR
echo -e "${GREEN}✅ Backup tạo tại: $BACKUP_DIR${NC}"

# Copy code mới
echo -e "${YELLOW}📤 Copy code mới...${NC}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp -r "$SCRIPT_DIR"/* $PROJECT_DIR/
cp -r "$SCRIPT_DIR"/.* $PROJECT_DIR/ 2>/dev/null || true

# Cấu hình quyền
chown -R www-data:www-data $PROJECT_DIR
chmod -R 755 $PROJECT_DIR

# Cài dependencies
echo -e "${YELLOW}📦 Cài dependencies...${NC}"
cd $PROJECT_DIR
npm install

# Build frontend
echo -e "${YELLOW}🔨 Build frontend...${NC}"
npm run build

# Restart services
echo -e "${YELLOW}🔄 Restart services...${NC}"
pm2 restart all
systemctl reload nginx

# Kiểm tra
echo -e "${YELLOW}🔍 Kiểm tra services...${NC}"
sleep 3

if curl -s http://localhost:$BACKEND_PORT > /dev/null; then
    echo -e "${GREEN}✅ Backend hoạt động${NC}"
else
    echo -e "${RED}❌ Backend lỗi${NC}"
fi

if curl -s http://localhost > /dev/null; then
    echo -e "${GREEN}✅ Frontend hoạt động${NC}"
else
    echo -e "${RED}❌ Frontend lỗi${NC}"
fi

echo -e "${GREEN}🎉 UPDATE HOÀN THÀNH!${NC}"
echo -e "${GREEN}🌐 Website: https://tomtat.thanhpn.online${NC}"
