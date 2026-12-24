<html>
<!--  --------- w3hzhip.jsp --------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:exec expr='S W3CSS("NOBODY")=1 D ^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

function Select(ID)
{
 var el=document.getElementById(ID);
 el.select();
}

function SubmDisable()
{
 var el=document.getElementById("submhip");
 //alert("SubmDisable: el="+el)
 if (el===null) return;
 if (el===undefined) return;
 el.disabled=true
}

function SubmEnable()
{
 var el=document.getElementById("submhip");
 if (el===null) return;
 if (el===undefined) return;
 el.disabled=false
}

function KeyPress()
{
 if (event.keyCode===13) ToPrt()
}

function ToPrt()
{
 var VL=document.getElementById("srcid").value
 parent.prt.location.replace("<m:out expr='$S($$FAST^W3PRM:"w3hzprt",1:"w3hzprtn")' />.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&SRCH="+U2L(VL))
}
</script>
</head>

<body class="bodybg" align="center">
 <table dir="<m:out expr='$$^%W1DIR'/>" border="0" >
  <tr>
<m:if expr='$G(%ARG("SHOW"))=1' > 
    <td><span style="font-size:<m:out expr='$$^W3FSZ(12)' />">
        <m:out expr='$$^%W1DICT("SEARCHNAMEORCODE")'/>
        </span>
    </td>
    <td><input type="text" id="srcid" name="SRCH" size="<m:out expr='$$^W3FSZ(16)' />" onFocus="Select('srcid')" onKeyPress="KeyPress(this.value)" /></td>
    <td><input type="button" name="submhip" id="submhip" style="color:green" value="<m:out expr='$$^%W1DICT("GO")' /> "onClick="ToPrt()" /></td>
    <script>document.getElementById("srcid").readOnly=false</script>
</m:if>
<m:if expr='$G(%ARG("SHOW"))=0&$G(%ARG("CDKV"))&0' > 
  <td class="hdit" style="text-align:center"><m:out expr='$$H2U^%L1FRM($$SPA^%L1FRM($G(@$$^W3GL("PARSUG")@(%ARG("CDKV")))))' /></td>
</m:if>
  </tr>
 </table>
<script>
 BodyBorder()
</script>
</m:session>
</body>
</html>
























































