# 校园青春群落论坛

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/51495) · [GitHub](https://github.com/ouyangxiaobai/campus-community-bbs) · [Gitee](https://gitee.com/asdfasdasdfe/campus-community-bbs)

校园论坛按版块组织主题和回帖。前台可以浏览讨论内容，管理端负责站点内容维护。请求入口位于 campusbbs.controller.servlet 和 campusbbs.admin.servlet。

## 原项目运行截图

以下界面来自项目的运行记录，初始化空库后需另行准备本地测试数据。

### 校园论坛首页

![校园论坛首页](docs/1.png)

### 版块导航

![版块导航](docs/2.png)

### 主题列表

![主题列表](docs/3.png)

### 讨论详情

![讨论详情](docs/4.png)

## 初始化数据库

[SQL 脚本](schema.sql) 包含 10 张表的结构。请从仓库根目录启动 MySQL 客户端，使用独立的空库。

~~~sql
CREATE DATABASE campusbbs CHARACTER SET utf8mb4;
USE campusbbs;
SOURCE schema.sql;
~~~

## 部署应用

使用 JDK 8，将 src 设为源码及资源目录，WebContent 设为 Web 根目录。按依赖清单补齐类库后部署到 Tomcat 8.5。 修改 [连接池配置](src/c3p0-config.xml) 的 jdbcUrl、user 与 password。确保配置文件在类路径根目录，站点入口为 index.jsp。

建议使用隔离的 JDK 8、Tomcat 8.5 和 MySQL 5.7 环境。按文末清单补齐有权使用的依赖，将业务依赖放入 WEB-INF/lib。Servlet 和 JSP API 由容器提供。

若 Tomcat 使用 8080 端口，部署上下文设为 `/campusbbs`，访问 `http://localhost:8080/campusbbs/`。
请勿将本机数据库口令提交到仓库。

## 功能检查

创建测试版块并发布一个主题，再使用第二个虚构账号回复。核对版块列表、详情及回帖顺序。

## 原工程依赖清单

下列文件名从原工程提取，仅用于定位依赖，不包含二进制文件。旧工程可能同时保留同一组件的多个版本，部署前请核对兼容性。

~~~text
c3p0-0.9.1.2.jar
jstl.jar
mysql-connector-java-5.1.12-bin.jar
standard.jar
~~~

## 许可与验证范围

自有代码采用 [MIT](LICENSE) 许可，第三方声明与许可保留。安装步骤根据源码和原目录整理，未完成部署测试。旧版框架仅建议在隔离的本地环境中使用。
