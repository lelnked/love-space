# TC-system-config-IT-005 请求/响应存证

> PUT /{id} 编辑成功且忽略请求体 key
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

## step 2 PUT 编辑并尝试改 key

```bash
curl -s -i -X PUT 'http://localhost:21423/api/admin/system-configs/019794b6-b400-7000-8000-000000000031' \
  -H "Authorization: Bearer $TOKEN" \
  -H 'Content-Type: application/json' \
  -d '{"key": "other_key", "name": "iOS LLM 弹窗开关-改", "value": {"enabled": false}, "description": "说明-改"}'
```

HTTP 200（Content-Type: application/json）

```json
{
 "id": "019794b6-b400-7000-8000-000000000031",
 "key": "ios_llm_popup",
 "name": "iOS LLM 弹窗开关-改",
 "value": {
  "enabled": false
 },
 "description": "说明-改",
 "createdAt": "2026-11-30T03:41:48.89582Z",
 "updatedAt": "2026-11-30T03:51:07.40219013Z"
}
```

## step 3 GET 验证落库一致

```bash
curl -s -i -X GET 'http://localhost:21423/api/admin/system-configs/019794b6-b400-7000-8000-000000000031' \
  -H "Authorization: Bearer $TOKEN"
```

HTTP 200（Content-Type: application/json）

```json
{
 "id": "019794b6-b400-7000-8000-000000000031",
 "key": "ios_llm_popup",
 "name": "iOS LLM 弹窗开关-改",
 "value": {
  "enabled": false
 },
 "description": "说明-改",
 "createdAt": "2026-11-30T03:41:48.89582Z",
 "updatedAt": "2026-11-30T03:51:07.40219Z"
}
```

## step 4 PUT 恢复初始值

```bash
curl -s -i -X PUT 'http://localhost:21423/api/admin/system-configs/019794b6-b400-7000-8000-000000000031' \
  -H "Authorization: Bearer $TOKEN" \
  -H 'Content-Type: application/json' \
  -d '{"name": "iOS LLM 弹窗开关", "value": {"enabled": true}, "description": "控制 iOS 系统调用 LLM 时是否需要弹窗"}'
```

HTTP 200（Content-Type: application/json）

```json
{
 "id": "019794b6-b400-7000-8000-000000000031",
 "key": "ios_llm_popup",
 "name": "iOS LLM 弹窗开关",
 "value": {
  "enabled": true
 },
 "description": "控制 iOS 系统调用 LLM 时是否需要弹窗",
 "createdAt": "2026-11-30T03:41:48.89582Z",
 "updatedAt": "2026-11-30T03:51:07.482240154Z"
}
```
