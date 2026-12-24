<html>
<!-- -------------------- w4chncnf.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4CHNCNF" D ^%W1ARG,^W3CSS' /> 

<style>
 <m:exec expr='S EEFROM="W4CHNCNF" D ^W3CSM' /> 
</style>

<script>

<%@ include file="w1procg.jsp" %>

function ClickConf(conf,el)
{
  var i
  var Tbl=GetId("TblConf")
  setCookie("CONF"+GetJB(),conf,1)

  for ( i=0 ; i< Tbl.rows.length ; i++ )
  {
    Tbl.rows[i].cells[0].style.backgroundColor="lightgrey"
    Tbl.rows[i].cells[0].style.color="black"
  }

   el.style.backgroundColor="red"
   el.style.color="white"
  
}

function Submit()
{
   var conf=getCookie("CONF"+GetJB())
   var prm="w4chncnf.Submit;"+conf

   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W4CHNCNF(PRM)' varName='PRM' varValue='prm' />  

   Back()
} 

function Back()
{
  setCookie("CONF"+GetJB(),"",0)

  parent.ifrHide('MUST')
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">

  <m:exec expr='D ^W4CHNCNF' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































