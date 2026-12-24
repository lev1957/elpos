
<html>
<!-- -------------------- w1hbed.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

function ShowHebrew()
{
 var txt=GetId("text")
 if ( !txt ) return
 ShowHebrew1(txt.value)
}

function ShowHebrew1(txtvl)
{
 var prm=txtvl
 var a=<m:serverExec expr='W $$H2U^%L1FRM(PRM)' varName='PRM' varValue='prm' />
 GetId("txtou").innerHTML=a
}

function InversText() {
  const txt = document.getElementById("text");

  const reversed = txt.reverse();


  ShowHebrew1(reversed)
}

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <m:exec expr='D ^W1HBED' />
 </div>
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































