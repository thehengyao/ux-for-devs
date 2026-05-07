# ux-for-devs

A Claude Code skill that audits and generates UI using human factors engineering — not design intuition, but cognitive science.

基于人因工程学的 UX 审计工具，给开发者用。不是设计师的审美判断，是认知科学的量化标准。

> Based on: Lee, Wickens, Liu & Boyle — *Designing for People: An Introduction to Human Factors Engineering* (3rd ed.)

---

## What it does / 能做什么

**AUDIT mode** — Point it at your codebase (+ optional screenshot):

- Checks your UI against 15 HCI principles from the book
- Auto-fixes code-level violations (button sizes, missing loading states, unprotected delete actions, form validation timing)
- Flags visual issues found in screenshots
- Classifies every problem as a **Slip** (execution error) or **Mistake** (mental model error) — because the fix is different for each

**GENERATE mode** — Ask it to design a screen:

- Runs Hierarchical Task Analysis (HTA) before writing a single line of code
- Every layout decision is derived from a human factors principle, not aesthetic preference
- Outputs design rationale alongside the code

---

**AUDIT 模式** — 指向你的代码库（可附截图）：

- 对照书中 15 条 HCI 原则逐项检查界面
- 自动修复代码层面的问题（按钮尺寸、缺失 loading 状态、无保护的删除操作、表单验证时机）
- 分析截图中发现的视觉问题
- 将每个问题分类为 **Slip（走火）** 或 **Mistake（误解）**，因为两者的修法不同

**GENERATE 模式** — 让它设计一个界面：

- 写代码之前先做分层任务分析（HTA）
- 每个布局决策都有人因原则作为依据
- 输出设计理由和代码

---

## Why this is different / 为什么不一样

Most UX tools check aesthetics. This one checks cognition.

| Other tools | ux-for-devs |
|-------------|-------------|
| "This looks inconsistent" | "This violates Principle 7 (Consistency) — button position differs across 3 components, increasing error rate" |
| "Add a loading state" | "This async function has no feedback. Per the 1-second rule, users will re-click within 1s, causing duplicate submissions" |
| "The button is too small" | "Touch target is 20px. Fitts' Law requires ≥44px for mobile — current size increases tap error rate by ~3x" |

---

大多数 UX 工具检查美观性。这个工具检查认知负荷。

---

## Install / 安装

```bash
git clone https://github.com/YOUR_USERNAME/ux-for-devs
cd ux-for-devs
bash install.sh
```

Requires: [Claude Code](https://claude.ai/code)

---

## Usage / 使用

Open any project in Claude Code, then:

```
# Audit existing UI
/ux-for-devs

# Or just say naturally:
"审查一下这个界面的 UX"
"check the UX of my dashboard"
"帮我设计一个支付表单"
"design a settings page"
```

For best results, paste a screenshot when auditing.
审查时粘贴截图效果最好（Mac: Cmd+Shift+4）。

---

## The 15 HCI Principles / 15 条 HCI 原则

From Chapter 10 of *Designing for People*:

**Attention /** 注意力
1. Anticipate needs / 预判需求
2. Highlight changes / 突出变化
3. Limit interruptions / 限制中断
4. Minimize information access cost / 最小化访问成本

**Perception /** 感知
5. Make affordances visible / 意符可见

**Memory /** 记忆
6. Recognition over recall / 识别 > 回忆
7. Be consistent / 保持一致

**Mental Model /** 心理模型
8. Match real world / 匹配真实世界
9. Be credible / 建立可信度
10. Aesthetics & simplicity / 简洁美学

**Response Selection /** 反应选择
11. Choose appropriate defaults / 合适的默认值
12. Simplify task sequences / 简化任务序列

**Interaction /** 交互
13. Make system state visible / 系统状态可见
14. Support flexibility & efficiency / 灵活性与效率
15. Robust to errors / 容错与探索

---

## Roadmap / 路线图

- [x] Code-level audit (15 HCI principles)
- [x] Screenshot analysis
- [x] Auto-fix for code violations
- [x] HTA-driven UI generation
- [ ] gstack integration (automatic screenshots without user action)
- [ ] Component-level audit mode
- [ ] CI/CD integration

---

## License

MIT
