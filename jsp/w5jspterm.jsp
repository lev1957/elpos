<html>
<!-- ------------------- w3msgterm.jsp --------------- -->
<head>
<title>Message</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" />

<script language="javascript">AC_FL_RunContent = 0;</script>
<script src="w3anim.js" language="javascript"></script>

<script>

<%@ include file="w1proc.jsp" %>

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

<body dir="<m:out expr='$$^%W1DIR' />" >

<div align="center" >

<m:exec expr="D ^%W1ARG,^W3MSGTRM" />

</div>

</m:session>
</body>
</html>















































