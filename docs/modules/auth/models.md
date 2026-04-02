# 认证数据模型

## User

### 数据库

| 字段 | 类型 | 约束 | 说明 |
|------|------|------|------|
| id | UUID | PK | 主键 |
| email | VARCHAR(255) | UNIQUE | 邮箱 |
| password_hash | VARCHAR(255) | NOT NULL | 密码哈希 |
| name | VARCHAR(100) | NOT NULL | 显示名称 |
| avatar | VARCHAR(500) | NULL | 头像 |
| status | ENUM | DEFAULT 'active' | 状态 |
| email_verified | BOOLEAN | DEFAULT false | 邮箱验证 |
| created_at | TIMESTAMP | NOT NULL | 创建时间 |

### TypeScript

```typescript
interface User {
  id: string
  email: string
  name: string
  avatar?: string
  status: 'active' | 'inactive' | 'locked'
  emailVerified: boolean
}
```

---

## OAuth（phase-2）

| 字段 | 类型 | 说明 |
|------|------|------|
| user_id | UUID | 关联用户 |
| provider | VARCHAR(50) | google/github |
| provider_id | VARCHAR(255) | 第三方ID |

---

## AuthState（前端）

```typescript
interface AuthState {
  token: string | null
  refreshToken: string | null
  user: User | null
  isAuthenticated: boolean
  loading: boolean
}

interface AuthActions {
  login(email: string, password: string): Promise<void>
  logout(): Promise<void>
  refresh(): Promise<void>
  loadFromStorage(): void
}
```
