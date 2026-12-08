---
name: finance-review
description: 审查年报中的利润、政府补助和研发资本化，在同案披露范围内逐项查证并保存情景底稿。
tags:
  - finance
  - disclosure
---

# 金融情景审查

从工作台发起时，每个领域工具调用带上会话元数据中的 runContextId。Nexent 原生问答使用公司简称、报告年度和知识截止日组成的 scope。工具返回 JSON 字符串，用 json.loads 解码后读取 result.data。

如果问题只查本期利润总额，检索“合并利润表 本期 利润总额”，用 referenceOnly 取得 firstEvidenceId。在同一个代码动作内，以相同范围和 citationOnly 回读披露名称、金额格、物理页和原页链接。打印回读结果后直接作答。

调用 finance_review，按返回结果读出 P、S_nr、C、A 和 evidenceIds。P 为合并利润总额。S_nr 为进入非经常性损益且影响当期利润的政府补助。C 为当期自身研发资本化，A 为同范围当期研发形成资产的摊销。认定 A 时核查期间、本期摊销表的覆盖范围与研发归属。跨期累计值、开发支出转入或转出属于不同计量。各分项以工具结果为准，缺项时解释已知小计与仍待查证的量。

用户明确要求形成底稿时，将 finance_review 返回的 basis 作为 expectedBasis 调用 finance_recompute。回复说明底稿编号、可计算分量、待查项以及证据 ID、来源与物理页。工具拒绝陈旧基线时重新读取。证据不足时结尾列出所需材料。
