<!-- -------------------- w3kaka1.jsp ---------------- -->
<!DOCTYPE HTML>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:exec expr='D ^W3CSS' />

<style>
 .cldial {
  background-color:yellow 
 }
</style>

<script>
<%@ include file="w1prcg.jsp" %>

function procDialYes()
{
  alert("Dialog Yes") 
}

function procDialNo()
{
  alert("Dialog No") 
}

function procDialSelect()
{
  var sel=GetId("dialogSelect")
  if ( sel == null || sel == undefined ) return
  alert("index="+sel.selectedIndex+"  vl="+GetVl("dialogSelect"))
}

function OnLoad()
{
 MsgAN("TOTAL","",<m:out expr='$G(%ARG("KIND"))' />,"aaa~bbb~ccc","yellow~700")
}
</script>

<body onLoad="OnLoad()">
<%@ include file="w4msgdlg.jsp" %>
<button onClick="alert('Yes !')"> Press Me </button>
</body>
</m:session>
</body>
</html>







