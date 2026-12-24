<html>
<!--  --------------------- w3vhod.jsp ----------- -->
<head>
<title>Member Options</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>

<m:session namespace="USER">

<m:if expr='+$G(%ARG("JB"))=0'>
 <m:setSessionId expr='$$^%W1SsID("W3MSD")' />
</m:if>

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D INIT^W3VHOD' />

<script>

<%@ include file="w1proc.jsp" %>

function UserVl()
{
 var usr= GetVl("userid")
 usr=usr.replace(/\-/g,'')
 return usr
}


function SendMail(jb)
{
 var uservl=UserVl()

 if (uservl.length<4)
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
 var uservl,psw;
 if (el.checked)
 {
   uservl=UserVl()
   if ( uservl !=="" )
     { setCookie("user",uservl,90) }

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


function CheckTel(id)
{
  var ph=GetId(id)
  if ( ph == null || ph == undefined ) return false

  var code=ph.value

  if (code.length< 7)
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

function LoadUrl()
{
 //self.moveTo(0,0)

 Msg("FUTDAT","","font-size:20pt;background-color:red;color:white","","",72,72)
 return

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
 var uservl=UserVl()

 if ( !CheckTel("userid") ) return false

 var psw=document.getElementById("pswid").value;
 if (!PswTrue(uservl,psw)) return false;
 ;
 var chk=document.getElementById("chkRmb");
 if ( getCookie("user").length == 0 )
  { chk.checked=true }

 if ( uservl !=="" && psw !=="" )
  { RememberMe(chk) }

 return true;
}

function ToOrder(msd,color)
{
 if (!Submit()) return

 var prm="w3vhod.ToOrder;"+GetVl("userid")+";"+GetVl("shaa")+";"+GetComp()

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^W3VHOD(PRM) W 1' varName='PRM' varValue='prm' />
 //alert("w3vhod.ToOrder. a="+a)
 var to="w3menuhd.jsp?JB="+GetJB()+"&MSD="+msd+"&CODE="+UserVl()
 //alert("to="+to)
 parent.hd.location.replace(to)

 to="w3mnp.jsp?JB="+GetJB()+"&NMB=00000&MENU=1&CDKV=<m:out expr='$G(CDKV)' />&SCRY=<m:out expr='$G(SCRY)' />&NEWPAGE=<m:out expr='$G(%ARG("NEWPAGE"))' />"
 self.location.replace(to)
}

function PswTrue(user,psw)
{
 var prm=user+";"+psw+";"+GetComp()
 //alert("PswTrue: prm="+prm)
 var a=<m:serverExec expr='W $$CHKPSW^W3VHOD(PRM)' varName='PRM' varValue='prm' />
 //alert("PswTrue: a="+a)
 if (+a===1) return true;
 MsgA("PSWORUSRINVALID")
 return false;
}

function GetComp()
{
 return '<m:out expr='$$OUTCOMP^W3VHOD' />'
}

function Registry()
{
 var to="w3ordrg.jsp?JB="+GetJB()+"&CODE="+UserVl()+"&TERMORD=2"
 parent.location.replace(to)
}

</script>
</head>

<body class="bodynext" onLoad="LoadUrl()" >


<div align="center" style="height:100%">
<br>
<br>
<br>
<br>

<table width="60%" border="0"
 style="border:ridge 2px grey;background-color:white;color:black;font-size:<m:out expr="$$^W3FSZ(12)" />"
 dir="<m:out expr="$$^%W1DIR" />" id="TblPsw" name="TblPsw" 
>

<tr><td colspan="3">&nbsp;</td>

<tr>
 <td colspan="3" style="text-align:center; font-size:<m:out expr='$$^W3FSZ(14)' />;color:<m:out expr='$$FGHDUS^W3CSS($$COLOR^W3CSS)' />" >
  <m:out expr='$$^%W1DICT("WELCOMETOONLINE")' />
 </td>
</tr>

<tr>
 <td colspan="3" style="text-align:center; font-size:<m:out expr='$$^W3FSZ(10)' />;color:darkblue" >
  <m:out expr='$$^%W1DICT("WELCOMETOREGISTRY")' /><br />
 </td>

<tr><td colspan="3">&nbsp;</td></tr>

<tr>
  <td class="invalign" >
   <m:exec expr='W $$^%W1DICT("PELE")' />
  </td>

  <td class="psw" dir="LTR" align="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />" >
   <input type="text" name="user" maxlength="14" size="14" id="userid"
    tabindex="1"
   >
  </td>

 <td>
   <a href="#" onClick="Registry()" >
     <m:out expr='$$^%W1DICT("REGISTRYORCHANGEPROFILE")' />
   </a>
 </td>

</tr>


<tr>
  <td class="invalign" >
   <m:exec expr='W $$^%W1DICT("PASSWORD")' />
  </td>

  <td class="psw" dir="LTR" align="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />" >
   <input type="password" name="psw" id="pswid" maxlength="14" size="14" tabindex="2" />
  </td>

  <td style="color:black;">
    <m:out expr='$$^%W1DICT("REMEMBERME")' />
    <input type="checkbox" id="chkRmb"
     style="background-color:white;border:0px" tabindex="3"
    >
  </td>

</tr>

<tr>
 <td class="invalign">
  <m:out expr='$$^%W1DICT("CHOICEHOUER")' />
 </td> 

 <td>&nbsp;
  <m:exec expr='D SELSHAA^W3VHOD' />
 </td>
 
</tr>

<tr><td colspan="3">&nbsp;</td></tr>

<tr>
 <td colspan="3" align="center" >
  <m:exec expr='D ROUNDBUT^%W1JS("rbtmember",$$^%W1DICT("SUBMIT"),"ToOrder(\'"_+$G(%ARG("MSD"))_"\',\'"_$G(%ARG("COLOR"))_"\')","color:green;font-size:12pt",",,,80")' />
 </td>
</tr>

<tr><td colspan="3">&nbsp;</td></tr>
<tr><td colspan="3">&nbsp;</td></tr>

</table>

<%@ include file="w1toltip.jsp" %>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</div>

</m:session>
</body>
</html>




































