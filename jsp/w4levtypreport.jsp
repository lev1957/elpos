<html>
<!-- -------------------- w4levtypreport.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<%@ include file="w3dhtml.jsp" %>
<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3calc.jsp" %>

function PswOk()
{
  //alert("PswOk")
  InputComments()
}

function InputComments()
{
 //alert("InputComments")
 var prm="w4repback.InputComments;"+GetVl("inputcomments",parent.hd)
 //alert("InputComments.prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("INPCMNT",PRM) D:PRM=0 PUT^%W1PRM("HRCLOCK",1) W 1' varName='PRM' varValue='prm' />
 self.location.reload()
}

function ClickOved(String,Dat)
{
  var a=getCookie("CLICKLEV"+GetJB())
  if ( a == '1' ) return
  setCookie("CLICKLEV"+GetJB(),"1",1)

  if ( typeof Dat == 'undefined' ) Dat=""
  var to="w4rpr.jsp?JB="+GetJB()+"&PSW=1&&GROUP=&OVED="+String+"&MEDAT="+Dat+"&ADDAT="+Dat+"&FROMREP=1"
  
  //CallIfr(to,"ifr",self,10,"96%","96%","2%","2%")
  var hrf=HrefWithoutFirst(self)
  PutHrf("HRFC-S",hrf)
  SaveScrollY(self,"LVTP")
  //alert("to="+to) 
  self.location.replace(to)
}

function Back()
{
  parent.ifrHide('MUST')
}

function OnLoad()
{
 //alert("OnLoad")

 <m:if expr='$G(%ARG("SHOW"))=0'>
  var hrf=parent.location.href
  var to="w4levtypreport.jsp?"+ParseTxt(hrf,"?",2,2)
  //alert("to="+to)
  self.location.replace(to)
 </m:if>

 var phd=parent.hd
 if ( phd !== null && phd !== undefined )
 {
 <m:if expr='($G(%ARG("SHOW"))=0)=0'>
   phd.location.replace("w4repback.jsp?JB="+GetJB())
 </m:if>
}

 SetScrollY("LVTP")
}

</script>
</head>

<body onLoad='OnLoad()'>
 <m:exec expr='D ^W4LEVTYP' />
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































