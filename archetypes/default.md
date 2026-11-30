---
title: "{{ replace .File.ContentBaseName "-" " " | title }}"
date: {{ .Date }}
draft: false
analysis_type: "security-incident"
severity: ""            # critical / high / medium / low
asns: []                # 例：["AS402425", "AS198474"]
prefixes: []            # 例：["120.197.0.0/16"]
tags: ["bgp", "incident"]
summary: ""
evidence_confidence: "" # high / medium / low
ShowToc: true
TocOpen: false
ShowReadingTime: true
ShowBreadCrumbs: true
ShowPostNavLinks: true
---

## 执行摘要

一段话：什么攻击、谁受影响、时间窗口、核心口径边界

<div class="kpis">
<div class="kpi"><b>日期</b><span>关键观测点</span></div>
</div>

> **核心口径：** 异常 BGP 路由持续时间 ≠ DNS 篡改持续时间；被宣告前缀 ≠ 用户实际受影响；Collector 观测 ≠ 流量经过。

## 一、5W1H 事件分析

| 维度 | 分析结论 | 证据边界 |
|---|---|---|
| What |  |  |
| Who |  |  |
| When |  |  |
| Where |  |  |
| Why |  |  |
| How |  |  |

## 二、事件时间轴

以下按公开材料给出的日期排列；没有具体时刻的地方不补造时间。

{{</* timeline */>}}
{{</* timeline-item date="YYYY-MM-DD" */>}}事件内容{{</* /timeline-item */>}}
{{</* timeline-item date="MM-DD—MM-DD" */>}}阶段描述{{</* /timeline-item */>}}
{{</* /timeline */>}}

> **时间口径：** 路由活动窗口与用户影响窗口分开写，不要合并。

## 三、攻击技术链

### 阶段一：伪造起源
### 阶段二：伪造 AS_PATH
### DNS 篡改方式

## 四、受影响对象

| 类别 | 公开样本 | 含义 | 不能误读成 |
|---|---|---|---|
| BGP 目标前缀 |  |  |  |
| DNS 应答地址 |  |  |  |
| 域名/用户侧 |  |  |  |

## 五、证据可信度与未证事项

| 命题 | 来源 | 评估 |
|---|---|---|
|  |  | 高/中/低/未证实 |

## 六、处置结果与公开状态

## 七、路由安全机制启示

| 机制 | 本事件覆盖 | 局限 |
|---|---|---|
| RPKI/ROV |  |  |
| ASPA |  |  |
| BGPsec |  |  |
| 边界过滤 |  |  |

## 八、主要来源

1.
