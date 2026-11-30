## Context

既有 `system-config` 模块已建立完整的 Liquibase 预置配置 + admin 按 key 校验与编辑 + web 按 key 专属表单页 + app 只读查询链路。现需为 HarmonyOS 端新增预置配置 `harmony_os_llm_popup`，其 `value` 结构与 `ios_llm_popup` 完全一致（`{"enabled": boolean}`），用于控制 HarmonyOS 系统调用 LLM 时是否需要向用户展示确认弹窗。

现状约束：
- 表结构与预置数据由 admin 端 Liquibase 统一管理（当前最新迁移为 `031-seed-ios-llm-popup-config.sql`），app 端 `ddl-auto: validate`。
- admin 端 `SystemConfigService#validateAndNormalizeValue` 按 `key` 分支校验 `value` 结构。
- web 端 `src/pages/SystemConfigs/Form.tsx` 按 `config.key` 分发至专属表单页组件（现有 `IosLlmPopupForm.tsx` 使用 `components/form/switch/Switch` 控件）。

## Goals / Non-Goals

**Goals:**
- 通过 Liquibase 幂等预置 `harmony_os_llm_popup` 配置记录（默认 `{"enabled": true}`）。
- admin 端 `PUT /api/admin/system-configs/{id}` 对 `harmony_os_llm_popup` 校验 `value` 为含布尔字段 `enabled` 的 JSON 对象。
- web 端为 `harmony_os_llm_popup` 新增专属表单组件 `HarmonyOsLlmPopupForm.tsx`，使用 `Switch` 控件切换 `enabled` 并注册到 `Form.tsx` 分发分支。
- app 端可按既有单 key / 批量 key 接口实时读取 `harmony_os_llm_popup`。

**Non-Goals:**
- 不改变 `loves_system_config` 表结构；不新增后台 `POST` / `DELETE` 接口；不引入通用动态表单引擎；不合并或重构 `IosLlmPopupForm.tsx`（保持每个预置 key 独立专属表单页组件及零风险回归）。

## Decisions

### D1 Liquibase 预置迁移
- 新增 `love-space-admin/src/main/resources/db/changelog/changes/032-seed-harmony-os-llm-popup-config.sql`，并在 `db.changelog-master.yaml` 末尾 include。
- 固定 UUID `'019794b6-b400-7000-8000-000000000032'::uuid`，`ON CONFLICT (config_key) DO NOTHING`，带 `--rollback DELETE FROM loves_system_config WHERE config_key = 'harmony_os_llm_popup';`。
- 初始字段：
  - `config_key`: `'harmony_os_llm_popup'`
  - `name`: `'HarmonyOS LLM 弹窗开关'`
  - `config_value`: `'{"enabled": true}'::jsonb`
  - `description`: `'控制 HarmonyOS 系统调用 LLM 时是否需要向用户展示确认弹窗'`

### D2 admin 后端按 key 校验复用同构分支
- `SystemConfigService` 新增常量 `KEY_HARMONY_OS_LLM_POPUP = "harmony_os_llm_popup"`。
- 在 `validateAndNormalizeValue(String key, JsonNode value)` 中，当 `KEY_IOS_LLM_POPUP.equals(key) || KEY_HARMONY_OS_LLM_POPUP.equals(key)` 时，校验 `value.isObject()` 且 `value.get("enabled") != null && value.get("enabled").isBoolean()`，否则抛出 `IllegalArgumentException(key + " 的 enabled 必须为布尔值")`，并规范化返回 `"{\"enabled\":" + enabledNode.booleanValue() + "}"`。
- 备选方案：引入策略 Map；当前仅 2 个开关 key，条件分支直观可读且不引入多余抽象，后续超过 3–4 个再抽策略。

