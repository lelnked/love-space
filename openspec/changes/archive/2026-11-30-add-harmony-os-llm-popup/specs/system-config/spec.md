## MODIFIED Requirements

### Requirement: 系统配置数据模型
系统 SHALL 以表 `loves_system_config` 存储系统预置的 key/value 配置，一行代表一个配置项：

- `config_key`：配置 key，必填，全局唯一（唯一约束 `uk_loves_system_config_key`），格式匹配 `^[a-z][a-z0-9_.]{1,63}$`，由数据库迁移预置，创建后 SHALL NOT 被修改；
- `name`：配置名称，必填，长度 ≤ 64；
- `config_value`：配置值，jsonb，必填，JSON `null` 视为未填；序列化后长度 ≤ 65535 字符；具体字段结构由各预置 `key` 定义；
- `description`：说明，选填，长度 ≤ 500；
- `created_at` / `updated_at`。

数据库迁移 SHALL 预置以下配置项：
- `ios_llm_popup`（名称「iOS LLM 弹窗开关」，说明「控制 iOS 系统调用 LLM 时是否需要弹窗」，初始 `config_value` 为 `{"enabled": true}`）；
- `harmony_os_llm_popup`（名称「HarmonyOS LLM 弹窗开关」，说明「控制 HarmonyOS 系统调用 LLM 时是否需要向用户展示确认弹窗」，初始 `config_value` 为 `{"enabled": true}`）。

接口中 key、value 字段名分别为 `key`、`value`，`value` SHALL 以 JSON 原值传输（不是字符串化的 JSON）。

#### Scenario: 预置 ios_llm_popup 配置默认存在且 value 以 JSON 原值返回
- **GIVEN** 数据库迁移已执行并预置 `ios_llm_popup`
- **WHEN** 以 admin 身份查询配置列表与该项详情
- **THEN** 响应中 `ios_llm_popup` 的 `value` 为对象 `{"enabled": true}`，而不是字符串

#### Scenario: 预置 harmony_os_llm_popup 配置默认存在且 value 以 JSON 原值返回
- **GIVEN** 数据库迁移已执行并预置 `harmony_os_llm_popup`
- **WHEN** 以 admin 身份查询配置列表与该项详情
- **THEN** 响应中 `harmony_os_llm_popup` 的 `value` 为对象 `{"enabled": true}`，而不是字符串

### Requirement: 后台编辑系统配置
`PUT /api/admin/system-configs/{id}` SHALL 接收 `{name*, value*, description?}` 并返回更新后的 `SystemConfigItem`；请求体中的 `key` SHALL 被忽略，`key` 保持不变。后台 SHALL NOT 提供新增或删除系统配置的接口。

校验规则：
- `id` 不存在 SHALL 返回 404「配置不存在」；
- `name` 缺失或超长（> 64）、`description` 超长（> 500）SHALL 返回 400；
- `value` 缺失或为 JSON `null` SHALL 返回 400「value 不能为空」；`value` 序列化后超过 65535 字符 SHALL 返回 400「value 过长」；
- 当配置项 `key` 为 `ios_llm_popup` 或 `harmony_os_llm_popup` 时，`value` SHALL 为 JSON 对象且包含布尔类型字段 `enabled`（`true` 或 `false`），否则 SHALL 返回 400「`{key}` 的 enabled 必须为布尔值」。

保存后 `updated_at` SHALL 更新，且 App 下一次查询 SHALL 读到新值。

#### Scenario: 编辑 value 后 App 立即读到新值
- **GIVEN** 预置配置 `ios_llm_popup` 的 value 为 `{"enabled": true}`
- **WHEN** 运营把 value 改为 `{"enabled": false}`，随后 App 请求 `GET /api/app/system-configs/ios_llm_popup`
- **THEN** App 返回的 value 为 `{"enabled": false}`

#### Scenario: 编辑 harmony_os_llm_popup value 后 App 立即读到新值
- **GIVEN** 预置配置 `harmony_os_llm_popup` 的 value 为 `{"enabled": true}`
- **WHEN** 运营把 value 改为 `{"enabled": false}`，随后 App 请求 `GET /api/app/system-configs/harmony_os_llm_popup`
- **THEN** App 返回的 value 为 `{"enabled": false}`

#### Scenario: 编辑不能修改 key
- **GIVEN** 存在预置配置 `ios_llm_popup`
- **WHEN** 提交 `PUT` 且请求体携带 `key:"other_key"`
- **THEN** 返回 200，响应中 key 仍为 `ios_llm_popup`

#### Scenario: value 为 null 返回 400
- **GIVEN** 以 admin 身份登录且存在预置配置 `ios_llm_popup`
- **WHEN** 提交 `PUT` 且 `{name:"iOS LLM 弹窗开关", value:null}` 或不含 value 字段
- **THEN** 返回 400，message 为「value 不能为空」

#### Scenario: ios_llm_popup 的 enabled 非布尔值返回 400
- **GIVEN** 以 admin 身份登录且存在预置配置 `ios_llm_popup`
- **WHEN** 提交 `PUT` 且 `value` 为 `{}`、`{"enabled": "yes"}` 或 `true`
- **THEN** 返回 400，message 为「ios_llm_popup 的 enabled 必须为布尔值」

