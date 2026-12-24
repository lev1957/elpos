
<html>
<!-- --------------- W4REP.JSP ----------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<title>Items per waiters sale report</title>
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4REP" D ^%W1ARG' />

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4REP")' />
</m:if>

<m:exec expr='D INIT^W4REP' /> 

<head>
<script>
  <%@ include file="w1procg.jsp" %>
 
function Back()
{

 <%@ include file="w4prsmnback.jsp" %>
}

function PswOk()
{
 parent.hd.Submit()
}

function OnLoad()
{
 //var hrf=HrefWithoutFirst(self) // -- 18/02/24
 //PutHrf("HRFREP-S",hrf)         // -----------

 //console.log("w4rep.OnLoad.hrf="+hrf)

 <m:if expr='$G(%ARG("NETREP"))' >
 PutHrf("REPBACK-S","w3stam.jsp?JB="+GetJB())
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFREP-S",hrf)
 return
 </m:if>

 <%@ include file="w4prsmndo.jsp" %>

}
</script>
 
</head>


<body onLoad="OnLoad()" >
  <%@ include file="w800.jsp" %>

  <script> 
  <m:if expr="$$ISQUERY^%W1PC" >
   var hrf=parent.location.href

   <m:if expr='$G(%ARG("NETREP"))' >
    hrf=HrefWithoutFirst(self)
   </m:if>

   //alert("hrf="+hrf)
   hrf=escape(hrf)
   var prm="w1procg.PutHrf;HRFREP;"+hrf
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N NMHRF,HRF S NMHRF=$P(PRM,";"),HRF=$P(PRM,";",2,200) D PUT^%W1PRM(NMHRF,HRF) W 1' varName='PRM' varValue='prm' />
  </m:if>
  </script>

  <m:if expr='(($G(%ARG("SHOW"))=0)=0)' >
   <m:if expr='+$$NEWMENU^W4PRM=0' >
    <m:exec expr='D ^%W1HD("!"_$$REPNAME^W4REP($G(%ARG("REPN"))))' /> 
   </m:if>
    <m:exec expr='S %REPN=$$REPN^W4REP S @$$^%W1GLPRM@("REPN")=%REPN' />

    <m:exec expr='N PROG S PROG=$$PROG^W4REP I $L(PROG) S:($E(PROG)="^")=0 PROG="^"_PROG D @PROG' /> 

    <m:if expr="$$ISQUERY^%W1PC" >
      <m:exec expr='N NEWMENU S NEWMENU=1 D QUERYMN^%W1PC' /> <!-- QUERIES LIST -->
    </m:if>  

    <m:if expr="'$$ISQUERY^%W1PC" >
     <script> 
      self.location.replace("w1query.jsp?JB=<m:out expr='+$G(JB)' />&FIRST=1")
     </script>
    </m:if>

   </m:if>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</body>
</m:session>
</html>


































