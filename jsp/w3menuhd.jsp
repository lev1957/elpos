<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W3MENUHD" D ^%W1ARG,^W3CSS' /> 
<m:exec expr='S EEFROM="W3MENUHD" I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

<m:if expr='$$^W4DLVCSR=2' >
<style>
 td { color:yellow }
</style>
</m:if>

<script>
<%@ include file="w1proc.jsp" %>

function SubmClick(jb)
{
 if (!Submit(jb)) return;
 var user=GetUserValue()
 MemberOpt(jb,user)

 parent.mnp.location.reload()
 parent.bot.location.reload()
}

function SelClick(jb)
{
  var prm="w3menuhd.SelClick"
  var a=<m:serverExec expr='D PUT^%W1PRM("MEMBOPT",1) W 1' varName='PRM' varValue='prm' />

  var sel=GetId("selopt")
  if (sel.selectedIndex==1) { ListOrd(jb); return; } 
  if (sel.selectedIndex==2) { ListOrdRep(jb); return; } 
  if (sel.selectedIndex==3) { UnitOrd(jb); return; } 
  if (sel.selectedIndex==4) { ToProfile(jb); return; } 
}

function ShowReg()
{
 self.location.replace("w3menuhd.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(MSD)' />&USER=MEMBER&CODE=")
}

function Submit(jb) // ---  if was click on submit 
{
 var user=GetUserValue()
 var psw=document.getElementById("pswid").value;
 if (!PswTrue(jb,user,psw)) return false;
 ;
 var chk=document.getElementById("chkRmb");

 if ( user !=="" && psw !=="" )
  { RememberMe(chk) }

 self.location.replace("w3menuhd.jsp?JB=<m:out expr='$G(JB)' />&MSD=<m:out expr='$G(MSD)' />&CODE="+user)
 return true;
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
   //alert("ListOrd")
   //if (!Submit(jb)) return;
   var code=GetUserValue()
   //alert("code="+code)
   if (code=="") return;
   var to="w3ordls.jsp?JB="+jb+"&CODE="+code+"&FULLWIN=1&MEDAT=<m:out expr='$S($H>62042:$H-60,1:61982)' />&ADDAT=<m:out expr='+$H+30' />"
   //alert("to="+to)
   parent.location.replace(to)
   //parent.moveTo(0,0)
}

function ListOrdRep(jb) // ---  if was click on Order List 
{ 
  //alert("ListOrdRep")
  //if (!Submit(jb)) return;
  var code=GetUserValue()
  if (code==="") return;
  var to="w3rcv.jsp?JB="+jb+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&CODE="+code+"&FULLWIN=1"
  //alert("ListOrdRep: to="+to)
  parent.location.replace(to)
}

function UnitOrd(jb,edit)
{
  if ( typeof edit=='undefined' ) { edit='' }

  var code=GetUserValue()
  if (code==="") return;

  var fr=document.getElementById("ifr")
  var to="w3unitord.jsp?JB="+GetJB()
  //if (edit) to=to+"&EDIT=1"
  to=to+"&EDIT=1"
  fr.src=to
  fr.style.left=screen.availWidth-800
  fr.style.width="600px"
  fr.style.height="76px"
  fr.style.top="2px"
  fr.style.backgroundColor="white"
  fr.style.visibility="visible"

}

function EditChecker()
{
 var prm="w3menuhd.EditChecker"
 var a=<m:serverExec expr='D KILL^%W1PRM("CHECKER") W 1' varName='PRM' varValue='prm' />
 UnitOrd(GetJB(),true)
}

function ToProfile(jb,newcust)  //---- if was click on user profile
{
 //if (!Submit(jb)) return;
 var code=GetUserValue()
 //alert("code="+code)
 if (code=="") code="NEW"
 if (typeof newcust !== 'undefined' )
  {
  if (newcust) {code = code+"!" }
  }

 var to="w3ordrg.jsp?JB="+jb+"&CODE="+code+"&TERMORD=0"
 //alert("ToProfile:to="+to)
 parent.location.replace(to)
}

function OutComp()
{
 <m:if expr='$$OUTCOMP^W3VHOD' >
  return true
 </m:if> 
 return false
}

