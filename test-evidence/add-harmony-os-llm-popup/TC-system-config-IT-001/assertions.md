# TC-system-config-IT-001 断言明细

> 预置 ios_llm_popup 配置默认存在且 value 以 JSON 原值返回

**结论**: 通过

| # | 断言 | 结果 | 期望 | 实际 |
|---|---|---|---|---|
| 1 | 登录 200 且 token 为三段式 JWT | 通过 | 200 + JWT | 200 |
| 2 | page 返回 200 且含 ios_llm_popup | 通过 | 200 + ios_llm_popup | 200 / ios_llm_popup |
| 3 | page 项 name=iOS LLM 弹窗开关 | 通过 | iOS LLM 弹窗开关 | iOS LLM 弹窗开关 |
| 4 | 详情返回 200 且 value 为对象 {"enabled":true} | 通过 | {"enabled": true} | {"enabled": true} |
| 5 | 契约 SystemConfigItem schema | 通过 | OK | OK |