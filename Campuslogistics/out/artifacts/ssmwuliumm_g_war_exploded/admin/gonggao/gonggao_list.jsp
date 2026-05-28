<%@ page language="java" pageEncoding="UTF-8"%>
<%@include file="/common/taglibs.jsp"%>
<!DOCTYPE html>
<html lang="zh-cn">
<head>
<meta charset="utf-8" />
<title>公告管理</title>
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
	.btn-add { height: 38px; padding: 0 18px; border-radius: 7px; border: none; background: linear-gradient(135deg, #1e5799, #2980b9); color: #fff; font-size: 13px; cursor: pointer; transition: all 0.2s; font-weight: 600; margin-left: auto; }
	.btn-add:hover { box-shadow: 0 4px 16px rgba(30,87,153,0.4); transform: translateY(-1px); }
	.table-wrap { overflow-x: auto; }
	table { width: 100%; border-collapse: collapse; font-size: 13px; }
	thead th { padding: 10px 12px; text-align: center; font-weight: 600; font-size: 11px; letter-spacing: 0.8px; text-transform: uppercase; color: rgba(180,200,230,0.6); border-bottom: 2px solid rgba(255,255,255,0.08); }
	tbody td { padding: 9px 12px; text-align: center; color: #c8d8ee; border-bottom: 1px solid rgba(255,255,255,0.04); }
	tbody tr:hover td { background: rgba(0,180,216,0.04); }
	.content-cell { max-width: 300px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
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
	function GonggaoDel(id) { if(confirm('确定删除吗？')) { window.location.href="<%=path %>/gonggao/del.action?id="+id; } }
	function GonggaoEdit(id) { window.location.href="<%=path %>/gonggao/edit.action?id="+id; }
	function GonggaoAdd() { window.location.href="<%=path %>/gonggao/add.action"; }
</script>
</head>
<body>
<div class="card-wrap">
	<div class="card-top"></div>
	<div class="card-head">
		<h5><i class="bi bi-megaphone"></i>公告信息管理</h5>
		<c:if test="${sessionScope.userType == 0}">
		<button class="btn-add" onclick="GonggaoAdd()"><i class="bi bi-plus-lg"></i> 添加公告</button>
		</c:if>
	</div>
	<div class="card-body">
		<div class="table-wrap">
		<table>
			<thead><tr>
				<th>ID</th><th>标题</th><th>内容</th><th>发布时间</th><th>公告类型</th><th>操作</th>
			</tr></thead>
			<tbody>
			<c:forEach items="${pagers.datas}" var="Gonggao">
			<tr>
				<td>${Gonggao.id}</td>
				<td>${Gonggao.biaoti}</td>
				<td><span class="content-cell">${Gonggao.neirong}</span></td>
				<td>${Gonggao.shijian}</td>
				<td>${Gonggao.type}</td>
				<td>
					<c:if test="${sessionScope.userType == 0}">
					<button class="btn-sm-edit" onclick="GonggaoEdit(${Gonggao.id})"><i class="bi bi-pencil"></i> 修改</button>
					<button class="btn-sm-del" onclick="GonggaoDel(${Gonggao.id})"><i class="bi bi-trash"></i> 删除</button>
					</c:if>
				</td>
			</tr>
			</c:forEach>
			</tbody>
		</table>
		</div>
		<div class="pagination-wrap">
			<pg:pager url="${ctx}/gonggao/list.action" maxIndexPages="5" items="${pagers.total}" maxPageItems="15" export="curPage=pageNumber">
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