#### Scenario: harmony_os_llm_popup 的 enabled 非布尔值返回 400
- **GIVEN** 以 admin 身份登录且存在预置配置 `harmony_os_llm_popup`
- **WHEN** 提交 `PUT` 且 `value` 为 `{}`、`{"enabled": "yes"}` 或 `true`
- **THEN** 返回 400，message 为「harmony_os_llm_popup 的 enabled 必须为布尔值」

### Requirement: 系统配置管理页面
后台 SHALL 在侧栏「AI 管理」与「操作日志」之间新增一级菜单「系统配置」，列表路由 `/system-configs`，编辑路由 `/system-configs/:id/edit`。

- **列表页 `/system-configs`**：顶部为 key / 名称搜索框，SHALL NOT 提供新增按钮；表格列为 key、名称、value 预览、更新时间、操作（仅「编辑」按钮，SHALL NOT 提供删除按钮）；value 预览为单行序列化文本，超过 40 字符截断加省略号，悬停显示全文；说明不在列表展示；底部分页（20/200 条每页）。
- **按 key 专属编辑页 `/system-configs/:id/edit`**：点击某行「编辑」跳转 `/system-configs/{id}/edit`，页面通过 `GET /api/admin/system-configs/{id}` 加载详情，并根据配置项的 `key` 渲染对应的专属表单页面组件（每个预置 `key` 独立开发一个表单页面组件，不使用通用 JSON 文本框弹窗）。
- **`ios_llm_popup` 专属表单页**：
  - 基本信息区：key（只读展示 `ios_llm_popup`，附「系统预置配置，key 不可修改」提示）、名称（必填，≤64）、说明（选填，≤500）；
  - 配置项参数区：「是否需要弹窗」布尔 Switch 控件（开启 = `true`，关闭 = `false`），进入页面时回填当前 `value.enabled`；
  - 保存与取消：名称为空时在名称输入框下方显示「配置名称不能为空」且 SHALL NOT 发出保存请求；点击「保存」将表单值组装为 `value: { enabled: boolean }` 提交 `PUT /api/admin/system-configs/{id}`，保存成功后提示「已保存，立即生效」并跳转回 `/system-configs`；点击「取消」返回 `/system-configs`。
- **`harmony_os_llm_popup` 专属表单页**：
  - 基本信息区：key（只读展示 `harmony_os_llm_popup`，附「系统预置配置，key 不可修改」提示）、名称（必填，≤64）、说明（选填，≤500）；
  - 配置项参数区：「是否需要弹窗」布尔 Switch 控件（开启显示「开启（需要弹窗）」、关闭显示「关闭（不弹窗）」），进入页面时回填当前 `value.enabled`；
  - 保存与取消：名称为空时在名称输入框下方显示「配置名称不能为空」且 SHALL NOT 发出保存请求；点击「保存」将表单值组装为 `value: { enabled: boolean }` 提交 `PUT /api/admin/system-configs/{id}`，保存成功后提示「已保存，立即生效」并跳转回 `/system-configs`；点击「取消」返回 `/system-configs`。

#### Scenario: 列表页展示预置配置且无新增与删除入口
- **GIVEN** 运营登录后台并进入 `/system-configs`
- **WHEN** 列表加载完成
- **THEN** 页面展示 `ios_llm_popup`（名称「iOS LLM 弹窗开关」）与 `harmony_os_llm_popup`（名称「HarmonyOS LLM 弹窗开关」），页面上不存在「+ 新增配置」按钮，操作列仅有「编辑」按钮而无「删除」按钮

#### Scenario: 进入 ios_llm_popup 专属表单页回填并切换开关保存
- **GIVEN** 列表中 `ios_llm_popup` 的当前 value 为 `{"enabled": true}`
- **WHEN** 点击该行「编辑」进入 `/system-configs/{id}/edit`，将「是否需要弹窗」切换为关闭并点击「保存」
- **THEN** 编辑页中 key 输入框只读显示 `ios_llm_popup`，保存后跳转回 `/system-configs`，该行 value 预览更新为 `{"enabled":false}`

#### Scenario: 进入 harmony_os_llm_popup 专属表单页回填并切换 Switch 保存
- **GIVEN** 列表中 `harmony_os_llm_popup` 的当前 value 为 `{"enabled": true}`
- **WHEN** 点击该行「编辑」进入 `/system-configs/{id}/edit`，点击「是否需要弹窗」Switch 控件切换为关闭并点击「保存」
- **THEN** 编辑页中① key 只读显示 `harmony_os_llm_popup` 且附「系统预置配置，key 不可修改」，④ Switch 显示「关闭（不弹窗）」，保存后提示「已保存，立即生效」并跳转回 `/system-configs`，该行 value 预览更新为 `{"enabled":false}`

#### Scenario: 编辑页名称为空时前端拦截
- **GIVEN** 运营在 `ios_llm_popup` 编辑页清空「名称」输入框
- **WHEN** 点击「保存」
- **THEN** 名称输入框下方显示「配置名称不能为空」，且未发出 `PUT /api/admin/system-configs/{id}` 请求

#### Scenario: harmony_os_llm_popup 编辑页名称为空时前端拦截
- **GIVEN** 运营在 `harmony_os_llm_popup` 编辑页清空「名称」输入框
- **WHEN** 点击「保存」
- **THEN** ②名称输入框下方显示「配置名称不能为空」，且未发出 `PUT /api/admin/system-configs/{id}` 请求
