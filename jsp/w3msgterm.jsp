<html>
<!-- ------------------- w3msgterm.jsp --------------- -->
<head>
<title>Message</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" />

<script language="javascript">AC_FL_RunContent = 0;</script>

<style>
body { height:98% }

 span { color: black }
</style>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4proc.jsp" %>

function FeedBack()
{
 self.location.replace("w3rcn.jsp?JB=<m:out expr='$G(JB)' />")
}

function Print()
{
 var prn=document.getElementById("msgprint")
 var cls=document.getElementById("msgclose")
 prn.style.visibility="hidden"
 cls.style.visibility="hidden"
 self.print()
 cls.style.visibility="visible"
 prn.style.visibility="visible"
}

function Finish(Code)
 {
  //alert("Code="+Code)
  if (Code.indexOf("!")>-1)
   { 
      var reg=confirm(Txt4Msg("SAVEYOURPROFILE",""))
      if (reg === true)
       {
        SaveProfile(); return;
       } 
    }  
   //alert("close")
   <m:if expr='$$DLVWEB^W4DLVCSR' >
     var to="w3orddet.jsp?JB=0&MSD=<m:out expr='$$GETP^%W1PRM("MSD")'/>&W4LKH=1&FIRST=1&DLVCSR=2&MKBL=<m:out expr='$$GETP^%W1PRM("MLZR")' />"
     <m:if expr='$$MMCC^W4PRM' >
      to=to+"&MMCC=1&MSDR0=<m:out expr='$$GETP^%W1PRM("MSDR0")' />"
     </m:if>
     /*
     var mkbl=getCookie("MKBL"+GetJB()) 
     if ( mkbl !== null && mkbl !== undefined )
     {
     
       to=to+"&MKBL="+mkbl
     }
     */
     self.location.replace(to)
     return
   </m:if>

   self.close()
 }

function SaveProfile()
  {
   var to="w3ordrg.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&CODE=NEW&TERMORD=1"
   //alert("SaveProfile: to="+to)
   window.location.replace(to)
   return;
  } 

var tm=null


</script>
</head>

<body class="bodynext" dir="<m:out expr='$$^%W1DIR' />" >

<div align="center" >

<m:exec expr="D ^%W1ARG,^W3MSGTRM" />
</m:session>
</body>
</html>















































