---
name: immune-init
description: Claude Code 项目记忆免疫系统——一键初始化衰减光谱（λ=fast hook + λ=medium 过期契约 + λ=slow 审计）+ 指针约束。将 500+ 行项目文件自动瘦身到 150 行以内。触发：'/immune-init', '安装免疫系统', 'immune init'。
user_invocable: true
---

# Claude Code 记忆免疫系统

**定位**：一键安装。执行后项目文件自动免疫膨胀——pre-commit hook 拦截冗余，CLAUDE.md 保持 150 行以内，decisions 自动过期。

**理论基础**：衰减光谱框架（Shannon 信息熵 × Kondo 过期契约 × Torvalds hook 先行 × Newport 指针优于内嵌）。详见 README。

## 执行流程

### Step 1: 检测目标项目

确认当前目录是 git 仓库的根目录，CLAUDE.md 存在。不是则提示用户 cd 到正确位置。

### Step 2: 安装免疫脚本

将本 skill 目录下的 `scripts/immune-check.sh` 和 `scripts/_immune_archive_session.py` 复制到目标项目的 `scripts/` 目录。

### Step 3: 安装 pre-commit hook

```bash
# 若 .git/hooks/pre-commit 已存在且有内容，追加调用；否则创建
if [ -f .git/hooks/pre-commit ] && [ -s .git/hooks/pre-commit ]; then
  echo -e '\nbash scripts/immune-check.sh' >> .git/hooks/pre-commit
else
  ln -sf ../../scripts/immune-check.sh .git/hooks/pre-commit
fi
chmod +x scripts/immune-check.sh
```

### Step 4: 注入免疫规则声明

在 CLAUDE.md 的「工作规则」节追加一行：

```
免疫规则: CLAUDE.md ≤150行 | Session日志 ≤3条(超了归档到 docs/session-log.md) | 新建 decisions 需声明 λ+Expires | 内容引用用指针(Read filepath 而非内嵌)
```

若已存在则不重复。

### Step 5: 更新 decisions 模板

若 `decisions/` 目录存在，检查 `TEMPLATE.md` 是否包含 `λ:` 和 `Expires:` 字段。缺失则追加。

### Step 6: 运行首检

```bash
bash scripts/immune-check.sh
```

报告发现的问题数。若超标，提示运行 `--fix`。

### Step 7: 完成通知

```
✅ 记忆免疫系统已激活

三层防御:
  λ=fast: pre-commit hook — Session日志>3条自动拦截
  λ=medium: decisions/TEMPLATE.md — 新决策必须声明过期条件
  λ=slow: 每月运行 immune-check.sh — 审计文件熵衰减
  全局: CLAUDE.md ≤150行 — 指针优于内嵌

下次 commit 时自动生效。
```

## 工具调用预算

- Step 1-5: 文件操作 5-8 次
- Step 6: 1 次 Bash
- 总计: ≤10 次
