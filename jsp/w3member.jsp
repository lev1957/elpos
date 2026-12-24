<html>
<!--  --------------------- w3member.jsp ----------- -->
<head>
<title>Member Options</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^W3CSS" />

<m:if expr="$G(PR800)" >
  <m:exec expr='D PUT^%W1PRM("PR800",PR800)' />
</m:if>

<%@ include file="w3dhtml.jsp" %>

<script>

<m:exec expr="D NEWORD^%W1JS" />

<%@ include file="w1proc.jsp" %>

function Back2Enter(msd)
 {
  window.location.replace("w3enter.jsp?MSD="+msd)
 }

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

function KeyPress(jb,e)
 {
  if (e===null) return;
  if (e===undefined) return;
  if (e.keyCode !==13 && e.which !== 13 ) return; 
  if (!Submit(jb)) return;
  var usr=document.getElementById("userid").value
  NewOrd(jb,usr);return;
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

function LoadUrl()
{
 //self.moveTo(0,0)

 var clr=getCookie("COLOR")
 //alert("clr="+clr)
 if (clr !=="" && clr !== null )
 { var prm=<m:out expr='$G(JB)' />+";"+clr;
   var a=<m:serverExec expr='D CHNCLR^W3PRM(PRM) W 1' varName='PRM' varValue='prm' />
 } 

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
 if ( user.value !=="" && psw.value !=="" )
  { RememberMe(chk) }
 return true;
}

function NewOrdMemb(jb)
{
 var code=document.getElementById("userid").value
 if (!Submit(jb)) return
 NewOrd(jb,code)
}

function PswTrue(jb,user,psw)
{
 // return true
 var prm=jb+";"+user+";"+psw
 //alert("PswTrue: prm="+prm)
 var a=<m:serverExec expr='W $$CHECKPSW^W3MEMBER(PRM)' varName='PRM' varValue='prm' />
 //alert("PswTrue: a="+a)
 if (+a===1) return true;
 if (+a===-1) { MsgA("PSWLOST"); return false; }
 MsgA("PSWINVALID")
 return false;
}

function ToProfile(jb)  //---- if was click on user profile
{
 if (!Submit(jb)) return;
 var code=document.getElementById("userid").value
 window.location.replace("w3ordrg.jsp?JB="+jb+"&CODE="+code+"&FULLWIN=1");
}


function ListOrd(jb) // ---  for copy
{ 
   if (!Submit(jb)) return;
   var code=document.getElementById("userid").value
   self.location.replace("w3ordls.jsp?JB="+jb+"&CODE="+code+"&FULLWIN=1")
}


function ListOrdRep(jb) // ---  if was click on Order List 
{ 
  if (!Submit(jb)) return;
  var code=document.getElementById("userid").value
  self.location.replace("w3rcv.jsp?JB="+jb+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&CODE="+code+"&FULLWIN=1")
}

</script>
</head>

<body class="bodynext" onKeyPress="KeyPress('<m:out expr="$G(JB)" />',event)" onLoad="LoadUrl()" >

<m:exec expr='D ^%L1WEBHD($$^W3MSDG(MSD),"T")' />
<br />
<table width="<m:out expr='$S($$^%W1LNG="R":"100%",1:"98%")' />" border="0" style="font-size:<m:out expr='$$^W3FSZ' />" dir="<m:out expr="$$^%W1DIR" />" id="TblPsw" name="TblPsw" >
<tr>
  <td width="18%">&nbsp;</td>
  <td id="btn" width="21%">&nbsp;</td>
  <td width="16%">&nbsp;</td>
  <td width="5%">&nbsp;</td>
  <td width="34%" rowspan="<m:out expr='$$ROWLOG1^W3PRM' />" <a href="#" onClick="NewOrdMemb('<m:out expr="$G(JB)"/>')" ><img src="<m:out expr='$$PIC^W3HZPRT("log1")' />" /></a></td> 
</tr>

<tr>
  <td class="psw" style="text-align:<m:out expr='$S($$^%W1DIR="RTL":"left",1:"right")'/>"> <m:exec expr='W $$^%W1DICT("USERCODE")' /></td>
  <td class="psw" dir="LTR"><input type="text" tabindex="1" name="user" id="userid" style="width:100%;font-size:<m:out expr='$$^W3FSZ' />" ></td>
  <td style="color:blue; font-size:<m:out expr='$$^W3FSZ(12)' />">
    <m:out expr='$$^%W1DICT("REMEMBERME")' />
    <input type="checkbox" tabindex="3" id="chkRmb" style="<m:out expr='$$BGBODY^W3CSS($$COLOR^W3CSS)' />;border:0px" />
  </td>
</tr>

<tr>
  <td class="psw" style="text-align:<m:out expr='$S($$^%W1DIR="RTL":"left",1:"right")' />"><m:exec expr='W $$^%W1DICT("PASSWORD")' /></td>
  <td class="psw" dir="LTR" ><input type="password" tabindex="2" name="psw" id="pswid" style="width:100%;font-size:<m:out expr='$$^W3FSZ' />" onKeyPress="KeyPress('<m:out expr="$G(JB)" />',event)" /></td>
  <td style="text-align:<m:out expr='$S($$^%W1LNG="H":"right",1:"left")' />" ><a href="#" onClick="SendMail('<m:out expr='+$G(JB)' />')" style="font-size:<m:out expr='$$^W3FSZ(12)' />;" > <m:out expr='$$^%W1DICT("FORGETPSW")' /></a></td>
</tr>

<m:exec expr="D ^W3MEMBER" />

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
  <td style="font-size:<m:out expr='$$^W3FSZ(16)' />">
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
    MsgA('<m:out expr="MSG" />')
    <m:exec expr='K %ARG("MSG"),MSG' />
 </m:if>
</script>
</m:session>
</body>
</html>




































