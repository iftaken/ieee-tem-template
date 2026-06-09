#!/bin/bash
# ============================================================
# IEEE TEM Template - 初始化脚本
# IEEE Transactions on Engineering Management
# IEEE - IEEEtran document class
# ============================================================

set -e

echo "=== IEEE TEM Template 初始化 ==="
echo "期刊: IEEE Transactions on Engineering Management"
echo "模板: IEEEtran.cls (IEEE)"
echo ""

# 检查必要文件
echo "检查必要文件..."
if [ ! -f "main.tex" ]; then
    echo "错误: main.tex 不存在"
    exit 1
fi
echo "  ✓ main.tex"

if [ ! -f "references.bib" ]; then
    echo "错误: references.bib 不存在"
    exit 1
fi
echo "  ✓ references.bib"

# IEEEtran.cls 由 Tectonic 自动从 CTAN 获取，无需随仓库分发
echo "  ✓ IEEEtran.cls (Tectonic 自动获取)"

# 创建字体目录
if [ ! -d "font" ]; then
    mkdir -p font
    echo "  ✓ 创建 font/ 目录"
fi

echo ""
echo "初始化完成。运行 'make' 编译模板。"
