<?php


// 连接mysql数据库
// 优先读取环境变量，未设置时回退到本地默认值。不要把真实密码提交到仓库。
$host = getenv('BLOG_DB_HOST') ?: '127.0.0.1';
$user = getenv('BLOG_DB_USER') ?: 'root';
$userpassword = getenv('BLOG_DB_PASSWORD') ?: '';
$database = getenv('BLOG_DB_NAME') ?: 'blog';
$port = getenv('BLOG_DB_PORT') ?: '3306';
$conn = mysqli_connect($host, $user, $userpassword, $database, $port);
if (!$conn) {
    die("连接失败: " . mysqli_connect_error());
    exit;
}

// 设置连接的字符集
mysqli_set_charset($conn, "utf8");

?>