# Phase 1 - 基础认证

## 目标

实现账号密码登录和Token管理，完成认证基础设施。

## 范围

### ✅ 包含
- 登录页面
- 登录接口
- Token存储和刷新
- AuthStore状态管理

### ❌ 排除
- 注册（phase-2）
- OAuth（phase-2）
- 密码重置（phase-3）

## 数据模型

### User

| 字段 | 类型 | 说明 |
|------|------|------|
| id | UUID | 主键 |
| email | VARCHAR(255) | 邮箱（唯一） |
| password_hash | VARCHAR(255) | 密码哈希 |
| name | VARCHAR(100) | 显示名称 |
| status | ENUM | active/inactive/locked |

### AuthState（前端）

```typescript
interface AuthState {
  token: string | null
  refreshToken: string | null
  user: User | null
  isAuthenticated: boolean
}
```

## 核心流程

```
登录页输入 → 调用/auth/login → 返回Token
    ↓
存储Token到Store + localStorage
    ↓
跳转Dashboard
```

```
请求拦截 → Token即将过期? → 调用/auth/refresh
    ↓
成功: 更新Token继续
失败: 跳转登录页
```

## 验收标准

- [ ] 登录成功跳转Dashboard
- [ ] 登录失败显示错误
- [ ] Token过期自动刷新
- [ ] 刷新失败跳转登录
- [ ] 刷新页面保持登录状态

## 临时修改

```
2024-01-15 fix: 修复Token过期判断逻辑 → auth.ts
2024-01-16 tweak: 调整登录表单间距 → LoginForm.vue
```
