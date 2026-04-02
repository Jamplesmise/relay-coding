# Button 按钮

## 位置

src/components/Button.vue

## Props

| 属性 | 类型 | 默认 | 说明 |
|------|------|------|------|
| type | string | 'default' | primary/success/warning/danger |
| size | string | 'medium' | small/medium/large |
| disabled | boolean | false | 禁用 |
| loading | boolean | false | 加载中 |

## 事件

| 事件 | 说明 |
|------|------|
| click | 点击（禁用/加载时不触发） |

## 用法

```vue
<Button type="primary" :loading="submitting" @click="submit">
  提交
</Button>
```

## 被引用

- modules/auth/pages/login
