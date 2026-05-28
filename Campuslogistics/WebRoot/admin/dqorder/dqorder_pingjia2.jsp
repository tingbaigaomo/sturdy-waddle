<%@ page language="java" pageEncoding="UTF-8"%>
<%@include file="/common/taglibs.jsp"%>
<!DOCTYPE html>
<html lang="zh-cn">
<head>
<meta charset="utf-8" />
<title>快递员评价</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
<style>
	:root { --cyan: #00b4d8; --gold: #f0c060; }
	* { margin: 0; padding: 0; box-sizing: border-box; }
	body { min-height: 100vh; background: #0a1628; color: #e0eaf5; font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Noto Sans SC", "PingFang SC", "Microsoft YaHei", sans-serif; padding: 20px; }
	.card-wrap { max-width: 600px; margin: 0 auto; background: rgba(15,30,55,0.8); backdrop-filter: blur(16px); -webkit-backdrop-filter: blur(16px); border-radius: 14px; border: 1px solid rgba(255,255,255,0.08); box-shadow: 0 0 0 1px rgba(255,255,255,0.03) inset, 0 16px 48px rgba(0,0,0,0.3); overflow: hidden; }
	.card-top { height: 3px; background: linear-gradient(90deg, transparent, var(--cyan), var(--gold), transparent); animation: shimmer 4s ease-in-out infinite; }
	@keyframes shimmer { 0%,100%{opacity:0.6;} 50%{opacity:1;} }
	.card-head { padding: 18px 24px; display: flex; align-items: center; justify-content: space-between; border-bottom: 1px solid rgba(255,255,255,0.06); }
	.card-head h5 { font-weight: 700; letter-spacing: 1px; margin: 0; color: #c8d8ee; font-size: 15px; }
	.card-head h5 i { color: var(--cyan); margin-right: 8px; }
	.card-body { padding: 24px; }
	.form-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
	.fld-label { display: block; font-size: 11px; font-weight: 600; letter-spacing: 1.2px; text-transform: uppercase; color: rgba(180,200,230,0.6); margin-bottom: 5px; }
	.fld-input { width: 100%; height: 42px; padding: 0 14px; background: rgba(255,255,255,0.05); border: 1px solid rgba(255,255,255,0.1); border-radius: 8px; color: #e0eaf5; font-size: 13.5px; outline: none; transition: all 0.3s; }
	.fld-input[readonly] { background: rgba(255,255,255,0.02); color: rgba(180,200,230,0.5); cursor: not-allowed; }
	.fld-input:focus { border-color: rgba(0,180,216,0.4); box-shadow: 0 0 16px rgba(0,180,216,0.06); background: rgba(255,255,255,0.08); }
	.section-title { grid-column: 1 / -1; font-size: 11px; font-weight: 600; letter-spacing: 1.2px; text-transform: uppercase; color: var(--gold); margin-top: 8px; padding-top: 12px; border-top: 1px dashed rgba(255,255,255,0.06); }
	.btn-row { display: flex; gap: 12px; margin-top: 28px; }
	.btn-submit { flex: 1; height: 42px; border-radius: 8px; border: none; background: linear-gradient(135deg, #1e5799, #2980b9); color: #fff; font-size: 14px; font-weight: 600; cursor: pointer; transition: all 0.2s; letter-spacing: 1px; }
	.btn-submit:hover { box-shadow: 0 4px 16px rgba(30,87,153,0.4); transform: translateY(-1px); }
	.btn-reset { flex: 1; height: 42px; border-radius: 8px; border: 1px solid rgba(255,255,255,0.12); background: rgba(255,255,255,0.04); color: rgba(200,210,230,0.7); font-size: 14px; cursor: pointer; transition: all 0.2s; }
	.btn-reset:hover { background: rgba(255,255,255,0.08); color: #e0eaf5; }
	.btn-back { display: inline-flex; align-items: center; gap: 4px; color: rgba(180,200,230,0.6); font-size: 12px; text-decoration: none; transition: color 0.2s; }
	.btn-back:hover { color: var(--cyan); }
</style>
<script language="javascript">
function check()
{
	  if(document.formAdd.orderno.value=="")
	  {
	     alert("请输入快递编号");return false;
	  }
	  if(document.formAdd.content.value=="")
	  {
	     alert("请输入快递描述");return false;
	  }
	  if(document.formAdd.username.value=="")
	  {
	     alert("请输入用户名");return false;
	  }
	  if(document.formAdd.userphone.value=="")
	  {
	     alert("请输入联系电话");return false;
	  }
	  if(document.formAdd.shijian.value=="")
	  {
	     alert("请输入时间");return false;
	  }
	  if(document.formAdd.status.value=="")
	  {
	     alert("请输入状态");return false;
	  }
	  if(document.formAdd.yname.value=="")
	  {
	     alert("请输入送物品人员名称");return false;
	  }
	  if(document.formAdd.yphone.value=="")
	  {
	     alert("请输入送物品人员电话");return false;
	  }
	  if(document.formAdd.pingjia.value=="")
	  {
	     alert("请输入客户评价");return false;
	  }
  return true;
}
</script>
</head>
<body>
<div class="card-wrap">
	<div class="card-top"></div>
	<div class="card-head">
		<h5><i class="bi bi-star"></i>快递员评价</h5>
		<a class="btn-back" href="javascript:history.back()"><i class="bi bi-arrow-left"></i> 返回</a>
	</div>
	<div class="card-body">
		<form action="<%=path %>/dqorder/update.action" name="formAdd" method="post">
			<div class="form-grid">
				<div><label class="fld-label">快递编号</label><input type="text" id="orderno" name="orderno" class="fld-input" readonly="readonly" value="${requestScope.bean.orderno}" /></div>
				<div><label class="fld-label">快递描述</label><input type="text" id="content" name="content" class="fld-input" readonly="readonly" value="${requestScope.bean.content}" /></div>
				<div><label class="fld-label">用户名</label><input type="text" id="username" name="username" class="fld-input" readonly="readonly" value="${requestScope.bean.username}" /></div>
				<div><label class="fld-label">联系电话</label><input type="text" id="userphone" name="userphone" class="fld-input" readonly="readonly" value="${requestScope.bean.userphone}" /></div>
				<div><label class="fld-label">时间</label><input type="text" id="shijian" name="shijian" class="fld-input" readonly="readonly" value="${requestScope.bean.shijian}" /></div>
				<div><label class="fld-label">送物品人员名称</label><input type="text" id="yname" name="yname" class="fld-input" readonly="readonly" value="${requestScope.bean.yname}" /></div>
				<div><label class="fld-label">送物品人员电话</label><input type="text" id="yphone" name="yphone" class="fld-input" readonly="readonly" value="${requestScope.bean.yphone}" /></div>
				<div><label class="fld-label">客户评价</label><input type="text" id="pingjia" name="pingjia" class="fld-input" readonly="readonly" value="${requestScope.bean.pingjia}" /></div>
				<div class="section-title">你的评价</div>
				<div><label class="fld-label">代送人员评分</label><input type="text" id="pingfen2" name="pingfen2" class="fld-input" value="${requestScope.bean.pingfen2}" onkeyup="this.value=this.value.replace(/\D/g,'')" onafterpaste="this.value=this.value.replace(/\D/g,'')" /></div>
				<div><label class="fld-label">代送人员评价</label><input type="text" id="pingjia2" name="pingjia2" class="fld-input" value="${requestScope.bean.pingjia2}" /></div>
			</div>
			<input type="hidden" id="status" name="status" value="3"/>
			<input type="hidden" id="yid" name="yid" value="${requestScope.bean.yid}"/>
			<input type="hidden" id="userid" name="userid" value="${requestScope.bean.userid}"/>
			<input type="hidden" name="id" value="${requestScope.bean.id}"/>
			<div class="btn-row">
				<button type="submit" class="btn-submit" onclick="return check()"><i class="bi bi-check-lg"></i> 提交</button>
				<button type="reset" class="btn-reset"><i class="bi bi-arrow-clockwise"></i> 重置</button>
			</div>
		</form>
	</div>
</div>
</body>
</html>
