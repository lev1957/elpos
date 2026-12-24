<html>
<!-- ---------------------------  w3psw.jsp --------------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<title>Input Page</title>

<m:if expr='$D(%ARG("MSD"))' >
 <m:exec expr='S W3CSS("MSD")=%ARG("MSD") D ^W3CSS' /> 
</m:if >

<%@ include file="w3dhtml.jsp" %>
<script>
var eStr="NURSE"
<m:exec expr="D CLRNMB^%W1JS,PARSE^%W1JS,LEN^%W1JS,NEWORD^%W1JS" />


<%@ include file="w1proc.jsp" %>

function Registry(jb)  // --- first time registry
{
 self.location.replace("w3ordrg.jsp?JB="+jb+"&CODE=NEW&FULLWIN=1");
}

function LoadUrl()
{
 self.moveTo(0,0)
 var us=document.getElementById("userid")
 us.value=getCookie("user")
 var psw=document.getElementById("pswid")
 psw.value=getCookie("psw")
 var chk=document.getElementById("chkRmb")
 if (us.value !=="") (chk.checked=true)
 else (chk.checked=false)
 if (us.value.length===0)
 { us.focus()}
 else {psw.focus()}

}

eNmb=eStr.charCodeAt(1)*2

function Submit(jb) // ---  if was click on submit 
{
 var user=document.getElementById("userid");
 var psw=document.getElementById("pswid");
 var chk=document.getElementById("chkRmb");
 if ( user.value !=="" && psw.value !=="" )
  { RememberMe(chk) }
 var prm=ClearNmb(user.value)+"~"+Encr(ClearNmb(psw.value));
 var addr="w3submit.jsp?JB="+jb+"&PRM="+escape(prm)+"&FULLWIN=1" ;
 window.location.replace(addr);
}

function KeyPress(jb,e)
{
 var subm=document.getElementById("submgsid")
 if (subm !==null ) return ;
 if (e===null) return;
 if (e.keyCode===13 ) {Submit(jb);return;}
 if (e.which===13 ) {Submit(jb);return;}
}

function SendMail(jb)
{
 var user=document.getElementById("userid")  
 //alert("SendMail: user.value="+user.value+"  user.value.length="+user.value.length)
 if (user.value.length<4)
   { Msg("MUSTUSER",""); user.focus(); return; }
 var prm=user.value+"~"+jb
 var a=<m:serverExec expr='W $$^W3SNDPSW(PRM)' varName='PRM' varValue='prm' />
 //alert("SendMail: a="+a)
 if (+Parse(a,"~",1,1) <0 )
  {
    if (+a=== -1) { Msg("RSTRNERROR"); return;}
    if (+a=== -2) { Msg("USERERROR"); return;}
    Msg("ERROR"); return;
  }
 Msg("SENDPSW")
}

function Guest(jb)
{
  var ph=document.getElementById("tdphoneid")
  var a='<table border="0" dir="<m:out expr='$$^%W1DIR' />" ><tr><td>'
  a=a+'&nbsp;<m:out expr='$$^%W1DICT("PHONE")' />&nbsp;:&nbsp;</td>'
  a=a+'<td>&nbsp;<input type="text" dir="LTR" name="phone" id="phoneid" size="16" maxlength="14"'
  a=a+' style="color:blue;font-size:12pt" /></td></tr>'
  a=a+"<tr><td>&nbsp;<m:out expr='$$^%W1DICT("HOMENMB")' />&nbsp;:&nbsp;</td>"
  a=a+'<td>&nbsp;<input type="text" dir="LTR" name="home" id="homeid" size="2" maxlength="3"'
  a=a+' style="color:blue;font-size:12pt"'
  a=a+' onKeyPress="GuestSubm('+jb+',event)" /></td></tr>'
  a=a+'<tr><td></td><td>&nbsp;<input type="button" name="submgs" id="submgsid"'
  a=a+' value="<m:out expr='$$^%W1DICT("SUBMIT")'/>"'
  //a=a+' style="font-size:12pt"'
  a=a+' onClick="GuestOrd('+jb+')"'
  a=a+' onKeyPress="GuestSubm('+jb+',event)"'
  a=a+' </td></tr>'
  a=a+"</table>"
  //alert(a)
  ph.innerHTML=a

 var phid=document.getElementById("phoneid")
 if (phid===null) return;
 phid.focus()
}

function GuestSubm(jb,e)
{
  if (e===null) return;
  //alert("ev="+e.which)
  if (e.keyCode===13) {GuestOrd(jb);return; }
  if (e.which===13) {GuestOrd(jb);return; }
}

function GuestOrd(jb)
{
  //alert ("GuestOrd: jb="+jb)
  var code="";
  var home="";
  var ph=document.getElementById("phoneid")
  if (ph !== null)
    {code=ph.value}
  //alert ("GuestOrd: code="+code)
  var hm=document.getElementById("homeid")
  if (hm !== null)
    {home=hm.value}
  
  //alert ("GuestOrd: home="+home)

  if (code.length<4)
  {
   MsgA("INVALIDNUMBER");
   return;
  }

  NewOrd(jb,code+"!~"+home)
}

function ShowStat(jb)
{
 var Code=document.getElementById("userid").value
 var psw=document.getElementById("pswid").value
 var prm=Code+"~"+psw
 var a=<m:serverExec expr='W $$TEST^W3ORDLK(PRM)' varName="PRM" varValue="prm" />
 //alert("a="+a)
 if (+a===0) {Code=""}
 window.location.replace("w3ordst.jsp?JB="+jb+"&USER="+Code+"&MSD=<m:out expr='$G(%ARG("MSD"))' />")
}

