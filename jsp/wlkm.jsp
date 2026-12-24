<html>
<!-- ------------------ wlkm.jsp ------------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<title>Customer card</title>

<m:exec expr='S EEFROM="W4CUSTTB" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4LKM")' />
</m:if>

<m:exec expr="D ^%W1ARG,^W3CSS,^W4CSS" />

<style>
td { padding:0.2cm }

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
 ViewData("")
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
  var name=document.getElementById("NAME")
  if (code.value.length>3)
   {name.focus();return;}
  else
   {code.focus();return;}

}

function KeyPress(el,e)
{
 /*
 if (e.keyCode===13) { FindCheckCode(el) ; return ;}
 if (e.which===13) { CheckCode(el) ; return ;}
 */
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

function ViewData(Code)
{
 var to="wlkm.jsp?JB="+GetJB()+"&CODE="+Code

 <%@ include file="w1backifr.jsp" %>
 self.location.replace(to)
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
 fr.style.left="190px"
 fr.style.width="280px"
 fr.style.height="420px"
 fr.style.top="130px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"

}


function CheckCode(CodeEl)
{
 var Code=CodeEl.value
 TestCode(Code)
}

function Submit(prnew,msd)
{
 var a=TestCd(GetCodeVl())

 prm="w4custtb.Submit;"+Clvl(GetCodeVl());
 prm=prm+"~"+Clvl(U2L(GetVl("NAME")));
 prm=prm+"~"+Clvl(GetVl("NMB"));
 prm=prm+"~"+Clvl(GetVl("PELE"));
 prm=prm+"~"+Clvl(GetVl("EMAIL"));
 prm=prm+"~"+Clvl(U2L(GetVl("STREET")));
 prm=prm+"~"+Clvl(GetVl("HOME"));
 prm=prm+"~"+Clvl(GetVl("FLAT"));
 //prm=prm+"~"+Clvl(U2L(GetVl("ENTRANCE")));
 //prm=prm+"~"+Clvl(U2L(GetVl("FLOOR")));
 prm=prm+"~"+Clvl(U2L(GetVl("CITY")));
 //prm=prm+"~"+Clvl(U2L(GetVl("COMMENT")));
 prm=prm+"~"+Clvl(GetVl("YOMHIDdd"));
 prm=prm+"."+Clvl(GetVl("YOMHIDmm"));
 prm=prm+"."+Clvl(GetVl("YOMHIDyy"));
 //prm=prm+"~"+Clvl(GetVl("TZ"));
 //prm=prm+"~"+Clvl(GetVl("GROUP"));

 var mazav
 if ( GetId("MAZAV").checked ) { mazav='1' }
 else { mazav='0' }

 prm=prm+"~"+mazav+"~"
 prm=prm+"~"+GetVl("idcred");
 prm=prm+"~"+GetVl("idmm");
 prm=prm+"~"+GetVl("idyy");
 prm=prm+"~"+GetVl("idcvv");
 prm=prm+"~"+GetVl("idtzca");

 var a=<m:serverExec expr="S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4LKM(PRM)" varName="PRM" varValue="prm" />;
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

function Clvl(fld)
{
  fld=fld.replace(/\~/g,"")  ;
  fld=Clear(fld);
  fld=ClWeb(fld);
  return fld;
}

function OnLoad()
{
 CodeFocus()
}

</script>
</head>

<body onLoad="OnLoad()" onMouseDown="ifrHide('body')" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

<m:exec expr='D ^W4LKM("IN")' />
<m:exec expr='D ^W4CITY' />

</m:session>
</body>
</html>






















































































































































































