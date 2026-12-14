// =============================================================================
// 1. 顶部配置区（页眉、页脚、字体预设、配色、元信息全在这里，改完即编译）
// =============================================================================
#import "personal-mdpi.typ": *

#let config = (
  // --- 字体风格一键切换 ---
  // "wenkai" = Palatino + 霞鹜文楷（当前主力，温润书卷感，适合长期精读/笔记）
  // "serif"  = Palatino + 思源宋体（备选，正式顶刊出版感，适合交作业/发给他人）
  preset: "wenkai",

  // --- 页眉与页脚 ---
  header-left:      [RESEARCH BRIEF · Embodied AI & World Models],
  header-right:     [2026-12-14],
  footer-left:      [mmmlikestomato · Personal Technical Notes],
  footer-right:     auto, // auto = 自动页码 "1 / N"；可改为自定义文字或 none 隐藏
  show-header-rule: true,
  show-footer-rule: true,

  // --- 配色（当前纯黑极简；以后决定主色时改 primary/accent 即可） ---
  colors: (
    primary:     rgb("#000000"),
    accent:      rgb("#000000"),
    ink:         rgb("#111111"),
    muted:       rgb("#555555"),
    tint:        rgb("#F5F5F5"),
    tint-strong: rgb("#EAEAEA"),
    highlight:   rgb("#F2F2F2"),
    rule:        rgb("#CCCCCC"),
  ),

  // --- 文档元信息与左侧栏 ---
  category:    "TECHNICAL BRIEF",
  title:       [Fast-Slow Dual-System Architecture in Embodied AI],
  subtitle:    [具身智能与世界模型中的“快慢双系统”解耦架构分析],
  author:      "mmmlikestomato",
  affiliation: "Personal Research Studio",
  date:        "2026-12-14",
  keywords:    ("World Models", "VLA", "Embodied AI", "Closed-Loop Control"),
  tldr: [
    Modern robotic agents decouple *high-level reasoning* from *high-frequency VLA control*. 在长程操作任务中，这种“脑手解耦”可将推理耗时降低 *3.6×–36×*。
  ],
  abstract: [
    Vision-Language-Action (VLA) policies excel at high-frequency motor execution, yet struggle with *long-horizon planning* and *failure recovery*. 本文以中英混排梳理 2026 年 12 月具身智能代表作的延迟模型与核心指标。
  ],
)

#show: personal-mdpi.with(..config)

// =============================================================================
// 2. 正文写作区
// =============================================================================

= System Architecture: Decoupling Reasoning from Execution

在端到端机器人控制中，让大型多模态模型（VLM / Agent）直接输出每步关节动作会带来极高延迟，难以满足真实物理世界的 *closed-loop control* 频率要求。以 `PLAMI` 与 `Visual Thought Action (VTA)` 为代表的新一代框架，将系统拆分为低频语义规划与高频运动执行两层，期望单任务总耗时满足：

$ EE[T_"total"] = p_"intervene" dot T_"agent" + (1 - p_"intervene") dot T_"VLA" $

where $p_"intervene" in [0, 1]$ denotes the probability that execution monitoring triggers high-level Agent intervention. 当底层冻结 VLA 策略能够独立完成常规子任务（$p_"intervene" << 1$）时，整体延迟显著趋近于 $T_"VLA"$，同时在抓取滑落、遮挡等异常状态下仍保留 System 2 的长程纠错能力。

#callout(title: [Key Insight · 跨领域架构同构性])[
  Whether designing a *humanoid robot* (`Thinker-RSI`: S2 Agent + S1 Skills + S0 Control) or a *software research radar* (`arxiv-radar v3.0`: Python CLI Hands + LLM Agent Brain), peak efficiency always comes from separating fast deterministic execution from high-cost semantic reasoning.
]

= Quantitative Benchmark Summary（核心指标统计）

表 1 汇总了 2026 年 12 月具身智能三篇代表性工作在基准测试成功率、推理加速比与核心机制上的实测对比：

#stat-table(
  columns: (1.2fr, 1.35fr, 0.95fr, 1.25fr),
  align: (left, left, right, left),
  headers: ([Framework], [Core Mechanism], [Measured Gain], [Primary Strength]),
  rows: (
    ([*PLAMI* (`2612.19034`)], [Agent monitor + frozen VLA], [+16.7 pts / 3.6×], [Long-horizon failure recovery]),
    ([*VTA* (`2612.19032`)], [Video thought + inverse dynamics], [81% SR / 36×], [20h adaptation on unseen tasks]),
    ([*Echo-RoboWorld*], [Action-conditioned world model], [75.32 vs 58.79], [Counterfactual robotic data gen]),
  ),
  highlight-rows: (0,),
  caption: [2026 年 12 月具身智能代表论文定量对比（纯黑三线表 + 首推项微灰高亮）],
)
