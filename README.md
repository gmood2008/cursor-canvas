# cursor-canvas

Cursor **Canvas** 技能的可分发重打包版（v1.0.0）。

源自 Cursor 内置技能 `~/.cursor/skills-cursor/canvas/`，整理为可安装到用户/项目技能目录的标准 [Agent Skills](https://agentskills.io) 包，并附带 SDK 类型声明副本，便于离线查阅组件 API。

仓库：https://github.com/gmood2008/cursor-canvas

## 它做什么

教 Agent 在合适时机写出可在聊天旁打开的 `.canvas.tsx` 分析画布（架构评审、数据表、审计发现、MCP 结果交付等）。

## 运行时依赖

| 组件 | 说明 |
|------|------|
| Cursor IDE | 必须；提供 `cursor/canvas` 编译与渲染 |
| 本技能包 | 指导何时/如何编写 canvas |
| `references/sdk/*.d.ts` | 组件与 props 类型参考（非运行时） |

仅安装本技能、没有支持 Canvas 的 Cursor，无法单独渲染画布。本技能**本地生效，无需云端部署**。

## 安装

### 从 GitHub 安装（推荐）

```bash
git clone https://github.com/gmood2008/cursor-canvas.git
cd cursor-canvas
bash INSTALL.sh
```

或手动：

```bash
git clone https://github.com/gmood2008/cursor-canvas.git ~/.cursor/skills/cursor-canvas
```

### 项目级

```bash
git clone https://github.com/gmood2008/cursor-canvas.git .cursor/skills/cursor-canvas
# 或
git clone https://github.com/gmood2008/cursor-canvas.git .agents/skills/cursor-canvas
```

### OpenBot 平台技能库

复制到仓库捆绑技能目录或本机托管目录：

```bash
cp -R . /path/to/openbot/skills/cursor-canvas
# 或
cp -R . ~/.openbot/skills/cursor-canvas
```

## 验证

1. Cursor → **Customize → Skills**，应看到 `cursor-canvas`
2. Agent 聊天输入 `/cursor-canvas`
3. 让 Agent 做一次架构对照/数据表交付，确认会写 `.canvas.tsx`

## 目录结构

```text
cursor-canvas/
├── SKILL.md                 # 主技能（Agent 读取）
├── README.md
├── INSTALL.md
├── INSTALL.sh
└── references/
    └── sdk/                 # cursor/canvas 公共 API 类型副本
```

## 与内置 `/canvas` 的关系

- Cursor 仍可能自带 `/canvas`（`~/.cursor/skills-cursor/canvas/`，勿改）
- 本包名为 **`cursor-canvas`**，适合拷贝到其他机器/团队仓库
- 更新 Cursor 后若内置 skill 有变更，可对比后再同步本包

## License

MIT（见 [LICENSE](LICENSE)）。指令文本派生自 Cursor 内置 Canvas skill，供在 Cursor Agent Skills 机制下安装使用。
