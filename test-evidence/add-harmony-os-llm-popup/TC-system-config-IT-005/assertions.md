# TC-system-config-IT-005 断言明细

> PUT /{id} 编辑成功且忽略请求体 key

**结论**: 通过

| # | 断言 | 结果 | 期望 | 实际 |
|---|---|---|---|---|
| 1 | 登录 200 且 token 为三段式 JWT | 通过 | 200 + JWT | 200 |
| 2 | PUT 返回 200 且 key 保持 ios_llm_popup | 通过 | key=ios_llm_popup, enabled=false | 200, key=ios_llm_popup, val={'enabled': False} |
| 3 | GET 与 PUT 响应一致 | 通过 | 一致 | 200, {'enabled': False} |
| 4 | 收尾恢复成功 | 通过 | 200 | 200 |