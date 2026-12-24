<html>
<!-- -------------------- w4prmmdp.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4LKHPRM" D ^%W1ARG,^W3CSS' /> 

<script>

<%@ include file="w1procg.jsp" %>

function Submit()
{
   var Tbl=GetId("TblPrm")
   var prm0="w4lkhprm.Submit;"
   var i

   var cur=GetVl("conf")
   var maxconf="<m:out expr='$$MAXCONF^W4PRMMDP' />"

   for ( i = 1; i< ( +maxconf+1) ; i++ )
   {
    //alert('i='+i+" maxconf="+ maxconf)
    prm=prm0+i+";"+cur+";"+CrTblPrm(Tbl,i+1)
    //alert("prm="+prm) 
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4PRMMDP(PRM)' varName='PRM' varValue='prm' />  
   }

   Back()
} 

function Back()
{
  BackHref("HRFSRV")
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <m:exec expr='D ^%W1HD("PRINTERCONFIGURATIONS")' />

  <m:exec expr='D ^W4PRMMDP' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































