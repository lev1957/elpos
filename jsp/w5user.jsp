<html>
<!--  --------------------- w5user.jsp ----------- -->
<head>
<title>Member Options</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>

<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" />

<style>
 body {
      <m:out expr='$$BGBDSMALL^W3CSM(1)' />
      }

input
     { background-color:#ebebeb }
</style>

<script>
<m:exec expr='D NEWORD^%W1JS' />

<%@ include file="w1proc.jsp" %>
<%@ include file="w5proc.jsp" %>

function SendMail()
{
 var user=document.getElementById("userid")  
 //alert("SendMail: user.value="+user.value+"  user.value.length="+user.value.length)
 if (user.value.length<4)
   { MsgA("MUSTUSER",""); user.focus(); return; }
 var prm=user.value+"~"+GetJB()
 var a=<m:serverExec expr='W $$^W3SNDPSW(PRM)' varName='PRM' varValue='prm' />
 //alert("SendMail: a="+a)
 if (+ParseTxt(a,"~",1,1) <0 )
  {
    if (+a=== -1) { MsgA("RSTRNERROR"); return;}
    if (+a=== -2) { MsgA("USERERROR"); return;}
    MsgA("ERROR"); return;
  }
 MsgA("SENDPSW")
}

function RememberMe(el)
{
 var user,psw;
 if (el.checked)
  {
    user=document.getElementById("userid")
    if (user!==null && user !== undefined)
     {
       //alert("user.value="+user.value  )
       if (user.value!=="")
        {setCookie("user",user.value,90)}

     }
    psw=document.getElementById("pswid")
    if (psw!==null && psw !== undefined)
     {
       if (psw.value!=="")
        {setCookie("psw",psw.value,90)}
     }
    return; 
  }

 if (!el.checked)
  {
    setCookie("user","",1)
    setCookie("psw","",1)
  }
}

function OrdDet(prm)
{
 var to="w5orddt1.jsp?JB="+GetJB()+"&CODE="+prm
 self.location.replace(to)
}

function GuestOrd()
{ 
  if (!CheckTel()) return; 
  var code=document.getElementById("phoneid").value
  var home=""
  OrdDet(code+"!~"+home)
}


function CheckTel()
{
  var code="";
  var home="";
  var ph=document.getElementById("phoneid")

  if (ph !== null && ph !== undefined)
    {code=ph.value}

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

  return true;
}

function Back2Menu()
{
 ShowSmallOrd(self)
}

function LoadUrl()
{
 //self.moveTo(0,0)

 setCookie("MVC"+GetJB(),0,0)

 var us=document.getElementById("userid")
 us.value=getCookie("user")

 var psw=document.getElementById("pswid")
 psw.value=getCookie("psw")

 var chk=document.getElementById("chkRmb")

 if (us.value !=="") (chk.checked=true)
 else (chk.checked=false)

 <m:if expr='($$GET^%W1PRM("CODE")["~")=0' >
 if (us.value.length===0)
 { us.focus()}
 else {psw.focus()}
 </m:if>

 <m:if expr='$$GET^%W1PRM("CODE")["~"' >
 GetId("phoneid").focus()
 </m:if>

 var btn=document.getElementById("btn")
 if (navigator.userAgent.indexOf("Opera")>-1) {btn.width="24%";}
}


function Submit() // ---  if was click on submit 
{
 var user=document.getElementById("userid").value;
 var psw=document.getElementById("pswid").value;
 if (!PswTrue(user,psw)) return false;
 ;
 var chk=document.getElementById("chkRmb");
 if ( getCookie("user").length == 0 )
  { chk.checked=true }

 if ( user.value !=="" && psw.value !=="" )
  { RememberMe(chk) }
 return true;
}

function NewOrdMemb()
{
 var code=document.getElementById("userid").value
 if (!Submit()) return
 OrdDet(code+"$")
}

function PswTrue(user,psw)
{
 var jb=GetJB()
 var prm=jb+";"+user+";"+psw
 var a=<m:serverExec expr='W $$CHECKPSW^W3MEMBER(PRM)' varName='PRM' varValue='prm' />
 if (+a===1) return true;
 MsgA("PSWINVALID")
 return false;
}

</script>
</head>

<body onLoad="LoadUrl()" >

<br />
<div align="center" >

<table width="95%" border="0"
 class="tbround"
 dir="<m:out expr="$$^%W1DIR" />" id="TblPsw" name="TblPsw" >

<!-- ---------------------------- GUEST -------------------------- -->
<tr><td colspan="3"><hr /></td></tr>

<tr>
 <td colspan="3" style="text-align:center; font-size:<m:out expr='$$^W3FSZ(18)' />; color:<m:out expr='$$FGHDUS^W3CSS($$COLOR^W3CSS)' />" >
  <m:out expr='$$^%W1DICT("GUEST")' /><br />
 </td>
</tr>

<tr>
 <td align="<m:out expr='$S($$^%W1DIR="RTL":"left",1:"right")' />">
  <m:out expr='$$^%W1DICT("PHONE")' />
 </td>

 <td align="center" >
  <input type="text" dir="LTR" name="phone" id="phoneid" size="14" maxlength="14"
    style="color:black;font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />"
    value="<m:out expr='$S($$GET^%W1PRM("CODE")["~":$TR($P($$GET^%W1PRM("CODE"),"~"),"!",""),1:"")' />"
  />
 </td>
</tr>

<tr height="10px" ><td></td></tr>
<tr>
 <td align="center" colspan="3" >
   <input type="button" value="<m:out expr='$$^%W1DICT("SUBMIT")' />"
     class="btnsmall"
     onClick="GuestOrd()" style="color:green"
   >
 </td>
</tr>

<tr><td colspan="3"><hr /></td></tr>
<!-- -------------------- MEMBER ------------------------ -->
<tr>
 <td colspan="3" style="text-align:center; font-size:<m:out expr='$$^W3FSZ(18)' />;color:<m:out expr='$$FGHDUS^W3CSS($$COLOR^W3CSS)' />" >
   <m:out expr='$$^%W1DICT("MEMBER")' />
   <br />
 </td>
</tr>

<tr>
  <td style="text-align:<m:out expr='$S($$^%W1DIR="RTL":"left",1:"right")'/>" >
   <m:exec expr='W $$^%W1DICT("USERCODE")' />
  </td>

  <td class="psw" dir="LTR" align="center" >
   <input type="text" name="user" id="userid" 
     size="14" maxlength="14"
     style="font-size:<m:out expr='$$^W3FSZ' />" tabindex="1">
  </td>

  <td style="color:black; font-size:<m:out expr='$$^W3FSZ' />">
    <m:out expr='$$^%W1DICT("REMEMBERME")' />
    <input type="checkbox" id="chkRmb" 
      style="background-color:white;border:0px" tabindex="3" />
  </td>
</tr>

<tr>
  <td style="text-align:<m:out expr='$S($$^%W1DIR="RTL":"left",1:"right")' />">
   <m:exec expr='W $$^%W1DICT("PASSWORD")' />
  </td>

  <td class="psw" dir="LTR"
    align="center"
  > 
    <input type="password" name="psw" id="pswid"
      size="14" maxlength="13"
      style="font-size:<m:out expr='$$^W3FSZ' />" tabindex="2" />
  </td>

  <td style="text-align:<m:out expr='$S($$^%W1LNG="H":"right",1:"left")' />" >
   <a href="#" onClick="SendMail()"
    style="font-size:<m:out expr='$$^W3FSZ' />"
   > 
     <m:out expr='$$^%W1DICT("FORGETPSW")' />
   </a>
  </td>
</tr>

<tr>
 <td align="center" colspan="3">
    <input type="button" value="<m:out expr='$$^%W1DICT("SUBMIT")' />"
     class="btnsmall"
     onClick="NewOrdMemb()" style="color:green" />
 </td>
</tr>

<tr><td colspan="3"><hr /></td></tr>

<tr>
  <td colspan="3" align="center">
   <input type="button" value="<m:out expr='$$^%W1DICT("BACK")' />"
    class="btnsmall"
    onClick="Back2Menu()" style="color:red"
   >
  </td>
</tr>

<tr><td colspan="3">&nbsp;</td></tr>
</table>
</div>

</m:session>
</body>
</html>




































