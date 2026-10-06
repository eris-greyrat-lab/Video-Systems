# Windows 环境部署与启动完整说明

本文档包含**环境要求**、**启动顺序**以及**完整访问地址**，用于指导在 Windows 环境下从零部署并启动整个 Video-Systems 项目。

---

## 一、环境要求（部署前准备）

在开始启动项目前，请确保以下软件均已正确安装，并完成基础配置。

| 软件 | 版本要求 | 验证方式 | 备注与配置 |
| :--- | :--- | :--- | :--- |
| **JDK** | 1.8 | CMD 输入 `java -version` | 需配置 `JAVA_HOME` 和 `Path` |
| **Maven** | 3.x | CMD 输入 `mvn -version` | 需配置 `MAVEN_HOME` 和 `Path` |
| **Node.js** | 20.18.0 | CMD 输入 `node -v` | 官网下载安装即可 |
| **MySQL** | 5.7 | 使用 Navicat 连接测试 | 需记住账号密码，并创建 `easylive` 数据库 |
| **Redis** | 8.6 | 使用 Another Redis Desktop Manager 连接测试 | 默认端口 6379 |
| **Elasticsearch** | 8.17 | 浏览器访问 `http://localhost:9200` | 解压即用 |
| **IK分词器** | 8.17 | 放入 ES 的 `plugins/ik` 目录后重启 ES | 版本必须与 ES 完全一致 |
| **FFmpeg** | 7.1 | CMD 输入 `ffmpeg -version` | 需将 `bin` 目录加入系统 `Path` |
| **IDEA** | 任意版本 | / | 用于启动后端 |
| **VS Code** | 任意版本 | / | 用于启动前端 |

版本要求其实符合就行

---

## 二、启动顺序总览

项目启动必须严格遵循以下依赖顺序，否则会导致连接报错。

**第一步：基础服务（必须先启动）**
MySQL -> Redis -> Elasticsearch -> (FFmpeg 仅需配置环境变量，无需启动)

**第二步：后端服务（共两个，在 IDEA 中同时运行）**
管理后台后端（7070） + 用户前台后端（7071）

**第三步：前端服务（共两个，在 VS Code 中同时运行）**
用户前台前端（3000） + 后台管理端前端（3001）

---

## 三、详细启动步骤

### 第一步：启动基础服务

1. **MySQL（5.7）**
   - 在 Windows 服务中启动 MySQL，或使用命令行启动。
   - 使用 Navicat 连接 `127.0.0.1:3306`。
   - 新建数据库 `easylive`（字符集 `utf8mb4`），导入 `easylive.sql` 和 `easylive_data.sql` 文件。

2. **Redis（8.6）**
   - 进入 Redis 解压目录，双击运行 `redis-server.exe`。
   - 使用 Another Redis Desktop Manager 连接 `127.0.0.1:6379` 验证。
   - 窗口不要关闭，保持后台运行。

3. **Elasticsearch（8.17）**
   - 进入 ES 解压目录的 `bin` 文件夹，双击运行 `elasticsearch.bat`。
   - 确保 `plugins/ik` 目录下已放入 8.17 版本 IK 分词器。
   - 浏览器访问 `http://localhost:9200` 验证。

4. **FFmpeg（7.1）**
   - 无需启动，只需在系统环境变量 `Path` 中加入 FFmpeg 的 `bin` 目录。

### 第二步：启动后端服务（IDEA）

1. **修改配置文件**
   打开两个 `application.yml` 文件，修改数据库连接信息：
   - 管理后台：`easylive-server/easylive-java/easylive-admin/src/main/resources/application.yml`
   - 用户前台：`easylive-server/easylive-java/easylive-web/src/main/resources/application.yml`

   ```yaml
   spring:
     datasource:
       url: jdbc:mysql://127.0.0.1:3306/easylive?serverTimezone=GMT%2B8&useUnicode=true&characterEncoding=utf8&autoReconnect=true&allowMultiQueries=true&useSSL=false
       username: root          # 改成你的数据库账号
       password: root          # 改成你的数据库密码
     redis:
       host: 127.0.0.1
       port: 6379
   project:
     folder: c:/webser/easylive/  # 请手动创建此目录
### 第三步：启动前端服务（VS Code）

使用 VS Code 打开 `easylive-front` 目录，打开两个独立的终端窗口（`Ctrl + \``），分别执行：

**终端 1：启动用户前台（Web）**

```bash
cd easylive-front-web
npm install
npm run dev
```

终端 2：启动后台管理端（Admin）
```bash
cd easylive-front-admin
npm install
npm run dev
```
