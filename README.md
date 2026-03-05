由 AI 生成，目前不一定能用，先生成做个备用，以后做 remote mcp 说不定用得到~~~


# MCP CLI 开发环境 Docker 镜像

这个 Docker 镜像提供了一个完整的 Model Context Protocol (MCP) CLI 工具开发环境，专注于 Python 开发。

## 什么是 MCP？

Model Context Protocol (MCP) 是由 Anthropic 开发的一个开放协议，它使 AI 模型能够连接到外部数据源和工具。它允许 AI 助手以标准化的方式与数据库、文件系统、API 和其他资源进行交互。

## 功能特性

此 Docker 镜像包含：

### 1. **Python 环境**
   - Python 3 和虚拟环境
   - 官方 MCP Python SDK (`mcp`)
   - MCP CLI 工具 (`mcp[cli]`)

### 2. **开发工具**
   - Git, curl, wget
   - 构建基础工具
   - Vim, nano, less 编辑器
   - jq JSON 处理工具

## 快速开始

### 构建镜像

**Windows:**
```bash
build.bat
```

**Linux/Mac:**
```bash
chmod +x build.sh
./build.sh
```

**手动构建:**
```bash
docker build -t mcp-dev:latest .
```

### 进入开发环境

**Windows (推荐):**
```bash
enter-mcp.bat
```

**Linux/Mac:**
```bash
chmod +x enter-mcp.sh
./enter-mcp.sh
```

这个脚本会自动：
1. 检查 `mcp-dev` 容器是否存在
2. 如果容器正在运行，直接连接
3. 如果容器存在但已停止，启动并连接
4. 如果容器不存在但镜像存在，创建新容器并启动
5. 如果容器和镜像都不存在，先构建镜像

### 其他运行方式

**简单运行:**
```bash
docker run -it --rm mcp-dev:latest
```

**使用 docker-compose:**
```bash
docker-compose up -d
docker-compose exec mcp-dev bash
```

**挂载当前目录进行开发:**
```bash
docker run -it --rm -v "$(pwd):/workspace" mcp-dev:latest
```

## 使用示例

### 1. **Python MCP 示例**
```bash
# 启动容器
docker run -it --rm mcp-dev:latest

# 在容器内使用 Python MCP
python -c "import mcp; print(mcp.__version__)"
```

### 2. **可用命令**
- `mcp-help` - 显示可用的 MCP 工具
- `python` - 安装了 MCP 的 Python
- `pip` - Python 包管理器

## 项目结构

```
.
├── Dockerfile          # 主 Docker 配置文件
├── docker-compose.yml  # Docker Compose 配置文件
├── build.bat          # Windows 构建脚本
├── build.sh           # Linux/Mac 构建脚本
├── enter-mcp.bat      # Windows 容器进入脚本
├── enter-mcp.sh       # Linux/Mac 容器进入脚本
└── README.md          # 英文说明文件
└── README_CN.md       # 本中文说明文件
```

## 开发定制

### 自定义镜像

您可以修改 `Dockerfile` 来：
- 添加额外的 Python 包
- 安装特定的开发工具
- 调整系统配置

### 使用不同标签构建

```bash
# 使用特定标签构建
docker build -t mcp-dev:1.0 .

# 使用自定义基础镜像
# 编辑 Dockerfile 中的 FROM 行
```

## 故障排除

### 常见问题

1. **构建因网络问题失败**
   - 检查 Docker 网络连接
   - 尝试使用不同的基础镜像标签

2. **包安装错误**
   - 检查包名称是否正确
   - 验证包在 PyPI 上的可用性

3. **权限问题**
   - 确保 Docker 有适当的权限
   - 在 Linux 上使用 `sudo`（如果需要）

4. **.bashrc 语法错误**
   - 如果遇到引号不匹配错误，请使用最新版本的 Dockerfile
   - 问题已在当前版本中修复

### 获取帮助

- 查看 Docker 构建日志获取具体错误信息
- 在官方文档中验证包名称
- 参考 MCP 文档 [modelcontextprotocol.io](https://modelcontextprotocol.io)

## 许可证

本项目按原样提供，用于开发目的。请参阅各个 MCP 工具的许可证。

## 贡献

欢迎提交问题或拉取请求来改进这个 Docker 镜像。

## 更新日志

### 2024-03-06
- 移除了不必要的 cargo/Rust 依赖
- 修复了 .bashrc 中的语法错误
- 简化了镜像，专注于 Python 开发
- 添加了智能容器管理脚本
- 更新了 enter-mcp.sh 脚本，与 bat 脚本逻辑保持一致
