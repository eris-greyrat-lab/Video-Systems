# Video-Systems 视频点播系统

这是一个基于 Java 和 Vue 开发的视频点播系统。

## 📁 项目结构
- `easylive-front`：前端代码（Vue 3 + Vite）
- `easylive-server`：后端代码（Spring Boot）
- `easylive_data.sql`：数据库初始化脚本
- `部署，运行说明.docx`：原始的部署文档（Word版）

## ⚙️ 配置文件位置

想要运行本项目，必须先配置以下文件：

1. **后端数据库配置**：
   - 文件路径：`easylive-server/src/main/resources/application.yml`
   - 需要修改的内容：`username`（数据库账号）、`password`（数据库密码）、`url`（数据库连接地址）

2. **前端接口地址配置**：
   - 文件路径：`easylive-front/.env.development`
   - 需要修改的内容：`VITE_API_BASE_URL`（改成你后端的 IP 和端口）

## 🚀 部署运行步骤

### 1. 准备数据库
- 安装 MySQL 5.7 或 8.0
- 新建一个数据库叫 `easylive`
- 导入 `easylive_data.sql` 文件

### 2. 启动后端
- 用 IDEA 打开 `easylive-server` 文件夹
- 修改 `application.yml` 里的数据库账号密码
- 运行启动类 `EasyliveApplication.java`

### 3. 启动前端
- 在 `easylive-front` 文件夹下打开终端，输入：`npm install`
- 安装完依赖后，输入：`npm run dev`
- 浏览器访问：`http://localhost:5173`

## ❓ 常见问题
- **数据库连不上**：检查 MySQL 是否启动，账号密码是否正确。
- **前端报错跨域**：检查后端是否配置了 CORS。
