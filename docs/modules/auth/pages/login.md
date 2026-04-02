# 登录页面

## 位置

- 源码：src/pages/login/
- 路由：/login

## 功能

- 账号密码登录
- OAuth登录（phase-2）
- 记住登录状态
- 跳转注册/忘记密码

## 布局

```
+------------------+
|      Logo        |
+------------------+
|   LoginForm      |
+------------------+
|    ── 或 ──      |
+------------------+
|   OAuthPanel     |  ← phase-2
+------------------+
|  注册 | 忘记密码  |
+------------------+
```

## 组件

| 组件 | 源码 | 说明 |
|------|------|------|
| LoginForm | LoginForm.vue | 登录表单 |
| OAuthPanel | OAuthPanel.vue | OAuth按钮组（phase-2） |

## LoginForm

**状态**
- email: string
- password: string
- remember: boolean
- loading: boolean
- error: string

**事件**
- submit → 调用 authStore.login()

**验证**
- 邮箱：必填，格式
- 密码：必填，6-20位
