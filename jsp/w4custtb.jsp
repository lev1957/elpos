<html>
<!-- ------------------ w4custtb.jsp ------------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<title>Customer card</title>

<m:exec expr='S EEFROM="W4CUSTTB" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CUSTTB")' />
</m:if>

<m:exec expr="D ^%W1ARG,^W3CSS,^W4CSS" />

<style>
<m:if expr='+$$KBVRT^W4PRM=0&(($G(%ARG("WIN"))="IFR")=0)'>
td { padding:0.2cm }
</m:if>
<m:if expr='+$$KBVRT^W4PRM!($G(%ARG("WIN"))="IFR")'>
td { padding:0.08cm }
</m:if>
</style>

<script type="text/javascript">
var pswvlo="";
var pswfocus=false;

<%@ include file="w1proc.jsp" %>
<%@ include file="w4city.jsp" %>

<m:exec expr="D ^W3VLDRG" />
<m:exec expr="D ^W3VLDHD" />
<m:exec expr="D READONLY^%W1JS" />

var nomsgsave=false

function MsgClose()
{
 //ViewData("")
 return true
}

function GetCode()
{
  return document.getElementById("CODE")
}

function GetCodeVl()
{
  var code=GetCode()
  if (code===undefined || code=== null) return ""
  return code.value
}

function CodeFocus()
{
  var code=GetCode()
  console.log("CodeFocus.code="+code)
  var name=document.getElementById("NAME")
  if (code.value.length>3)
   {name.focus();return;}
  else
   {code.focus();return;}

}

function Free()
{
  var prm="w4custtb.jsp"
  var code=<m:serverExec expr='W $$FREE^W4CUSTTB' varName='PRM' varValue='prm' />
  ShowPage(code)
}

function KeyPress(el,e)
{
 /*
 if (e.keyCode===13) { FindCheckCode(el) ; return ;}
 if (e.which===13) { CheckCode(el) ; return ;}
 */
}

function ChangeGroup()
{
 var vl=GetVl("GROUP")
 var prm="w4custtb.ChangeGroup;"+vl
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W:+PRM=0 0 I PRM W +$G(@$$^W4GL("SUGL")@(PRM,1))' varName='PRM' varValue='prm' /> 
 GetId("AH").innerHTML="<m:out expr='$$^%W1DICT("DISCONT")' /> "+a+" %"
}

function GroupEdit()
{
 var ifr="ifr"
 var to="w4sp.jsp?JB="+GetJB()+"&GLOB=SUGL&FIRST=1&WIN="+ifr
 CallIfr(to,ifr,self,100,"90%","90%")
}

function HideMe()
{
 var prm="w4custtb.HideMe"
 var a=<m:serverExec expr='W $$CLWEB^%L1FRM($$GROUPSEL^W4CUSTTB)' varName='PRM' varValue='prm' />
 GetId("GROUP").innerHTML=unescape(a)
 GetId("ifr").style.visibility="hidden"
 GetId("ifr").src=""
}

function ViewData(Code)
{
 var to="w4custtb.jsp?JB="+GetJB()+"&CODE="+Code+"&ONE=<m:out expr='$G(%ARG("ONE"))' />"

 <%@ include file="w1backifr.jsp" %>
 self.location.replace(to)
}

function ShowPage(Code)
{
 ViewData(Code)
}

function ShowReport()
{
  var cust=GetCodeVl() 

  PutHrf("REFBACK",HrefWithoutFirst(self))

  self.location.replace("w4dlkpask.jsp?JB="+GetJB()+"&FIRST=1&MELKH="+cust+"&ADLKH="+cust)
}

function ClickTblCity(i)
{
  GetId("CITY").value=GetId("ct"+i).innerHTML
  CloseCity()
}

function ChangeCity()
{
 var city=document.getElementById("CITY")
 //alert("ChangeCity: city.value="+city.value)
} 

function ShowFind1(idsrch,idto1)
{ 
   var prm=GetVl(idsrch)
   //alert("prm="+prm)
   var out=<m:serverExec expr='N A S A=$$CLWEB^%L1FRM($$H2U^%L1FRM($$LKH^W4L(PRM))) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
   out=Trim(out)
   if ( out == '<PUSTO>' ) out=''
   out=unescape(out) 
   var to1=GetId(idto1)
   if ( to1 !== null && to1 !== undefined ) to1.innerHTML=out
}


