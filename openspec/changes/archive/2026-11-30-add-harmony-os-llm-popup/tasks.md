## 1. 数据库（admin Liquibase）

- [x] 1.1 新增 `love-space-admin/src/main/resources/db/changelog/changes/032-seed-harmony-os-llm-popup-config.sql` 并在 `db.changelog-master.yaml` 中 include：幂等预置 `harmony_os_llm_popup`（id `'019794b6-b400-7000-8000-000000000032'::uuid`、名称「HarmonyOS LLM 弹窗开关」、`config_value` 为 `'{"enabled": true}'::jsonb`、说明「控制 HarmonyOS 系统调用 LLM 时是否需要向用户展示确认弹窗」），带 `--rollback DELETE FROM loves_system_config WHERE config_key = 'harmony_os_llm_popup';`

## 2. admin 后端 `modules/systemconfig`

- [x] 2.1 更新 `SystemConfigService`：新增常量 `KEY_HARMONY_OS_LLM_POPUP = "harmony_os_llm_popup"`；在 `validateAndNormalizeValue` 中与 `ios_llm_popup` 一同校验 `value` 为包含布尔字段 `enabled` 的 JSON 对象，否则抛出 `IllegalArgumentException(key + " 的 enabled 必须为布尔值")`，规范化落库 `{"enabled": <boolean>}`
- [x] 2.2 补充 `SystemConfigTest`（UT/IT，`@scenario` 注释）：
  - `system-config/系统配置数据模型#预置 harmony_os_llm_popup 配置默认存在且 value 以 JSON 原值返回`
  - `system-config/后台编辑系统配置#harmony_os_llm_popup 的 enabled 非布尔值返回 400`
  - 验证编辑 `harmony_os_llm_popup` 时可正常更新并忽略请求体 `key`、且异步产生 `system-config:update` 操作日志

## 3. app 后端 `modules/systemconfig`

- [x] 3.1 补充 `SystemConfigReadIT`（`@scenario` 注释）：
  - `system-config/后台编辑系统配置#编辑 harmony_os_llm_popup value 后 App 立即读到新值`（覆盖单个查询 `GET /api/app/system-configs/harmony_os_llm_popup` 及编辑后无缓存即时生效）

## 4. web 前端

- [x] 4.1 更新 `love-space-web/src/api/systemConfigs.ts`：新增 `HarmonyOsLlmPopupConfigValue` 接口（`{ enabled: boolean }`）
- [x] 4.2 新增 `love-space-web/src/pages/SystemConfigs/HarmonyOsLlmPopupForm.tsx`（`harmony_os_llm_popup` 专属表单页，覆盖线框区域 ①–⑥）：
  - ① 基本信息区 `key`：只读 `Input`（`disabled`）展示 `harmony_os_llm_popup`，下方附「系统预置配置，key 不可修改」；
  - ② 基本信息区 `名称 *`：受控 `Input` 回填 `config.name`，空值时下方 `text-error-500` 显示「配置名称不能为空」且拦截提交；超 64 字符提示「配置名称长度不能超过 64 个字符」；
  - ③ 基本信息区 `说明`：受控 `Input` 回填 `config.description ?? ""`，超 500 字符提示「说明长度不能超过 500 个字符」；
  - ④ 配置项参数区 `是否需要弹窗 *`：使用 `components/form/switch/Switch` 控件绑定 `enabled: boolean`（回填 `config.value.enabled`，默认 `true`），`label` 随状态显示「开启（需要弹窗）」/「关闭（不弹窗）」，下方附「控制 HarmonyOS 系统调用 LLM 时是否需要向用户展示确认弹窗」；
  - ⑤「保存」按钮（提交中显示「提交中...」并禁用）组装 `{ name, description, value: { enabled } }` 调用 `updateSystemConfig(config.id, ...)`，成功后 `toast.success("已保存，立即生效")` 并 `navigate("/system-configs")`，失败 `toast.error(ax.response?.data?.detail ?? "保存失败")`；⑥「取消」按钮返回 `/system-configs`。
- [x] 4.3 更新 `love-space-web/src/pages/SystemConfigs/Form.tsx`：`switch (config.key)` 新增 `case "harmony_os_llm_popup": return <HarmonyOsLlmPopupForm config={config} />;`
- [x] 4.4 前端校验：`npm run lint`、`npx tsc -b` 与 `npm run build -- --mode test` 通过

## 5. 收尾与校验

- [x] 5.1 核对 `contracts/api-spec.json` 与实现一致（`PUT /api/admin/system-configs/{id}` 描述与 `SystemConfigUpdateRequest.value` 说明已涵盖 `harmony_os_llm_popup`）
- [x] 5.2 admin 全量 UT + 本 change IT、app 全量 UT/IT 跑绿（两后端 IT 不并行）
