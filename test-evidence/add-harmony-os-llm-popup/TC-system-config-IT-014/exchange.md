# TC-system-config-IT-014 请求/响应存证

> 预置 harmony_os_llm_popup 配置默认存在且 value 以 JSON 原值返回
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

## step 2 GET page 查 harmony_os_llm_popup

```bash
curl -s -i -X GET 'http://localhost:21423/api/admin/system-configs/page?keyword=harmony_os_llm_popup&page=1&size=20' \
  -H "Authorization: Bearer $TOKEN"
```

HTTP 200（Content-Type: application/json）

```json
{
 "content": [
  {
   "id": "019794b6-b400-7000-8000-000000000032",
   "key": "harmony_os_llm_popup",
   "name": "HarmonyOS LLM 弹窗开关",
   "value": {
    "enabled": true
   },
   "description": "控制 HarmonyOS 系统调用 LLM 时是否需要向用户展示确认弹窗",
   "createdAt": "2026-11-30T03:41:48.911087Z",
   "updatedAt": "2026-11-30T03:42:02.257444Z"
  }
 ],
 "page": 1,
 "size": 20,
 "totalElements": 1,
 "totalPages": 1
}
```

## step 3 GET 详情

```bash
curl -s -i -X GET 'http://localhost:21423/api/admin/system-configs/019794b6-b400-7000-8000-000000000032' \
  -H "Authorization: Bearer $TOKEN"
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
 "updatedAt": "2026-11-30T03:42:02.257444Z"
}
```
