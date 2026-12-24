<html>
<!-- -------------------- w4wrkeng.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>
<%@ include file="w1prcg.jsp" %>

function Save()
{
 var vl
 var st=""

 for ( i=1; i < 21 ; i++ )
 {
   vl=GetVl("ov"+i) 
   //console.log("i="+i+" vl="+vl)
   if ( +vl > 0 ) st=st+vl+"~"
 }

 var prm="w4wrkeng.Save;"+st
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4WRKENG(PRM)' varName='PRM' varValue='prm' />

 Back()
}

function Back()
{
 if ( BackHref("HRFB") ) return
}

</script>

</head>

<body>

 <m:exec expr='D ^W4WRKENG' />

</body>
</m:session>
</html>


















































































































































































