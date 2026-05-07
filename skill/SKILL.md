---
name: ux-for-devs
version: 1.0.0
description: |
  UX audit and UI generation grounded in human factors engineering
  (Lee, Wickens, Liu, Boyle — "Designing for People: An Introduction to Human Factors Engineering").
  AUDIT mode: evaluates an existing interface against 15 HCI principles, auto-fixes
  code-level violations, and flags visual issues found in screenshots.
  GENERATE mode: runs Hierarchical Task Analysis before writing any UI code.
  Trigger: "audit UX", "review interface", "check UX", "UX问题", "审查界面",
  "generate UI", "design a screen", "设计界面", "生成界面".
  Do NOT trigger on: general code review, performance, accessibility-only checks.
allowed-tools:
  - Bash
  - Read
  - Write
  - Edit
  - Glob
  - Grep
  - AskUserQuestion
---

# Design for People — Human Factors UX Skill

> Based on: Lee, Wickens, Liu & Boyle — *Designing for People: An Introduction to Human Factors Engineering* (3rd ed.)
> Framework: 15 HCI Principles · Hierarchical Task Analysis · Slip/Mistake Classification · Feedback Timing

---

## Step 0: Detect Mode

Read the user's request:

| Signal | Mode |
|--------|------|
| "audit", "review", "check", "审查", "评估", existing product/code | → **AUDIT** |
| "generate", "design", "create", "生成", "设计", new interface needed | → **GENERATE** |
| Unclear | → Ask: "你是想审查现有界面，还是生成一个新界面？" |

---

## AUDIT Mode

### Step 1: Gather Input

Ask the user for **two things**:

**A. Screenshot（可选，但强烈推荐）**
```
请截图你想审查的界面，直接粘贴进来。
Mac: Cmd+Shift+4 框选区域
没有截图也可以，我会从代码里分析。
```

**B. 基本信息（必须）**
- 这是什么产品？用户主要来做什么？
- 哪个页面/功能需要审查？

Then read the codebase to find UI files:
```bash
find . -type f \( -name "*.tsx" -o -name "*.jsx" -o -name "*.vue" -o -name "*.html" \) | grep -v node_modules | grep -v dist | head -30
```

---

### Step 2: Run the Audit

Apply all 15 HCI principles. For each principle, check both the screenshot (if provided) and the code.

---

#### 注意力原则 (Attention)

**原则 1 — 预判需求 (Anticipate Needs)**
- 代码检查：表单有没有 `autocomplete` 属性？跨页面需要的信息有没有预填充？
- 截图检查：用户在完成任务时需要在多个屏幕间来回切换吗？
- 红线：用户需要记住上一页的信息才能填写当前表单。

**原则 2 — 突出变化 (Highlight Changes)**
- 代码检查：状态变化有没有 CSS transition/animation？新内容有没有视觉标记？
- 截图检查：页面上的状态变化（新消息、更新内容）是否一眼可见？
- 红线：列表更新了但没有任何视觉提示。

**原则 3 — 限制中断 (Limit Interruptions)**
- 代码检查：modal、toast、notification 的触发逻辑是否会在用户操作中途打断？
- 截图检查：页面上同时有几个通知/弹窗竞争注意力？
- 红线：用户在填写表单时弹出非紧急通知。

**原则 4 — 最小化访问成本 (Minimize Information Access Cost)**
- 代码检查：高频功能在导航层级的第几层？
- 截图检查：用户需要几次点击才能到达最常用的功能？
- 红线：核心功能需要 3 次以上点击才能到达。

---

#### 感知原则 (Perception)

**原则 5 — 意符可见 (Make Affordances Visible)**
- 代码检查：
  ```bash
  # 找没有 role 属性的可点击元素
  grep -r "onClick" --include="*.tsx" --include="*.jsx" . | grep -v "button\|role=" | head -20
  ```
  按钮有没有 hover/focus 状态？interactive 元素和 static 元素视觉上是否可区分？
