<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W3MENUHD" D ^%W1ARG,^W3CSS' /> 

<script>

<%@ include file="w1proc.jsp" %>

function SubmClick(jb)
{
 if (!Submit(jb)) return;
 var user=GetUserValue()
 jb=jb+""
 var a=<m:serverExec expr='S SEFROM="W3MENUHD" W 1 I $D(^[$$^W3MAIN]TMPORD(HZ)) S ^[$$^W3MAIN]TMPORD(HZ)=""' varName='HZ' varValue='jb' />
 MemberOpt(jb,user)
}

function SelClick(jb)
{
  var sel=GetId("selopt")
  if (sel.selectedIndex==0) { ListOrd(jb); return; } 
  if (sel.selectedIndex==1) { ListOrdRep(jb); return; } 
  if (sel.selectedIndex==2) { ToProfile(jb); return; } 
}

function Submit(jb) // ---  if was click on submit 
{
 var user=GetUserValue()
 var psw=document.getElementById("pswid").value;
 if (!PswTrue(jb,user,psw)) return false;
 ;
 var chk=document.getElementById("chkRmb");
 if ( user.value !=="" && psw.value !=="" )
  { RememberMe(chk) }
 self.location.replace("w3menuhd.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(MSD)' />&CODE="+user)
 return true;
}

function PswTrue(jb,user,psw)
{
 // return true
 var prm=jb+";"+user+";"+psw
 //alert("PswTrue: prm="+prm)
 var a=<m:serverExec expr='S SEFROM="W3MENUHD" W $$CHECKPSW^W3MEMBER(PRM)' varName='PRM' varValue='prm' />
 //alert("PswTrue: a="+a)
 if (+a===1) return true;
 if (+a===-1) { MsgA("PSWLOST"); return false; }
 MsgA("PSWORDINVALID")
 return false;
}