function ToRstrn()
 {
  self.location.replace("<m:out expr='$$MAINWEB^W3PRM' />?FULLWIN=<m:out expr='$G(%ARG("FULLWIN"))' />");
 }

function Encr(txt)
{
 var txt1=""
 for (var i=0; i<txt.length; i++)
  {
    txt1=txt1+String.fromCharCode(eNmb-txt.charCodeAt(i))
  }
 return txt1;
}

function RememberMe(el)
{
 var user,psw;
 if (el.checked)
  {
    user=document.getElementById("userid")
    if (user!==null)
     {
       if (user.value!=="")
        {setCookie("user",user.value,1)}
     }
    psw=document.getElementById("pswid")
    if (psw!==null)
     {
       if (psw.value!=="")
        {setCookie("psw",psw.value,1)}
     }
  }
 if (!el.checked)
  {
    setCookie("user","",1)
    setCookie("psw","",1)
  }
}

</script>
</head>

<!-- ---------------------------- BODY -------------------------- -->
<body onLoad="LoadUrl()">
<m:setSessionId expr='$$^%W1SsID("W3ORD")' />
<m:exec expr='D ^%W1ARG' />

<m:exec expr='D PUT^%W3DEB("W3PSW","MSD=MSD")' />
<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<m:exec expr='D ^%L1WEBHD($$^W3MSDG(MSD),"T")' />

<br><br>
<div align="center">

<table width="<m:out expr='$S($$^%W1LNG="R":"100%",1:"98%")' />" border="0" style="font-size:14pt" dir=<m:out expr="$$^%W1DIR" /> id="TblPsw" name="TblPsw" >
<tr>
  <td width="20%">&nbsp;</td>
  <td width="20%">&nbsp;</td>
  <td width="20%">&nbsp;</td>
  <td width="5%">&nbsp;</td>
  <td width="35%" rowspan="<m:out expr='$$ROWLOG1^W3PRM' />" <a href="#" onClick="Submit('<m:out expr="$G(JB)"/>')" ><img src="<m:out expr='$$PIC^W3HZPRT("log1")' />" /></a></td> 
</tr>

<tr>
  <td class="psw" style="text-align:<m:out expr='$S($$^%W1DIR="RTL":"left",1:"right")'/>"> <m:exec expr='W $$^%W1DICT("USERCODE")' /></td>
  <td class="psw" dir="LTR"><input type="text" name="user" id="userid" style="width:100%;font-size:14pt" ></td>
<!--  
  <td style="font-size:12pt"><a href="#" onClick="Registry('<m:out expr='$G(JB)'/>')" /><m:out expr='$$^%W1DICT("REGISTRY")' /></td>
-->
  <td>&nbsp;</td> 
</tr>

<tr>
  <td class="psw" style="text-align:<m:out expr='$S($$^%W1DIR="RTL":"left",1:"right")' />"><m:exec expr='W $$^%W1DICT("PASSWORD")' /></td>
  <td class="psw" dir="LTR" ><input type="password" name="psw" id="pswid" style="width:100%;font-size:14pt" onKeyPress="KeyPress('<m:out expr="$G(JB)" />',event)" /></td>
  <td style="color:blue; font-size:12pt">
    <m:out expr='$$^%W1DICT("REMEMBERME")' />
    <input type="checkbox" id="chkRmb" style="<m:out expr='$$BGBODY^W3CSS($$COLOR^W3PRM)' />;border:0px" />
  </td>
</tr>

<tr>
  <td height="35"></td>
  <td align="center" >
     <input type="button" name="subm" id="submid" class="btnmenu" value="<m:out expr='$$^%W1DICT("SUBMIT")' />" onClick="Submit('<m:out expr="$G(JB)"/>')" />
  </td>
  <td style="text-align:<m:out expr='$S($$^%W1LNG="H":"right",1:"left")' />" ><a href="#" onClick="SendMail('<m:out expr='+$G(JB)' />')" style="font-size:12pt;" > <m:out expr='$$^%W1DICT("FORGETPSW")' /></a></td>
</tr>

<tr>
  <td height="35"></td>
  <td align="center" cellpadding="20"><input type="button" class="btnmenu" name="reg" id="regid" value="<m:out expr='$$^%W1DICT("REGISTRY")' />" onClick="Registry('<m:out expr='$G(JB)' />')" /></td>
  <td></td>
</tr>

<tr>
  <td height="35"><m:out expr='$$^%W1DICT("WANT2GUEST")' /></td>
  <td align="center" id="tdrandid">
    <input type="button" class="btnmenu" name="random" id="randomid" value="<m:out expr='$$RPL^%L1FRM($$^%W1DICT("RANDOMUSER")," ","&nbsp;")' />" onClick="Guest('<m:out expr='$G(JB)' />')" />
  </td>
  <td width="30%" rowspan="3" align="center" id="tdphoneid" >&nbsp;</td>
</tr>

<tr>
  <td height="35"></td>
  <td align="center" ><input type="button" name="statord" id="statordid" class="btnmenu" value="<m:out expr='$$RPL^%L1FRM($$^%W1DICT("ORDERSTATUS")," ","&nbsp;")' />" onClick="ShowStat('<m:out expr="$G(JB)" />')" /> </td>
</tr>

<tr>
  <td height="35"></td>
  <td align="center" ><input type="button" class="btnmenu" name="back" id="backid" value="<m:out expr='$$RPL^%L1FRM($$^%W1DICT("BACK2MAIN")," ","&nbsp;")' />" onClick="self.close()" /></td>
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
  <td style="font-size:18pt"><m:out expr='$$^%W1DICT("LEVMAIN")' /></td>
</tr>

<tr>
  <td>&nbsp;</td>
  <td style="font-size:16pt">WWW.2ORDER.ORG</td>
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







































































































































































































































































































































