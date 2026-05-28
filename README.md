# 个人主页

> 一个基于 Docker 部署的现代化个人主页，支持环境变量自定义。

## 特性

- 🎨 现代化 UI 设计，深色主题 + 渐变动画背景
- ⚡ 响应式布局，适配移动端和桌面端
- 🐳 Docker 一键部署
- 📝 支持环境变量自定义姓名和 ICP 备案号
- 🚀 零依赖，开箱即用

## 技术栈

- HTML5 / CSS3（原生，无框架）
- Nginx
- Docker

## 快速开始

### 方式一：Docker Compose（推荐）

```bash
# 克隆仓库
git clone <your-repo-url>
cd homepage

# 设置环境变量（可选）
export NAME="你的名字"
export ICP="你的ICP备案号"

# 启动
docker-compose up -d

# 访问 http://localhost:8080
```

### 方式二：Docker CLI

```bash
# 构建镜像
docker build -t personal-site .

# 运行容器
docker run -d -p 8080:80 -e NAME="你的名字" -e ICP="你的ICP备案号" personal-site
```

## 环境变量

| 变量名 | 说明 | 默认值 |
|--------|------|--------|
| `NAME` | 网站显示的名称 | 夜影 |
| `ICP` | ICP 备案号显示文本 | ICP |

## 项目结构

```
homepage/
├── index.html        # 主页 HTML（含所有样式和脚本）
├── nginx.conf        # Nginx 配置文件
├── Dockerfile        # Docker 镜像定义
├── docker-compose.yml # Docker Compose 配置
└── README.md         # 本文件
```

## 自定义

如需修改页面内容，直接编辑 `index.html` 文件：

- **姓名**：第 210 行 `.name` 元素
- **技能标签**：第 502-513 行 `.skills` 区域
- **联系方式**：第 520-534 行 `#contact` 区域
- **动画文字**：第 556-561 行 `roles` 数组

## License

MIT
