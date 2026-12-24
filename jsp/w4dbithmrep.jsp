<html>
<!-- -------------------- w4dbithmrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 

function Clear()
{
 var siba=""
 var msib=self.document.getElementsByName("siba")
 for ( i=0 ; i< msib.length ; i++ )
 {
   msib[i].checked = false
 }
}

function Show()
{
 var i,nomsib
 var siba=""
 var msib=self.document.getElementsByName("siba")
 for ( i=0 ; i< msib.length ; i++ )
 {
   if ( msib[i].checked )
   {
     nomsib=msib[i].id
     nomsib=nomsib.substr(4)
     siba=siba+nomsib+","
   }
 }
 siba=siba.substr(0,siba.length-1)
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&SIBA")
 hrf=hrf+"&SIBA="+siba
 self.location.replace(hrf)
}

function OnLoad()
{
 <m:if expr='($G(%ARG("SHOW"))=0)=0'>
  parent.hd.location.replace("w4repback.jsp?JB="+GetJB())
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()'>

 <div align="center">
  <m:exec expr='D ^W4DBITHM' />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