### D3 web 前端专属表单页组件（Switch 控件）
- 依据 `openspec/specs/system-config/spec.md`「每个预置 key 独立开发一个表单页面组件」要求，新增 `love-space-web/src/pages/SystemConfigs/HarmonyOsLlmPopupForm.tsx`，在 `Form.tsx` 的 `switch (config.key)` 中新增 `case "harmony_os_llm_popup": return <HarmonyOsLlmPopupForm config={config} />;`。
- 表单参数区使用 `components/form/switch/Switch` 组件绑定 `enabled: boolean`，`label={enabled ? "开启（需要弹窗）" : "关闭（不弹窗）"}`（非单选按钮）。
- `src/api/systemConfigs.ts` 中新增类型别名/接口 `HarmonyOsLlmPopupConfigValue`（或保留清晰的 JSDoc 注释与导出接口，镜像 `IosLlmPopupConfigValue`）。

### D4 已定决策
- **默认值与文案**：默认名称「HarmonyOS LLM 弹窗开关」、默认 `value` `{"enabled": true}`、默认说明「控制 HarmonyOS 系统调用 LLM 时是否需要向用户展示确认弹窗」。
- **弹窗开关控件形态**：用户在 proposal 审阅中明确要求④使用 Switch 按钮切换（非单选按钮），与 `components/form/switch/Switch` 及 `IosLlmPopupForm` 一致。

## 接口与文件映射

| 接口 / 环节 | 实现 |
|---|---|
| `PUT /api/admin/system-configs/{id}` | `SystemConfigController#update` → `SystemConfigService#update`（`validateAndNormalizeValue` 覆盖 `harmony_os_llm_popup`） |
| `GET /api/app/system-configs/{key}` | 既有 `app` `SystemConfigController#get`（无代码改动，IT 覆盖 `harmony_os_llm_popup`） |
| 迁移脚本 | `love-space-admin/src/main/resources/db/changelog/changes/032-seed-harmony-os-llm-popup-config.sql`、`db.changelog-master.yaml` |
| 前端组件 | `love-space-web/src/pages/SystemConfigs/HarmonyOsLlmPopupForm.tsx`、`Form.tsx`、`src/api/systemConfigs.ts` |
| 契约文件 | `contracts/api-spec.json` |

## 界面实现映射

| 线框区域 | 组件 / 文件 |
|---|---|
| 编辑页路由容器 | `love-space-web/src/pages/SystemConfigs/Form.tsx`（`case "harmony_os_llm_popup"` → `<HarmonyOsLlmPopupForm config={config} />`） |
| ① key（只读） | `HarmonyOsLlmPopupForm.tsx` 内 `Input disabled` + 提示「系统预置配置，key 不可修改」 |
| ② 名称 | `HarmonyOsLlmPopupForm.tsx` 内 `Input`（必填，空值提示「配置名称不能为空」） |
| ③ 说明 | `HarmonyOsLlmPopupForm.tsx` 内 `Input`（选填，≤500） |
| ④ 是否需要弹窗（Switch） | `HarmonyOsLlmPopupForm.tsx` 内 `components/form/switch/Switch`，受控绑定 `enabled: boolean`，标签随状态显示「开启（需要弹窗）」/「关闭（不弹窗）」 |
| ⑤ 保存 / ⑥ 取消 | `HarmonyOsLlmPopupForm.tsx` 表单提交调用 `updateSystemConfig` → `toast.success("已保存，立即生效")` + `navigate("/system-configs")`；取消按钮 `navigate("/system-configs")` |

## Risks / Trade-offs

- [多端测试环境预置数据同步] → 测试库与生产库在下次部署 admin 后由 Liquibase 自动幂等写入 `harmony_os_llm_popup`；本地单测/IT 通过 Testcontainers 自动执行全量 Liquibase changelog，无人工介入风险。

## Migration Plan

1. admin 端部署自动执行 `032-seed-harmony-os-llm-popup-config.sql` 幂等插入 `harmony_os_llm_popup`。
2. `032` 脚本自带 `--rollback DELETE FROM loves_system_config WHERE config_key = 'harmony_os_llm_popup';`。
