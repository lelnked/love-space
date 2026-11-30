# TC-system-config-IT-016 请求/响应存证

> 编辑 harmony_os_llm_popup value 后 App 立即读到新值
> 环境: admin `http://localhost:21423`(test profile) / app `http://localhost:8081`
> 执行时间: 2026-11-30　执行器: api-test-runner（change add-harmony-os-llm-popup）
> 认证: admin 走 `POST /api/admin/auth/login`（fixture: admin / 8@y2eoRLyStM*UVU），JWT 记为 `$TOKEN`；app 端 `X-API-Key: $APP_API_KEY`（脱敏）。

## step 1 POST 登录取 token

```bash
curl -s -i -X POST 'http://localhost:21423/api/admin/auth/login' \
  -H 'Content-Type: application/json' \
  -d '{"username": "admin", "password": "8@y2eoRLyStM*UVU"}'
```

HTTP 200（Content-Type: application/json）

```json
{
 "token": "$TOKEN",
 "manager": {
  "id": "019794b6-b400-7000-8000-000000000001",
  "username": "admin",
  "nickname": "管理员",
  "role": "ADMIN"
 }
}
```

## step 2 admin PUT enabled=false

```bash
curl -s -i -X PUT 'http://localhost:21423/api/admin/system-configs/019794b6-b400-7000-8000-000000000032' \
  -H "Authorization: Bearer $TOKEN" \
  -H 'Content-Type: application/json' \
  -d '{"name": "HarmonyOS LLM 弹窗开关", "value": {"enabled": false}}'
```

HTTP 200（Content-Type: application/json）

```json
{
 "id": "019794b6-b400-7000-8000-000000000032",
 "key": "harmony_os_llm_popup",
 "name": "HarmonyOS LLM 弹窗开关",
 "value": {
  "enabled": false
 },
 "description": null,
 "createdAt": "2026-11-30T03:41:48.911087Z",
 "updatedAt": "2026-11-30T03:51:08.468827267Z"
}
```

## step 3 app GET harmony_os_llm_popup

```bash
curl -s -i -X GET 'http://localhost:8081/api/app/system-configs/harmony_os_llm_popup' \
  -H "X-API-Key: $APP_API_KEY"
```

HTTP 200（Content-Type: application/json）

```json
{
 "key": "harmony_os_llm_popup",
 "value": {
  "enabled": false
 }
}
```

## step 4 收尾恢复初始值

```bash
curl -s -i -X PUT 'http://localhost:21423/api/admin/system-configs/019794b6-b400-7000-8000-000000000032' \
  -H "Authorization: Bearer $TOKEN" \
  -H 'Content-Type: application/json' \
  -d '{"name": "HarmonyOS LLM 弹窗开关", "value": {"enabled": true}, "description": "控制 HarmonyOS 系统调用 LLM 时是否需要向用户展示确认弹窗"}'
```

HTTP 200（Content-Type: application/json）

```json
{
 "id": "019794b6-b400-7000-8000-000000000032",
 "key": "harmony_os_llm_popup",
 "name": "HarmonyOS LLM 弹窗开关",
 "value": {
  "enabled": true
 },
 "description": "控制 HarmonyOS 系统调用 LLM 时是否需要向用户展示确认弹窗",
 "createdAt": "2026-11-30T03:41:48.911087Z",
 "updatedAt": "2026-11-30T03:51:08.5090168Z"
}
```
