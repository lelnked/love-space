# TC-system-config-IT-009 断言明细

> GET /api/app/system-configs/{key} 单个查询

**结论**: 通过

| # | 断言 | 结果 | 期望 | 实际 |
|---|---|---|---|---|
| 1 | app 返回 200 且仅含 key/value | 通过 | {"key":"ios_llm_popup","value":{"enabled":true}} | {"key":"ios_llm_popup","value":{"enabled": true}} |