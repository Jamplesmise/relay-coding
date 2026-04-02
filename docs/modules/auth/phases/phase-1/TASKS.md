# Phase 1 任务列表

## 总览

| ID | 任务 | 优先级 | 状态 |
|----|------|--------|------|
| T1 | 登录页面UI | P0 | ✅ |
| T2 | 登录API封装 | P0 | 🔄 |
| T3 | AuthStore | P0 | ⬜ |
| T4 | Token刷新 | P0 | ⬜ |
| T5 | 请求拦截器 | P1 | ⬜ |

## P0 必须完成

### T1 登录页面UI ✅
- [x] 页面布局
- [x] LoginForm组件
- [x] 表单验证
- [x] 错误提示

### T2 登录API封装 🔄
- [x] auth.ts 基础结构
- [ ] login() 方法
- [ ] 错误处理

### T3 AuthStore ⬜
- [ ] 状态定义
- [ ] login action
- [ ] logout action
- [ ] 持久化

### T4 Token刷新 ⬜
- [ ] refresh() 方法
- [ ] 过期检测
- [ ] 自动刷新

## P1 重要

### T5 请求拦截器 ⬜
- [ ] 添加Token到header
- [ ] 401处理
- [ ] 刷新重试

## 状态说明

⬜待开始 🔄进行中 ✅完成 ⏸️阻塞