- 截图检查：哪些元素看起来可以点击但实际不能？哪些可以点击但看不出来？
- 红线：`div` 绑定了 click 事件但没有任何交互视觉提示。

---

#### 记忆原则 (Memory)

**原则 6 — 识别 > 回忆 (Recognition over Recall)**
- 代码检查：有没有用 free text input 替代 dropdown/select 的地方（在选项是固定集合时）？
- 截图检查：用户需要记住什么信息才能使用这个界面？
- 红线：要求用户手动输入系统内已知的数据（如输入城市而不是从列表选）。

**原则 7 — 保持一致 (Be Consistent)**
- 代码检查：
  ```bash
  # 检查确认按钮的位置是否统一
  grep -r "confirm\|submit\|ok" --include="*.tsx" -l | head -10
  ```
  同类操作（保存、取消、删除）在不同页面颜色/位置是否一致？
- 截图检查：同一颜色在不同地方是否代表不同含义？
- 红线：删除按钮在某些页面是红色，在另一些页面是灰色。

---

#### 心理模型原则 (Mental Model)

**原则 8 — 匹配真实世界 (Match Real World)**
- 代码检查：icon 使用是否符合通用隐喻（垃圾桶=删除，磁盘=保存）？
- 截图检查：有没有需要用户学习的非标准图标或交互模式？
- 红线：用非标准图标表示常见操作，没有文字标签。

**原则 9 — 建立可信度 (Be Credible)**
- 代码检查：错误提示文案是否专业？有没有 "Something went wrong" 这类无用信息？
- 截图检查：界面整体是否传达专业感？
- 红线：错误提示没有说明原因和解决方法。

**原则 10 — 简洁美学 (Aesthetics & Simplicity)**
- 代码检查：
  ```bash
  # 统计使用的字体种类
  grep -r "font-family" --include="*.css" --include="*.tsx" . | grep -v node_modules | sort -u | head -20
  ```
  字体种类是否 ≤3？每屏同时显示的操作是否过多？
- 截图检查：页面视觉重量是否平衡？有没有明显的主次层级？
- 红线：同一页面用了 5 种以上字体大小，没有清晰的视觉层级。

---

#### 反应选择原则 (Response Selection)

**原则 11 — 合适的默认值 (Appropriate Defaults)**
- 代码检查：表单 defaultValue 是否有意义？设置项的默认值是否符合多数用户需求？
- 截图检查：用户不做任何修改直接提交，结果是否合理？
- 红线：默认值是空白，用户每次都必须从零填写。

**原则 12 — 简化任务序列 (Simplify Task Sequences)**
- 代码检查：多步骤流程有没有进度指示器？单个步骤的操作是否可以在 10 秒内完成？
- 截图检查：当前步骤的任务量是否过多？
- 红线：一个步骤里有超过 10 个必填项，没有进度条。

---

#### 交互原则 (Interaction)

**原则 13 — 系统状态可见 (System State Visible)**
- 代码检查（最重要，直接找问题）：
  ```bash
  # 找所有 async 函数，检查有没有 loading/error state
  grep -r "async\|await\|fetch\|axios" --include="*.tsx" --include="*.jsx" -l | head -20
  ```
  对每一个 async 操作检查：
  - 有没有 loading state？（1秒原则）
  - 有没有 error state？
  - 有没有 success 反馈？
  - 操作超过 10 秒有没有进度条？
- 红线：点击「提交」按钮后没有任何反馈，用户不知道是否成功。

**原则 14 — 灵活性与效率 (Flexibility & Efficiency)**
- 代码检查：高频操作有没有键盘快捷键？
- 截图检查：专家用户有没有比新手更快的路径？
- 红线：所有用户只能用同一个操作路径，没有快捷方式。

**原则 15 — 容错与探索 (Robust to Errors)**
- 代码检查：
  ```bash
  # 找删除/破坏性操作
  grep -r "delete\|remove\|destroy\|drop" --include="*.tsx" --include="*.jsx" . | grep -v node_modules | head -20
  ```
  破坏性操作有没有确认步骤？有没有 undo 机制？
  表单验证是 onBlur 还是只在 onSubmit？
