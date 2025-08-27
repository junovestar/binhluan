# HƯỚNG DẪN DEPLOY DỰ ÁN BINH LUAN GENERATE

## 📋 Yêu cầu hệ thống
- VPS Ubuntu 18.04 trở lên
- Domain đã trỏ về IP của VPS
- Quyền root hoặc sudo

## 🚀 Cách deploy nhanh nhất

### Bước 1: Upload dự án lên VPS
```bash
# Từ máy local, upload toàn bộ dự án lên VPS
scp -r . root@YOUR_VPS_IP:/root/binhluanclip
```

### Bước 2: SSH vào VPS và chạy script
```bash
# SSH vào VPS
ssh root@YOUR_VPS_IP

# Di chuyển vào thư mục dự án
cd /root/binhluanclip

# Cấp quyền thực thi cho script
chmod +x DEPLOY-UBUNTU.sh

# Chạy script deploy
sudo ./DEPLOY-UBUNTU.sh
```

## 📝 Chi tiết các bước deploy

Script `DEPLOY-UBUNTU.sh` sẽ tự động thực hiện:

1. **Cập nhật hệ thống** - `apt update && apt upgrade`
2. **Cài đặt Node.js 18.x** - Runtime cho ứng dụng
3. **Cài đặt Nginx** - Web server
4. **Cài đặt PM2** - Process manager
5. **Cài đặt Certbot** - SSL certificate
6. **Cài đặt UFW** - Firewall
7. **Copy dự án** - Từ thư mục hiện tại vào `/var/www/binh-luan-generate`
8. **Cài dependencies** - `npm install`
9. **Build frontend** - `npm run build`
10. **Cấu hình PM2** - Khởi động backend
11. **Cấu hình Nginx** - Reverse proxy
12. **Cài SSL** - HTTPS certificate
13. **Kiểm tra services** - Đảm bảo mọi thứ hoạt động

## 🌐 Cấu hình Domain

### DNS Records
```
Type: A
Name: @
Value: YOUR_VPS_IP

Type: A  
Name: www
Value: YOUR_VPS_IP
```

### SSL Certificate
Script sẽ tự động cài SSL nếu domain đã trỏ về VPS. Nếu chưa, chạy:
```bash
certbot --nginx -d tomtat.thanhpn.online
```

## 🔧 Quản lý ứng dụng

### Xem trạng thái
```bash
# PM2 status
pm2 status

# Nginx status  
systemctl status nginx

# Xem logs
pm2 logs
tail -f /var/log/nginx/access.log
```

### Restart services
```bash
# Restart backend
pm2 restart all

# Restart Nginx
systemctl reload nginx

# Restart toàn bộ
pm2 restart all && systemctl reload nginx
```

### Update ứng dụng
```bash
# Vào thư mục dự án
cd /var/www/binh-luan-generate

# Pull code mới (nếu dùng Git)
git pull

# Cài dependencies mới
npm install

# Build lại frontend
npm run build

# Restart services
pm2 restart all
systemctl reload nginx
```

## 🐛 Troubleshooting

### Website không load
```bash
# Kiểm tra Nginx
systemctl status nginx
nginx -t

# Kiểm tra PM2
pm2 status
pm2 logs

# Kiểm tra ports
netstat -tlnp | grep -E ":(80|443|3004)"
```

### Build lỗi
```bash
# Xóa node_modules và cài lại
cd /var/www/binh-luan-generate
rm -rf node_modules package-lock.json
npm install
npm run build
```

### SSL lỗi
```bash
# Renew SSL
certbot renew

# Cài lại SSL
certbot --nginx -d tomtat.thanhpn.online
```

## 📁 Cấu trúc thư mục sau deploy

```
/var/www/binh-luan-generate/
├── backend/           # Backend code
├── src/              # Frontend source
├── dist/             # Built frontend
├── node_modules/     # Dependencies
├── package.json      # Project config
├── ecosystem.config.js # PM2 config
└── DEPLOY-UBUNTU.sh  # Deploy script

/etc/nginx/sites-available/binh-luan-generate  # Nginx config
/var/log/pm2/                                  # PM2 logs
```

## 🔒 Bảo mật

- Firewall UFW đã được cấu hình
- SSL certificate tự động
- Security headers trong Nginx
- PM2 process isolation

## 📞 Hỗ trợ

Nếu gặp vấn đề, kiểm tra:
1. Logs PM2: `pm2 logs`
2. Logs Nginx: `tail -f /var/log/nginx/error.log`
3. System logs: `journalctl -u nginx`

---

**Tác giả: Thanh MKT**  
**Phiên bản: 1.0.0**
