
<html>
<!-- ---------------- w3rcn.jsp --------------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3RCN" D ^%W1ARG,^W3CSS' /> 
<%@ include file="w1jbarg.jsp" %>

<head>
<script>

<%@ include file="w1procg.jsp" %>

function SubmClick()
{
 var nm=GetVl("name")
 var pele=GetVl("pele")
 var email=GetVl("email")
 var desc=GetVl("desc")
 var prm=U2L(nm)+";"+pele+";"+email+";"+U2L(desc)
 //alert("prm="+prm)
 prm=ClWeb(prm)
 var a=<m:serverExec expr='W $$SV^W3RCN(PRM)' varName='PRM' varValue='prm'/>
 //alert("a="+a)
 if (a==-2) { MsgA("TEXTTOOSHORT") ; return }
 self.close()
}

function OnLoad()
{
 <m:if expr='$$CCWEBR^W4PRM' >
  Back()
 </m:if>
}

function Back()
{
 self.close()
}

</script>
</head>

<body class="bodynext" onLoad="OnLoad()" >

<div align="center" style="width:100%;height:100%">
<m:exec expr='D ^W3RCN' />

<table dir="<m:out expr='$$^%W1DIR' />" border="0" color="<m:out expr='$$FGBODY^W3CSS($$COLOR^W3CSS)' />" >
 <tr>
  <td align="center" >
   <m:out expr='$$^%W1DICT("NAME")' />
  </td>
  <td align="center" >
   <input type="text" id="name" size="35" value="<m:out expr='$$H2U^%L1FRM($$NAME^W3RCN)' />" />
  </td>
 </tr>

 <tr>
  <td align="center" >
   <m:out expr='$$^%W1DICT("PELE")' />
  </td>
  <td align="center" >
   <input type="text" id="pele" size="35" value="<m:out expr='$$PELE^W3RCN' />" />
  </td>
 </tr>

 <tr>
  <td align="center" >
   <m:out expr='$$^%W1DICT("EMAIL")' />
  </td>
  <td align="center" >
   <input type="text" size="35" id="email" value="<m:out expr='$$EMAIL^W3RCN' />" onKeyUp="EnglishOnly(event,'email')" >
  </td>
 </tr>
 <tr><td>&nbsp;</td></tr>
 <tr>
  <td colspan="2">
   <textarea id="desc" rows="10" cols="60" style="<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(11)' />" >
   </textarea>
  </td>
 </tr>
 <tr>
   <td colspan="2"><table width="100%"><tr>
    <td width="30%">&nbsp;</td>
    <td><m:exec expr='D ROUNDBUT^%W1JS("submit",$$^%W1DICT("SUBMIT"),"SubmClick("_$G(JB)_")",$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(11)_";color:green;width:100%",",,white")' /></td>
    <td><m:exec expr='D ROUNDBUT^%W1JS("close",$$^%W1DICT("CLOSE"),"Back()","color:red","wh,22")' /></td>
    <td width="30%">&nbsp;</td>
   </tr></table></td>
 </tr>
</table>
</div>
</m:session>
</body>
</html>







































