function GetUserValue()
{
 if ( OutComp() )
 {
  return '<m:out expr='$$GETP^%W1PRM("CODE")' />'
 } 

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
 //alert("usr="+usr+" hello="+hello)
 if ( hello == null || hello == undefined ) return
 if (typeof usr == 'undefined' ) return

 var a=<m:serverExec expr='W $$CODE^W3MEMBER(USER)' varName='USER' varValue='usr' /> 
 //alert("a="+a)
 hello.innerHTML=a

 //alert("TMO="+TblMembOpt)
 TblMembOpt.style.visibility="visible"
 TblMembOpt.style.zIndex=100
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

function SearchPrt(VL)
{
  var to="w3hzprtn.jsp?JB=<m:out expr='$G(JB)' />&NMB=00000&MENU=1&CDKV=&SRCH="+VL
  parent.mnp.prt.location.replace(to) 
}

function Search(VL)
{
  VL=U2L(VL)
  //alert("VL="+VL)
  SearchPrt(VL)
}

function Resize()
{
 //alert("resize")
 var wd=screen.availWidth;
 var hg=screen.availHeight;
 parent.moveTo(0,0)
 parent.resizeTo(wd,hg)
}

function DlvDetails()
{
 parent.mnp.prt.ShowDlvDetails()
} 

function OnLoad()
{
 <m:if expr='$G(%ARG("NEWPAGE"))' >
  Resize()
 </m:if>

 var awd=screen.availWidth+""
 var a=<m:serverExec expr='D PUT^%W1PRM("AWD",AWD) W 1' varName='AWD' varValue='awd' />
 if ( Browser() == "IE" )
  { GetId("tblhd").style.height="80px";
    GetId("tblhd").style.width=InnerWidth(self)
  }

 <m:if expr='($G(%ARG("CODE"))<1!($G(%ARG("CODE"))["~"))&($$OUTCOMP^W3VHOD=0)' >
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

    if (us == null || us == undefined )
     {
       var ck=getCookie("user")
       //alert("ck="+ck)
       var hrf=self.location.href
       if ( +ck > 0 && hrf.indexOf("USER")<0 )
        {
         hrf=hrf+"&USER="+ck
         self.location.replace(hrf)
         return
        }
     }
 </m:if>
 <!-- ------------------- END NO CODE  ----------------------- -->

 <!-- ------------------- AFTER SUBMIT ----------------------- -->
 <m:if expr='$G(%ARG("CODE"))' >
   //alert("Code=<m:out expr='%ARG("CODE")' />")
   <m:if expr='$$D^W3L(%ARG("CODE"))' >
    <m:exec expr='S EEFROM="W3MENUHD" D PUT^%W1PRM("CODE",%ARG("CODE"))' />
    var usr="<m:out expr='$G(%ARG("CODE"))' />"

    if ( !OutComp() )
    {
     if (GetUser()==null || GetUser()== undefined) return;
     GetUser().value=usr
    }

    MemberOpt(GetJB(),usr)

    var prm="w3menuhd.jsp;"+GetJB()+";"+usr
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHECKHZ^W3MENUHD(PRM)' varName='PRM' varValue='prm' />
    //alert("a="+a)
    if ( a=='2')
    { 
      var txt=Txt4Msg("SHOWUNITORDER")
      var msg=confirm(txt)
      if (msg)
       {
        prm="w3menuhd.jsp"
        var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D UNIT2TMP^W3MENUHD(JB) W 1' varName='PRM' varValue='prm' />
        parent.ord.location.replace(parent.ord.location.href) 
       }
     }

   </m:if>
  </m:if>
  <!-- --- NO MSL ---- -->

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

<body class="bodyhd" onLoad="OnLoad()" >


<div class="bodyhd" style="position:absolute;top:0;left:0;padding:0px;width:100%;height:100%">

<table dir="<m:out expr='$$^%W1DIR' />" id="tblhd" border="0" width="100%" height="85px" cellspacing="0" cellpadding="0" class="bodyhd" >
<!-- -------------- FIRST LINE ----------- -->
<tr height="100%">
 <!-- ------------------ I TD ---------------- -->
 <td width="<m:out expr='$S($G(PR800)!($$^%W1LNG="E"):"40%",1:$S($L($G(%ARG("USER"))):"36%",$G(%ARG("COLOR"))="FK":"15%",1:"32%"))' />" >

 <m:exec expr='S CODE=$G(%ARG("CODE")) S:+CODE=0 CODE=$$GET^%W1PRM("CODE") S:CODE["UNDEF" CODE=""' />
 <!------------- NO NEW USER ---------------->
 <m:if expr='$G(%ARG("USER"))!($G(USER)="MEMBER")!$$MUSTREGISTRY^W3PRM!(CODE>0&((CODE["~")=0))' >
  <table id="usrpsw" border="0"
   style="font-size:<m:out expr='$$^W3FSZ(12)' />;<m:out expr='$S($$^%W1LNG="H":"font-weight:bold;",1:"")' />color:<m:out expr='$$FG^W3CSS($$COLOR^W3CSS)' />;visibility:<m:out expr='$S($$D^W3L($$GET^%W1PRM("CODE")):"hidden",1:"visible")' />"
   dir="<m:out expr="$$^%W1DIR" />" id="TblPsw" name="TblPsw" >
   <tr>
    <td class="psw" width="15%" style="text-align:<m:out expr='$S($$^%W1DIR="RTL":"left",1:"right")'/>;padding:0px">
     <m:out expr='$$USERCODE^W3CSS' />
    </td>

    <td class="psw" width="18%" dir="LTR" style="padding:0px">
     <input type="text" tabindex="1" name="user" size="12" id="userid"
      style="width:90%;font-size:<m:out expr='$$^W3FSZ(11)' />;font-weight:bold"
     >
    </td>

    <td width="20%">
      &nbsp;<input type="checkbox" tabindex="3" id="chkRmb" />
      &nbsp;
     <m:out expr='$$REMEMBERME^W3CSS' />
    </td>

    <td  width="12%" align="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />" >
     <m:exec expr='D SUBMIT^W3CSS' /> <!-- FOR SF - REGISTATION ! -->
    </td>


    <td  width="2%">
     &nbsp;
    </td>

   </tr>


   <tr>
     <td class="psw" <m:out expr='$$INV^%W1ALIGN' />">
      <m:out expr='$$HDPSW^W3CSS' />
     </td>

    <td class="psw" dir="LTR" style="padding:0px">
     <input type="password" tabindex="2" size="12" name="psw" id="pswid" style="width:90%;font-size:<m:out expr='$$^W3FSZ(11)' />;font-weight:bold" onKeyPress="KeyPress('<m:out expr="$G(JB)" />',event)" />
    </td>

    <td style="text-align:<m:out expr='$S($$^%W1LNG="H":"right",1:"left")' />" >
     <m:exec expr='D FORGETPSW^W3CSS' /> 
    </td>

    <td align="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />" >
     <m:exec expr='D REG^W3CSS' /> <!-- FOR SF - SUBMIT -->
    </td>

    <td  width="3%">
     &nbsp;
    </td>

   </tr>
  </table>
 </m:if>

<!------------- NEW USER ---------------->
 <m:if expr='$L($G(%ARG("USER")))=0&(+CODE=0!(CODE["~"))&(+$$MUSTREGISTRY^W3PRM=0!$$OUTCOMP^W3VHOD)' >
  <table width="100%" dir="<m:out expr="$$^%W1DIR" />" border="0" >

   <m:if expr='$$SFC^W3CSS=0' >
    <tr>
     <td width="2%">&nbsp;</td>
     <td colspan="3" style="color:<m:out expr='$$WELCOMECOLOR^W3CSS' />;<m:out expr='$$FONTFMBOLD^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(16)' />;font-weight:bold" ><m:out expr='$$^%W1DICT("YOUAREWELCOME")' /></td>
    </tr>
   </m:if>

   <tr>
    <td>&nbsp;</td>

    <m:if expr='$$OUTCOMP^W3VHOD=0' >
     <td style="width:50%;color:<m:out expr="$$CONTRAST^W3CSS($$COLOR^W3CSS)"/>;<m:out expr='$$FONTFM^W3CSS' />;font-size:<m:out expr='$$^W3FSZ(12)' />;font-weight:bold;cursor:pointer" onClick="ShowReg()" >
      <m:exec expr='D MEMBERPRESSHERE^W3CSS' />
     </td>

     <td width="12%" align="<m:out expr='$S($$^%W1DIR="RTL":"right",1:"left")' />" >
      <m:exec expr='D REGNEW^W3CSS' />
     </td>
    </m:if>

    <m:if expr='$$OUTCOMP^W3VHOD' >
     <td colspan="2" >&nbsp;</td>
    </m:if>

    <td width="14%">&nbsp;</td>
   </tr>
  </table>
 </m:if>
</td>

<!-- ------------------ II TD ( MSD NAME ) ---------------- -->

<m:if expr='$G(%ARG("USER"))!($G(USER)="MEMBER")' >
 <td width="4%">&nbsp;</td>
</m:if>

<m:if expr='$$SFC^W3CSS' >
 <td width="16%" valign="center">
  <table><tr><td>
    <img src="w3sflogo.jpg" align="right">
   </td>
   <td>
    <img id="inf" src="w3inf.png" style="cursor:pointer" onClick="DlvDetails()" />
   </td>
  </tr></table>
</m:if>

<m:if expr='$$SFC^W3CSS=0' > <!-- -- NO SF -->

 <td width="24%" class="msdname" >

 <!-- --------------- WITH LOGO ---------------------- -->
 <m:if expr='$L($$LOGO^W3CSS(MSD))' >

     <div align="center">
      <table border="0" dir="<m:out expr='$$^%W1DIR' />" class="phone">
       <tr>
        <td align="center">
         <img src="<m:out expr='$$LOGO^W3CSS(MSD)' />" height="50px" />
        </td>
       </tr>
       <tr>
         <td align="center"> 
          <table><tr>
           <td>
             <img src="<m:out expr='$S(+$$PHONEIMG^W3CSS=0:"w3phone.gif",1:"w3phonebl.gif")' />" />
           </td>
           <td class="phone">
            <m:out expr='$$TEL^W3R(+MSD)' />&nbsp;
           </td>
           <td>
            <img id="inf" src="w3inf.png" style="cursor:pointer" onClick="DlvDetails()" alt="<m:out expr='$$^%W1DICT("DELIVERIESTIME")' />" />
           </td>
          </tr></table>
         </td> 
       </tr>  
      </table>
     </div>
  </m:if>

 <!-- --------------- END WITH LOGO --------------------- -->

 <!-- --------------- WITHOUT LOGO ---------------------- -->
 <m:if expr='$L($$LOGO^W3CSS(MSD))=0' >
  <m:if expr='($$COLOR^W3CSS="FK")=0&($$HKBEEF^W3PRM=0)' >
  <m:exec expr='S EEFROM="W3MENUHD" W $$H2U^%L1FRM($$^W3MSDG(+MSD))_$S($$GET^%W1PRM("REST"):"",1:" - "_$$^%W1DICT("MENU"))' />
  </m:if>
  <m:if expr='$$HKBEEF^W3PRM' >
  <span class="hklogo">K<span style="color:black">osher</span> EXPRESS</span>
  </m:if>

  <table dir="<m:out expr='$$^%W1DIR' />" border="0" class="phone">
    <tr>
       <td><img src="<m:out expr='$S($$PHONEIMG^W3CSS=0:"w3phone.gif",1:"w3phonebl.gif")' />"></td>
       <td>
        <table><tr>
         <td align="center" class="phone"><m:out expr='$$TEL^W3R(+MSD)' />&nbsp;</td>
         <td><img id="inf" src="w3inf.png" style="cursor:pointer" onClick="DlvDetails()" />
         </td>
        </tr></table>
       </td>  
    </tr>
 </table>

 </m:if>  <!-- -------- END WITHOUT LOGO --------------- -->
</m:if> <!-- --- NO SF ---- -->
</td>


<m:if expr='$$COLOR^W3CSS="OG"'>
 <!-- ------------------------- III TD MSL (PEREHOD) --------------- -->
 <td width="4%" align="left" valign="top"><img src='w3perex.jpg' /></td>
</m:if>

<!-- ----------------------- IV TD ( SEARCH ) --------------------- -->
 <td width="20%" valign="<m:out expr='$S($$SFC^W3CSS:"center",1:"top")' />"
   align="<m:out expr='$S($$^%W1DIR="RTL":"left",1:"right")' />"
   <m:if expr='$$COLOR^W3CSS="OG"'>
    style="background-color:#ffde96"
   </m:if>
 >

   <table dir="<m:out expr='$$^%W1DIR'/>" border="0" id="SearchTbl" style="height:80%">
    <m:if expr='$$SFC^W3CSS' >
     <tr>
      <td colspan="2"><img src='w3sfweb.jpg' /></td>
     </tr>
    </m:if>

    <m:if expr='$$SFC^W3CSS=0' >
     <tr>
      <m:exec expr='D HDSEARCH^W3CSS' />
      <td>&nbsp;</td>
     </tr>
    </m:if>


    <tr>
     <td><input type="text" id="srcid" name="SRCH" size="14" onFocus="Select('srcid')" onKeyPress="KeyPress(this.value)" /></td>
     <m:exec expr='D SEARCH^W3CSS' />
     <td>&nbsp;</td>
    </tr>
   </table>
 </td>

</tr>
</table>
</div>

 <!-- ------------------------ HIDDEN DIV - MEMBER (AFTER ACKN )--------------- -->

 <div id="memberopt" class="memberopt" >

  <table width="100%" border="0" dir="<m:out expr='$$^%W1DIR' />" class="memberopt">

  <m:exec expr="D SEL^W3MEMBER" />

  <m:if expr='$$GET^%W1PRM("CHECKER")' >
   <tr>
    <td style="cursor:pointer" onClick="EditChecker()" >
     <m:out expr='$$^%W1DICT("CHECKER")_" : "_$$H2U^%L1FRM($$CHECKERNAME^W3MENUHD)' />
    </td>
   </tr>
  </m:if>

  <m:if expr='+$$GET^%W1PRM("CHECKER")=0' >
   <tr><td>&nbsp;</td></tr>
  </m:if>
  </table>
 </div>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>
</body>
</html>




