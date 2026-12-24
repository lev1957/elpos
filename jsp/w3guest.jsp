<html>
<!-- ---------------------------  w3guest.jsp --------------------- -->
<head>
<title>Input Page</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:if expr='$D(%ARG("MSD"))' >
 <m:exec expr='S W3CSS("MSD")=%ARG("MSD") D ^W3CSS K W3CSS' /> 
</m:if >
<m:exec expr='S JBOLD=$G(JB) K JB,%ARG("JB")' />
<m:setSessionId expr='$$^%W1SsID("W3ORD")' />
<m:exec expr='I $G(JBOLD),$D(@$$^W4GL("W3PRM")@("COLOR",JBOLD)) S @$$^W4GL("W3PRM")@("COLOR",JB)=@$$^W4GL("W3PRM")@("COLOR",JBOLD)' />
<m:exec expr='D ^%W1ARG' />
<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<%@ include file="w3dhtml.jsp" %>
<script>
var eStr="NURSE"
<m:exec expr="D CLRNMB^%W1JS,PARSE^%W1JS,LEN^%W1JS,NEWORD^%W1JS" />


<%@ include file="w1proc.jsp" %>

function Registry(jb)  // --- first time registry
{
 var phone=document.getElementById("phoneid").value
 var home=document.getElementById("homeid").value
 self.location.replace("w3ordrg.jsp?JB="+jb+"&CODE="+phone+"!&HOME="+home+"&FULLWIN=1");
}

function GuestSubm(jb,e)
{
  if (e===null) return;
  if (e===undefined) return;
  //alert("ev="+e.which)
  if (e.keyCode===13) {GuestOrd(jb);return; }
  if (e.which===13) {GuestOrd(jb);return; }
}

function CheckTel()
{
  var code="";
  var home="";
  var ph=document.getElementById("phoneid")

  if (ph !== null && ph !== undefined)
    {code=ph.value}

  var hm=document.getElementById("homeid")
  if (hm !== null && hm !== undefined)
    {home=hm.value}
  
  if (code.length<7 )
  {
   MsgA("INVALIDPHONENUMBER");
   ph.focus()
   return false;
  }
  
  var cod1=code.replace(/-/g,"")
  //alert("cod1="+cod1)
  if (isNaN(cod1))
  {
   MsgA("INVALIDPHONENUMBER");
   ph.focus()
   return false;
  }
  <m:if expr='$$^%W1LNG="H"' >
  if (cod1.length !==7 && cod1.length !==10 && cod1.length !=9)
  {
   MsgA("INVALIDPHONENUMBER");
   ph.focus()
   return false;
  }
  </m:if>

  if (home.length<1 )
  {
   MsgA("INVALIDHOMENUMBER");
   hm.focus();
   return false;
  }
  return true;
}


function GuestOrd(jb)
{ 
  if (!CheckTel()) return; 
  var code=document.getElementById("phoneid").value
  var home=document.getElementById("homeid").value
  NewOrd(jb,code+"!~"+home)
}

function ShowStat(jb)
{
  if (!CheckTel()) return; 
  var Code=document.getElementById("phoneid").value
  var home=document.getElementById("homeid").value
  window.location.replace("w3rcvord.jsp?JB="+jb+"&PC=4&PHONE="+Code+"&HOME="+home+"&MSD=<m:out expr='$G(%ARG("MSD"))' />")
}

function ToEnter()
 {
  self.location.replace("w3enter.jsp?MSD=<m:out expr='$G(%ARG("MSD"))' />");
 }

function OnLoad()
{
 var clr=getCookie("COLOR")
 if (clr !=="" && clr !== null )
 { var prm=<m:out expr='$G(JB)' />+";"+clr;
   var a=<m:serverExec expr='D CHNCLR^W3PRM(PRM) W 1' varName='PRM' varValue='prm' />
 } 
 document.getElementById("phoneid").focus()
}

</script>
</head>

<!-- ---------------------------- BODY -------------------------- -->
<body onKeyPress="GuestSubm(<m:out expr="JB" />,event)" onLoad="OnLoad()" >
<m:exec expr='D ^%W1ARG' />

<m:exec expr='D ^%L1WEBHD($$^W3MSDG(MSD),"T")' />

<br><br>
<div align="center">

