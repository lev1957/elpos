<html>
<!-- -------------------- w4hsvlrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<%@ include file="w4stylebut.jsp" %>

<script>

<%@ include file="w1proc.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 

function CreateNewFile(reg)
{
 MsgI("WAIT")
 var to="w4hsvlrep.jsp?JB="+GetJB()+"&REG="+reg+"&NEW=1"
 //alert("to="+to)
 self.location.replace(to) 
}

function OnLoad()
{
}

function Show(ind)
{
 var to="w4hsvlrep.jsp?JB="+GetJB()+"&IND="+ind+"&REG=<m:out expr='$G(%ARG("REG"))' />"
 //alert("to="+to)
 self.location.replace(to)
}

function Print()
{
 var arrtbl = document.getElementsByTagName("table")
 var i;

 GetId("divbut").style.visibility="hidden"

 GetId("TblHsv").style.fontSize="10pt"

 self.print()
}

function Submit() // -- HAAVARAT NETUNIM LE HASHAVSHEVET
{
 var prm="w4hsvlrep.Submit;<m:out expr='$G(%ARG("REG"))' />"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D ^W4HSVLK(PRM) W "[["_$ZSY_"]]"' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a.indexOf("[[0]]") == -1 )
 {
  alert("Error "+a)
  return
 }

 MsgA("DONE")
 Back()
}

function Back()
{
 var to="w4hsv.jsp?JB="+GetJB()+"&REG=<m:out expr='$G(%ARG("REG"))' />"

 parent.location.replace(to)
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <m:exec expr='D ^W4HSVL' />
 </div>

 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































