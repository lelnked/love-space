# TC-system-config-IT-008 断言明细

> 编辑 value 后 App 立即读到新值

**结论**: 通过

| # | 断言 | 结果 | 期望 | 实际 |
|---|---|---|---|---|
| 1 | 登录 200 且 token 为三段式 JWT | 通过 | 200 + JWT | 200 |
| 2 | admin PUT 返回 200 | 通过 | 200 | 200 |
| 3 | app 立即读到 enabled=false | 通过 | {"key":"ios_llm_popup","value":{"enabled":false}} | {"key":"ios_llm_popup","value":{"enabled": false}} |
| 4 | 收尾恢复成功 | 通过 | 200 | 200 |