<html>
<!-- -------------------- w4hfkls.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CBHB")' />
</m:if>
<m:exec expr='D ^W3CSS' />
<m:exec expr='I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1procg.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

function SaveHrf()
{
 var hrf=HrefWithoutFirst(self)
 PutHrf("HRFCLS",hrf)
}

function Back()
{

 if ( BackHref("HRFCHECKS") ) return

  self.location.replace("w4checks.jsp?JB="+GetJB())
} 

function NewDeposition()
{
 var dat=GetVl("dathfk")
 if ( dat == "" )
 {
   MsgA("MUSTCHOICEDATE")
   return
 }

 SaveHrf()
 self.location.replace("w4hfk.jsp?JB="+GetJB()+"&DATHFK="+dat+"&FIRST=1")
}

function ShowDeposition(nomhfk)
{
 SaveHrf()

 var to="w4hfk.jsp?JB="+GetJB()+"&NOMHFK="+nomhfk+"&FIRST=1"
 self.location.replace(to)
}

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' ">

 <div align="center">
  <m:exec expr='D ^%W1HD("DEPOSITIONS")'/>

  <m:exec expr='D ^W4HFKLS' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