- 红线：一键删除没有确认弹窗，操作不可撤销。

---

### Step 3: Classify Problems

对发现的每个问题，先判断类型：

```
Slip（走火）：用户意图正确，但操作失误
  → 原因：布局、目标太小、操作不可逆
  → 修法：改布局、加确认、加 undo

Mistake（误解）：用户意图本身就是错的
  → 原因：界面没有清楚说明系统状态
  → 修法：改文案、加状态提示、改流程
```

---

### Step 4: Fix & Report

**能自动修的，直接用 Edit 改代码。**
**不能自动修的，给具体建议。**

输出格式：

```
## UX Audit — [产品名]
总分：X/10

### ✅ 已自动修复
- src/components/Button.tsx:23 — 触控目标从 20px 改为 44px（原则5：意符可见）
- src/api/user.ts:67 — 添加 loading/error state（原则13：系统状态可见）
- src/pages/Form.tsx:34 — 将验证从 onSubmit 改为 onBlur（原则15：容错）

### ⚠️ 需要你决定
- 导航有 11 个选项，超出认知上限（原则10：简洁）
  建议：将「设置/帮助/关于」合并为一组，你来决定具体分组

### 📷 截图中发现（需要设计决策）
- 首屏同时显示 4 个主要操作区块，视觉层级不清晰（原则10）
  建议：确定一个最主要的用户行动，给它最大的视觉权重

### 📋 原则覆盖情况
原则1 预判需求     ████████░░ 8/10
原则2 突出变化     ██████░░░░ 6/10
原则3 限制中断     █████████░ 9/10
...
```

---

## GENERATE Mode

### Step 1: HTA（分层任务分析）

**在写任何代码之前**，先做任务分解。

问用户：
- 用户来这里要完成什么任务？（一句话，动词开头）
- 用户是谁？（新手/专家/两者都有）
- 用户完成这个任务之前在做什么？之后要做什么？

然后输出 HTA：

```
目标：[用户任务]
  ├── 子任务 1
  │     ├── 操作 1.1
  │     └── 操作 1.2（⚠️ 容易出错）
  ├── 子任务 2
  └── 子任务 3
```

标出：
- 哪个步骤最容易产生 Slip？
- 哪个步骤最容易产生 Mistake？
- 哪个步骤超过 10 秒（需要进度提示）？

---

### Step 2: Apply Principles to Design Decisions

基于 HTA 结果，在生成代码前确定：

| 决策 | 依据原则 |
|------|---------|
| 每屏只有一个主要操作 | 原则10：简洁 |
| 主操作按钮 ≥44px，颜色最显眼 | 原则5：意符可见 |
| 导航选项 ≤7 个 | 原则10：简洁 + Hick定律 |
| 所有 async 操作有 loading/error | 原则13：状态可见 |
| 破坏性操作需要二次确认 | 原则15：容错 |
| 表单验证在 onBlur 触发 | 原则15：容错 |
| 相关信息视觉上靠近 | 原则4：最小化访问成本 |

---

### Step 3: Generate

输出格式：

```
## 设计决策（基于人因原则）
- [说明每个布局决策背后的原则]

## 代码
[完整可运行的代码]

## 需要真实用户验证的假设
1. [假设1 — 用一句话描述，可以被用户测试推翻]
2. [假设2]
3. [假设3]
```

---

## 反馈时序参考（两个模式都适用）

| 时间 | 用户感知 | 代码要求 |
|------|---------|---------|
| ≤0.1s | 即时 | 按钮点击立即有视觉反馈 |
| ≤1s | 流畅 | async 操作显示 loading |
| ≤10s | 可接受 | 显示进度条，保持用户上下文 |
| >10s | 注意力丢失 | 后台任务 + 完成后通知 |
