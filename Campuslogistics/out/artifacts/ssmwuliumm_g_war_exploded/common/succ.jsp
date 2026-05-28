<%@ page language="java" pageEncoding="UTF-8"%>
<%@ page isELIgnored="false"%>
<%
	String path = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="zh-cn">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>操作提示</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
<style>
	:root { --cyan: #00b4d8; --gold: #f0c060; }
	* { margin: 0; padding: 0; box-sizing: border-box; }
	body {
		min-height: 100vh;
		background: #0a1628;
		font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Noto Sans SC", "PingFang SC", "Microsoft YaHei", sans-serif;
		display: flex; align-items: center; justify-content: center;
	}
	.card-wrap {
		background: rgba(15,30,55,0.85); backdrop-filter: blur(20px);
		-webkit-backdrop-filter: blur(20px);
		border-radius: 16px; border: 1px solid rgba(255,255,255,0.1);
		box-shadow: 0 0 0 1px rgba(255,255,255,0.04) inset, 0 20px 60px rgba(0,0,0,0.4);
		padding: 40px 48px; text-align: center; max-width: 480px;
		animation: fadeIn 0.5s ease-out;
	}
	@keyframes fadeIn { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
	.icon-wrap { margin-bottom: 16px; }
	.icon-wrap i { font-size: 48px; color: #22c55e; filter: drop-shadow(0 0 16px rgba(34,197,94,0.4)); }
	h4 { color: #e0eaf5; font-weight: 600; letter-spacing: 1px; margin-bottom: 12px; }
	.msg { color: #f0c060; font-size: 15px; margin-bottom: 20px; letter-spacing: 0.5px; }
	.btn-back {
		display: inline-block; padding: 10px 28px; border-radius: 8px;
		background: linear-gradient(135deg, rgba(0,180,216,0.15), rgba(30,87,153,0.2));
		border: 1px solid rgba(0,180,216,0.3);
		color: #00b4d8; text-decoration: none; font-weight: 600;
		transition: all 0.3s; letter-spacing: 1px; font-size: 13px;
	}
	.btn-back:hover { background: rgba(0,180,216,0.25); box-shadow: 0 0 20px rgba(0,180,216,0.15); color: #48cae4; }
</style>
</head>
<body>
<div class="card-wrap">
	<div class="icon-wrap"><i class="bi bi-check-circle-fill"></i></div>
	<h4>操作成功</h4>
	<div class="msg">${msg}</div>
	<a href="javascript:history.back()" class="btn-back">返 回</a>
</div>
</body>
</html>
