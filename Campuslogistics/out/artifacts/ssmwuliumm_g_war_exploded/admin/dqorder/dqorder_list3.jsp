<%@ page language="java" pageEncoding="UTF-8"%>
<%@include file="/common/taglibs.jsp"%>
<!DOCTYPE html>
<html lang="zh-cn">
<head>
<meta charset="utf-8" />
<title>代取件管理</title>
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
	.table-wrap { overflow-x: auto; }
	table { width: 100%; border-collapse: collapse; font-size: 12.5px; }
	thead th { padding: 10px 8px; text-align: center; font-weight: 600; font-size: 10.5px; letter-spacing: 0.6px; text-transform: uppercase; color: rgba(180,200,230,0.6); border-bottom: 2px solid rgba(255,255,255,0.08); white-space: nowrap; }
	tbody td { padding: 8px 8px; text-align: center; color: #c8d8ee; border-bottom: 1px solid rgba(255,255,255,0.04); }
	tbody tr:hover td { background: rgba(0,180,216,0.04); }
	.btn-sm-edit, .btn-sm-del { padding: 4px 10px; border-radius: 5px; font-size: 11.5px; cursor: pointer; border: none; margin: 0 2px; transition: all 0.2s; font-weight: 500; }
	.btn-sm-edit { background: rgba(0,180,216,0.12); color: var(--cyan); border: 1px solid rgba(0,180,216,0.25); }
	.btn-sm-edit:hover { background: rgba(0,180,216,0.22); }
	.pagination-wrap { margin-top: 16px; font-size: 12px; color: rgba(180,200,230,0.5); display: flex; align-items: center; gap: 2px; flex-wrap: wrap; }
	.pagination-wrap a, .pagination-wrap span { padding: 5px 10px; border-radius: 5px; text-decoration: none; color: rgba(180,200,230,0.7); border: 1px solid transparent; transition: all 0.2s; display: inline-block; }
	.pagination-wrap a:hover { border-color: rgba(0,180,216,0.3); color: var(--cyan); }
	.pagination-wrap .current { color: var(--gold); font-weight: 700; }
</style>
<script language="javascript">
function DqorderDel(id) { if(confirm('您确定删除吗？')) { window.location.href="<%=path %>/dqorder/del.action?id="+id; } }
function DqorderEdit(id) { window.location.href="<%=path %>/dqorder/edit.action?id="+id; }
function Dqorderpingjia1(id) { window.location.href="<%=path %>/dqorder/pingjia1.action?id="+id; }
function Dqorderpingjia2(id) { window.location.href="<%=path %>/dqorder/pingjia2.action?id="+id; }
function DqorderAdd() { window.location.href="<%=path %>/dqorder/add.action"; }
</script>
</head>
<body>
<div class="card-wrap">
	<div class="card-top"></div>
	<div class="card-head">
		<h5><i class="bi bi-basket"></i>代取件信息管理</h5>
	</div>
	<div class="card-body">
		<div class="table-wrap">
		<table>
			<thead><tr>
				<th>ID</th><th>快递编号</th><th>描述</th><th>用户名</th><th>电话</th><th>时间</th><th>状态</th><th>送件人</th><th>送件人电话</th><th>客户评价</th><th>快递员评价</th><th>客户评分</th><th>快递员评分</th><th>操作</th>
			</tr></thead>
			<tbody>
			<c:forEach items="${pagers.datas}" var="Dqorder">
			<tr>
				<td>${Dqorder.id}</td><td>${Dqorder.orderno}</td><td>${Dqorder.content}</td><td>${Dqorder.username}</td>
				<td>${Dqorder.userphone}</td><td>${Dqorder.shijian}</td>
				<td><font color="red">
					<c:if test="${Dqorder.status == 0}">未接单</c:if>
					<c:if test="${Dqorder.status == 1}">已接单</c:if>
					<c:if test="${Dqorder.status == 2}">已收货评价</c:if>
					<c:if test="${Dqorder.status == 3}">对方评价</c:if>
				</font></td>
				<td>${Dqorder.yname}</td><td>${Dqorder.yphone}</td><td>${Dqorder.pingjia}</td><td>${Dqorder.pingjia2}</td>
				<td>${Dqorder.pingfen}</td><td>${Dqorder.pingfen2}</td>
				<td>
					<c:if test="${sessionScope.userType == 2 && Dqorder.status == 0 && Dqorder.userid != sessionScope.user.id}">
					<button class="btn-sm-edit" onclick="DqorderEdit(${Dqorder.id})"><i class="bi bi-basket"></i> 接单</button>
					</c:if>
					<button class="btn-sm-edit" onclick="Dqorderpingjia1(${Dqorder.id})"><i class="bi bi-star"></i> 评价</button>
					<c:if test="${Dqorder.status == 2 && Dqorder.yid == sessionScope.user.id}">
					<button class="btn-sm-edit" onclick="Dqorderpingjia2(${Dqorder.id})"><i class="bi bi-star"></i> 评价</button>
					</c:if>
				</td>
			</tr>
			</c:forEach>
			</tbody>
		</table>
		</div>
		<div class="pagination-wrap">
			<pg:pager url="${ctx}/dqorder/list.action" maxIndexPages="5" items="${pagers.total}" maxPageItems="15" export="curPage=pageNumber">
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
