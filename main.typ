
#import "czlabtemplate/czlab.typ": *

#show: czlab-deck.with(
    title: [面向碳中和的 CO₂ 电还原催化剂设计],
    subtitle: [从第一性原理筛选到实验验证的闭环研究],
    presenter: [张 三|李 四 教授课题组],
    date: [2026 年 11 月 28 日],
)

#cover-slide()

#slide(title: [汇报提纲], subtitle: [Outline])[
    #v(0.4cm)
    #agenda((
        (num: "01", title: [研究背景], desc: [CO₂ 电还原的意义与关键瓶颈]),
        (num: "02", title: [研究方法], desc: [计算筛选与实验验证的闭环框架]),
        (num: "03", title: [结果与讨论], desc: [催化剂性能与构效关系]),
        (num: "04", title: [结论与展望], desc: [主要结论与后续工作]),
    ))
]

#section-slide(number: "01", title: [研究背景], subtitle: [Research Background])

#slide(
    title: [研究背景：CO₂ 电还原的机遇与挑战],
    subtitle: [为什么需要更高效的催化剂？],
)[
    - *能源转型*：将 CO₂ 转化为 CO、甲酸等高附加值化学品，是实现“双碳”目标的重要技术路径。
    - *产业化门槛*：需在工业级电流密度（$> 200$ mA cm⁻²）下保持高选择性与长稳定性。
    - *核心矛盾*：现有催化剂难以同时兼顾活性、选择性与耐久性。

    #v(0.45cm)
    #stats((
        (value: "> 90", unit: "%", label: [目标 CO 法拉第效率]),
        (value: "200", unit: "mA cm⁻²", label: [目标电流密度]),
        (value: "100", unit: "h", label: [目标稳定运行时间]),
    ))
    #v(0.45cm)
    #note(
        [本工作聚焦 CO₂ → CO 反应路径，目标是在工业级电流密度下同时实现高选择性与长稳定性。],
        title: "研究目标",
    )
]

#section-slide(number: "02", title: [研究方法], subtitle: [Methodology])

#slide(
    title: [研究框架：计算与实验的闭环],
    subtitle: [以理论缩小搜索空间，以实验反馈修正模型],
)[
    #two-col(
        card(
            title: [第一性原理筛选],
            [
                - 中间体吸附能计算（*COOH、*CO）
                - 火山图定位最优吸附强度
                - 机器学习代理模型加速候选筛选
            ],
        ),
        card(
            title: [实验验证],
            [
                - 电化学测试（LSV、EIS、恒电位）
                - 产物定量（GC、NMR）
                - 120 h 稳定性评估
            ],
        ),
    )
    #v(0.5cm)
    #align(center)[
        $ "CO"_2(g) + 2"H"^+ + 2e^- -> "CO"(g) + "H"_2"O" $
    ]
    #v(0.1cm)
    #note(
        [关键描述符 $Delta G_"*COOH"$ 宜落在 $[-0.7, -0.4]$ eV 区间；超出区间则加氢步骤受限。],
        title: "判据",
    )
]

#slide(
    title: [计算方法与筛选流程],
    subtitle: [DFT 批量计算 + 一致性校验],
)[
    #two-col(
        [
            - *软件与泛函*：VASP + PBE-D3
            - *模型*：$(3 times 3)$ 超胞，四层原子，15 Å 真空层
            - *溶剂化*：3 层显式水分子
            - *过渡态*：CI-NEB 搜索
            #v(0.35cm)
            #tag("VASP") #h(0.12cm) #tag("PBE-D3") #h(0.12cm) #tag("CI-NEB")
        ],
        [
            ```python
            # 批量吸附能筛选流程
            for facet in ["111", "211", "100"]:
                slab = build_slab(facet, layers=4)
                for site in find_sites(slab):
                    e = relax(slab + adsorbate("CO", site))
                    dg = e - e_slab - e_co
                    results.append((facet, site, dg))
            ```
        ],
        ratio: (0.85fr, 1.15fr),
    )
]

#section-slide(
    number: "03",
    title: [结果与讨论],
    subtitle: [Results and Discussion],
)

#slide(
    title: [催化剂性能：选择性、活性与稳定性],
    subtitle: [在 200 mA cm⁻² 工业级电流密度下测试],
)[
    #figure(
        table(
            columns: 4,
            [催化剂体系], [起始电位 / V], [CO 法拉第效率], [稳定性 / h],
            [Au 纳米颗粒], [−0.45], [92%], [< 10],
            [Ag 单原子], [−0.38], [95%], [40],
            [本工作（单原子合金）], [−0.31], [96%], [> 120],
        ),
        caption: [不同催化剂体系的 CO₂RR 性能对比],
    )

    #v(0.5cm)
    #note(
        [与 Ag 单原子相比，单原子合金的起始电位正移 70 mV，稳定性提升 3 倍，且在高电流密度下未出现明显衰减。],
        title: "结论",
    )
]

#slide(
    title: [结论与展望],
    subtitle: [Conclusions and Outlook],
)[
    #two-col(
        card(
            title: [主要结论],
            [
                - 单原子合金在 200 mA cm⁻² 下实现 96% 的 CO 法拉第效率。
                - 连续运行 120 h，性能衰减小于 5%。
                - 建立“计算筛选 — 实验反馈”的迭代流程，候选筛选效率提升约 4 倍。
            ],
        ),
        card(
            title: [后续工作],
            [
                - 拓展至 C₂₊ 多碳产物，提升碳链增长选择性。
                - 结合原位拉曼光谱，揭示活性位点的动态演化。
                - 推进膜电极器件的放大验证，目标面积 ≥ 25 cm²。
                - 完成千瓦级电解槽的联合测试。
            ],
        ),
    )
    #v(0.55cm)
    #note(
        [本工作为 CZlab 在 CO₂ 电还原方向的阶段性进展，欢迎各位老师同学批评指正。],
        title: "致谢",
    )
]

#closing-slide(
    main: [感谢聆听],
    message: [欢迎批评指正|欢迎交流讨论],
)
