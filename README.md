# IEEE Transactions on Engineering Management LaTeX Template

[![GitHub release](https://img.shields.io/github/release/iftaken/ieee-tem-template/all.svg)](https://github.com/iftaken/ieee-tem-template/releases)
[![Compile](https://github.com/iftaken/ieee-tem-template/actions/workflows/compile.yml/badge.svg)](https://github.com/iftaken/ieee-tem-template/actions/workflows/compile.yml)

基于 IEEE 官方 `IEEEtran.cls` 的 IEEE Transactions on Engineering Management (IEEE TEM) 期刊 LaTeX 模板。

## 关于期刊

IEEE Transactions on Engineering Management (IEEE TEM) 是工程管理领域的国际顶级期刊，由 IEEE 出版。该期刊涵盖工程管理、技术创新、研发管理、项目管理、技术战略等核心议题。

- **出版商**: IEEE (Institute of Electrical and Electronics Engineers)
- **ISSN**: 0018-9391
- **官网**: https://ieeexplore.ieee.org/xpl/RecentIssue.jsp?punumber=17

## 快速开始

### 在线编译（推荐）

点击 [Use this template](https://github.com/iftaken/ieee-tem-template/generate) 创建自己的论文仓库，GitHub Actions 会自动编译并在 Releases 中发布 PDF。

### 本地编译

#### 使用 Tectonic

```bash
tectonic -X compile main.tex
```

#### 使用 latexmk

```bash
latexmk -pdf main.tex
```

#### 使用 Make

```bash
make          # 编译生成 main.pdf
make clean    # 清理中间文件
```

### Docker 编译

```bash
docker run --rm --platform linux/amd64 \
  -v $(pwd):/app \
  -v ~/.cache/paper-tectonic:/root/.cache/Tectonic \
  crpi-b75iph3qtzyryyvz.cn-hangzhou.personal.cr.aliyuncs.com/paper-prod/paper-sandbox-cli:latest \
  tectonic -X compile main.tex
```

## 文件结构

```
.
├── main.tex              # 论文主文件
├── main.pdf              # 编译输出
├── references.bib        # 参考文献数据库
├── Makefile              # 编译快捷命令
├── latexmkrc             # latexmk 配置
├── init.sh               # 初始化脚本
├── .gitignore            # 排除编译产物
└── AGENTS.md             # Agent 配置
```

## IEEEtran 文档类

本模板使用 IEEE 官方 `IEEEtran.cls`，该文档类由 Tectonic 自动从 CTAN 获取。IEEEtran 支持多种模式：

| 模式 | 选项 | 说明 |
|------|------|------|
| 期刊 | `journal` | 双栏，IEEE 期刊格式（默认） |
| 会议 | `conference` | 会议论文格式 |
| 预印本 | `peerreview` | 审稿模式，双倍行距 |

在 `main.tex` 中切换：

```latex
\documentclass[journal]{IEEEtran}
%          ^^^^^^^ 切换此选项
```

### IEEEtran 特有命令

| 命令 | 说明 |
|------|------|
| `\IEEEmembership{...}` | IEEE 会员等级标注 |
| `\thanks{...}` | 作者脚注（机构、资助信息） |
| `\markboth{left}{right}` | 页眉信息 |
| `\IEEEkeywords` | 关键词环境 |
| `\appendices` | 附录起始标记 |

## 参考文献样式

使用 `\bibliographystyle{IEEEtran}` 获得 IEEE 编号引用格式 `[1]`, `[2]`, ...。

编译流程（完整 bibtex 路径）：

```bash
pdflatex main
bibtex main
pdflatex main
pdflatex main
```

使用 Tectonic 时，一条命令即可自动完成所有编译轮次。

## 示例内容

模板包含一篇关于「工程管理中的技术采纳动态」的示例论文，涉及组织学习、吸收能力、创新扩散、技术战略等主题。

## 许可

本仓库中的 `IEEEtran.cls` 遵循 LaTeX Project Public License (LPPL)。其余文件采用 MIT License。
