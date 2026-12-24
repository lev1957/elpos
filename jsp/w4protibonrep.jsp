<html>
<!-- -------------------- w4protibonrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 

function ErrOnly()
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"ERRONLY") 

 var er=document.getElementsByName("erronly")
 var err 
 if ( er[0] !== null && er[0] !== undefined )
 {
   if (er[0].checked ) err='0'
 } 
 if ( er[1] !== null && er[1] !== undefined )
 {
   if (er[1].checked ) err='1'
 } 
 hrf=hrf+"&ERRONLY="+err
 self.location.replace(hrf)
}

function ShowOrd(ord)
{
  var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&FIRST=1"
  CallIfr(to,"ifr",self,10,"96%","90%","2%","5%")
}

function OnLoad()
{
 <m:if expr='($G(%ARG("SHOW"))=0)=0'>
  parent.hd.location.replace("w4repback.jsp?JB="+GetJB())
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' onMouseDown="ifrHide('MUST')" >

 <div align="center">
  <m:exec expr='D ^W4PROTIB($G(MEDAT),$G(ADDAT))' />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































