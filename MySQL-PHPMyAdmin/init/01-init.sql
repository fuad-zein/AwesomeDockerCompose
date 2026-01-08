-- 1. Atur ulang root agar bisa login dari host mana saja (%) dengan password dari .env
-- Kita gunakan 'IDENTIFIED WITH' agar kompatibel dengan phpMyAdmin lama jika diperlukan
ALTER USER 'root'@'%' IDENTIFIED WITH mysql_native_password BY 'password';
GRANT ALL PRIVILEGES ON *.* TO 'root'@'%' WITH GRANT OPTION;

-- 2. User 'user' biasanya sudah dibuat oleh environment MYSQL_USER
-- Kita hanya memastikan dia punya akses penuh dan password yang benar
CREATE USER IF NOT EXISTS 'user'@'%' IDENTIFIED BY 'password';
ALTER USER 'user'@'%' IDENTIFIED WITH mysql_native_password BY 'password';
GRANT ALL PRIVILEGES ON *.* TO 'user'@'%' WITH GRANT OPTION;

-- 3. Refresh hak akses
FLUSH PRIVILEGES;