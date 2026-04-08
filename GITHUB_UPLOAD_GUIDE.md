# GitHub 仓库上传与 Vercel 部署指南

## ✅ 已完成步骤

1. ✅ GitHub 仓库已创建：**https://github.com/qwlock-code/perler-store**
2. ✅ 项目代码已准备就绪：当前目录 (`vercel-store`) 包含所有必要文件

## 📤 步骤 1：上传代码到 GitHub

### 方法 A：使用 GitHub网页界面（推荐）

1. **打开仓库上传页面**
   - 访问：https://github.com/qwlock-code/perler-store/upload/main
   - 或进入仓库后点击 "Add file" → "Upload files"

2. **选择文件**
   -点击页面上的 **"Choose your files"** 按钮
   - 或者直接将整个 `vercel-store` 文件夹拖放到页面上

3. **选择哪些文件**
   ```
   vercel-store/
   ├── .gitignore
   ├── README.md
   ├── DEPLOY.md
   ├── app/              # 整个文件夹
   ├── components/       # 整个文件夹
   ├── lib/             # 整个文件夹
   ├── public/          # 整个文件夹
   ├── next.config.js
   ├── package.json
   ├── tsconfig.json
   ├── tailwind.config.js
   └── postcss.config.js
   ```

4. **填写提交信息**
   - Commit summary: `Initial commit: Vercel store project`
   - 选择："Commit directly to the main branch"
   - 点击 **"Commit changes"**

### 方法 B：使用 Git 命令行（如果你熟悉 Git）

```bash
# 进入项目目录
cd D:\AI\perler-global-platform\vercel-store

# 初始化 git 仓库
git init

# 添加所有文件
git add .

# 提交
git commit -m "Initial commit: Vercel store project"

# 添加远程仓库（替换为你的 GitHub 用户名）
git remote add origin https://github.com/qwlock-code/perler-store.git

# 推送到 GitHub
git push -u origin main
```

## 🚀 步骤 2：部署到 Vercel

### 方法 A：Vercel 一键部署（最简单）

1. **访问 Vercel**
   - 打开：https://vercel.com/new
   - 使用你的 GitHub 账号登录

2. **导入项目**
   - 点击 "Import Git Repository"
   - 找到并选择 `perler-store` 仓库
   - 点击 "Import"

3. **配置项目**
   - Framework Preset: **Next.js** (会自动识别)
   - Root Directory: 保持默认 `/`
   - Build Command: 保持默认 `next build`
   - Output Directory: 保持默认 `.next`

4. **环境变量配置**
   
   点击 "Environment Variables"添加以下变量：
   
   | Name | Value |
   |------|-------|
   | `NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY` | 你的 Stripe 公钥 |
   | `STRIPE_SECRET_KEY` | 你的 Stripe 私钥 |
   | `STRIPE_WEBHOOK_SECRET` | Stripe Webhook 密钥（可选） |
   | `NEXT_PUBLIC_SITE_URL` | `https://your-project.vercel.app` |

5. **点击 Deploy**
   - 等待 2-3 分钟
   - 部署成功后会显示预览链接

### 方法 B：使用 Vercel CLI（高级用户）

```bash
# 安装 Vercel CLI
npm install -g vercel

# 进入项目目录
cd D:\AI\perler-global-platform\vercel-store

# 登录 Vercel
vercel login

# 部署
vercel --prod
```

## 🔧 步骤 3：配置支付功能

### 获取 Stripe API 密钥

1. **注册 Stripe**
   - 访问：https://dashboard.stripe.com/register
   - 使用邮箱注册账号

2. **获取测试密钥**
   - 进入 Dashboard → Developers → API keys
   - 复制以下密钥：
     - Publishable key (以 `pk_test_` 开头)
     - Secret key (以 `sk_test_` 开头)

3. **配置到 Vercel**
   - 在 Vercel 项目设置中添加环境变量
   - 或使用 Vercel CLI：
   ```bash
   vercel env add NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY
   vercel env add STRIPE_SECRET_KEY
   ```

### 配置 Stripe Webhook（可选）

1. 在 Stripe Dashboard 添加 webhook endpoint:
   ```
   https://your-project.vercel.app/api/webhooks/stripe
   ```

2. 选择事件：
   - `checkout.session.completed`
   - `payment_intent.succeeded`

3. 获取 Webhook 密钥并添加到 Vercel环境变量

## ✅ 验证部署成功

1. **访问网站**
   - 打开 Vercel 提供的域名（如：https://perler-store.vercel.app）
   - 检查首页是否正常显示

2. **测试产品页面**
   -访问 `/products` 查看产品列表
   - 点击任意产品查看详情

3. **测试购物车**
   - 添加商品到购物车
   - 点击 "Checkout"测试支付流程

4. **检查控制台**
   - 按 F12 打开开发者工具
   -查看 Console 是否有错误

## 🎯 下一步行动

### 立即可做：
1. 按照上述步骤上传代码到 GitHub
2. 在 Vercel 上部署项目
3. 配置 Stripe 测试环境

### 后续优化：
- [ ] 上传真实产品图片和描述
- [ ] 配置自定义域名
- [ ] 设置生产环境 Stripe 账户
- [ ] 添加更多支付选项（PayPal、支付宝等）
- [ ] 配置邮件通知功能
- [ ] 添加分析工具（Google Analytics）

## 📞 需要帮助？

如果遇到问题：
1. 检查 Vercel 部署日志（Dashboard → Deployments → 点击查看）
2. 查看浏览器控制台错误信息
3. 确认环境变量配置正确

---

**项目信息**
- GitHub 仓库：https://github.com/qwlock-code/perler-store
- 技术栈：Next.js 14 + TypeScript + Tailwind CSS + Stripe
- 部署平台：Vercel（零成本自动部署）
