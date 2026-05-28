<%@ page language="java" import="java.util.*" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%
	String path = request.getContextPath();
	String basePath = request.getScheme() + "://" + request.getServerName() + ":" + request.getServerPort() + path + "/";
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
		--bg-deep: #0a1628;
		--bg-panel: rgba(15, 30, 55, 0.9);
		--border-subtle: rgba(255,255,255,0.08);
		--text-dim: rgba(180,200,230,0.5);
		--cyan: #00b4d8;
		--gold: #f0c060;
	}

	* { margin: 0; padding: 0; box-sizing: border-box; }

	body {
		background: var(--bg-deep);
		color: #e0eaf5;
		font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Noto Sans SC", "PingFang SC", "Microsoft YaHei", sans-serif;
		height: 100vh; overflow: hidden;
		display: flex; flex-direction: column;
	}

	/* ===== 顶栏 ===== */
	.header {
		height: 54px; min-height: 54px;
		background: rgba(15, 30, 55, 0.85);
		backdrop-filter: blur(16px);
		-webkit-backdrop-filter: blur(16px);
		border-bottom: 1px solid rgba(255,255,255,0.08);
		display: flex; align-items: center; justify-content: space-between;
		padding: 0 20px; z-index: 100; position: relative;
	}
	.header::after {
		content: ''; position: absolute; bottom: 0; left: 0; right: 0;
		height: 1px;
		background: linear-gradient(90deg, transparent, var(--cyan), var(--gold), transparent);
		opacity: 0.5;
	}
	.header-left { display: flex; align-items: center; gap: 12px; }
	.header-left .logo-icon {
		width: 34px; height: 34px;
		background: linear-gradient(135deg, rgba(0,180,216,0.2), rgba(30,87,153,0.25));
		border-radius: 9px; display: flex; align-items: center; justify-content: center;
		color: var(--cyan); font-size: 17px;
		border: 1px solid rgba(0,180,216,0.3);
	}
	.header-left span { font-weight: 600; font-size: 14px; letter-spacing: 1px; color: #c0d0e5; }
	.header-right { display: flex; align-items: center; gap: 14px; font-size: 13px; }
	.header-right .user-tag {
		padding: 4px 12px; border-radius: 6px;
		background: rgba(0,180,216,0.1); border: 1px solid rgba(0,180,216,0.2);
		color: #90d0e8; font-size: 12px;
	}
	.header-right .btn-out {
		padding: 5px 14px; border-radius: 6px;
		border: 1px solid rgba(220,38,38,0.3);
		background: rgba(220,38,38,0.08);
		color: #f87171; cursor: pointer; font-size: 12px;
		transition: all 0.2s; text-decoration: none;
	}
	.header-right .btn-out:hover { background: rgba(220,38,38,0.2); }

	/* ===== 主体布局 ===== */
	.main-wrap { display: flex; flex: 1; overflow: hidden; }

	/* ===== 侧边栏 ===== */
	.sidebar {
		width: 230px; min-width: 230px;
		background: rgba(12, 24, 45, 0.7);
		backdrop-filter: blur(12px);
		-webkit-backdrop-filter: blur(12px);
		border-right: 1px solid rgba(255,255,255,0.06);
		overflow-y: auto; overflow-x: hidden;
		padding: 10px 0;
	}
	.sidebar::-webkit-scrollbar { width: 4px; }
	.sidebar::-webkit-scrollbar-thumb { background: rgba(255,255,255,0.1); border-radius: 2px; }

	.side-section { margin-bottom: 4px; }
	.side-section .sec-title {
		display: flex; align-items: center; gap: 8px;
		padding: 11px 18px; cursor: pointer;
		color: rgba(180,200,230,0.6); font-size: 12px;
		font-weight: 600; letter-spacing: 1.5px; text-transform: uppercase;
		transition: color 0.2s; user-select: none;
	}
	.side-section .sec-title:hover { color: var(--cyan); }
	.side-section .sec-title .arrow {
		margin-left: auto; font-size: 10px; transition: transform 0.3s;
	}
	.side-section.open .sec-title .arrow { transform: rotate(90deg); }

	.side-section .sec-menu { list-style: none; overflow: hidden; max-height: 0; transition: max-height 0.3s ease; }
	.side-section.open .sec-menu { max-height: 300px; }

	.side-section .sec-menu li a {
		display: flex; align-items: center; gap: 10px;
		padding: 9px 18px 9px 32px; color: rgba(180,200,230,0.55);
		text-decoration: none; font-size: 13px; transition: all 0.2s;
		border-left: 2px solid transparent;
	}
	.side-section .sec-menu li a:hover,
	.side-section .sec-menu li a.active {
		color: #e0eaf5; background: rgba(0,180,216,0.06);
		border-left-color: var(--cyan);
	}

	/* ===== 内容区 ===== */
	.content {
		flex: 1; overflow: hidden; position: relative;
		background: radial-gradient(ellipse at 40% 50%, rgba(30,87,153,0.06) 0%, transparent 70%);
	}
	.content iframe {
		width: 100%; height: 100%; border: none;
	}

	/* 响应式 */
	@media (max-width: 768px) {
		.sidebar { width: 60px; min-width: 60px; }
		.side-section .sec-title span, .side-section .sec-title .arrow,
		.side-section .sec-menu li a { display: none; }
	}
</style>
</head>
<body>

<div class="header">
	<div class="header-left">
		<div class="logo-icon"><i class="bi bi-truck"></i></div>
		<span>校园快递物流管理系统</span>
	</div>
	<div class="header-right">
		<span class="user-tag">
			<i class="bi bi-person-circle"></i>
			<c:if test="${sessionScope.userType==0}">${sessionScope.admin.username}</c:if>
			<c:if test="${sessionScope.userType==1}">${sessionScope.yuangong.realname}</c:if>
			<c:if test="${sessionScope.userType==2}">${sessionScope.user.realname}</c:if>
		</span>
		<a class="btn-out" href="<%=path %>/login.jsp"><i class="bi bi-box-arrow-right"></i> 退出</a>
	</div>
</div>

<div class="main-wrap">

	<div class="sidebar" id="sidebar">

		<c:if test="${sessionScope.userType==0}">
		<!-- 管理员 -->
		<div class="side-section open">
			<div class="sec-title" onclick="toggleSection(this)"><i class="bi bi-shield-lock"></i> <span>管理员管理</span><i class="bi bi-chevron-right arrow"></i></div>
			<ul class="sec-menu">
				<li><a href="<%=path %>/admin/list.action" target="right"><i class="bi bi-people"></i>管理员列表</a></li>
				<li><a href="<%=path %>/admin/add.action" target="right"><i class="bi bi-person-plus"></i>添加管理员</a></li>
			</ul>
		</div>
		<div class="side-section">
			<div class="sec-title" onclick="toggleSection(this)"><i class="bi bi-person-lines-fill"></i> <span>快递员管理</span><i class="bi bi-chevron-right arrow"></i></div>
			<ul class="sec-menu">
				<li><a href="<%=path %>/yuangong/list.action" target="right"><i class="bi bi-people"></i>快递员列表</a></li>
				<li><a href="<%=path %>/yuangong/add.action" target="right"><i class="bi bi-person-plus"></i>添加快递员</a></li>
			</ul>
		</div>
		<div class="side-section">
			<div class="sec-title" onclick="toggleSection(this)"><i class="bi bi-people"></i> <span>用户管理</span><i class="bi bi-chevron-right arrow"></i></div>
			<ul class="sec-menu">
				<li><a href="<%=path %>/user/list.action" target="right"><i class="bi bi-people"></i>用户列表</a></li>
				<li><a href="<%=path %>/user/add.action" target="right"><i class="bi bi-person-plus"></i>添加用户</a></li>
			</ul>
		</div>
		<div class="side-section">
			<div class="sec-title" onclick="toggleSection(this)"><i class="bi bi-box-seam"></i> <span>订单管理</span><i class="bi bi-chevron-right arrow"></i></div>
			<ul class="sec-menu">
				<li><a href="<%=path %>/order/list.action" target="right"><i class="bi bi-card-list"></i>订单列表</a></li>
			</ul>
		</div>
		<div class="side-section">
			<div class="sec-title" onclick="toggleSection(this)"><i class="bi bi-basket"></i> <span>代取件管理</span><i class="bi bi-chevron-right arrow"></i></div>
			<ul class="sec-menu">
				<li><a href="<%=path %>/dqorder/list.action" target="right"><i class="bi bi-card-list"></i>代取件列表</a></li>
			</ul>
		</div>
		<div class="side-section">
			<div class="sec-title" onclick="toggleSection(this)"><i class="bi bi-megaphone"></i> <span>公告管理</span><i class="bi bi-chevron-right arrow"></i></div>
			<ul class="sec-menu">
				<li><a href="<%=path %>/gonggao/list.action" target="right"><i class="bi bi-card-list"></i>公告列表</a></li>
				<li><a href="<%=path %>/gonggao/add.action" target="right"><i class="bi bi-plus-circle"></i>添加公告</a></li>
			</ul>
		</div>
		</c:if>

		<c:if test="${sessionScope.userType==1}">
		<!-- 快递员 -->
		<div class="side-section open">
			<div class="sec-title" onclick="toggleSection(this)"><i class="bi bi-box-seam"></i> <span>订单管理</span><i class="bi bi-chevron-right arrow"></i></div>
			<ul class="sec-menu">
				<li><a href="<%=path %>/order/list.action?yuangongid=${sessionScope.yuangong.id}" target="right"><i class="bi bi-card-list"></i>我的订单</a></li>
				<li><a href="<%=path %>/order/add.action" target="right"><i class="bi bi-plus-circle"></i>添加订单</a></li>
			</ul>
		</div>
		<div class="side-section">
			<div class="sec-title" onclick="toggleSection(this)"><i class="bi bi-megaphone"></i> <span>公告信息</span><i class="bi bi-chevron-right arrow"></i></div>
			<ul class="sec-menu">
				<li><a href="<%=path %>/gonggao/list.action" target="right"><i class="bi bi-card-list"></i>公告列表</a></li>
			</ul>
		</div>
		</c:if>

		<c:if test="${sessionScope.userType==2}">
		<!-- 普通用户 -->
		<div class="side-section open">
			<div class="sec-title" onclick="toggleSection(this)"><i class="bi bi-basket"></i> <span>代取件管理</span><i class="bi bi-chevron-right arrow"></i></div>
			<ul class="sec-menu">
				<li><a href="<%=path %>/dqorder/list3.action?userid=${sessionScope.user.id}" target="right"><i class="bi bi-card-list"></i>我的代取件</a></li>
				<li><a href="<%=path %>/dqorder/list2.action" target="right"><i class="bi bi-bicycle"></i>在线接单</a></li>
				<li><a href="<%=path %>/dqorder/add.action" target="right"><i class="bi bi-plus-circle"></i>发布代取件</a></li>
			</ul>
		</div>
		<div class="side-section">
			<div class="sec-title" onclick="toggleSection(this)"><i class="bi bi-box-seam"></i> <span>订单信息</span><i class="bi bi-chevron-right arrow"></i></div>
			<ul class="sec-menu">
				<li><a href="<%=path %>/order/list.action" target="right"><i class="bi bi-card-list"></i>订单列表</a></li>
			</ul>
		</div>
		<div class="side-section">
			<div class="sec-title" onclick="toggleSection(this)"><i class="bi bi-megaphone"></i> <span>公告信息</span><i class="bi bi-chevron-right arrow"></i></div>
			<ul class="sec-menu">
				<li><a href="<%=path %>/gonggao/list.action" target="right"><i class="bi bi-card-list"></i>公告列表</a></li>
			</ul>
		</div>
		</c:if>

	</div>

	<div class="content">
		<iframe scrolling="auto" src="<%=path %>/admin/readme.jsp" name="right" width="100%" height="100%"></iframe>
	</div>

</div>

<script>
	function toggleSection(el) {
		el.parentElement.classList.toggle('open');
	}

	// 侧边栏链接点击高亮
	document.getElementById('sidebar').addEventListener('click', function(e) {
		if (e.target.closest('.sec-menu a')) {
			document.querySelectorAll('.sec-menu a').forEach(function(a) { a.classList.remove('active'); });
			e.target.closest('.sec-menu a').classList.add('active');
		}
	});
</script>

</body>
</html>
