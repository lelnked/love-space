# TC-system-config-IT-015 请求/响应存证

> PUT /{id} harmony_os_llm_popup 的 enabled 非布尔值返回 400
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

## step 2 PUT 非法 value={}

```bash
curl -s -i -X PUT 'http://localhost:21423/api/admin/system-configs/019794b6-b400-7000-8000-000000000032' \
  -H "Authorization: Bearer $TOKEN" \
  -H 'Content-Type: application/json' \
  -d '{"name": "HarmonyOS LLM 弹窗开关", "value": {}}'
```

HTTP 400（Content-Type: application/json）

```json
{
 "status": 400,
 "error": "Bad Request",
 "message": "harmony_os_llm_popup 的 enabled 必须为布尔值",
 "path": "/api/admin/system-configs/019794b6-b400-7000-8000-000000000032"
}
```

## step 3 PUT 非法 value={"enabled": "yes"}

```bash
curl -s -i -X PUT 'http://localhost:21423/api/admin/system-configs/019794b6-b400-7000-8000-000000000032' \
  -H "Authorization: Bearer $TOKEN" \
  -H 'Content-Type: application/json' \
  -d '{"name": "HarmonyOS LLM 弹窗开关", "value": {"enabled": "yes"}}'
```

HTTP 400（Content-Type: application/json）

```json
{
 "status": 400,
 "error": "Bad Request",
 "message": "harmony_os_llm_popup 的 enabled 必须为布尔值",
 "path": "/api/admin/system-configs/019794b6-b400-7000-8000-000000000032"
}
```

## step 4 PUT 非法 value=true

```bash
curl -s -i -X PUT 'http://localhost:21423/api/admin/system-configs/019794b6-b400-7000-8000-000000000032' \
  -H "Authorization: Bearer $TOKEN" \
  -H 'Content-Type: application/json' \
  -d '{"name": "HarmonyOS LLM 弹窗开关", "value": true}'
```

HTTP 400（Content-Type: application/json）

```json
{
 "status": 400,
 "error": "Bad Request",
 "message": "harmony_os_llm_popup 的 enabled 必须为布尔值",
 "path": "/api/admin/system-configs/019794b6-b400-7000-8000-000000000032"
}
```
