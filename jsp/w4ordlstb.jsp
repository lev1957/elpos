<html>
<head>
<!-- ----------------------- w4ordlstb.jsp ----------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W4CSS" /> 

<script>
<%@ include file="w1proc.jsp" %>

function ShowOrd(el,Nom)
{
 /*
 SaveScrollY(self)
 //el.style.backgroundColor="yellow"
 var hrf=HrefWithoutFirst(parent)
 PutHrf("HRF-S",hrf)
 parent.location.replace("w4ordvw.jsp?JB="+GetJB()+"&ORD="+Nom+"&VIEW=1&FIRST=1")
 */

 CurrentBorder(el)

 setCookie("OPNWND"+GetJB(),"1",1)
 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+Nom+"&VIEW=1&FIRST=1&OPNWND=1"
 OpenWindow(to)

} 

function ToGo(ord)
{
   var hrf=HrefWithoutFirst(parent)
   PutHrf("HRF-S",hrf)
   var prm="w4ordls.ToGo"
   var killhrf=1
   <m:if expr='$$GETP^%W1PRM("W4BO")'>
   killhrf=""
   </m:if>
   //alert("hrf="+hrf)
   parent.location.replace("w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&KILLHRF="+killhrf+"&FIRST=1")
}

function ToPay(ord)
{
   var hrf=HrefWithoutFirst(parent)
   PutHrf("HREF",hrf)
   parent.location.replace("w4pay.jsp?JB="+GetJB()+"&ORD="+ord+"&FIRST=1")
}

function ChangeCursor(El)
{
  El.style.cursor="pointer"
} 

function OnLoad()
{
 SetScrollY()
}
</script>
</head>

<body onLoad="OnLoad()">

<m:exec expr="D ^W4ORDLS" />

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>
</body>
</html>



























