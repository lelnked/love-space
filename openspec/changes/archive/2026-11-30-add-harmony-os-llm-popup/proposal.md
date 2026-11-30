## Why

鸿蒙（HarmonyOS）端接入 LLM 调用弹窗控制能力，需要在系统配置（`loves_system_config`）中新增预置配置项 `harmony_os_llm_popup`，与现有 `ios_llm_popup` 保持一致的数据结构、后台专属表单编辑体验与 App 只读查询链路，用于控制 HarmonyOS 系统调用 LLM 时是否需要向用户展示确认弹窗。

## What Changes

- **预置配置项 `harmony_os_llm_popup`**：
  - `key`：`harmony_os_llm_popup`（系统预置，不可新增、不可删除、不可修改）
  - 默认名称：`HarmonyOS LLM 弹窗开关`
  - 默认 `value`：`{"enabled": true}`
  - 默认说明：`控制 HarmonyOS 系统调用 LLM 时是否需要向用户展示确认弹窗`
  - `value` 字段规则：JSON 对象，`enabled` 必填且必须为布尔值（`true` / `false`）；否则返回 400「harmony_os_llm_popup 的 enabled 必须为布尔值」；落库规范化为 `{"enabled": <boolean>}`。
- **F1 系统配置管理（admin + web）**：
  - admin Liquibase 新增迁移预置 `harmony_os_llm_popup` 记录。
  - `PUT /api/admin/system-configs/{id}` 当配置项 `key` 为 `harmony_os_llm_popup` 时，执行与 `ios_llm_popup` 相同的 `enabled` 布尔校验。
  - web 前端 `/system-configs/:id/edit` 新增 `harmony_os_llm_popup` 专属表单页面组件 `HarmonyOsLlmPopupForm.tsx`，界面结构沿用既有弹窗开关专属表单线框：

```
┌ 编辑系统配置：HarmonyOS LLM 弹窗开关（/system-configs/:id/edit）────────────┐
│ ┌ 基本信息 ────────────────────────────────────────────────────────────────┐ │
│ │ key           [harmony_os_llm_popup                                ] ①  │ │
│ │               系统预置配置，key 不可修改                                 │ │
│ │ 名称 *        [HarmonyOS LLM 弹窗开关                              ] ②  │ │
│ │ 说明          [控制 HarmonyOS 系统调用 LLM 时是否需要向用户展示确认弹窗] ③│ │
│ └──────────────────────────────────────────────────────────────────────────┘ │
│ ┌ 配置项参数（harmony_os_llm_popup 专属表单）──────────────────────────────┐ │
│ │ 是否需要弹窗 *  [ [●──] Switch：开启（需要弹窗） / 关闭（不弹窗）    ] ④  │ │
│ └──────────────────────────────────────────────────────────────────────────┘ │
│ [保存]⑤  [取消]⑥                                                             │
└──────────────────────────────────────────────────────────────────────────────┘
```
① `key` 只读展示 `harmony_os_llm_popup` 并附「系统预置配置，key 不可修改」；② 名称（必填，≤64）；③ 说明（选填，≤500）；④ 是否需要弹窗（Switch 开关控件，回填 `value.enabled`，开启显示「开启（需要弹窗）」、关闭显示「关闭（不弹窗）」）；⑤ 提交组装 `value: { enabled }` 调用 `PUT /api/admin/system-configs/{id}`，成功后提示「已保存，立即生效」并跳转 `/system-configs`；⑥ 取消返回 `/system-configs`。
- **F2 App 配置查询（app）**：
  - 复用既有 `GET /api/app/system-configs/{key}` 与 `GET /api/app/system-configs?keys=...` 查询 `harmony_os_llm_popup`，无需改动接口形态，保存后下一次请求立即返回最新值。

## Capabilities

### New Capabilities
（无）

### Modified Capabilities
- `system-config`: 新增预置配置项 `harmony_os_llm_popup`，涵盖 Liquibase 数据预置、后台 `PUT` 接口按 key 校验 `enabled` 布尔结构、以及后台 `harmony_os_llm_popup` 专属表单页面。

## Impact

- **数据库**：`love-space-admin` 新增迁移脚本 `032-seed-harmony-os-llm-popup-config.sql` 并在 `db.changelog-master.yaml` 引入。
- **love-space-admin**：`SystemConfigService` 新增 `harmony_os_llm_popup` 校验分支；`SystemConfigTest` 补充对应场景 UT/IT。
- **love-space-app**：接口实现无需改动；`SystemConfigReadIT` 补充 `harmony_os_llm_popup` 读取验证。
- **love-space-web**：`src/api/systemConfigs.ts` 补充类型说明；新增 `src/pages/SystemConfigs/HarmonyOsLlmPopupForm.tsx`；`src/pages/SystemConfigs/Form.tsx` 注册 `harmony_os_llm_popup` 分支。
- **契约**：`contracts/api-spec.json` 更新 `PUT /api/admin/system-configs/{id}` 描述及 `SystemConfigUpdateRequest.value` 说明，纳入 `harmony_os_llm_popup`。
- **部署/环境变量/外部依赖**：无新增环境变量与外部依赖，随 admin 常规发版执行 Liquibase 迁移即可生效。
