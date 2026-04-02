# 认证接口

## 源码

src/api/auth.ts

## 接口列表

| 方法 | 路径 | 功能 | 阶段 |
|------|------|------|------|
| POST | /auth/login | 登录 | phase-1 |
| POST | /auth/refresh | 刷新Token | phase-1 |
| POST | /auth/logout | 登出 | phase-1 |
| POST | /auth/register | 注册 | phase-2 |
| GET | /auth/oauth/:provider | OAuth | phase-2 |

---

## POST /auth/login

**请求**
```json
{
  "email": "string",
  "password": "string",
  "remember": "boolean"
}
```

**响应**
```json
{
  "code": 0,
  "data": {
    "token": "string",
    "refreshToken": "string",
    "expiresIn": 3600,
    "user": { "id", "email", "name" }
  }
}
```

---

## POST /auth/refresh

**请求**
```json
{ "refreshToken": "string" }
```

**响应**
```json
{
  "code": 0,
  "data": { "token": "string", "expiresIn": 3600 }
}
```

---

## 错误码

| 码 | 说明 |
|----|------|
| 1001 | 用户不存在 |
| 1002 | 密码错误 |
| 1003 | 账号锁定 |
| 1005 | Token过期 |
