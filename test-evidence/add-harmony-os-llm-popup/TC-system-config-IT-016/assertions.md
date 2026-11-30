# TC-system-config-IT-016 断言明细

> 编辑 harmony_os_llm_popup value 后 App 立即读到新值

**结论**: 通过

| # | 断言 | 结果 | 期望 | 实际 |
|---|---|---|---|---|
| 1 | 登录 200 且 token 为三段式 JWT | 通过 | 200 + JWT | 200 |
| 2 | admin PUT 返回 200 且 value={"enabled":false} | 通过 | 200 enabled=false | 200 {'enabled': False} |
| 3 | app 立即读到 enabled=false 且仅含 key/value | 通过 | {"key":"harmony_os_llm_popup","value":{"enabled":false}} | {"key":"harmony_os_llm_popup","value":{"enabled": false}} |
| 4 | 收尾恢复成功 | 通过 | 200 | 200 |