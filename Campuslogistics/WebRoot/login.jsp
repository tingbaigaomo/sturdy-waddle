<%@ page language="java" pageEncoding="utf-8"%>
<%
    String path = request.getContextPath();
    String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>
<!DOCTYPE html>
<html lang="zh-cn">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <meta name="renderer" content="webkit">
    <title>校园快递物流管理系统</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <style>
        :root {
            --deep-blue: #0a1628;
            --navy: #0f2444;
            --royal: #1a3a6b;
            --ocean: #1e5799;
            --sky: #2980b9;
            --cyan: #00b4d8;
            --gold: #f0c060;
            --soft-gold: #f7dc8c;
            --white-soft: #e8edf3;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            min-height: 100vh;
            background: var(--deep-blue);
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Noto Sans SC", "PingFang SC", "Microsoft YaHei", sans-serif;
            padding: 20px;
            overflow: hidden;
        }

        /* ===== 星空粒子背景 ===== */
        .stars-container {
            position: fixed;
            top: 0; left: 0; width: 100%; height: 100%;
            pointer-events: none; z-index: 0;
        }
        .star {
            position: absolute;
            background: white;
            border-radius: 50%;
            animation: twinkle var(--dur) ease-in-out infinite;
            animation-delay: var(--delay);
            opacity: 0;
        }
        @keyframes twinkle {
            0%, 100% { opacity: 0.15; transform: scale(0.8); }
            50% { opacity: 0.9; transform: scale(1.3); }
        }

        /* ===== 浮动几何装饰 ===== */
        .geo-shapes { position: fixed; top: 0; left: 0; width: 100%; height: 100%; pointer-events: none; z-index: 0; }
        .geo {
            position: absolute;
            border-radius: var(--radius, 30%);
            animation: floatGeo var(--float-dur, 18s) ease-in-out infinite;
            animation-delay: var(--float-delay, 0s);
            opacity: 0.12;
            filter: blur(0.5px);
        }
        .geo-1 {
            width: 280px; height: 280px;
            background: radial-gradient(circle, #3a7bd5, #00b4d8);
            top: -80px; right: -60px;
            --radius: 40% 60% 55% 45% / 45% 40% 60% 55%;
        }
        .geo-2 {
            width: 350px; height: 350px;
            background: radial-gradient(circle, #6c5ce7, #a855f7);
            bottom: -120px; left: -100px;
            --radius: 55% 45% 40% 60% / 60% 50% 50% 40%;
        }
        .geo-3 {
            width: 200px; height: 200px;
            background: radial-gradient(circle, #f0c060, #e17055);
            top: 40%; left: -40px;
            --radius: 35% 65% 60% 40% / 50% 35% 65% 50%;
        }
        .geo-4 {
            width: 160px; height: 160px;
            background: radial-gradient(circle, #00b4d8, #48cae4);
            bottom: 20%; right: -30px;
            --radius: 50% 50% 40% 60% / 45% 55% 50% 50%;
        }
        .geo-5 {
            width: 240px; height: 240px;
            background: radial-gradient(circle, #3a7bd5, #1e3a6b);
            top: -40px; left: 50%;
            --radius: 60% 40% 45% 55% / 40% 60% 55% 45%;
        }
        @keyframes floatGeo {
            0%, 100% { transform: translate(0, 0) rotate(0deg) scale(1); }
            25% { transform: translate(25px, -20px) rotate(3deg) scale(1.08); }
            50% { transform: translate(-15px, 18px) rotate(-2deg) scale(0.95); }
            75% { transform: translate(20px, 10px) rotate(1deg) scale(1.04); }
        }

        /* ===== 网格纹理叠加 ===== */
        .grid-overlay {
            position: fixed; top: 0; left: 0; width: 100%; height: 100%;
            pointer-events: none; z-index: 0; opacity: 0.03;
            background-image:
                linear-gradient(rgba(255,255,255,0.5) 1px, transparent 1px),
                linear-gradient(90deg, rgba(255,255,255,0.5) 1px, transparent 1px);
            background-size: 50px 50px;
        }

        /* ===== 光晕装饰 ===== */
        .glow-orb {
            position: fixed; pointer-events: none; z-index: 0;
            border-radius: 50%; filter: blur(80px); opacity: 0.18;
        }
        .glow-orb-1 {
            width: 400px; height: 400px;
            background: radial-gradient(circle, #3a7bd5, transparent 70%);
            top: -100px; left: -100px;
            animation: glowPulse 6s ease-in-out infinite;
        }
        .glow-orb-2 {
            width: 350px; height: 350px;
            background: radial-gradient(circle, #a855f7, transparent 70%);
            bottom: -80px; right: -80px;
            animation: glowPulse 8s ease-in-out 2s infinite;
        }
        .glow-orb-3 {
            width: 250px; height: 250px;
            background: radial-gradient(circle, #f0c060, transparent 70%);
            top: 50%; left: 50%;
            animation: glowPulse 7s ease-in-out 4s infinite;
        }
        @keyframes glowPulse {
            0%, 100% { opacity: 0.12; transform: scale(1); }
            50% { opacity: 0.25; transform: scale(1.2); }
        }

        /* ===== 登录卡片容器 ===== */
        .login-wrapper {
            width: 100%;
            max-width: 430px;
            position: relative;
            z-index: 10;
            animation: cardEntry 0.8s cubic-bezier(0.16, 1, 0.3, 1);
        }
        @keyframes cardEntry {
            from { opacity: 0; transform: translateY(40px) scale(0.95); filter: blur(8px); }
            to { opacity: 1; transform: translateY(0) scale(1); filter: blur(0); }
        }

        /* ===== 卡片外围发光环 ===== */
        .card-aura {
            position: absolute;
            inset: -3px;
            border-radius: 20px;
            background: linear-gradient(135deg,
                var(--cyan), var(--sky), var(--gold), var(--cyan),
                var(--sky), var(--gold), var(--cyan));
            background-size: 300% 300%;
            animation: auraSpin 8s linear infinite;
            filter: blur(12px);
            opacity: 0.5;
            z-index: -1;
        }
        @keyframes auraSpin {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* ===== 主卡片 ===== */
        .login-card {
            background: rgba(15, 30, 55, 0.85);
            backdrop-filter: blur(24px);
            -webkit-backdrop-filter: blur(24px);
            border-radius: 18px;
            border: 1px solid rgba(255,255,255,0.12);
            box-shadow:
                0 0 0 1px rgba(255,255,255,0.05) inset,
                0 30px 80px rgba(0,0,0,0.5),
                0 0 60px rgba(30, 87, 153, 0.15);
            overflow: hidden;
        }

        /* ===== 卡片顶部装饰条 ===== */
        .card-top-stripe {
            height: 3px;
            background: linear-gradient(90deg,
                transparent, var(--cyan), var(--sky), var(--gold),
                var(--sky), var(--cyan), transparent);
            animation: stripeShimmer 4s ease-in-out infinite;
        }
        @keyframes stripeShimmer {
            0%, 100% { opacity: 0.7; }
            50% { opacity: 1; }
        }

        /* ===== 头部区域 ===== */
        .login-header {
            padding: 38px 32px 10px;
            text-align: center;
            position: relative;
        }

        /* 图标外围多层环 */
        .icon-stage {
            position: relative;
            display: inline-block;
            margin-bottom: 16px;
        }
        .icon-ring {
            position: absolute;
            border-radius: 50%;
            top: 50%; left: 50%; transform: translate(-50%, -50%);
            border: 1.5px solid transparent;
        }
        .icon-ring-1 {
            width: 90px; height: 90px;
            border-color: rgba(0, 180, 216, 0.3);
            animation: ringSpin 8s linear infinite;
        }
        .icon-ring-2 {
            width: 110px; height: 110px;
            border-color: rgba(240, 192, 96, 0.2);
            animation: ringSpin 12s linear infinite reverse;
        }
        .icon-ring-3 {
            width: 130px; height: 130px;
            border-color: rgba(30, 87, 153, 0.25);
            border-style: dashed;
            animation: ringSpin 16s linear infinite;
        }
        @keyframes ringSpin {
            from { transform: translate(-50%, -50%) rotate(0deg); }
            to { transform: translate(-50%, -50%) rotate(360deg); }
        }

        .icon-core {
            width: 66px; height: 66px;
            background: linear-gradient(135deg, rgba(0,180,216,0.2), rgba(30,87,153,0.3));
            border-radius: 16px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
            color: var(--cyan);
            position: relative;
            z-index: 2;
            border: 1px solid rgba(0,180,216,0.35);
            box-shadow: 0 0 24px rgba(0,180,216,0.2), 0 0 0 6px rgba(0,180,216,0.05);
        }

        .login-header h3 {
            font-size: 21px;
            font-weight: 700;
            letter-spacing: 1px;
            margin: 0 0 6px;
            background: linear-gradient(135deg, #e0eaf5, #a0c4e8, #f0c060);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .login-header .subtitle {
            font-size: 11px;
            letter-spacing: 2px;
            text-transform: uppercase;
            color: rgba(180,200,230,0.6);
            margin: 0;
        }

        /* ===== 分隔线 ===== */
        .divider-ornament {
            display: flex; align-items: center; gap: 12px;
            padding: 10px 32px 0;
        }
        .divider-ornament .line { flex: 1; height: 1px; background: linear-gradient(90deg, transparent, rgba(255,255,255,0.1), transparent); }
        .divider-ornament .diamond {
            width: 6px; height: 6px;
            background: rgba(240,192,96,0.5);
            transform: rotate(45deg);
            flex-shrink: 0;
        }

        /* ===== 表单区域 ===== */
        .login-body { padding: 24px 32px 10px; }

        .field-group { margin-bottom: 18px; position: relative; }

        .field-label {
            display: block;
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            color: rgba(180,200,230,0.7);
            margin-bottom: 7px;
        }

        .input-wrap {
            position: relative;
            display: flex;
            align-items: center;
        }

        .input-wrap .input-icon {
            position: absolute;
            left: 16px;
            font-size: 15px;
            color: rgba(180,200,230,0.4);
            z-index: 5;
            transition: all 0.3s;
            pointer-events: none;
        }

        .input-wrap input,
        .input-wrap select {
            width: 100%;
            height: 48px;
            padding: 0 16px 0 44px;
            background: rgba(255,255,255,0.05);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 10px;
            color: #e0eaf5;
            font-size: 14px;
            outline: none;
            transition: all 0.3s;
        }
        .input-wrap select {
            appearance: none;
            cursor: pointer;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 12 12'%3E%3Cpath fill='%236688aa' d='M6 8L1 3h10z'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 16px center;
            padding-right: 36px;
        }
        .input-wrap select option {
            background: #0f1e37;
            color: #e0eaf5;
        }

        .input-wrap .focus-border {
            position: absolute;
            bottom: 0; left: 12px; right: 12px;
            height: 1.5px;
            background: linear-gradient(90deg, var(--cyan), var(--sky), var(--gold));
            transform: scaleX(0);
            transition: transform 0.35s;
            border-radius: 0 0 10px 10px;
        }
        .input-wrap:focus-within .focus-border {
            transform: scaleX(1);
        }
        .input-wrap:focus-within .input-icon {
            color: var(--cyan);
            filter: drop-shadow(0 0 6px rgba(0,180,216,0.5));
        }
        .input-wrap:focus-within input {
            border-color: rgba(0,180,216,0.3);
            box-shadow: 0 0 20px rgba(0,180,216,0.08), 0 0 0 3px rgba(0,180,216,0.04);
            background: rgba(255,255,255,0.08);
        }
        .input-wrap:focus-within select {
            border-color: rgba(0,180,216,0.3);
            box-shadow: 0 0 20px rgba(0,180,216,0.08), 0 0 0 3px rgba(0,180,216,0.04);
            background: rgba(255,255,255,0.08);
        }

        input:-webkit-autofill {
            -webkit-box-shadow: 0 0 0 30px #0f1e37 inset !important;
            -webkit-text-fill-color: #e0eaf5 !important;
        }

        /* ===== 错误消息 ===== */
        .error-msg {
            background: rgba(220,38,38,0.12);
            border: 1px solid rgba(220,38,38,0.25);
            border-radius: 8px;
            padding: 11px 16px;
            color: #fca5a5;
            font-size: 13px;
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 8px;
            animation: shake 0.5s ease-out;
        }
        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            20% { transform: translateX(-6px); }
            40% { transform: translateX(6px); }
            60% { transform: translateX(-4px); }
            80% { transform: translateX(4px); }
        }

        /* ===== 登录按钮 ===== */
        .btn-login-wrap { padding: 10px 32px 24px; }

        .btn-login {
            width: 100%;
            height: 50px;
            border-radius: 12px;
            font-size: 15px;
            font-weight: 700;
            letter-spacing: 2px;
            border: none;
            cursor: pointer;
            color: #fff;
            position: relative;
            overflow: hidden;
            background: linear-gradient(135deg, #1e5799, #2980b9, #1e5799);
            background-size: 200% 100%;
            transition: all 0.35s;
            box-shadow: 0 4px 24px rgba(30,87,153,0.35);
        }
        .btn-login::before {
            content: '';
            position: absolute;
            inset: 0;
            background: linear-gradient(135deg, transparent 30%, rgba(255,255,255,0.08) 50%, transparent 70%);
            transform: translateX(-100%);
            transition: transform 0.6s;
        }
        .btn-login:hover {
            background-position: 100% 0;
            transform: translateY(-2px);
            box-shadow: 0 8px 32px rgba(30,87,153,0.5), 0 0 40px rgba(0,180,216,0.2);
        }
        .btn-login:hover::before { transform: translateX(100%); }
        .btn-login:active { transform: translateY(0); }

        /* ===== 底部链接 ===== */
        .login-footer {
            text-align: center;
            padding: 0 32px 28px;
            font-size: 13px;
            color: rgba(180,200,230,0.4);
        }
        .login-footer a {
            color: var(--cyan);
            text-decoration: none;
            font-weight: 600;
            letter-spacing: 0.5px;
            transition: all 0.3s;
            position: relative;
        }
        .login-footer a::after {
            content: '';
            position: absolute;
            bottom: -2px; left: 0; width: 100%; height: 1px;
            background: var(--cyan);
            transform: scaleX(0);
            transition: transform 0.3s;
        }
        .login-footer a:hover { color: #48cae4; text-shadow: 0 0 12px rgba(0,180,216,0.4); }
        .login-footer a:hover::after { transform: scaleX(1); }

        /* ===== 响应式 ===== */
        @media (max-width: 480px) {
            .login-wrapper { max-width: 100%; }
            .login-header { padding: 28px 20px 8px; }
            .login-body { padding: 18px 20px 6px; }
            .btn-login-wrap { padding: 6px 20px 20px; }
            .login-footer { padding: 0 20px 22px; }
            .icon-ring-1 { width: 70px; height: 70px; }
            .icon-ring-2 { width: 86px; height: 86px; }
            .icon-ring-3 { width: 102px; height: 102px; }
            .icon-core { width: 52px; height: 52px; font-size: 24px; border-radius: 13px; }
        }
    </style>
</head>
<body>

    <!-- 星空粒子 -->
    <div class="stars-container" id="stars"></div>

    <!-- 浮动几何装饰 -->
    <div class="geo-shapes">
        <div class="geo geo-1" style="--float-dur: 20s; --float-delay: 0s;"></div>
        <div class="geo geo-2" style="--float-dur: 24s; --float-delay: -5s;"></div>
        <div class="geo geo-3" style="--float-dur: 18s; --float-delay: -10s;"></div>
        <div class="geo geo-4" style="--float-dur: 22s; --float-delay: -3s;"></div>
        <div class="geo geo-5" style="--float-dur: 26s; --float-delay: -8s;"></div>
    </div>

    <!-- 光晕 -->
    <div class="glow-orb glow-orb-1"></div>
    <div class="glow-orb glow-orb-2"></div>
    <div class="glow-orb glow-orb-3"></div>

    <!-- 网格 -->
    <div class="grid-overlay"></div>

    <!-- 卡片 -->
    <div class="login-wrapper">
        <div class="card-aura"></div>
        <div class="login-card">
            <div class="card-top-stripe"></div>

            <div class="login-header">
                <div class="icon-stage">
                    <div class="icon-ring icon-ring-1"></div>
                    <div class="icon-ring icon-ring-2"></div>
                    <div class="icon-ring icon-ring-3"></div>
                    <div class="icon-core">
                        <i class="bi bi-truck"></i>
                    </div>
                </div>
                <h3>校园快递物流管理系统</h3>
                <p class="subtitle">Campus Express Logistics</p>
            </div>

            <div class="divider-ornament">
                <span class="line"></span><span class="diamond"></span><span class="line"></span>
            </div>

            <form action="<%=path%>/login.action" name="ThisForm" method="post">
                <div class="login-body">
                    <% if (request.getAttribute("msg") != null) { %>
                    <div class="error-msg">
                        <i class="bi bi-exclamation-triangle-fill"></i>
                        <%=request.getAttribute("msg")%>
                    </div>
                    <% } %>

                    <div class="field-group">
                        <label class="field-label">账号</label>
                        <div class="input-wrap">
                            <i class="bi bi-person input-icon"></i>
                            <input type="text" name="userName" placeholder="请输入登录账号" required autofocus>
                            <span class="focus-border"></span>
                        </div>
                    </div>

                    <div class="field-group">
                        <label class="field-label">密码</label>
                        <div class="input-wrap">
                            <i class="bi bi-lock input-icon"></i>
                            <input type="password" name="userPw" placeholder="请输入登录密码" required>
                            <span class="focus-border"></span>
                        </div>
                    </div>

                    <div class="field-group">
                        <label class="field-label">身份</label>
                        <div class="input-wrap">
                            <i class="bi bi-person-badge input-icon"></i>
                            <select name="userType">
                                <option value="0">管理员</option>
                                <option value="1">快递员</option>
                                <option value="2">用户</option>
                            </select>
                            <span class="focus-border"></span>
                        </div>
                    </div>
                </div>

                <div class="btn-login-wrap">
                    <button type="submit" class="btn-login">登 录 系 统</button>
                </div>
            </form>

            <div class="login-footer">
                还没有账号？<a href="<%=path%>/reg.jsp">立即注册</a>
            </div>
        </div>
    </div>

    <script>
        // 生成星空粒子
        (function() {
            var container = document.getElementById('stars');
            var count = 80;
            var frag = document.createDocumentFragment();
            for (var i = 0; i < count; i++) {
                var s = document.createElement('div');
                s.className = 'star';
                var size = Math.random() * 2.5 + 0.8;
                s.style.cssText =
                    'width:' + size + 'px;' +
                    'height:' + size + 'px;' +
                    'top:' + (Math.random() * 100) + '%;' +
                    'left:' + (Math.random() * 100) + '%;' +
                    '--dur:' + (Math.random() * 3 + 2) + 's;' +
                    '--delay:' + (Math.random() * 5) + 's;';
                frag.appendChild(s);
            }
            container.appendChild(frag);
        })();
    </script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
