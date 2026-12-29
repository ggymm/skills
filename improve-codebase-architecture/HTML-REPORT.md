# HTML 报告格式

架构审查报告以单个独立的 HTML 文件呈现，保存在操作系统的临时目录中。Tailwind 和 Mermaid 都通过 CDN 加载。Mermaid 擅长绘制图结构的关系图，手工编写的 div 和内联 SVG 适合呈现更有编辑设计感的图形（体量图、剖面图）。两者要搭配使用，所有图都依赖 Mermaid 会让报告显得千篇一律。

## 骨架

```html
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <title>{{repo name}} 架构审查</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script type="module">
      import mermaid from "https://cdn.jsdelivr.net/npm/mermaid@11/dist/mermaid.esm.min.mjs";
      mermaid.initialize({ startOnLoad: true, theme: "neutral" });
    </script>
    <style>
      /* 用少量自定义样式补充 Tailwind 不便处理的细节，
         例如表示接缝的虚线、带手绘感的箭头等。 */
      .seam { stroke-dasharray: 4 4; }
      .leak { stroke: #dc2626; }
      .deep { background: linear-gradient(135deg, #0f172a, #1e293b); }
    </style>
  </head>
  <body class="bg-stone-50 text-slate-900 font-sans">
    <main class="max-w-5xl mx-auto px-6 py-12 space-y-12">
      <header>...</header>
      <section id="candidates" class="space-y-10">...</section>
      <section id="top-recommendation">...</section>
    </main>
  </body>
</html>
```

## 页首

列出仓库名、日期和简短的图例。实线框代表模块，虚线代表接缝，红色箭头代表泄漏，深色粗边框代表深模块。省去引言，直接展示候选方案。

## 候选方案卡片

主要靠图示说明问题。文字简明、通俗，直接采用术语表（来自 `codebase-design` 技能）中的用词。

每个候选方案用一个 `<article>` 元素展示。

- **标题**：简短，点明如何加深模块（例如“合并订单接收流水线”）。
- **徽章行**：推荐程度（`Strong` 用翠绿色，`Worth exploring` 用琥珀色，`Speculative` 用蓝灰色），外加一个依赖类别标签（`in-process`、`local-substitutable`、`ports & adapters`、`mock`）。
- **文件**：用等宽字体列出，样式为 `font-mono text-sm`。
- **改动前后对比图**：卡片的核心。分两列并排展示。图示模式见下文。
- **问题**：用一句话点出痛点。
- **方案**：用一句话说明改变什么。
- **收益**：用项目符号列举，每条不超过 6 个词。例如“测试只需覆盖一个接口”“定价逻辑不再泄漏”“删除 4 个浅封装”。
- **ADR 提示**（如适用）：放在浅琥珀色背景的框中，只写一行。

不要写成段的解释。如果一幅图需要配一段文字才能看懂，就重画。

## 图示模式

选用适合各个候选方案的图示模式。搭配使用多种模式，别让每幅图看起来都一样。形式多样本身就是目标之一。

### Mermaid 图（展示依赖关系或调用流程的主力）

需要表达“X 调用 Y，Y 再调用 Z，看看这有多乱”时，使用 Mermaid 的 `flowchart` 或 `graph`。外面套一张采用 Tailwind 样式的卡片，让图融入报告。用 classDef 将表示泄漏的边标成红色，将深模块设为深色。要展示“改动前往返 6 次，改动后往返 1 次”，时序图很合适。

```html
<div class="rounded-lg border border-slate-200 bg-white p-4">
  <pre class="mermaid">
    flowchart LR
      A[OrderHandler] --> B[OrderValidator]
      B --> C[OrderRepo]
      C -.leak.-> D[PricingClient]
      classDef leak stroke:#dc2626,stroke-width:2px;
      class C,D leak
  </pre>
</div>
```

### 手工绘制方框和箭头（当 Mermaid 的布局不合用时）

用带边框和标签的 `<div>` 表示模块。箭头采用内联 SVG 的 `<line>` 或 `<path>` 元素，绝对定位在设置了相对定位的容器上方。如果想让“改动后”的图呈现为一个粗边框的深模块，内部细节置灰，就用这种方式，Mermaid 很难画出恰当的视觉分量。

### 剖面图（适合展示层层堆叠的浅模块）

将水平色带（`h-12 border-l-4`）上下叠放，表示一次调用经过的各层。改动前有 6 个几乎什么都不做的薄层。改动后只剩 1 条厚色带，上面标出合并后的职责。

### 体量图（适合展示“接口和实现一样宽”）

每个模块画两个矩形，一个表示接口规模，一个表示实现规模。改动前，接口矩形几乎与实现矩形一样高（浅）。改动后，接口矩形很矮，实现矩形很高（深）。

### 折叠调用图

改动前，用嵌套方框绘制函数调用树。改动后，将同一棵树折叠到一个方框里，用浅色在框内显示已经转为内部调用的部分。

## 样式指引

- 偏向出版物的版面设计，避免企业仪表盘风格。充分留白。标题可用衬线字体（`font-serif` 与 stone/slate 色系很搭）。
- 克制用色。选一种强调色（翠绿或靛蓝），另用红色表示泄漏、琥珀色表示警告。
- 图高保持在约 320px，方便并排查看改动前后的两幅图，无需滚动。
- 图中的模块标签使用 `text-xs uppercase tracking-wider`，让它们看起来像示意图标注，避免被误认成界面元素。
- 脚本仅限通过 CDN 加载 Tailwind 和以 ESM 方式导入 Mermaid。报告的其余部分保持静态。不要加入应用代码，除 Mermaid 自身的渲染外不提供交互。

## 首选建议

用一张稍大的卡片，放入候选方案名称、一句话理由，以及跳转到对应卡片的锚点链接。仅此而已。

## 行文风格

使用通俗简洁的英语，架构相关的名词和动词直接取自 `codebase-design` 技能。不要为了简短而随意替换术语。

**严格使用以下术语**：module（模块）、interface（接口）、implementation（实现）、depth（深度）、deep（深）、shallow（浅）、seam（接缝）、adapter（适配器）、leverage（杠杆效应）、locality（局部性）。

**禁止用以下词语替代**：component（组件）、service（服务）、unit（单元）代替 module · API、signature（签名）代替 interface · boundary（边界）代替 seam · 在指代模块时用 layer（层）、wrapper（封装）代替 module。

**符合风格的表达示例**

- “订单接收模块很浅，接口几乎与实现一样复杂。”
- “定价逻辑越过接缝泄漏出去。”
- “加深模块，统一接口，集中测试。”
- “两个适配器证明接缝确有必要，生产环境用 HTTP，测试用内存实现。”

**收益条目**用术语表中的词语点明收益，例如*“局部性：缺陷集中在一个模块”*、*“杠杆效应：一个接口，N 处调用”*、*“接口缩小，实现吸收原有的封装”*。别写*“更容易维护”*或*“代码更整洁”*，这些说法既不在术语表中，也没有提供值得占用篇幅的信息。

不要含糊其词，不要铺垫，省去“值得注意的是……”之类的套话。能列为条目的句子就列为条目，能删的条目就删。某个术语如果不在 `codebase-design` 术语表里，先找找表里有没有合适的词，再考虑创造新词。