<table width="<m:out expr='$S($$^%W1LNG="R":"100%",1:"98%")' />" border="0" style="font-size:<m:out expr='$$^W3FSZ' />" cellspacing="10" dir="<m:out expr="$$^%W1DIR" />" id="TblPsw" name="TblPsw" >
<tr>
  <td width="25%">&nbsp;</td>
  <td width="20%">&nbsp;</td>
  <td width="15%">&nbsp;</td>
  <td width="40%" rowspan="<m:out expr='$$ROWLOG1^W3PRM' />" align="center" <a href="#" onClick="GuestOrd('<m:out expr="+$G(JB)"/>')" ><img src="<m:out expr='$$PIC^W3HZPRT("log1")' />" /></a></td> 
</tr>

<tr>
 <td align="<m:out expr='$S($$^%W1DIR="RTL":"left",1:"right")' />"><m:out expr='$$^%W1DICT("PHONE")' />&nbsp;&nbsp;</td>
 <td>&nbsp;&nbsp;<input type="text" dir="LTR" name="phone" id="phoneid"
  size="17" maxlength="14" style="color:blue;font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />" value="<m:out expr='$G(%ARG("PHONE"))' />" /></td>
</tr>
<tr><td align="<m:out expr='$S($$^%W1DIR="RTL":"left",1:"right")'/>" ><m:out expr='$$^%W1DICT("HOMENMB")' />&nbsp;&nbsp;</td>
 <td> &nbsp;
  <input type="text" dir="LTR" name="home" id="homeid" size="2" maxlength="3"
   style="color:blue;font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />"
   value="<m:out expr='$G(%ARG("HOME"))' />"
   onKeyPress="GuestSubm(<m:out expr='+$G(JB)' />,event)" />
 </td> 
</tr>

<tr>
  <td height="35"></td>
  <td align="center" cellpadding="20"><input type="button" class="btnmenu" name="ord" id="ordid" value="<m:out expr='$$^%W1DICT("NEWORD")' />" onClick="GuestOrd('<m:out expr='+$G(JB)' />')" /></td>
  <td></td>
</tr>

<tr>
  <td height="35"></td>
  <td align="center" cellpadding="20"><input type="button" class="btnmenu" name="reg" id="regid" value="<m:out expr='$$^%W1DICT("REGISTRY")' />" onClick="Registry('<m:out expr='+$G(JB)' />')" /></td>
  <td></td>
</tr>

<tr>
  <td height="35"></td>
  <td align="center" ><input type="button" name="statord" id="statordid" class="btnmenu" value="<m:out expr='$$RPL^%L1FRM($$^%W1DICT("ORDERSTATUS")," ","&nbsp;")' />" onClick="ShowStat('<m:out expr="+$G(JB)" />')" /> </td>
</tr>

<tr>
  <td height="35"></td>
  <td align="center" ><input type="button" class="btnback" name="back" id="backid" value="<m:out expr='$$RPL^%L1FRM($$^%W1DICT("BACK")," ","&nbsp;")' />" onClick="ToEnter()"</td>
</tr>

<tr>
  <td>&nbsp;</td>
  <td>&nbsp;</td>
</tr>

<tr>
  <td>&nbsp;</td>
  <td>&nbsp;</td>
</tr>

<tr>
  <td>&nbsp;</td>
  <td style="font-size:<m:out expr='$$^W3FSZ(18)' />">
  <m:if expr='$$DEMO^W3PRM(%ARG("MSD"))=0' >
   <m:exec expr='W $$LEVREF^W3MEMBER' />
  </m:if>
     <m:out expr='$$^%W1DICT("LEVMAIN")' />
  <m:if expr='$$DEMO^W3PRM(%ARG("MSD"))=0' >
    </a>
  </m:if>
  </td>
</tr>

<tr>
  <td>&nbsp;</td>
  <td style="font-size:<m:out expr='$$^W3FSZ(18)' />">
  <m:if expr='$$DEMO^W3PRM(%ARG("MSD"))=0' >
   <m:exec expr='W $$LEVREF^W3MEMBER' />
  </m:if>
     WWW.2ORDER.ORG
  <m:if expr='$$DEMO^W3PRM(%ARG("MSD"))=0' >
   </a>
  </m:if> 
  </td>
</tr>

<tr>
  <td>&nbsp;</td>
  <td>&nbsp;</td>
</tr>

</table>
</div>
<script>
 <m:if expr='$L($G(MSG))' >
    Msg('<m:out expr="MSG" />')
    <m:exec expr='K %ARG("MSG"),MSG' />
 </m:if>
</script>
</m:session>
</body>
</html>







































































































































































































































































































































