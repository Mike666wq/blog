# 📝 个人博客系统（PHP + MySQL）

一个用原生 PHP 写的个人博客，包含前台展示、文章管理、游客评论和用户系统。项目最初用于练习 AI 辅助开发，代码保持教学风格，**不适合直接部署到公网**（原因见文末「已知限制」）。

![GitHub last commit](https://img.shields.io/github/last-commit/Mike666wq/blog?color=green)
![GitHub repo size](https://img.shields.io/github/repo-size/Mike666wq/blog)

## 功能

- **文章**：发布、编辑、删除，前台列表与详情页，详情页侧栏推荐最近 3 篇。
- **评论**：游客填写昵称、邮箱、内容后提交；后台可删除。
- **用户**：注册、登录、退出（Session），头像上传，后台用户增删改查。
- **界面**：Noto Serif SC + Playfair Display 排版，响应式布局，卡片动效。

## 技术栈

| 层级 | 技术选型 |
| :--- | :--- |
| 后端 | 原生 PHP（无框架），MySQLi 扩展 |
| 数据库 | MySQL 5.7+ |
| 前端 | HTML5、CSS3、原生 JavaScript |
| 编辑器 | UEditor（**当前仓库未包含，见下**） |
| 运行环境 | Apache / Nginx + PHPStudy / XAMPP / WAMP |

## 目录结构

所有 PHP 文件平铺在仓库根目录，没有子目录分层：

```text
blog/
├── sql/schema.sql          # 建表脚本（本仓库新增）
├── db.php                  # 数据库连接
├── header.php              # 后台公共头部 + 登录校验
├── index.php               # 前台首页（文章列表）
├── article.php             # 前台文章详情 + 评论提交
├── login.php               # 登录页
├── register.php            # 注册页
├── users.php               # 登录/注册/修改/删除的处理逻辑
├── main.php                # 后台仪表盘
├── article_add.php         # 后台：添加文章
├── article_edit.php        # 后台：编辑文章
├── articles_list.php       # 后台：文章列表
├── comments_list.php       # 后台：评论管理
├── user_add.php            # 后台：添加用户
├── user_edit.php           # 后台：编辑用户
├── user_avatar.php         # 后台：头像上传
└── users_list.php          # 后台：用户列表
```

> 后台页面**不在 `admin/` 子目录**，而是与前台页面同级，靠 `header.php` 的登录校验拦截。

## 数据库

三张表：`users`、`articles`、`comments`。完整建表语句见 [`sql/schema.sql`](sql/schema.sql)。

| 表 | 字段 |
| :--- | :--- |
| `users` | `id`、`username`、`password`、`email`、`avatar` |
| `articles` | `id`、`title`、`author`、`content`、`time` |
| `comments` | `id`、`article_id`、`nick`、`email`、`content`、`time` |

## 本地运行

### 1. 环境

- PHP >= 7.4，开启 `mysqli` 扩展
- MySQL >= 5.7

### 2. 建库并导入表结构

```sql
CREATE DATABASE blog CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

```bash
mysql -u root -p blog < sql/schema.sql
```

### 3. 配置数据库连接

`db.php` 优先读取环境变量，未设置时回退到本地默认值：

```php
$host         = getenv('BLOG_DB_HOST') ?: '127.0.0.1';
$user         = getenv('BLOG_DB_USER') ?: 'root';
$userpassword = getenv('BLOG_DB_PASSWORD') ?: '';
$database     = getenv('BLOG_DB_NAME') ?: 'blog';
$port         = getenv('BLOG_DB_PORT') ?: '3306';
```

建议用环境变量注入，不要把手上的密码直接写进文件。

### 4. 部署代码并访问

把仓库放到 Web 根目录（如 `www`、`htdocs`），然后：

- 前台：`http://localhost/blog/`
- 登录：`http://localhost/blog/login.php`
- 后台：`http://localhost/blog/main.php`（登录后自动跳转）

### 5. 首次使用

1. 打开 `register.php` 注册一个账号。
2. 登录后进入后台，用「文章管理 → 添加文章」发布第一篇。
3. 前台首页即可看到文章。

> **富文本编辑器缺失**：`article_add.php` 和 `article_edit.php` 引用了 `ueditor/` 目录下的脚本，但仓库里没有这个目录。未补齐前，这两个页面的编辑器不会加载，`content` 字段仍可通过表单提交纯文本/HTML。

## 已知限制

这个项目是学习产物，以下问题在开源状态下如实列出：

- **没有管理员角色区分。** 任何注册用户登录后都能进入后台并管理所有文章、评论和用户。
- **密码明文存储与比对。** `users.php` 直接存取原始密码，`users_list.php` 还会把密码列显示在页面上。仅可用于本地练习。
- **SQL 全部用字符串拼接。** 没有预处理语句，存在 SQL 注入风险。
- **没有 CSRF 防护、没有输入转义策略。** 部分输出用了 `htmlspecialchars`，但不完整。
- **没有分类与标签功能。** 早期 README 提到过，代码中并未实现（只有相关 CSS 类名）。
- **没有楼中楼评论。** `comments` 表没有父评论字段，评论是单层平铺。
- **没有自动化测试和 CI。**

## 开源协议

本项目采用 [MIT License](LICENSE)。

---

> **Developer**: Mike666wq
> **Status**: 学习项目，维护中
