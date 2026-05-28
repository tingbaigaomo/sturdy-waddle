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
<title>校园快递物流管理系统</title>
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
		text-align: center;
		animation: fadeIn 0.6s ease-out;
	}
	@keyframes fadeIn { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
	.icon-core {
		width: 72px; height: 72px;
		background: linear-gradient(135deg, rgba(0,180,216,0.2), rgba(30,87,153,0.3));
		border-radius: 18px;
		display: inline-flex; align-items: center; justify-content: center;
		font-size: 32px; color: var(--cyan);
		border: 1px solid rgba(0,180,216,0.35);
		box-shadow: 0 0 30px rgba(0,180,216,0.15);
	}
	h2 {
		margin-top: 20px;
		background: linear-gradient(135deg, #e0eaf5, #a0c4e8, #f0c060);
		-webkit-background-clip: text; -webkit-text-fill-color: transparent;
		background-clip: text;
		font-weight: 700; letter-spacing: 2px;
	}
	p { color: rgba(180,200,230,0.5); margin-top: 8px; letter-spacing: 1px; font-size: 13px; }
</style>
</head>
<body>
<div class="card-wrap">
	<div class="icon-core"><i class="bi bi-truck"></i></div>
	<h2>校园快递物流管理系统</h2>
	<p>WELCOME TO CAMPUS EXPRESS</p>
</div>
</body>
</html>
