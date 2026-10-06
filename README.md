# Video-Systems 视频点播系统（单体版）

这是一个基于 Java 和 Vue 开发的视频点播系统。当前版本为**单体架构（Monolith）**，采用前后端分离模式，后端为多模块 Spring Boot 应用。项目包含用户前台和管理后台，适合个人学习、毕业设计或中小规模项目部署。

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

### 前端项目（Vue 3 + Vite）
- `easylive-front`：前端总目录
  - `easylive-front-admin`：后台管理端（运行端口 **3001**）
  - `easylive-front-web`：用户前台（运行端口 **3000**）

### 后端项目（Spring Boot 多模块单体架构）
- `easylive-server`：后端总目录
  - `easylive-java`：单体版后端核心代码
    - `easylive-common`：公共模块，存放工具类、实体类、统一返回结果、全局异常等
    - `easylive-admin`：管理后台后端模块（运行端口 **7070**，路径前缀 `/admin`）
    - `easylive-web`：用户前台后端模块（运行端口 **7071**，无路径前缀）
    - `pom.xml`：Maven 父工程配置，统一管理依赖版本
  - `easylive-cloud`：微服务版后端代码（规划中）

### 数据库脚本
- `easylive.sql` / `easylive_data.sql`：数据库初始化脚本

## ⚙️ 配置文件详解

### 1. 后端配置（Spring Boot）
后端分为 `admin` 和 `web` 两个模块，它们**共用同一个数据库和 Redis**，但运行在不同的端口上。

#### 管理后台（easylive-admin）
- **文件路径**：`easylive-server/easylive-java/easylive-admin/src/main/resources/application.yml`
- **关键配置**：
  - `server.port`: `7070`
  - `server.servlet.context-path`: `/admin`
  - `spring.datasource.url`: `jdbc:mysql://127.0.0.1:3306/easylive?...`
  - `spring.datasource.username/password`: 需自行修改
  - `spring.redis.host/port`: `127.0.0.1:6379`
  - `project.folder`: `c:/webser/easylive/`（文件上传保存路径）
  - `admin.account/password`: `admin` / `admin123`（后台默认管理员账号）

#### 用户前台（easylive-web）
- **文件路径**：`easylive-server/easylive-java/easylive-web/src/main/resources/application.yml`
- **关键配置**：
  - `server.port`: `7071`
  - `spring.application.name`: `easylive-web`
  - `spring.mvc.throw-exception-if-no-handler-found`: `true`
  - `spring.web.resources.add-mappings`: `false`
  - 数据库、Redis、`project.folder` 配置与 admin 完全一致。

### 2. 前端配置（Vite）
前端两个项目都通过 Vite 的 `proxy` 代理来解决跨域，将 `/api` 开头的请求转发给后端。

#### 后台管理端（easylive-front-admin）
- **文件路径**：`easylive-front/easylive-front-admin/vite.config.js`
- **关键配置**：
  - 前端运行端口：`3001`
  - 代理目标：`http://localhost:7070`
  - 路径重写：`/api/xxx` -> `/admin/xxx`
- **运行效果**：前端访问 `http://localhost:3001/api/user/list` -> 实际请求 `http://localhost:7070/admin/user/list`

#### 用户前台（easylive-front-web）
- **文件路径**：`easylive-front/easylive-front-web/vite.config.js`
- **关键配置**：
  - 前端运行端口：`3000`
  - 代理目标：`http://localhost:7071`
  - 路径重写：`/api/xxx` -> `/xxx`（去掉 `/api` 前缀）
- **运行效果**：前端访问 `http://localhost:3000/api/video/list` -> 实际请求 `http://localhost:7071/video/list`

## 🚀 部署运行步骤

### 1. 准备基础服务
- 安装 **MySQL 5.7**，新建数据库 `easylive`，导入 `easylive.sql` 或 `easylive_data.sql` 文件。
- 安装并启动 **Redis 8.6**。
- 安装并启动 **Elasticsearch 8.17**，并确保 **IK分词器 8.17** 安装正确。
- 安装 **FFmpeg 7.1**，并配置好系统环境变量。

### 2. 启动后端（两个服务都要启动）
- 用 IDEA 打开 `easylive-server/easylive-java` 文件夹。
- 等待 Maven 下载完所有依赖。
- 修改 `application.yml` 里的数据库、Redis 连接信息。
- **启动管理后台**：运行 `easylive-admin` 模块中的启动类。
- **启动用户前台**：运行 `easylive-web` 模块中的启动类。

### 3. 启动前端（两个都要启）

**启动用户前台：**
- 进入 `easylive-front/easylive-front-web` 文件夹
- 终端输入：`npm install` -> `npm run dev`
- 浏览器访问：**`http://localhost:3000`**

**启动后台管理端：**
- 进入 `easylive-front/easylive-front-admin` 文件夹
- 终端输入：`npm install` -> `npm run dev`
- 浏览器访问：**`http://localhost:3001`**

## ❓ 常见问题

- **前端请求跨域/404**：检查 `vite.config.js` 里的 `proxy` 代理配置，确保目标端口（7070/7071）与后端服务端口完全对应。
- **数据库连不上**：检查 MySQL 是否启动，账号密码是否正确，数据库 `easylive` 是否已创建。
- **搜索功能报错**：检查 ES 是否启动，并确认 IK 分词器版本与 ES 一致（必须都是 8.17）。
- **FFmpeg 无法调用**：检查系统环境变量 `Path` 中是否配置了 `ffmpeg` 的 `bin` 目录。
- **文件上传失败**：检查 `application.yml` 中 `project.folder` 配置的路径（`c:/webser/easylive/`）是否存在，以及是否有读写权限。
- **端口冲突**：如果前后端同时启动导致端口冲突，请修改 `vite.config.js` 或 `application.yml` 中对应的 `port`。

## 📌 版本说明
- **当前版本**：单体版（Monolith）
- **未来规划**：微服务版（Microservices）将拆分用户、视频、搜索等独立服务，敬请期待。
## 📌 部署说明
- > 📖 [点击查看详细部署说明](./部署说明.md)
