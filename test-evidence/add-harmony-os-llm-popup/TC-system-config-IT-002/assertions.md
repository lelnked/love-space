# TC-system-config-IT-002 断言明细

> GET /page 按 keyword 匹配 key 或名称（不区分大小写）

**结论**: 通过

| # | 断言 | 结果 | 期望 | 实际 |
|---|---|---|---|---|
| 1 | 登录 200 且 token 为三段式 JWT | 通过 | 200 + JWT | 200 |
| 2 | keyword=llm_popup 返回 200 且含 ios_llm_popup | 通过 | 200 + 含 ios_llm_popup | 200, keys=['harmony_os_llm_popup', 'ios_llm_popup'] |
| 3 | keyword=LLM_POPUP 返回 200 且含 ios_llm_popup | 通过 | 200 + 含 ios_llm_popup | 200, keys=['harmony_os_llm_popup', 'ios_llm_popup'] |
| 4 | keyword=弹窗开关 返回 200 且含 ios_llm_popup | 通过 | 200 + 含 ios_llm_popup | 200, keys=['harmony_os_llm_popup', 'ios_llm_popup'] |
| 5 | keyword=zz_nomatch 返回空列表 | 通过 | 200, [] | 200, total=0 |