function RememberMe(el)
{
 var user,psw;
 if (el.checked)
  {
    user=GetUser()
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

function ListOrd(jb) // ---  for copy
{ 
   //if (!Submit(jb)) return;
   var code=GetUserValue()
   if (code=="") return;
   var to="w3ordls.jsp?JB="+jb+"&CODE="+code+"&FULLWIN=1&MEDAT=<m:out expr='$H-60' />&ADDAT=<m:out expr='+$H' />"
   //alert("to="+to)
   parent.location.replace(to)
}

function ListOrdRep(jb) // ---  if was click on Order List 
{ 
  //if (!Submit(jb)) return;
  var code=GetUserValue()
  if (code==="") return;
  var to="w3rcv.jsp?JB="+jb+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&CODE="+code+"&FULLWIN=1"
  //alert("ListOrdRep: to="+to)
  parent.location.replace(to)
}

function ToProfile(jb,newcust)  //---- if was click on user profile
{
 //if (!Submit(jb)) return;
 var code=GetUserValue()
 if (code=="") code="NEW"
 if (typeof newcust !== 'undefined' )
  {
  if (newcust) {code = code+"!" }
  }

 var to="w3ordrg.jsp?JB="+jb+"&CODE="+code+"&TERMORD=0"
 //alert("ToProfile:to="+to)
 parent.location.replace(to)
}

function GetUserValue()
{
 var usr=GetUser()
 if (usr===null || usr==undefined) return ""
 return usr.value
}

function GetUser()
{
 return document.getElementById("userid")
}
function Select(ID)
{
 var el=document.getElementById(ID);
 el.select();
}

function SearchDisable()
{
 var el=document.getElementById("SearchTbl");
 //alert("SubmDisable: el="+el)
 if (el===null) return;
 if (el===undefined) return;
 el.style.visibility="hidden"
}

function SearchEnable()
{
 var el=document.getElementById("SearchTbl");
 if (el===null) return;
 if (el===undefined) return;
 el.style.visibility="visible"
}

function KeyPress(jb,e)
 {
  if (e===null) return;
  if (e===undefined) return;
  if (e.keyCode !==13 && e.which !== 13 ) return; 
  SubmClick(jb)
 }

function MemberOpt(jb,usr)
{
 var TblUsrPsw=document.getElementById("usrpsw")
 TblUsrPsw.style.visibility="hidden"
 var TblMembOpt=document.getElementById("memberopt")
 var hello=document.getElementById("hello")
 hello.innerHTML=<m:serverExec expr='S SEFROM="W3MENUHD" W $$CODE^W3MEMBER(USER)' varName='USER' varValue='usr' /> 
 TblMembOpt.style.zIndex=10
 TblMembOpt.style.visibility="visible"
}

function SendMail(jb)
{
 var user=document.getElementById("userid")  
 //alert("SendMail: user.value="+user.value+"  user.value.length="+user.value.length)
 if (user.value.length<4)
   { MsgA("MUSTUSER",""); user.focus(); return; }
 var prm=user.value+"~"+jb
 var a=<m:serverExec expr='S SEFROM="W3MENUHD" W $$^W3SNDPSW(PRM)' varName='PRM' varValue='prm' />
 //alert("SendMail: a="+a)
 if (+ParseTxt(a,"~",1,1) <0 )
  {
    if (+a=== -1) { MsgA("RSTRNERROR"); return;}
    if (+a=== -2) { MsgA("USERERROR"); return;}
    MsgA("ERROR"); return;
  }
 MsgA("SENDPSW")
}

function ClickSrch()
{
 var VL;
 VL=document.getElementById("srcid");
 if (VL===null ) return;
 if (VL===undefined ) return;
 Search(VL.value);
}

function Search(VL)
{
  VL=U2L(VL)
  //alert("VL="+VL)
  parent.mnp.prt.location.replace("w3hzprtn.jsp?JB=<m:out expr='$G(JB)' />&NMB=00000&MENU=1&CDKV=&SRCH="+VL) 
}

function Resize()
{
 <m:if expr='$$GET^%W1PRM("MSL")>0' >
  if (screen.width>1024)
  { parent.window.moveTo(60,5)
    parent.window.resizeTo(1100,730) }

  if (screen.width < 1050)
  { parent.window.moveTo(0,0)
   parent.window.resizeTo(screen.availWidth,screen.availHeight)
  }
 </m:if>
}

function OnLoad()
{
 Resize()
 if ( Browser() == "IE" )
  { GetId("tblhd").height="80px" }

 <m:if expr='$$GET^%W1PRM("MSL")<1' >

  <m:if expr='$$GET^%W1PRM("CODE")' >
   <m:if expr='$$D^P1L($$GET^%W1PRM("CODE"))' >

    var usr="<m:out expr='$$GET^%W1PRM("CODE")' />"
    if (GetUser()==null || GetUser()== undefined) return;
    GetUser().value=usr
    MemberOpt(<m:out expr='$G(JB)' />,usr)
    
   </m:if>
  </m:if>

 <m:if expr='$G(%ARG("CODE"))<1!($G(%ARG("CODE"))["~")' >
    var us=GetUser()
    if (us !== null && us !== undefined )
    { 
     us.value=getCookie("user")

     var psw=document.getElementById("pswid")
     psw.value=getCookie("psw")

     var chk=document.getElementById("chkRmb")

     if (us.value !=="") (chk.checked=true)
     else (chk.checked=false)

     if (us.value.length===0)
      { us.focus()}
    }
  </m:if>

  <m:if expr='$G(%ARG("CODE"))' >
   <m:if expr='$$D^P1L(%ARG("CODE"))' >

    <m:exec expr='S EEFROM="W3MENUHD" D PUT^%W1PRM("CODE",%ARG("CODE"))' />
    var usr="<m:out expr='$G(%ARG("CODE"))' />"
    if (GetUser()==null || GetUser()== undefined) return;
    GetUser().value=usr
    MemberOpt(<m:out expr='$G(JB)' />,usr)

   </m:if>
  </m:if>
  <!-- --- NO MSL ---- -->
 </m:if>

 //alert("is=<m:out expr='$L($G(%ARG("ITEMSHOW")))' />") 
 <m:if expr='$L($G(%ARG("ITEMSHOW")))' >
  SearchDisable(); return;
 </m:if>

 <m:if expr='$L($G(%ARG("ITEMSHOW")))=0' >
   SearchEnable(); return;
 </m:if>
}

function Width()
{
  //if (screen.width < 1050 ) return "1%" ;
  return "6%" 
}
</script>
</head>

<body style="<m:out expr='$$BGHDORD^W3CSS($$COLOR^W3PRM)' />;color:<m:out expr='$$FG^W3CSS($$COLOR^W3PRM)' />" onLoad="OnLoad()" onResize="Resize()">
<div style="position:absolute;top:0;left:0;padding:0px;width:100%">

<table dir="<m:out expr='$$^%W1DIR' />" id="tblhd" border="0" width="100%" height="82px" cellspacing="0" style="<m:out expr='$$BGHDORD^W3CSS($$COLOR^W3PRM)' />;color:<m:out expr='$$FG^W3CSS($$COLOR^W3PRM)' />">

<m:if expr='$$GET^%W1PRM("MSL")<1' >

<!------------- NE MISHLOHIM ---------------->
<td width="40%">
 
 <table id="usrpsw" border="0"
  style="font-size:<m:out expr='$$^W3FSZ(12)' />;<m:out expr='$S($$^%W1LNG="H":"font-weight:bold;",1:"")' />color:<m:out expr='$$FG^W3CSS($$COLOR^W3PRM)' />;visibility:<m:out expr='$S($$D^P1L($$GET^%W1PRM("CODE")):"hidden",1:"visible")' />"
  dir="<m:out expr="$$^%W1DIR" />" id="TblPsw" name="TblPsw" >
 <tr>
   <td class="psw" width="23%" style="text-align:<m:out expr='$S($$^%W1DIR="RTL":"left",1:"right")'/>;padding:0px"> <m:exec expr='S EEFROM="W3MENUHD" W $$^%W1DICT("USERCODE")' />&nbsp;</td>
   <td class="psw" width="24%" dir="LTR" style="padding:0px"><input type="text" tabindex="1" name="user" size="14" id="userid" style="width:100%;font-size:<m:out expr='$$^W3FSZ(11)' />;font-weight:bold" ></td>
   <td>
     &nbsp;<input type="checkbox" tabindex="3" id="chkRmb"
      style="<m:out expr='$$BGHDORD^W3CSS($$COLOR^W3PRM)' />;border:0px" />&nbsp;
     <m:out expr='$$^%W1DICT("REMEMBERME")' />
   </td>
   <td  width="20%"><m:exec expr='D ROUNDBUT^%W1JS("rbtsubmit",$$^%W1DICT("SUBMIT"),"SubmClick("_$G(JB)_")","font-family:Arial;font-size:"_$$^W3FSZ(11)_";color:green;width:100%",",,"_$$BGHD^W3CSS($$COLOR^W3PRM))' /></td>
 </tr>

 <tr>
   <td class="psw" style="text-align:<m:out expr='$S($$^%W1DIR="RTL":"left",1:"right")' />"><m:exec expr='W $$^%W1DICT("PASSWORD")' />&nbsp;</td>
   <td class="psw" dir="LTR" style="padding:0px"><input type="password" tabindex="2" size="14" name="psw" id="pswid" style="width:100%;font-size:<m:out expr='$$^W3FSZ(11)' />;font-weight:bold" onKeyPress="KeyPress('<m:out expr="$G(JB)" />',event)" /></td>
   <td style="text-align:<m:out expr='$S($$^%W1LNG="H":"right",1:"left")' />" >
    <a href="#" onClick="SendMail('<m:out expr='+$G(JB)' />')" style="font-size:<m:out expr='$$^W3FSZ(12)' />;color:<m:out expr='$S($$COLOR^W3PRM="DRW":"yellow",1:"black")' />" >
     &nbsp;<m:out expr='$$^%W1DICT("FORGETPSW")' /></a>
   </td>
   <td><m:exec expr='D ROUNDBUT^%W1JS("rbtreg",$$^%W1DICT("REGISTRY"),"ToProfile("_$G(JB)_",true)","font-family:Arial;font-size:"_$$^W3FSZ(11)_";color:red;width:100%")' /></td>
 </tr>
</table>

</td> <!------------- END NE MISHLOHIM ---------------->
</m:if>

<td width="26%" style="font-size:<m:out expr='$$^W3FSZ(18)' />" align="<m:out expr='$S($$GET^%W1PRM("MSL")>1:"right",1:"center")' />" >

 <m:if expr='$$^%L1ZOS(10,$$WEBL^W3MAIN_"w3logo"_$G(MSD)_".bmp")>-1' >
  <!-- --------------- WITH LOGO ---------------------- -->
  <m:if expr='$$GET^%W1PRM("MSL")<1' >
   <img src="w3logo<m:out expr='$G(MSD)' />.bmp" height="50px" />
    <div align="center"><table dir="<m:out expr='$$^%W1DIR' />" style="color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3PRM)' />;font-size:<m:out expr='$$^W3FSZ(12)' />;font-weight:bold">
    <tr><td>&nbsp;</td><td><img src="w3phone.gif"></td><td><m:out expr='$$TEL^W3R(+MSD)' /></td>
    </tr></table></div>
  </m:if>
  <!-- -------------- END WITH LOGO ---------------- -->
 </m:if>

 <m:if expr='$$^%L1ZOS(10,$$WEBL^W3MAIN_"w3logo"_$G(MSD)_".bmp")<0!($$GET^%W1PRM("MSL")>0)' >
  <!-- --------------- WITHOUT LOGO ---------------------- -->
  &nbsp;&nbsp;&nbsp;<m:exec expr='S EEFROM="W3MENUHD" W $$H2U^%L1FRM($$^W3MSDG(+MSD))_" - "_$$^%W1DICT("MENU")' />

  <m:if expr='$$GET^%W1PRM("MSL")>0' >
    <table dir="RTL" style="color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3PRM)' />;font-size:<m:out expr='$$^W3FSZ(14)' />">
     <tr><td>&nbsp;&nbsp;</td><td><img src="w3phone.gif"></td><td>057-5000-500</td><td><m:out expr='$$^%W1DICT("SHLUHA")' />&nbsp;<m:out expr='$$GET^%W1PRM("MSL")' /></td>
     </tr>
   </table>
  </m:if>

  <m:if expr='$$GET^%W1PRM("MSL")<1' >
    <div align="center">
     <table dir="<m:out expr='$$^%W1DIR' />" style="color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3PRM)' />;font-size:<m:out expr='$$^W3FSZ(14)' />">
      <tr>
       <td><img src="w3phone.gif"></td><td><m:out expr='$$TEL^W3R(+MSD)' /></td>
      </tr>
     </table>
    </div>
  </m:if>

 </m:if>  <!-- -------- END WITHOUT LOGO --------------- -->
</td>

<!-- ------------------------- SEARCH ------------------ --> 
<m:if expr='$$COLOR^W3PRM="OG"&($$GET^%W1PRM("MSL")<1)'>
 <td width="3%" style="background-image:url('w3perex.jpg')" /></td>
</m:if>

<!--
<m:if expr='$$COLOR^W3PRM="RW"'>
 <td width="3%" style="background-image:url('w3perexrw.jpg')" /></td>
</m:if>
-->

<td width="20%" align="<m:out expr='$S($$^%W1DIR="RTL":"left",1:"right")' />" valign="top"
<m:if expr='$$COLOR^W3PRM="OG"&($$GET^%W1PRM("MSL")<1)'>
 style="background-color:#ffde96"
</m:if>
 >

 <table dir="<m:out expr='$$^%W1DIR'/>" border="0" id="SearchTbl" >
   <tr>
    <td><span style="font-size:<m:out expr='$$^W3FSZ(12)' />;<m:out expr='$S($$^%W1LNG="H":"font-weight:bold;",1:"")' />color:<m:out expr='$$FGSC^W3CSS($$COLOR^W3PRM)' />">
        <m:out expr='$$^%W1DICT("SEARCHNAMEORCODE")'/>
        </span>
    </td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
   </tr>

   <tr>
    <td><input type="text" id="srcid" name="SRCH" size="14" onFocus="Select('srcid')" onKeyPress="KeyPress(this.value)" /></td>
    <td><m:exec expr='D ROUNDBUT^%W1JS("rbtsubmhip",$$^%W1DICT("SEARCH"),"ClickSrch()","font-family:Arial;font-size:"_$$^W3FSZ(11)_";color:green")' /></td>
    <td>&nbsp;</td>
   </tr>
 </table>
</td>

<m:if expr='$$GET^%W1PRM("MSL")>0' >
 <td width="3%" style="background-image:url('w3perex.jpg')" /></td>
 <m:if expr='$$GET^%W1PRM("PR800")=0' >
 <td width="2%" id="ktn0" style="background-color:#ffde96" /></td>
 </m:if>
 <td width="21%" id="ktn1" style="background-image:url('w3katnoa.gif')" /></td>
</m:if>

</tr>
</table>
</div>

<m:if expr='$$GET^%W1PRM("MSL")<1' >
 <div id="memberopt" class="memberopt" >
  <table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" class="memberopt">
  <m:exec expr="D SEL^W3MEMBER" />
  </table>
 </div>
</m:if>

</m:session>
</body>
</html>




