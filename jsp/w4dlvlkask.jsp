<html>
<head>
<title>Report's queries</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<!-- ------------------------- W4DLVLKASK ------------------- -->
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS K @$$^%W1GLPRM@("CURSORT")' />

<script>
<%@ include file="w1proc.jsp" %>

function MsgClose()
 {
   document.getElementById("ifrmsg").style.visibility = "hidden"
   var a="<m:out expr='$G(%ARG("FOCUS"))' />"
   if ( a=="") return true;
   //alert("a="+a)
   if (a.indexOf(":") > -1 )
   {
    var a=ParseTxt(a,":",2,20)
   }
   FocSelTO(a,self)

   document.getElementById("ifrmsg").src=""

   return true
 }

function CloseIfr()
{
 GetId("ifr").style.visibility="hidden"
 GetId("ifr").src=""
}

function Find(idel,glb)
{
 //alert("el="+el)
 if ( typeof glb == 'undefined' ) { glb = "PAR" }
 noIfrHide=0;
 var elv=GetVl(idel)
 //if (elv == '' ) { return }

 var fr=document.getElementById("ifr")
 
 glb=ArgGl(glb)

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+U2L(elv)+"&ID="+idel+"&GL="+glb

 fr.src=to

 fr.style.left="130px"
 fr.style.width="450px"
 fr.style.height="450px"
 fr.style.top="110px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function OnLoad()
{
 <m:if expr='$G(%ARG("FIRST"))' >
  var prm="w1query.OnLoad;"
  var hrf=self.location.href 
  hrf=HrefWithoutPrmS(hrf,"FOCUS")
  setCookie("QRHRF"+GetJB(),escape(hrf),1)

  <m:if expr='$L($G(%ARG("FOCUS")))' >
   var a="<m:out expr='%ARG("FOCUS")' />"
   if (a.indexOf("DT:") > -1 )
   {
    MsgI("INVALIDDATE")
   }
   else if ( a.indexOf(":") > -1 )
   {
    MsgI(ParseTxt(a,":",1,1))
   }
   else 
   {
    MsgI("INVALIDRANGE")
   }
  </m:if>
 </m:if> //-- FIRST

}
</script>
</head>

<body onLoad="OnLoad()" onMouseDown="CloseIfr()" >
 <m:exec expr='S %REPN=$G(@$$^%W1GLPRM@("REPN"))' />

 <m:exec expr='S QUERY=%ARG("QUERY"),@$$^%W1GLPRM@("QUERY")=QUERY' />
 <m:exec expr='D ^%L1WEBHD($$REPNAME^%W1PCS,"TW90%S","hd1")' /> <!-- header -->
 <m:exec expr='D SETPRMQ^%W1PC(QUERY)' /> <!-- query - current -->

 <!-- ----------------- SHEILTA --------------------- -->
  <m:if expr='$G(%ARG("FIRST"))' >
    <m:exec expr="D V0^W4DLVLK" /> <!-- form -- show parameters - save to PRM file -->
    <m:exec expr='D START^%W1PCBEG(JB)' /> <!-- START TIME --> 
  </m:if>

  <!-- ----------------- HISHUV --------------------- -->
  <m:if expr='+$G(%ARG("FIRST"))=0' >
    <m:if expr='$$CHECKPRM^%W1PCS=""' > <!-- -- OK --- -->
     <m:exec expr='D GET^%W1PCIN(JB)' />
     <script>
      var to="w1pcrep.jsp"
      var hrf=self.location.href
      to=to+"?"+ParseTxt(hrf,"?",2,2)
      self.location.replace(to)
     </script>
    </m:if> 

    <m:if expr='$L($$CHECKPRM^%W1PCS)' > <!-- -- NOK --- -->
     <script>
       hrf=getCookie("QRHRF"+GetJB())
       hrf=hrf+"&FOCUS=<m:out expr='$$CHECKPRM^%W1PCS' />"
       //alert(unescape(hrf))
       self.location.replace(unescape(hrf))
     </script>
    </m:if>
  </m:if>
    
  <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
  <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>






