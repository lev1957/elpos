<html>
<!-- -------------------- w4waitersreport.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<%@ include file="w3dhtml.jsp" %>
<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3calc.jsp" %>

function ChangeSort(scrn)
{
 var sort=GetId("sort") 
 if ( sort== undefined || sort == null ) return
 var sortnom=sort.selectedIndex+1
 var prm="w4waitersreport.ChangeSort;"+scrn+";"+sortnom+"~1"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S COD=$P(PRM,";"),SORT=$P(PRM,";",2) D SORT^%W1FREPB(SORT) W 1' varName='PRM' varValue='prm' />
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&SORT")
 hrf=hrf+"&SORT="+sortnom
 self.location.replace(hrf)
}

function OnLoad()
{
 <m:if expr='$G(%ARG("SHOW"))=0'>
  var hrf=parent.location.href
  var to="w4waitersreport.jsp?"+ParseTxt(hrf,"?",2,2)
  //alert("to="+to)
  self.location.replace(to)
 </m:if>

 <m:if expr='($G(%ARG("SHOW"))=0)=0'>
  //alert("OnLoad: hd")
  parent.hd.location.replace("w4repback.jsp?JB="+GetJB())
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()'>
 <m:exec expr='D ^W4DMLZ' />
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































