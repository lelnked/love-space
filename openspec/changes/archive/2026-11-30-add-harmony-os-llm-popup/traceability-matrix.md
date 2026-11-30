# 追溯矩阵（交付核对）：add-harmony-os-llm-popup

> 生成物勿手改。生成命令：`node scripts/generate-traceability-matrix.js --change add-harmony-os-llm-popup`

## 需求与场景
- **system-config/后台编辑系统配置**: 编辑 value 后 App 立即读到新值 / 编辑 harmony_os_llm_popup value 后 App 立即读到新值 / 编辑不能修改 key / value 为 null 返回 400 / ios_llm_popup 的 enabled 非布尔值返回 400 / harmony_os_llm_popup 的 enabled 非布尔值返回 400
- **system-config/系统配置数据模型**: 预置 ios_llm_popup 配置默认存在且 value 以 JSON 原值返回 / 预置 harmony_os_llm_popup 配置默认存在且 value 以 JSON 原值返回
- **system-config/系统配置管理页面**: 列表页展示预置配置且无新增与删除入口 / 进入 ios_llm_popup 专属表单页回填并切换开关保存 / 进入 harmony_os_llm_popup 专属表单页回填并切换 Switch 保存 / 编辑页名称为空时前端拦截 / harmony_os_llm_popup 编辑页名称为空时前端拦截

## 测试用例追溯

| 用例 ID | 标题 | 关联需求 | 关联契约 | 来源 | 类型 | 存证 | 状态 |
|---|---|---|---|---|---|---|---|
| TC-system-config-IT-001 | 预置 ios_llm_popup 配置默认存在且 value 以 JSON 原值返回 | system-config/系统配置数据模型#预置 ios_llm_popup 配置默认存在且 value 以 JSON 原值返回 | api-spec.json#/paths/~1api~1admin~1system-configs~1{id}/get | add-system-config | IT | `test-evidence/add-harmony-os-llm-popup/TC-system-config-IT-001/` | ✅ |
| TC-system-config-IT-002 | GET /page 按 keyword 匹配 key 或名称（不区分大小写） | system-config/后台系统配置分页查询#按 keyword 匹配 key 或名称 | api-spec.json#/paths/~1api~1admin~1system-configs~1page/get | add-system-config | IT | `test-evidence/add-harmony-os-llm-popup/TC-system-config-IT-002/` | ✅ |
| TC-system-config-IT-005 | PUT /{id} 编辑成功且忽略请求体 key | system-config/后台编辑系统配置#编辑不能修改 key | api-spec.json#/paths/~1api~1admin~1system-configs~1{id}/put | add-system-config | IT | `test-evidence/add-harmony-os-llm-popup/TC-system-config-IT-005/` | ✅ |
| TC-system-config-IT-006 | PUT /{id} value 为 null 或缺失返回 400 | system-config/后台编辑系统配置#value 为 null 返回 400 | api-spec.json#/paths/~1api~1admin~1system-configs~1{id}/put | add-system-config | IT | `test-evidence/add-system-config/TC-system-config-IT-006/` | ✅ |
| TC-system-config-IT-007 | PUT /{id} ios_llm_popup 的 enabled 非布尔值返回 400 | system-config/后台编辑系统配置#ios_llm_popup 的 enabled 非布尔值返回 400 | api-spec.json#/paths/~1api~1admin~1system-configs~1{id}/put | add-system-config | IT | `test-evidence/add-harmony-os-llm-popup/TC-system-config-IT-007/` | ✅ |
| TC-system-config-IT-008 | 编辑 value 后 App 立即读到新值 | system-config/后台编辑系统配置#编辑 value 后 App 立即读到新值 | api-spec.json#/paths/~1api~1admin~1system-configs~1{id}/put | add-system-config | IT | `test-evidence/add-harmony-os-llm-popup/TC-system-config-IT-008/` | ✅ |
| TC-system-config-IT-009 | GET /api/app/system-configs/{key} 单个查询 | system-config/App 查询系统配置#单个 key 查询 | api-spec.json#/paths/~1api~1app~1system-configs~1{key}/get | add-system-config | IT | `test-evidence/add-harmony-os-llm-popup/TC-system-config-IT-009/` | ✅ |
| TC-system-config-IT-014 | 预置 harmony_os_llm_popup 配置默认存在且 value 以 JSON 原值返回 | system-config/系统配置数据模型#预置 harmony_os_llm_popup 配置默认存在且 value 以 JSON 原值返回 | api-spec.json#/paths/~1api~1admin~1system-configs~1{id}/get | add-harmony-os-llm-popup | IT | `test-evidence/add-harmony-os-llm-popup/TC-system-config-IT-014/` | ✅ |
| TC-system-config-IT-015 | PUT /{id} harmony_os_llm_popup 的 enabled 非布尔值返回 400 | system-config/后台编辑系统配置#harmony_os_llm_popup 的 enabled 非布尔值返回 400 | api-spec.json#/paths/~1api~1admin~1system-configs~1{id}/put | add-harmony-os-llm-popup | IT | `test-evidence/add-harmony-os-llm-popup/TC-system-config-IT-015/` | ✅ |
| TC-system-config-IT-016 | 编辑 harmony_os_llm_popup value 后 App 立即读到新值 | system-config/后台编辑系统配置#编辑 harmony_os_llm_popup value 后 App 立即读到新值 | api-spec.json#/paths/~1api~1admin~1system-configs~1{id}/put | add-harmony-os-llm-popup | IT | `test-evidence/add-harmony-os-llm-popup/TC-system-config-IT-016/` | ✅ |
| TC-system-config-WEB-001 | 列表页展示预置配置且无新增与删除入口 | system-config/系统配置管理页面#列表页展示预置配置且无新增与删除入口 | - | add-harmony-os-llm-popup | WEB | `test-evidence/add-harmony-os-llm-popup/TC-system-config-WEB-001/` | ✅ |
| TC-system-config-WEB-002 | 进入 ios_llm_popup 专属表单页回填并切换开关保存 | system-config/系统配置管理页面#进入 ios_llm_popup 专属表单页回填并切换开关保存 | - | add-system-config | WEB | `test-evidence/add-harmony-os-llm-popup/TC-system-config-WEB-002/` | ✅ |
| TC-system-config-WEB-003 | 编辑页名称为空时前端拦截 | system-config/系统配置管理页面#编辑页名称为空时前端拦截 | - | add-system-config | WEB | `test-evidence/add-harmony-os-llm-popup/TC-system-config-WEB-003/` | ✅ |
| TC-system-config-WEB-004 | 进入 harmony_os_llm_popup 专属表单页回填并切换 Switch 保存 | system-config/系统配置管理页面#进入 harmony_os_llm_popup 专属表单页回填并切换 Switch 保存 | - | add-harmony-os-llm-popup | WEB | `test-evidence/add-harmony-os-llm-popup/TC-system-config-WEB-004/` | ✅ |
| TC-system-config-WEB-005 | harmony_os_llm_popup 编辑页名称为空时前端拦截 | system-config/系统配置管理页面#harmony_os_llm_popup 编辑页名称为空时前端拦截 | - | add-harmony-os-llm-popup | WEB | `test-evidence/add-harmony-os-llm-popup/TC-system-config-WEB-005/` | ✅ |

## 覆盖核对

- ✅ 正反向覆盖完整，无悬空用例，状态可信

## 测试统计
- 总数：15
- ✅ 通过：15 (100.0%)
- ❌ 失败：0
- ⬜ 未测：0
