# 受影响测试用例清单

> 本文件登记本 change（`add-harmony-os-llm-popup`）影响的 TC ID 清单 = 交付验证的执行范围。
> 用例本体在 `tests/system-config/it.md`、`tests/system-config/web.md`（`system-config` 域在 `tests/modules.md` 已登记端：`web`；living 文件，runner 独占回写状态）。

## 新增用例

### system-config / IT（`tests/system-config/it.md`，3 条）

- TC-system-config-IT-014: 预置 harmony_os_llm_popup 配置默认存在且 value 以 JSON 原值返回（ADDED Scenario: system-config/系统配置数据模型#预置 harmony_os_llm_popup 配置默认存在且 value 以 JSON 原值返回）
- TC-system-config-IT-015: PUT /{id} harmony_os_llm_popup 的 enabled 非布尔值返回 400（ADDED Scenario: system-config/后台编辑系统配置#harmony_os_llm_popup 的 enabled 非布尔值返回 400）
- TC-system-config-IT-016: 编辑 harmony_os_llm_popup value 后 App 立即读到新值（ADDED Scenario: system-config/后台编辑系统配置#编辑 harmony_os_llm_popup value 后 App 立即读到新值）

### system-config / WEB（`tests/system-config/web.md`，2 条）

- TC-system-config-WEB-004: 进入 harmony_os_llm_popup 专属表单页回填并切换 Switch 保存（ADDED Scenario: system-config/系统配置管理页面#进入 harmony_os_llm_popup 专属表单页回填并切换 Switch 保存）
- TC-system-config-WEB-005: harmony_os_llm_popup 编辑页名称为空时前端拦截（ADDED Scenario: system-config/系统配置管理页面#harmony_os_llm_popup 编辑页名称为空时前端拦截）

## 修改用例

### system-config / WEB（`tests/system-config/web.md`，1 条）

- TC-system-config-WEB-001: 列表页展示预置配置且无新增与删除入口（MODIFIED Scenario: system-config/系统配置管理页面#列表页展示预置配置且无新增与删除入口，预期结果纳入 `harmony_os_llm_popup` 及其操作列校验）

## 需重测用例

### system-config / IT（`tests/system-config/it.md`）

- TC-system-config-IT-001: 预置 ios_llm_popup 配置默认存在且 value 以 JSON 原值返回（新增 `032` Liquibase 迁移后回归确认 `ios_llm_popup` 预置与列表/详情查询不受影响）
- TC-system-config-IT-002: GET /page 按 keyword 匹配 key 或名称（不区分大小写）（预置项增至 2 条，`keyword=llm_popup` / `LLM_POPUP` / `弹窗开关` 回归确认分页与返回字段）
- TC-system-config-IT-005: PUT /{id} 编辑成功且忽略请求体 key（`SystemConfigService#validateAndNormalizeValue` 改动后回归确认编辑与忽略 key 行为）
- TC-system-config-IT-007: PUT /{id} ios_llm_popup 的 enabled 非布尔值返回 400（`validateAndNormalizeValue` 新增 `harmony_os_llm_popup` 分支后回归确认 `ios_llm_popup` 校验与错误信息不变）
- TC-system-config-IT-008: 编辑 value 后 App 立即读到新值（回归确认 `ios_llm_popup` 编辑后 App 无缓存读取）
- TC-system-config-IT-009: GET /api/app/system-configs/{key} 单个查询（回归确认 App 单个 key 查询链路）

### system-config / WEB（`tests/system-config/web.md`）

- TC-system-config-WEB-002: 进入 ios_llm_popup 专属表单页回填并切换开关保存（`Form.tsx` 新增 `harmony_os_llm_popup` 分发分支后回归确认 `ios_llm_popup` 专属表单页渲染与保存）
- TC-system-config-WEB-003: 编辑页名称为空时前端拦截（回归确认 `ios_llm_popup` 前端校验不变）

## 执行汇总（2026-11-30 交付轮）

- **IT**：9/9 ✅（`TC-system-config-IT-014~016` 新增 + `IT-001/002/005/007/008/009` 重测），admin `:21423` + app `:8081`，存证 `test-evidence/add-harmony-os-llm-popup/`
- **WEB**：5/5 ✅（`TC-system-config-WEB-001~005`，远程 Playwright MCP 访问 `http://100.93.172.18:5173/love-space/`），存证 `test-evidence/add-harmony-os-llm-popup/`
- **UT / 构建**：admin UT 216 + IT 11 全绿、package ✅；app UT 108 + IT 28 全绿、package ✅；web `npm run lint`（0 error）✅、`npx tsc -b` ✅、`npm run build` ✅、`npm run build -- --mode test` ✅
