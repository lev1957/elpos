<html>
<!-- -------------------- w4mzv.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(JB)=0' >
 <m:setSessionId expr='$$^%W1SsID("W4MZV")' />
</m:if>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS'  />

<script>
<%@ include file="w1prcg.jsp" %>

function OnKeyPress(ev)
{
 //alert("evk="+ev.keyCode)
 if ( ev.keyCode == 13 ) { Submit() ; return }
 if ( ev.which == 13 ) { Submit() ; return }
}

function Submit()
{
 var usr=GetVl("usr")
 var psw=GetVl("psw")
 var to="w4msdmzv.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&USR="+usr+"&PSW="+psw+"&NET=2&FIRST=1"
 CallIfr(to,"ifr",self,10,"95%","98%","4%","1%")
}

function OnLoad()
{
  var wd=InnerWidth()
  var hg=InnerHeight()
  //alert("wd="+wd+"  hg="+hg)

  if ( hg/wd > 1.5 )
  {
   var tbl= GetId("Tbl")
   if (tbl)
   {
    <m:if expr='($$GETP^%W1PRM("TABLET")=2)=0'>
     var prm="w4mzv.OnLoad"
     var a=<m:serverExec expr='D PUT^%W1PRM("TABLET",2) W 1' varName='PRM' varValue='prm' />
     var hrf=self.location.href
     if ( hrf.indexOf("JB=") < 0 ) hrf=hrf+"&JB="+GetJB()
     self.location.replace(hrf) 
    </m:if>
   } 
  }

  document.addEventListener('contextmenu', function(event) {
   event.preventDefault()
  });
}
</script>

</head>

<body onLoad="OnLoad()">
<m:exec expr='D ^W4MZV' />
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
</body>
</m:session>
</html>


















































































































































































