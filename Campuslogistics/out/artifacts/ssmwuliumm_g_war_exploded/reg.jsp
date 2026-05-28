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
    <title>用户注册 - 校园快递物流管理系统</title>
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
            overflow-x: hidden;
        }

        /* ===== 星空粒子 ===== */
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
            0%, 100% { opacity: 0.12; transform: scale(0.8); }
            50% { opacity: 0.85; transform: scale(1.3); }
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
            width: 300px; height: 300px;
            background: radial-gradient(circle, #6c5ce7, #a855f7);
            top: -90px; right: -70px;
            --radius: 40% 60% 55% 45% / 45% 40% 60% 55%;
        }
        .geo-2 {
            width: 380px; height: 380px;
            background: radial-gradient(circle, #3a7bd5, #00b4d8);
            bottom: -130px; left: -110px;
            --radius: 55% 45% 40% 60% / 60% 50% 50% 40%;
        }
        .geo-3 {
            width: 180px; height: 180px;
            background: radial-gradient(circle, #f0c060, #e17055);
            top: 35%; left: -50px;
            --radius: 35% 65% 60% 40% / 50% 35% 65% 50%;
        }
        .geo-4 {
            width: 220px; height: 220px;
            background: radial-gradient(circle, #00b4d8, #48cae4);
            bottom: 15%; right: -40px;
            --radius: 50% 50% 40% 60% / 45% 55% 50% 50%;
        }
        @keyframes floatGeo {
            0%, 100% { transform: translate(0, 0) rotate(0deg) scale(1); }
            25% { transform: translate(30px, -25px) rotate(4deg) scale(1.08); }
            50% { transform: translate(-18px, 20px) rotate(-2deg) scale(0.94); }
            75% { transform: translate(22px, 12px) rotate(1.5deg) scale(1.05); }
        }

        /* ===== 网格纹理 ===== */
        .grid-overlay {
            position: fixed; top: 0; left: 0; width: 100%; height: 100%;
            pointer-events: none; z-index: 0; opacity: 0.025;
            background-image:
                linear-gradient(rgba(255,255,255,0.5) 1px, transparent 1px),
                linear-gradient(90deg, rgba(255,255,255,0.5) 1px, transparent 1px);
            background-size: 50px 50px;
        }

        /* ===== 光晕 ===== */
        .glow-orb {
            position: fixed; pointer-events: none; z-index: 0;
            border-radius: 50%; filter: blur(90px); opacity: 0.15;
        }
        .glow-orb-1 {
            width: 450px; height: 450px;
            background: radial-gradient(circle, #6c5ce7, transparent 70%);
            top: -120px; right: -120px;
            animation: glowPulse 7s ease-in-out infinite;
        }
        .glow-orb-2 {
            width: 400px; height: 400px;
            background: radial-gradient(circle, #3a7bd5, transparent 70%);
            bottom: -100px; left: -100px;
            animation: glowPulse 9s ease-in-out 3s infinite;
        }
        @keyframes glowPulse {
            0%, 100% { opacity: 0.10; transform: scale(1); }
            50% { opacity: 0.22; transform: scale(1.25); }
        }

        /* ===== 卡片容器 ===== */
        .reg-wrapper {
            width: 100%;
            max-width: 580px;
            position: relative;
            z-index: 10;
            animation: cardEntry 0.8s cubic-bezier(0.16, 1, 0.3, 1);
        }
        @keyframes cardEntry {
            from { opacity: 0; transform: translateY(40px) scale(0.95); filter: blur(8px); }
            to { opacity: 1; transform: translateY(0) scale(1); filter: blur(0); }
        }

        /* 卡片外发光环 */
        .card-aura {
            position: absolute;
            inset: -3px;
            border-radius: 20px;
            background: linear-gradient(135deg,
                #6c5ce7, var(--cyan), #a855f7, var(--gold),
                #6c5ce7, var(--cyan), #a855f7);
            background-size: 300% 300%;
            animation: auraSpin 10s linear infinite;
            filter: blur(14px);
            opacity: 0.45;
            z-index: -1;
        }
        @keyframes auraSpin {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* 主卡片 */
        .reg-card {
            background: rgba(15, 30, 55, 0.85);
            backdrop-filter: blur(24px);
            -webkit-backdrop-filter: blur(24px);
            border-radius: 18px;
            border: 1px solid rgba(255,255,255,0.12);
            box-shadow:
                0 0 0 1px rgba(255,255,255,0.05) inset,
                0 30px 80px rgba(0,0,0,0.5),
                0 0 60px rgba(108, 92, 231, 0.15);
            overflow: hidden;
        }

        /* 顶部装饰条 */
        .card-top-stripe {
            height: 3px;
            background: linear-gradient(90deg,
                transparent, #6c5ce7, var(--cyan), var(--gold),
                var(--cyan), #6c5ce7, transparent);
            animation: stripeShimmer 4s ease-in-out infinite;
        }
        @keyframes stripeShimmer {
            0%, 100% { opacity: 0.7; }
            50% { opacity: 1; }
        }

        /* 头部 */
        .reg-header {
            padding: 32px 32px 8px;
            text-align: center;
            position: relative;
        }
        .icon-stage {
            position: relative;
            display: inline-block;
            margin-bottom: 14px;
        }
        .icon-ring {
            position: absolute;
            border-radius: 50%;
            top: 50%; left: 50%; transform: translate(-50%, -50%);
            border: 1.5px solid transparent;
        }
        .icon-ring-1 {
            width: 82px; height: 82px;
            border-color: rgba(108, 92, 231, 0.3);
            animation: ringSpin 8s linear infinite;
        }
        .icon-ring-2 {
            width: 100px; height: 100px;
            border-color: rgba(0, 180, 216, 0.2);
            animation: ringSpin 12s linear infinite reverse;
        }
        .icon-ring-3 {
            width: 118px; height: 118px;
            border-color: rgba(240, 192, 96, 0.2);
            border-style: dashed;
            animation: ringSpin 16s linear infinite;
        }
        @keyframes ringSpin {
            from { transform: translate(-50%, -50%) rotate(0deg); }
            to { transform: translate(-50%, -50%) rotate(360deg); }
        }

        .icon-core {
            width: 60px; height: 60px;
            background: linear-gradient(135deg, rgba(108,92,231,0.2), rgba(0,180,216,0.3));
            border-radius: 15px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 26px;
            color: var(--cyan);
            position: relative;
            z-index: 2;
            border: 1px solid rgba(108,92,231,0.35);
            box-shadow: 0 0 24px rgba(108,92,231,0.2), 0 0 0 6px rgba(108,92,231,0.05);
        }
        .reg-header h4 {
            font-size: 19px;
            font-weight: 700;
            letter-spacing: 1px;
            margin: 0 0 4px;
            background: linear-gradient(135deg, #e0eaf5, #a0c4e8, #f0c060);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        .reg-header .subtitle {
            font-size: 11px;
            letter-spacing: 2px;
            text-transform: uppercase;
            color: rgba(180,200,230,0.5);
            margin: 0;
        }

        /* 分隔线 */
        .divider-ornament {
            display: flex; align-items: center; gap: 12px;
            padding: 8px 32px 0;
        }
        .divider-ornament .line { flex: 1; height: 1px; background: linear-gradient(90deg, transparent, rgba(255,255,255,0.1), transparent); }
        .divider-ornament .diamond {
            width: 6px; height: 6px;
            background: rgba(240,192,96,0.5);
            transform: rotate(45deg);
            flex-shrink: 0;
        }

        /* 表单 */
        .reg-body { padding: 20px 32px 2px; }

        .field-group { margin-bottom: 15px; }
        .field-label {
            display: block;
            font-size: 10.5px;
            font-weight: 600;
            letter-spacing: 1.3px;
            text-transform: uppercase;
            color: rgba(180,200,230,0.65);
            margin-bottom: 5px;
        }
        .field-label .required {
            color: #f87171;
            margin-left: 2px;
        }
        .input-wrap {
            position: relative;
            display: flex;
            align-items: center;
        }
        .input-wrap input,
        .input-wrap select {
            width: 100%;
            height: 44px;
            padding: 0 14px 0 14px;
            background: rgba(255,255,255,0.05);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 8px;
            color: #e0eaf5;
            font-size: 13.5px;
            outline: none;
            transition: all 0.3s;
        }
        .input-wrap select {
            appearance: none;
            cursor: pointer;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 12 12'%3E%3Cpath fill='%236688aa' d='M6 8L1 3h10z'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 14px center;
            padding-right: 32px;
        }
        .input-wrap select option {
            background: #0f1e37;
            color: #e0eaf5;
        }
        .input-wrap .focus-border {
            position: absolute;
            bottom: 0; left: 10px; right: 10px;
            height: 1.5px;
            background: linear-gradient(90deg, #6c5ce7, var(--cyan), var(--gold));
            transform: scaleX(0);
            transition: transform 0.35s;
            border-radius: 0 0 8px 8px;
        }
        .input-wrap:focus-within .focus-border { transform: scaleX(1); }
        .input-wrap:focus-within input,
        .input-wrap:focus-within select {
            border-color: rgba(108,92,231,0.35);
            box-shadow: 0 0 20px rgba(108,92,231,0.08), 0 0 0 3px rgba(108,92,231,0.04);
            background: rgba(255,255,255,0.08);
        }
        input:-webkit-autofill {
            -webkit-box-shadow: 0 0 0 30px #0f1e37 inset !important;
            -webkit-text-fill-color: #e0eaf5 !important;
        }

        /* 提交按钮 */
        .btn-submit-wrap { padding: 8px 32px 20px; }
        .btn-submit {
            width: 100%;
            height: 48px;
            border-radius: 12px;
            font-size: 14px;
            font-weight: 700;
            letter-spacing: 2px;
            border: none;
            cursor: pointer;
            color: #fff;
            position: relative;
            overflow: hidden;
            background: linear-gradient(135deg, #6c5ce7, #1e5799, #6c5ce7);
            background-size: 200% 100%;
            transition: all 0.35s;
            box-shadow: 0 4px 24px rgba(108,92,231,0.35);
        }
        .btn-submit::before {
            content: '';
            position: absolute;
            inset: 0;
            background: linear-gradient(135deg, transparent 30%, rgba(255,255,255,0.08) 50%, transparent 70%);
            transform: translateX(-100%);
            transition: transform 0.6s;
        }
        .btn-submit:hover {
            background-position: 100% 0;
            transform: translateY(-2px);
            box-shadow: 0 8px 32px rgba(108,92,231,0.5), 0 0 40px rgba(0,180,216,0.15);
        }
        .btn-submit:hover::before { transform: translateX(100%); }
        .btn-submit:active { transform: translateY(0); }

        /* 底部 */
        .reg-footer {
            text-align: center;
            padding: 0 32px 24px;
            font-size: 13px;
            color: rgba(180,200,230,0.4);
        }
        .reg-footer a {
            color: var(--cyan);
            text-decoration: none;
            font-weight: 600;
            letter-spacing: 0.5px;
            transition: all 0.3s;
            position: relative;
        }
        .reg-footer a::after {
            content: '';
            position: absolute;
            bottom: -2px; left: 0; width: 100%; height: 1px;
            background: var(--cyan);
            transform: scaleX(0);
            transition: transform 0.3s;
        }
        .reg-footer a:hover { color: #48cae4; text-shadow: 0 0 12px rgba(0,180,216,0.4); }
        .reg-footer a:hover::after { transform: scaleX(1); }

        /* 响应式 */
        @media (max-width: 600px) {
            .reg-wrapper { max-width: 100%; }
            .reg-header { padding: 24px 16px 6px; }
            .reg-body { padding: 14px 16px 0; }
            .btn-submit-wrap { padding: 4px 16px 16px; }
            .reg-footer { padding: 0 16px 18px; }
            .icon-ring-1 { width: 64px; height: 64px; }
            .icon-ring-2 { width: 80px; height: 80px; }
            .icon-ring-3 { width: 96px; height: 96px; }
            .icon-core { width: 48px; height: 48px; font-size: 22px; border-radius: 12px; }
            .row-cols-2 .field-group { margin-bottom: 10px; }
        }
    </style>
    <script language="javascript">
        function check() {
            if (document.formAdd.loginname.value.trim() === "") {
                alert("请输入登录名"); return false;
            }
            if (document.formAdd.pwd.value.trim() === "") {
                alert("请输入密码"); return false;
            }
            if (document.formAdd.realname.value.trim() === "") {
                alert("请输入真实姓名"); return false;
            }
            if (document.formAdd.address.value.trim() === "") {
                alert("请输入地址"); return false;
            }
            if (document.formAdd.tel.value.trim() === "") {
                alert("请输入电话"); return false;
            }
            if (document.formAdd.age.value.trim() === "") {
                alert("请输入年龄"); return false;
            }
            if (document.formAdd.email.value.trim() === "") {
                alert("请输入邮箱"); return false;
            }
            return true;
        }
    </script>
</head>
<body>

    <!-- 星空 -->
    <div class="stars-container" id="stars"></div>

    <!-- 浮动几何 -->
    <div class="geo-shapes">
        <div class="geo geo-1" style="--float-dur: 22s; --float-delay: 0s;"></div>
        <div class="geo geo-2" style="--float-dur: 26s; --float-delay: -6s;"></div>
        <div class="geo geo-3" style="--float-dur: 19s; --float-delay: -11s;"></div>
        <div class="geo geo-4" style="--float-dur: 23s; --float-delay: -4s;"></div>
    </div>

    <!-- 光晕 -->
    <div class="glow-orb glow-orb-1"></div>
    <div class="glow-orb glow-orb-2"></div>

    <!-- 网格 -->
    <div class="grid-overlay"></div>

    <!-- 卡片 -->
    <div class="reg-wrapper">
        <div class="card-aura"></div>
        <div class="reg-card">
            <div class="card-top-stripe"></div>

            <div class="reg-header">
                <div class="icon-stage">
                    <div class="icon-ring icon-ring-1"></div>
                    <div class="icon-ring icon-ring-2"></div>
                    <div class="icon-ring icon-ring-3"></div>
                    <div class="icon-core">
                        <i class="bi bi-person-plus"></i>
                    </div>
                </div>
                <h4>创建账户</h4>
                <p class="subtitle">Join Campus Express</p>
            </div>

            <div class="divider-ornament">
                <span class="line"></span><span class="diamond"></span><span class="line"></span>
            </div>

            <form action="<%=path %>/user/reg.action" name="formAdd" method="post">
                <div class="reg-body">
                    <div class="row g-2">
                        <div class="col-sm-6">
                            <div class="field-group">
                                <label class="field-label">登录名 <span class="required">*</span></label>
                                <div class="input-wrap">
                                    <input type="text" id="loginname" name="loginname" placeholder="请输入登录名" required>
                                    <span class="focus-border"></span>
                                </div>
                            </div>
                        </div>
                        <div class="col-sm-6">
                            <div class="field-group">
                                <label class="field-label">密码 <span class="required">*</span></label>
                                <div class="input-wrap">
                                    <input type="password" id="pwd" name="pwd" placeholder="请输入密码" required>
                                    <span class="focus-border"></span>
                                </div>
                            </div>
                        </div>
                        <div class="col-sm-6">
                            <div class="field-group">
                                <label class="field-label">真实姓名 <span class="required">*</span></label>
                                <div class="input-wrap">
                                    <input type="text" id="realname" name="realname" placeholder="请输入真实姓名" required>
                                    <span class="focus-border"></span>
                                </div>
                            </div>
                        </div>
                        <div class="col-sm-6">
                            <div class="field-group">
                                <label class="field-label">性别 <span class="required">*</span></label>
                                <div class="input-wrap">
                                    <select id="sex" name="sex">
                                        <option value="男">男</option>
                                        <option value="女">女</option>
                                    </select>
                                    <span class="focus-border"></span>
                                </div>
                            </div>
                        </div>
                        <div class="col-12">
                            <div class="field-group">
                                <label class="field-label">地址 <span class="required">*</span></label>
                                <div class="input-wrap">
                                    <input type="text" id="address" name="address" placeholder="请输入地址" required>
                                    <span class="focus-border"></span>
                                </div>
                            </div>
                        </div>
                        <div class="col-sm-6">
                            <div class="field-group">
                                <label class="field-label">电话 <span class="required">*</span></label>
                                <div class="input-wrap">
                                    <input type="text" id="tel" name="tel" placeholder="请输入电话" required>
                                    <span class="focus-border"></span>
                                </div>
                            </div>
                        </div>
                        <div class="col-sm-6">
                            <div class="field-group">
                                <label class="field-label">年龄 <span class="required">*</span></label>
                                <div class="input-wrap">
                                    <input type="text" id="age" name="age" placeholder="请输入年龄" onkeyup="this.value=this.value.replace(/\D/g,'')" onafterpaste="this.value=this.value.replace(/\D/g,'')" required>
                                    <span class="focus-border"></span>
                                </div>
                            </div>
                        </div>
                        <div class="col-sm-6">
                            <div class="field-group">
                                <label class="field-label">邮箱 <span class="required">*</span></label>
                                <div class="input-wrap">
                                    <input type="email" id="email" name="email" placeholder="请输入邮箱" required>
                                    <span class="focus-border"></span>
                                </div>
                            </div>
                        </div>
                        <div class="col-sm-6">
                            <div class="field-group">
                                <label class="field-label">创建时间</label>
                                <div class="input-wrap">
                                    <input type="text" id="shijian" name="shijian" placeholder="如：2024-01-01">
                                    <span class="focus-border"></span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="btn-submit-wrap">
                    <button type="submit" class="btn-submit" onclick="return check()">
                        <i class="bi bi-check-lg"></i> 提 交 注 册
                    </button>
                </div>
            </form>

            <div class="reg-footer">
                已有账号？<a href="<%=path%>/login.jsp">返回登录</a>
            </div>
        </div>
    </div>

    <script>
        (function() {
            var container = document.getElementById('stars');
            var count = 90;
            var frag = document.createDocumentFragment();
            for (var i = 0; i < count; i++) {
                var s = document.createElement('div');
                s.className = 'star';
                var size = Math.random() * 2.8 + 0.8;
                s.style.cssText =
                    'width:' + size + 'px;' +
                    'height:' + size + 'px;' +
                    'top:' + (Math.random() * 100) + '%;' +
                    'left:' + (Math.random() * 100) + '%;' +
                    '--dur:' + (Math.random() * 3.5 + 2) + 's;' +
                    '--delay:' + (Math.random() * 6) + 's;';
                frag.appendChild(s);
            }
            container.appendChild(frag);
        })();
    </script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
