# Erlang 学习笔记

这是一个用于学习 Erlang 编程语言的个人代码仓库，主要记录学习过程中的代码示例、知识点和实践项目。

具体的学习节奏、练习和验收标准见 [学习计划](LEARNING_PLAN.md)。代码和笔记按以下目录存放：

```plaintext
├── README.md
├── LEARNING_PLAN.md
├── 01-basics/           # 基础语法
├── 02-data-types/       # 数据类型
├── 03-functions/        # 函数与递归
├── 04-concurrency/      # 并发与进程
├── 05-message-passing/  # 消息通信
├── 06-otp/              # OTP 框架
├── 07-distributed/      # 分布式编程
└── 08-projects/         # 实践项目
```

学习重点不仅是掌握 Erlang 的基础语法，还包括理解它在高并发、高可用和分布式系统中的设计思想，为后续阅读和维护游戏服务器项目做准备。

## 学习目标

- 掌握 Erlang 基础语法和函数式编程思想。
- 理解 Erlang 轻量级进程及并发模型。
- 掌握进程之间的消息传递机制。
- 学习 OTP 框架及常用行为模式。
- 理解 Supervisor 监督树和故障恢复机制。
- 学习 Erlang 分布式节点通信。
- 通过实际 Demo 熟悉 Erlang 后端开发。

## 学习内容

### 01. 基础语法

- Hello World
- 变量与数据类型
- Atom、Tuple、List、Map
- 模式匹配（Pattern Matching）
- 函数与递归
- 模块与函数导出
- 模块编译与调用

### 02. 并发编程

- Erlang Process
- spawn 创建进程
- 消息发送与接收
- send 和 receive
- 进程链接（Link）
- 进程监控（Monitor）
- 进程生命周期
- 异常处理

### 03. OTP 框架

- OTP 基本概念
- GenServer
- Supervisor
- Application
- Supervision Tree
- ETS 内存数据存储
- 故障恢复机制

### 04. 分布式系统

- Erlang Node
- 分布式节点通信
- 远程进程调用
- 分布式消息传递
- 节点监控
- 热代码更新（Hot Code Upgrade）

### 05. 实践项目

- 简单聊天服务器
- 并发任务管理 Demo
- 消息通信 Demo
- 分布式消息服务
- 游戏玩家进程管理
- 世界地图对象同步 Demo

## 开发环境

- 编程语言：Erlang
- 运行环境：BEAM
- 框架：OTP
- 构建工具：rebar3
- 编辑器：VS Code

## 环境安装

官方安装地址：

- Erlang：https://www.erlang.org/downloads
- rebar3：https://rebar3.org/

查看版本：

```bash
erl -version
rebar3 version
```

启动 Erlang Shell：

```bash
erl
```

运行第一段代码：

```erlang
io:format("Hello Erlang!~n").
```

## 学习资料

- Erlang 官方文档：https://www.erlang.org/doc/
- Learn You Some Erlang：https://learnyousomeerlang.com/
- OTP 设计原则：https://www.erlang.org/doc/system/design_principles.html
- rebar3 文档：https://rebar3.org/

## 学习方向

重点理解 Erlang 为什么适合高并发和高可用服务，尤其关注：

1. 如何通过轻量级进程管理大量并发任务。
2. 如何通过消息传递实现进程之间的通信。
3. 如何通过 Supervisor 实现进程监控和故障恢复。
4. 如何利用 OTP 构建稳定的后端服务。
5. 如何设计分布式服务及节点间通信。

最终目标是能够独立阅读 Erlang 项目代码，理解服务架构，并具备基本的开发、调试和线上问题排查能力。
