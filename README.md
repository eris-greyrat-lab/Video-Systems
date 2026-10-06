# Video-Systems 视频点播系统（单体版）

这是一个基于 Java 和 Vue 开发的视频点播系统。当前版本为**单体架构（Monolith）**，前后端分离，后端所有业务模块打包在一个 Spring Boot 应用中。前端分为**管理后台**和**用户前台**两个独立项目，部署简单，适合个人学习或中小规模项目。

## 🛠️ 环境要求
运行本项目需要准备以下软件环境：

| 软件 | 版本要求 | 说明 |
| :--- | :--- | :--- |
| Node.js | 20.18.0 | 前端开发环境 |
| JDK | 1.8 | 后端运行环境 |
| MySQL | 5.7 | 关系型数据库，存储核心数据 |
| Redis | 8.6 | 缓存数据库，提升读取性能 |
| Elasticsearch | 8.17 | 搜索引擎，用于视频搜索 |
| IK分词器 | 8.17 | 必须与 ES 版本保持一致 |
| FFmpeg | 7.1 | 视频转码与截图处理 |
| Maven | 3 | 后端依赖管理与构建 |

## 📁 项目结构
- `easylive-server`：后端代码（Spring Boot 单体应用，包含所有业务逻辑）
- `easylive-front`：前端总目录
  - `easylive-front-admin`：后台管理端（Vue 3 + Vite，给管理员使用）
  - `easylive-front-web`：用户前台（Vue 3 + Vite，给普通用户使用）
- `easylive_data.sql`：数据库初始化脚本

## ⚙️ 配置文件位置

想要运行本项目，必须先配置以下文件：

1. **后端核心配置文件**：
   - 文件路径：`easylive-server/src/main/resources/application.yml`
   - 需要修改的内容：
     - `spring.datasource`：MySQL 连接地址、账号、密码
     - `spring.redis`：Redis 连接地址与端口
     - `elasticsearch`：ES 连接地址与端口
     - `file.upload-path`：视频与图片的上传路径

2. **前端接口地址配置**（两个前端都需要配）：
   - 后台管理端路径：`easylive-front/easylive-front-admin/.env.development`
   - 用户前台路径：`easylive-front/easylive-front-web/.env.development`
   - 需要修改的内容：`VITE_API_BASE_URL`（改成你后端的 IP 和端口，如 `http://localhost:8080`）

## 🚀 部署运行步骤

### 1. 准备基础服务
- 安装 **MySQL 5.7**，新建数据库 `easylive`，导入 `easylive_data.sql` 文件。
- 安装并启动 **Redis 8.6**。
- 安装并启动 **Elasticsearch 8.17**，并确保 **IK分词器 8.17** 安装正确。
- 安装 **FFmpeg 7.1**，并配置好系统环境变量。

### 2. 启动后端
- 用 IDEA 打开 `easylive-server` 文件夹。
- 修改 `application.yml` 里的数据库、Redis、ES 连接信息。
- 运行启动类 `EasyliveApplication.java`。
- 后端默认运行在 `http://localhost:8080`。

### 3. 启动前端（两个都要启）
**启动用户前台：**
- 进入 `easylive-front/easylive-front-web` 文件夹
- 打开终端，输入：`npm install`
- 安装完依赖后，输入：`npm run dev`
- 浏览器访问控制台输出的地址（通常是 `http://localhost:5173`）

**启动后台管理端：**
- 进入 `easylive-front/easylive-front-admin` 文件夹
- 打开终端，输入：`npm install`
- 安装完依赖后，输入：`npm run dev`
- 浏览器访问控制台输出的地址（通常是 `http://localhost:5174`，端口与前台不同）

## ❓ 常见问题
- **数据库连不上**：检查 MySQL 是否启动，账号密码是否正确。
- **前端报错跨域**：检查后端是否配置了 CORS。
- **搜索功能报错**：检查 ES 是否启动，并确认 IK 分词器版本与 ES 一致（必须都是 8.17）。
- **端口冲突**：如果前后台端口冲突，Vite 会自动切换端口，以终端输出为准。

## 📌 版本说明
- **当前版本**：单体版（Monolith）
- **未来规划**：微服务版（Microservices）将拆分用户、视频、搜索等独立服务，敬请期待。
