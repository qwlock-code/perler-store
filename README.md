# Perler 拼豆商店 - Vercel 版

一个基于 Next.js + Stripe 的虚拟产品商店，零成本部署在 Vercel。

## 🚀 快速开始

### 1. 安装依赖

```bash
npm install
```

### 2. 配置环境变量

复制 `.env.example` 为 `.env.local`：

```bash
NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY=pk_test_xxx
STRIPE_SECRET_KEY=sk_test_xxx
NEXT_PUBLIC_SITE_URL=http://localhost:3000
```

### 3. 启动开发服务器

```bash
npm run dev
```

访问 http://localhost:3000

## 📦 部署到 Vercel

### 方法一：一键部署（推荐）

1. 将代码推送到 GitHub
2. 访问 https://vercel.com
3. 点击 "New Project"
4. 导入你的 GitHub 仓库
5. 添加环境变量
6. 点击 "Deploy"

### 方法二：使用 Vercel CLI

```bash
npm install -g vercel
vercel login
vercel --prod
```

## 💰 接入 Stripe 支付

1. 注册 https://stripe.com
2. 获取 API 密钥
3. 创建 Product 和 Price
4. 实现结账逻辑

## 📁 项目结构

```
├── app/
│   ├── layout.tsx      # 根布局
│   ├── page.tsx        # 首页
│   ├── products/
│   │   ├── page.tsx    # 产品列表
│   │   └── [id]/
│   │ └── page.tsx # 产品详情
│   └── globals.css     # 全局样式
├── components/         # React 组件
├── lib/ # 工具函数
├── public/            # 静态资源
└── package.json       # 依赖配置
```

## 🎨 自定义

### 修改产品信息

编辑 `app/page.tsx` 中的 `products` 数组：

```typescript
const products = [
  {
    id: 1,
    name: '你的产品名称',
    price: 9.99,
    image: '/images/your-product.png',
    description: '产品描述',
  },
]
```

### 更换主题色

编辑 `tailwind.config.js`：

```javascript
theme: {
  extend: {
    colors: {
      primary: '#你的颜色',
    }
  }
}
```

## 📊 添加分析

### Google Analytics

在 `app/layout.tsx`中添加 GA 脚本：

```tsx
<script
  async
  src={`https://www.googletagmanager.com/gtag/js?id=${GA_ID}`}
/>
```

## 🔧 故障排查

### 构建失败

```bash
# 清除缓存
rm -rf .next
npm run build
```

### Stripe 支付不工作

1. 检查 API 密钥是否正确
2. 确认使用测试密钥进行测试
3. 查看浏览器控制台错误

## 📝 License

MIT
