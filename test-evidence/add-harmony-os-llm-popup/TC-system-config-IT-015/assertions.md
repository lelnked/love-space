# TC-system-config-IT-015 断言明细

> PUT /{id} harmony_os_llm_popup 的 enabled 非布尔值返回 400

**结论**: 通过

| # | 断言 | 结果 | 期望 | 实际 |
|---|---|---|---|---|
| 1 | 登录 200 且 token 为三段式 JWT | 通过 | 200 + JWT | 200 |
| 2 | value={} 返回 400 | 通过 | 400 harmony_os_llm_popup 的 enabled 必须为布尔值 | 400 harmony_os_llm_popup 的 enabled 必须为布尔值 |
| 3 | value={"enabled": "yes"} 返回 400 | 通过 | 400 harmony_os_llm_popup 的 enabled 必须为布尔值 | 400 harmony_os_llm_popup 的 enabled 必须为布尔值 |
| 4 | value=true 返回 400 | 通过 | 400 harmony_os_llm_popup 的 enabled 必须为布尔值 | 400 harmony_os_llm_popup 的 enabled 必须为布尔值 |