<html>
<!--
 -------------------- w4mrkmanit.jsp ----------------
-->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
 td {
      padding-right:10px
    } 
</style>

<script>

<%@ include file="w1procg.jsp" %>

function Close()
{
  parent.ifrHide("MUST","ifr")
}

function Print()
{
  self.print()
}

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

<div id="divprot" align="center" > 
 <m:exec expr='D ^W4MRKMIT($G(%ARG("DT")))' />
</div> 

<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>

</body>
</html>


















































































































































































