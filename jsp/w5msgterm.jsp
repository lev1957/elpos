<html>
<!-- ------------------- w5msgterm.jsp --------------- -->
<head>
<title>Message</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" />
<style>
 body {
      <m:out expr='$$BGBDSMALL^W3CSM(1)' />
      }

</style>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w5proc.jsp" %>

function FeedBack()
{
 self.location.replace("w5rcn.jsp?JB=<m:out expr='$G(JB)' />")
}

function Finish(Code)
 {
  //alert("Code="+Code)
  if (Code.indexOf("!")>-1)
   { 
      var reg=confirm(Txt4Msg("SAVEYOURPROFILE",""))
      if (reg === true)
       {
        SaveProfile(Code); return;
       } 
    }  
   //alert("close")

   Back2Rest()
 }

function SaveProfile(Code)
  {
   var hrf=HrefWithoutFirst(self)
   PutHrf("HRFOP",hrf)
   var to="w5ordrg.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&CODE="+Code+"&TERMORD=1"
   //alert("SaveProfile: to="+to)
   window.location.replace(to)
   return;
  } 

var tm=null


</script>
</head>

<body dir="<m:out expr='$$^%W1DIR' />" >

<div align="center" >

<m:exec expr="D ^%W1ARG,^W5MSGTRM" />

</div>

</m:session>
</body>
</html>















































