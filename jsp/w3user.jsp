<html>
<!--  --------------------- w3user.jsp ----------- -->
<head>
<title>Member Options</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>

<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" />

<style>
table {
 <m:out expr='$$RAD^W3CSM' />
} 
</style>

<script>
<m:exec expr='D NEWORD^%W1JS' />

<%@ include file="w1proc.jsp" %>

function SendMail(jb)
{
 var user=document.getElementById("userid")  
 //alert("SendMail: user.value="+user.value+"  user.value.length="+user.value.length)
 if (user.value.length<4)
   { MsgA("MUSTUSER",""); user.focus(); return; }
 var prm=user.value+"~"+jb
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

function GuestOrd(jb)
{ 
  if (!CheckTel()) return; 
  var code=document.getElementById("phoneid").value
  var home=document.getElementById("homeid").value
  NewOrd(jb,code+"!~"+home)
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

function Back2Menu(jb)
{
 self.location.replace("w3menu.jsp?JB="+jb+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&PR800=<m:out expr='+$$GET^%W1PRM("PR800")' />")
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

function Submit(jb) // ---  if was click on submit 
{
 var user=document.getElementById("userid").value;
 var psw=document.getElementById("pswid").value;
 if (!PswTrue(jb,user,psw)) return false;
 ;
 var chk=document.getElementById("chkRmb");
 if ( getCookie("user").length == 0 )
  { chk.checked=true }

 if ( user.value !=="" && psw.value !=="" )
  { RememberMe(chk) }
 return true;
}

function NewOrdMemb(jb)
{
 var code=document.getElementById("userid").value
 if (!Submit(jb)) return
 NewOrd(jb,code+"$")
}

function PswTrue(jb,user,psw)
{
 var prm=jb+";"+user+";"+psw
 //alert("PswTrue: prm="+prm)
 var a=<m:serverExec expr='W $$CHECKPSW^W3MEMBER(PRM)' varName='PRM' varValue='prm' />
 //alert("PswTrue: a="+a)
 if (+a===1) return true;
 MsgA("PSWINVALID")
 return false;
}

</script>
</head>

<body class="bodynext" onLoad="LoadUrl()" >


<div align="center" style="height:100%">
<br>
<m:if expr='$$SFC^W3CSS'>
 <m:exec expr='D ^W3SFHD' />
</m:if>

<br /><br /><br />

<table width="55%" border="0" style="border:ridge 2px grey;background-color:white;color:black;font-size:<m:out expr="$$^W3FSZ" />" dir="<m:out expr="$$^%W1DIR" />" id="TblPsw" name="TblPsw" >

<tr><td colspan="3" style="text-align:center; font-size:<m:out expr='$$^W3FSZ(18)' />;color:<m:out expr='$$FGHDUS^W3CSS($$COLOR^W3CSS)' />" ><m:out expr='$$^%W1DICT("MEMBER")' /><br /></td></tr>
<tr>
  <td style="text-align:<m:out expr='$S($$^%W1DIR="RTL":"left",1:"right")'/>" > <m:exec expr='W $$^%W1DICT("USERCODE")' /></td>
  <td class="psw" dir="LTR" align="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />" ><input type="text" name="user" id="userid" style="font-size:<m:out expr='$$^W3FSZ' />" tabindex="1"></td>
  <td style="color:black; font-size:<m:out expr='$$^W3FSZ(12)' />">
    <m:out expr='$$^%W1DICT("REMEMBERME")' />
    <input type="checkbox" id="chkRmb" style="background-color:white;border:0px" tabindex="3" />
  </td>
</tr>

<tr>
  <td style="text-align:<m:out expr='$S($$^%W1DIR="RTL":"left",1:"right")' />"><m:exec expr='W $$^%W1DICT("PASSWORD")' /></td>
  <td class="psw" dir="LTR" align="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />" ><input type="password" name="psw" id="pswid" style="font-size:<m:out expr='$$^W3FSZ' />" tabindex="2" /></td>
  <td style="text-align:<m:out expr='$S($$^%W1LNG="H":"right",1:"left")' />" ><a href="#" onClick="SendMail('<m:out expr='+$G(JB)' />')" style="font-size:<m:out expr='$$^W3FSZ(12)' />" > <m:out expr='$$^%W1DICT("FORGETPSW")' /></a></td>
</tr>

<tr> <!-- height="5%"> -->
 <td>&nbsp;</td><td>&nbsp;&nbsp;<m:exec expr='D ROUNDBUT^%W1JS("rbtmember",$$^%W1DICT("SUBMIT"),"NewOrdMemb("_+$G(JB)_")","color:black")' /></td>
</tr>

<!-- ---------------------------- GUEST -------------------------- -->
<tr><td colspan="3"><hr /></td></tr>
<tr><td colspan="3" style="text-align:center; font-size:<m:out expr='$$^W3FSZ(18)' />; color:<m:out expr='$$FGHDUS^W3CSS($$COLOR^W3CSS)' />" ><m:out expr='$$^%W1DICT("GUEST")' /><br /></td></tr>

<tr>
 <td align="<m:out expr='$S($$^%W1DIR="RTL":"left",1:"right")' />"><m:out expr='$$^%W1DICT("PHONE")' /></td>
 <td>&nbsp;
  <input type="text" dir="LTR" name="phone" id="phoneid" size="17" maxlength="14"
    style="color:black;font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />"
    value="<m:out expr='$S($$GET^%W1PRM("CODE")["~":$TR($P($$GET^%W1PRM("CODE"),"~"),"!",""),1:"")' />"
  />
 </td>
</tr>

<tr><td align="<m:out expr='$S($$^%W1DIR="RTL":"left",1:"right")'/>" ><m:out expr='$$^%W1DICT("HOMENMB")' />&nbsp;&nbsp;</td>
 <td> &nbsp;
  <input type="text" dir="LTR" name="home" id="homeid" size="2" maxlength="3"
   style="color:black;font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />"
   value="<m:out expr='$S($$GET^%W1PRM("CODE")["~":$P($$GET^%W1PRM("CODE"),"~",2),1:"")' />"
  >
 </td> 
</tr>

<tr> <!-- height="5%"> -->
 <td>&nbsp;</td><td>&nbsp;&nbsp;<m:exec expr='D ROUNDBUT^%W1JS("rbtguest",$$^%W1DICT("SUBMIT"),"GuestOrd("_+$G(JB)_")","color:black")' /></td>
</tr>
<tr><td colspan="3"><hr /></td></tr>
<tr><td colspan="3" align="center"><m:exec expr='D ROUNDBUT^%W1JS("rbtback",$$^%W1DICT("BACK2MENU"),"Back2Menu("_+$G(JB)_")","color:red")' /></td></tr>
<tr><td colspan="3">&nbsp;</td></tr>
</table>
</div>

</m:session>
</body>
</html>




































