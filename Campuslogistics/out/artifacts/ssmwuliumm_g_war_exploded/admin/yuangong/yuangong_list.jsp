<%@ page language="java" pageEncoding="UTF-8"%>
<%@include file="/common/taglibs.jsp"%>
<!DOCTYPE html>
<html lang="zh-cn">
<head>
<meta charset="utf-8" />
<title>快递员管理</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
<style>
	:root { --cyan: #00b4d8; --gold: #f0c060; }
	* { margin: 0; padding: 0; box-sizing: border-box; }
	body { min-height: 100vh; background: #0a1628; color: #e0eaf5; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Noto Sans SC", "PingFang SC", "Microsoft YaHei", sans-serif; padding: 20px; }
	.card-wrap { background: rgba(15,30,55,0.8); backdrop-filter: blur(16px); -webkit-backdrop-filter: blur(16px); border-radius: 14px; border: 1px solid rgba(255,255,255,0.08); box-shadow: 0 0 0 1px rgba(255,255,255,0.03) inset, 0 16px 48px rgba(0,0,0,0.3); overflow: hidden; }
	.card-top { height: 3px; background: linear-gradient(90deg, transparent, var(--cyan), var(--gold), transparent); animation: shimmer 4s ease-in-out infinite; }
	@keyframes shimmer { 0%,100%{opacity:0.6;} 50%{opacity:1;} }
	.card-head { padding: 18px 24px; display: flex; align-items: center; justify-content: space-between; border-bottom: 1px solid rgba(255,255,255,0.06); }
	.card-head h5 { font-weight: 700; letter-spacing: 1px; margin: 0; color: #c8d8ee; font-size: 15px; }
	.card-head h5 i { color: var(--cyan); margin-right: 8px; }
	.card-body { padding: 18px 24px; }
	.search-row { display: flex; gap: 10px; margin-bottom: 18px; flex-wrap: wrap; align-items: center; }
	.search-row input { height: 38px; padding: 0 14px; background: rgba(255,255,255,0.05); border: 1px solid rgba(255,255,255,0.1); border-radius: 7px; color: #e0eaf5; font-size: 13px; outline: none; transition: border-color 0.2s; }
	.search-row input:focus { border-color: rgba(0,180,216,0.4); }
	.search-row input::placeholder { color: rgba(180,200,230,0.35); }
	.btn-search { height: 38px; padding: 0 18px; border-radius: 7px; border: 1px solid rgba(0,180,216,0.3); background: rgba(0,180,216,0.1); color: var(--cyan); font-size: 13px; cursor: pointer; transition: all 0.2s; font-weight: 500; }
	.btn-search:hover { background: rgba(0,180,216,0.2); }
	.btn-add { height: 38px; padding: 0 18px; border-radius: 7px; border: none; background: linear-gradient(135deg, #1e5799, #2980b9); color: #fff; font-size: 13px; cursor: pointer; transition: all 0.2s; font-weight: 600; margin-left: auto; }
	.btn-add:hover { box-shadow: 0 4px 16px rgba(30,87,153,0.4); transform: translateY(-1px); }
	.table-wrap { overflow-x: auto; }
	table { width: 100%; border-collapse: collapse; font-size: 13px; }
	thead th { padding: 10px 12px; text-align: center; font-weight: 600; font-size: 11px; letter-spacing: 0.8px; text-transform: uppercase; color: rgba(180,200,230,0.6); border-bottom: 2px solid rgba(255,255,255,0.08); }
	tbody td { padding: 9px 12px; text-align: center; color: #c8d8ee; border-bottom: 1px solid rgba(255,255,255,0.04); }
	tbody tr:hover td { background: rgba(0,180,216,0.04); }
	.btn-sm-edit, .btn-sm-del { padding: 4px 12px; border-radius: 5px; font-size: 12px; cursor: pointer; border: none; margin: 0 2px; transition: all 0.2s; font-weight: 500; }
	.btn-sm-edit { background: rgba(0,180,216,0.12); color: var(--cyan); border: 1px solid rgba(0,180,216,0.25); }
	.btn-sm-edit:hover { background: rgba(0,180,216,0.22); }
	.btn-sm-del { background: rgba(220,38,38,0.1); color: #f87171; border: 1px solid rgba(220,38,38,0.25); }
	.btn-sm-del:hover { background: rgba(220,38,38,0.2); }
	.pagination-wrap { margin-top: 16px; font-size: 12px; color: rgba(180,200,230,0.5); display: flex; align-items: center; gap: 2px; flex-wrap: wrap; }
	.pagination-wrap a, .pagination-wrap span { padding: 5px 10px; border-radius: 5px; text-decoration: none; color: rgba(180,200,230,0.7); border: 1px solid transparent; transition: all 0.2s; display: inline-block; }
	.pagination-wrap a:hover { border-color: rgba(0,180,216,0.3); color: var(--cyan); }
	.pagination-wrap .current { color: var(--gold); font-weight: 700; }
</style>
<script language="javascript">
	function YuangongDel(id) { if(confirm('确定删除吗？')) { window.location.href="<%=path %>/yuangong/del.action?id="+id; } }
	function YuangongEdit(id) { window.location.href="<%=path %>/yuangong/edit.action?id="+id; }
	function YuangongAdd() { window.location.href="<%=path %>/yuangong/add.action"; }
</script>
</head>
<body>
<div class="card-wrap">
	<div class="card-top"></div>
	<div class="card-head">
		<h5><i class="bi bi-person-lines-fill"></i>快递员信息管理</h5>
		<button class="btn-add" onclick="YuangongAdd()"><i class="bi bi-plus-lg"></i> 添加快递员</button>
	</div>
	<div class="card-body">
		<form method="post" action="<%=path%>/yuangong/list.action">
		<div class="search-row">
			<input type="text" name="loginname" placeholder="搜索用户编号..." value="">
			<button class="btn-search" type="submit"><i class="bi bi-search"></i> 查询</button>
		</div>
		</form>
		<div class="table-wrap">
		<table>
			<thead><tr>
				<th>ID</th><th>用户编号</th><th>密码</th><th>真实姓名</th><th>地址</th><th>性别</th><th>电话</th><th>年龄</th><th>职务</th><th>学历</th><th>状态</th><th>操作</th>
			</tr></thead>
			<tbody>
			<c:forEach items="${pagers.datas}" var="Yuangong">
			<tr>
				<td>${Yuangong.id}</td><td>${Yuangong.loginname}</td><td>${Yuangong.pwd}</td><td>${Yuangong.realname}</td>
				<td>${Yuangong.address}</td><td>${Yuangong.sex}</td><td>${Yuangong.tel}</td><td>${Yuangong.age}</td>
				<td>${Yuangong.zhiwei}</td><td>${Yuangong.xueli}</td><td>${Yuangong.status}</td>
				<td>
					<button class="btn-sm-edit" onclick="YuangongEdit(${Yuangong.id})"><i class="bi bi-pencil"></i> 修改</button>
					<button class="btn-sm-del" onclick="YuangongDel(${Yuangong.id})"><i class="bi bi-trash"></i> 删除</button>
				</td>
			</tr>
			</c:forEach>
			</tbody>
		</table>
		</div>
		<div class="pagination-wrap">
			<pg:pager url="${ctx}/yuangong/list.action" maxIndexPages="5" items="${pagers.total}" maxPageItems="15" export="curPage=pageNumber">
				<pg:param name="name" value="${name}"/>
				<span>共 ${pagers.total} 条 / ${pageNumber} 页</span><span>第 ${curPage} 页</span>
				<pg:first><a href="${pageUrl}">首页</a></pg:first>
				<pg:prev><a href="${pageUrl}">上一页</a></pg:prev>
				<pg:pages><c:choose><c:when test="${curPage eq pageNumber}"><span class="current">${pageNumber}</span></c:when><c:otherwise><a href="${pageUrl}">${pageNumber}</a></c:otherwise></c:choose></pg:pages>
				<pg:next><a href="${pageUrl}">下一页</a></pg:next>
				<pg:last><c:choose><c:when test="${curPage eq pageNumber}"><span class="current">尾页</span></c:when><c:otherwise><a href="${pageUrl}">尾页</a></c:otherwise></c:choose></pg:last>
			</pg:pager>
		</div>
	</div>
</div>
</body>
</html>