function Find(idsrch,idto,gl,show,idto1)
{
 if ( typeof show == 'undefined' ) show='1' 
 if ( typeof idto1 == 'undefined' ) idto1='' 

 //alert("el="+el)
 noIfrHide=0;
 var elv=GetVl(idsrch);
 <m:if expr='+$$DEFISLK^W4PRM=0'>
 elv=elv.replace(/-/,"")
 </m:if>

 if ( elv == "") { FindVl(elv,idto,gl,show); return ; }
 
 var a=TestCode(elv,"FND");
 if (!a) return;

 if ( a !== 'FIND' && show == '1' ) { ViewData(elv); return; }

 if ( a !== 'FIND' && show == '0' ) { ShowFind1(idsrch,idto1); return }

 FindVl(elv,idto,gl,show);
}

function FindVl(elv,idto,gl,show)
{
 if ( typeof show == 'undefined' ) show='1' 
 var fr=document.getElementById("ifr")

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+ClWeb(U2L(elv))+"&ID="+idto+"&GL="+gl+"&SHOWPAGE="+show
 fr.src=to

 fr.style.left="100px"
 fr.style.width="580px"
 fr.style.height="500px"
 fr.style.top="130px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function TestCd(elv)
{
 var prm="w4custtb.TestCd;"+elv
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4LKTEST(PRM)' varName='PRM' varValue='prm' />
 return a
}

function TestCode(elv,func)
{
 if ( typeof func=='undefined' ) func='FND'

 var a=TestCd(elv)

 //alert("a="+a) 

 if ( a == 'SHORT' )
 {
  MsgI("NUMBERTOOSHORT");
  //ViewData(elv);
  return false;
 }

 if ( a == 'ZERO' )
 {
  MsgI("NUMBERISWRONG");
  //ViewData(elv);
  return false;
 }

 if ( a == '0' )
 {
  ViewData(elv);
  return false;
 }

 if (func == 'FND') return a;

 if ( a !== '1')
 { 
  ViewData(elv);
  return false;
 } 

 ViewData(elv);
 return true;
  
} 

function CreditCard()
{
  var divcred=GetId("divcred")
  divcred.style.visibility = "visible"
}

function CloseCrCard()
{
  var divcred=GetId("divcred")
  divcred.style.visibility = "hidden"
}

function ChangeLkhR()
{
 var lkhr=GetVl("LKHR")
 var prm="w4custtb.ChangeLkhR;"+lkhr
 var lkhr1=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$CLWEB^%L1FRM($$H2U^%L1FRM($$LKH^W4L(PRM))) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 lkhr1=Trim(lkhr1)
 if (lkhr1 == "<PUSTO>") lkhr1=""
 GetId("LKHR1").innerHTML=unescape(lkhr1)
}

function Correspondence()
{
  var hrf=parent.location.href
  PutHrf("HREF-S",hrf)

  var to="w4detnotes.jsp?JB="+GetJB()+"&ORD=L"+GetVl("CODE")
  self.location.replace(to)
}

function Search()
{
 var ifr="ifr"
 var to="w4lkhhip.jsp?JB="+GetJB()
 CallIfr(to,ifr,self,100,"80%","80%")
}

function Back()
{
 var prm="w4custtb.Back;"
 var a=<m:serverExec expr='K @$$^W4MAIN("TMPACM") W 1' varName='PRM' varValue='prm' />

 <m:if expr='$G(%ARG("WIN"))="IFR"' >
  //alert('2')
  parent.ifrHide('MUST','<m:out expr='$G(%ARG("MYID"))'/>')
  return
 </m:if> 

 //alert('3')
 //if ( BackHref("HRFHB") ) { return; }

 if ( BackHref("HRFB",parent.hd) ) { return; }

 var to="w4cust.jsp?JB="+GetJB()
 //alert("to="+to)
 self.location.replace(to)
}

function FindStreet(el)
{
 if (el===null) return;
 if (el===undefined) return;
 var city=document.getElementById("CITY")
 if (city===null) return;
 if (city===undefined) return;
 cityv=city.value
 if (cityv.length<2) return;
 noIfrHide=0;
 setCookie("tbind"+GetJB(),GetId("STREET").tabIndex,1)
 var elv=el.value
 var fr=document.getElementById("ifr")
 fr.src="w3street.jsp?JB=<m:out expr='+$G(JB)' />&CITY="+U2L(cityv)+"&FIND="+U2L(elv)
 //alert("src="+fr.src)
 fr.style.left="90px"
 fr.style.width="280px"
 fr.style.height="300px"
 fr.style.top="450px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"

}


function CheckCode(CodeEl)
{
 var Code=CodeEl.value
 TestCode(Code)
}

function AddContactMans()
{
 nomsgsave=true
 if ( !Submit('0','<m:out expr='$$GETP^%W1PRM("MSD")' />') ) return
 nomsgsave=false

 var to=HrefWithoutFirst(self)
 //alert("to="+to)
 PutHrf("HRFBACK-S",to)
 to="w4sp.jsp?JB="+GetJB()+"&GLOB=TMPACM&SCR=W4LKHACM&FIRST=1"
 self.location.replace(to)
} 

function Submit(prnew,msd)
{
 var a=TestCd(GetCodeVl())

 prm="w4custtb.Submit;"+Clvl(GetCodeVl());
 prm=prm+"~"+Clvl(U2L(GetVl("NAME")));
 prm=prm+"~"+Clvl(GetVl("NMB"));
 prm=prm+"~"+Clvl(GetVl("SHLUHA"));
 prm=prm+"~"+Clvl(GetVl("PELE"));
 prm=prm+"~"+Clvl(GetVl("EMAIL"));
 prm=prm+"~"+Clvl(GetVl("FAX"));
 prm=prm+"~"+Clvl(U2L(GetVl("STREET")));
 prm=prm+"~"+Clvl(GetVl("HOME"));
 prm=prm+"~"+Clvl(GetVl("FLAT"));
 prm=prm+"~"+Clvl(U2L(GetVl("ENTRANCE")));
 prm=prm+"~"+Clvl(U2L(GetVl("FLOOR")));
 prm=prm+"~"+Clvl(U2L(GetVl("CITY")));
 prm=prm+"~"+Clvl(U2L(GetVl("COMMENT")));
 prm=prm+"~"+Clvl(GetVl("YOMHIDdd"));
 prm=prm+"."+Clvl(GetVl("YOMHIDmm"));
 prm=prm+"."+Clvl(GetVl("YOMHIDyy"));
 prm=prm+"~"+Clvl(GetVl("HESB"));
 prm=prm+"~"+Clvl(GetVl("MIKUD"));
 prm=prm+"~"+Clvl(GetVl("TZ"));
 prm=prm+"~"+Clvl(GetVl("GROUP"));
 prm=prm+"~"+Clvl(GetVl("GDCR"));
 prm=prm+"~"+Clvl(GetVl("GDAY"));
 prm=prm+"~"+Clvl(GetVl("CONTACTMAN"));
 prm=prm+"~"+Clvl(GetVl("ROLE"));
 prm=prm+"~"+Clvl(GetVl("CONTACTMAN1"));
 prm=prm+"~"+Clvl(GetVl("ROLE1"));
 prm=prm+"~"+Clvl(GetVl("PELE1"));
 prm=prm+"~"+Clvl(GetVl("EMAIL1"));
 prm=prm+"~"+Clvl(GetVl("SHOTEF"));

 var mazav
 if ( GetId("MAZAV").checked ) { mazav='1' }
 else { mazav='0' }

 var iscr='1'
 var iscrel=GetId("ISCR")
 if ( iscrel !== null && iscrel !== undefined )
 {
  if ( iscrel.checked ) { iscr='1' }
  else { iscr='0' }
 }

 var isch='1'
 var ischel=GetId("ISCH")
 if ( ischel !== null && ischel !== undefined )
 {
 if ( ischel.checked ) { isch='1' }
 else { isch='0' }
 }

 var asm='0'
 var asmel=GetId("ASM")
 if ( asmel !== null && asmel !== undefined )
 {
  if ( asmel.checked ) { asm='1' }
  else { asm='0' }
 }

 var hbnow
 var hbnowel='0'
 var hbnowel=GetId("HBNOW")
 if ( hbnowel !== null && hbnowel !== undefined )
 {
  if ( hbnowel.checked ) { hbnow='1' }
  else { hbnow='0' }
 }

 var ordlistel=GetId("ORDLIST")
 if ( ordlistel !== null && ordlistel !== undefined )
 {
  var ordlist=ordlistel.value
 }

 var ordcontel=GetId("ORDCONT")
 if ( ordcontel !== null && ordcontel !== undefined )
 {
  var ordcont=ordcontel.value
 }

 prm=prm+"~"+mazav+"~"+iscr+"~"+isch+"~"+asm+"~"+hbnow+"~"+ordlist+"~"+ordcont
 prm=prm+"~"+GetVl("idcred");
 prm=prm+"~"+GetVl("idmm");
 prm=prm+"~"+GetVl("idyy");
 prm=prm+"~"+GetVl("idcvv");
 prm=prm+"~"+GetVl("idtzca");
 prm=prm+"~"+ClrVl("CMNTIN");
 prm=prm+"~"+ClrVl("chktz");
 prm=prm+"~"+GetVl("BIGTM");
 prm=prm+"~"+GetVl("TMBLIMH");
 prm=prm+"~"+GetVl("IFHBMAIL");
 prm=prm+"~"+GetVl("LKHR");
 prm=prm+"~"+GetVl("PRIVATE");
 prm=prm+"~"+GetVl("CAREMOTE");

 //alert("prm="+prm)
 var a=<m:serverExec expr="S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4CUSTTB(PRM)" varName="PRM" varValue="prm" />;
 a=Trim(a)
 return Saving(a)

}

function Saving(a)
{
 //alert("Saving.a="+a) 
 if ( isNaN(a) )
 {
  MsgA("WRONGFIELDVALUE",a)
  var fld=ParseTxt(a,"!",1,1)
  if (fld == "TEL" ) { fld="NMB"; }
  FocSelID(fld)
  return false
 }
 
 <m:if expr='$G(%ARG("ONE"))' >
  Back()
  return true
 </m:if>

 if ( !nomsgsave )
 {
  MsgA("SAVED")
  ViewData("")
 }
 return true
}

function SubmOu(prnew,msd)
{
 //alert("prnew="+prnew+"  msd="+msd)
 //alert("pswvlo="+pswvlo)

 <m:if expr='+$$OUTCOMP^W3VHOD=0' >
 var a=TestCd(GetCodeVl())
 </m:if>

 prm="w4custtb.Submit;"+Clvl(GetCodeVl());
 prm=prm+"~"+Clvl(U2L(GetVl("NAME")));
 prm=prm+"~"+Clvl(U2L(GetVl("MAZAV")));
 prm=prm+"~"+Clvl(U2L(GetVl("DEP")));
 prm=prm+"~"+Clvl(GetVl("ROLE"));
 prm=prm+"~"+Clvl(U2L(GetVl("FLOOR")));
 prm=prm+"~"+Clvl(GetVl("FLAT"));
 prm=prm+"~"+Clvl(U2L(GetVl("COMMENT")));
 prm=prm+"~"+Clvl(GetVl("EMAIL"));
 prm=prm+"~"+Clvl(GetVl("GROUP"));
 prm=prm+"~"+Clvl(GetVl("GDCR"));
 prm=prm+"~"+Clvl(GetVl("GDAY"));
 prm=prm+"~"+Clvl(GetVl("ISCR"));
 prm=prm+"~"+Clvl(GetVl("ISCH"));

 var a=<m:serverExec expr="S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4CUSTOU(PRM)" varName="PRM" varValue="prm" />;

 Saving(a)
}

function Clvl(fld)
{
  fld=fld.replace(/\~/g,"")  ;
  fld=Clear(fld);
  fld=ClWeb(fld);
  return fld;
}

function ShowPsw(lv)
{
 if ( typeof lv == 'undefined' ) lv=''
 var wd,hg
 wd=InnerWidth(self)
 hg=InnerHeight(self)

 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()
 to=to+"&LVL="+lv

 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="40%"
 fr.style.width="20%"
 fr.style.height="60%"
 fr.style.top="15%"
 fr.style.visibility="visible"
}

function HideIsCrIfr()
{
 var fr=document.getElementById("ifr")
 fr.style.visibility="hidden"
 GetId("ISCR").focus()
} 

function PswOk(lvl)
{
}

function OnLoad()
{
 <m:if expr='$$NETLK^W4CUSTTB($G(%ARG("CODE")))'>
  GetId("msglk").innerHTML='<m:out expr='$$CUSTNET^W4CUSTTB' />'
 </m:if>

 <m:if expr='$$KBVRT^W4PRM'>
  <%@ include file="w4kbabcfoc.jsp" %>
  KbVrtShow()
 </m:if>

 CodeFocus()
}

</script>
</head>

<body class="noselect" onLoad="OnLoad()" onMouseDown="ifrHide('body')" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

<m:exec expr='D ^W4CUSTTB("IN",$G(CODE))' />
<m:exec expr='D ^W4CITY' />

</m:session>
</body>
</html>






















































































































































































