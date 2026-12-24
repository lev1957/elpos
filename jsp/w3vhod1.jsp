<html>
<!--  --------------------- w3vhod1.jsp ----------- -->
<head>
<title>User Entry</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>

<m:session namespace="USER">

<m:if expr='+$G(JB)=0'>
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
 <m:if expr='$P($H,",",2)>80000'>
 Msg("FUTDAT","","font-size:20pt;background-color:red;color:white","","",72,72)
 Sleep(5)
 parent.bot.ShowRcn()
 return
 </m:if>

 setCookie("MVC"+GetJB(),0,0)

 var us=document.getElementById("userid")
 <m:if expr='$G(%ARG("CODE"))=""' >
 us.value=getCookie("user")
 </m:if>
 <m:if expr='$G(%ARG("CODE"))' >
 us.value="<m:out expr='$G(%ARG("CODE"))' />"
 </m:if>
 var psw=document.getElementById("pswid")
 psw.value=getCookie("psw")

 var chk=document.getElementById("chkRmb")

 if (us.value !=="") {chk.checked=true}
 else {chk.checked=false ; us.focus() }

 var btn=document.getElementById("btn")
 if (navigator.userAgent.indexOf("Opera")>-1) {btn.width="24%";}

 var uservl=UserVl()
 if ( uservl !== "" )
 {
  var prm="w3vhod1.LoadUrl;"+uservl
  var username=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLWEB^%L1FRM($$H2U^%L1FRM($$LKH^W3L(PRM)))' varName='PRM' varValue='prm' />
  username=unescape(username)

  GetId("username").value=Txt4Inp(username)
  GetId("username").focus()
 }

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

 var prm="w3vhod1.ToOrder;"+GetVl("userid")+";"+ClrVl("username")+";"+GetVl("shaa")+";"+GetComp()

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^W3VHOD(PRM) W 1' varName='PRM' varValue='prm' />
 //alert("w3vhod1.ToOrder. a="+a)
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

function ShowVhodWithCode(code)
{
 var to=HrefWithoutFirst(self,"&CODE")
 to=to+"&CODE="+code
 self.location.replace(to)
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

<tr><td colspan="3">&nbsp;</td></tr>

<tr>
  <td class="invalign" >
   <m:exec expr='W $$^%W1DICT("PELE")' />
  </td>

  <td colspan="2" class="psw" dir="LTR" align="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />" >
   <input type="text" name="user" maxlength="14" size="14" id="userid"
    style="text-align:right"
    onBlur="ShowVhodWithCode(this.value)"
    tabindex="1"
   >
  </td>

</tr>

<tr>
  <td class="invalign" >
   <m:exec expr='W $$^%W1DICT("NAME")' />
  </td>

  <td class="psw" dir="<m:out expr='$$^%W1DIR' />"
    colspan="2"
    align="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />"
  >
   <input type="text" name="username" maxlength="18" size="14" id="username"
    style="text-align:right"
    tabindex="1" value="<m:out expr='$$H2U^%L1FRM($$LKH^W3L($G(%ARG("CODE"))))' />"
   >
  </td>
</tr>

<tr>
  <td class="invalign" >
   <m:exec expr='W $$^%W1DICT("PASSWORD")' />
  </td>

  <td class="psw" dir="LTR"
    colspan="2"
    align="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />"
  >
   <input type="password" name="psw" id="pswid"
     style="text-align:right"
     maxlength="14" size="14" tabindex="2" />
  </td>

</tr>

<tr>
 <td class="invalign">
  <m:out expr='$$^%W1DICT("CHOICEHOUER")' />
 </td>

 <td>&nbsp;
  <m:exec expr='D SELSHAA^W3VHOD' />

 </td>
 
  <td style="color:black;">
    <m:out expr='$$^%W1DICT("REMEMBERME")' />
    <input type="checkbox" id="chkRmb"
     style="background-color:white;border:0px" tabindex="3"
    >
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
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</div>

</m:session>
</body>
</html>




































