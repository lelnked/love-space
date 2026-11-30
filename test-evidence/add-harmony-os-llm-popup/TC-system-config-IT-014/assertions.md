# TC-system-config-IT-014 断言明细

> 预置 harmony_os_llm_popup 配置默认存在且 value 以 JSON 原值返回

**结论**: 通过

| # | 断言 | 结果 | 期望 | 实际 |
|---|---|---|---|---|
| 1 | 登录 200 且 token 为三段式 JWT | 通过 | 200 + JWT | 200 |
| 2 | page 返回 200 且含 harmony_os_llm_popup | 通过 | 200 + HarmonyOS LLM 弹窗开关 | 200 / HarmonyOS LLM 弹窗开关 |
| 3 | 详情返回 200 且 value 为对象 {"enabled":true} | 通过 | {"enabled": true} | {"enabled": true} |
| 4 | 契约 SystemConfigItem schema | 通过 | OK | OK |