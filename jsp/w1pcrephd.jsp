<html>
<!-- -------------------- w1pcrephd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG,^W3CSS' />
<%@ include file="w1jbarg.jsp" %>

<script>

<%@ include file="w1proc.jsp" %>

function Hide()
{
 var ifr=GetId("ifr",parent.rep)
 if ( ifr == null || ifr == undefined ) return
 ifr.style.visibility="hidden"
 ifr.src=""
}

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' onMouseDown='Hide()' >

 <div align="center">

 <marquee direction="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />" >
  <span style="color:green;font-size:<m:out expr='$$^W3FSZ(12)_";"_$$FONTFM^W3CSS' />;font-weight:bold" ><m:out expr='$$^%W1DICT("WAITREPORTCREATING")' /></span> 
 </marquee>

 <m:exec expr='D ^%W1HD("!"_$$REPNAME^%W1PCS)' />

 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































