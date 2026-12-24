<html>
<!-- ------------------ w3comp.jsp ------------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<title>Customer card</title>

<m:exec expr='S EEFROM="W3COMP" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3COMP")' />
</m:if>

<m:exec expr='D ^%W1ARG,^W3CSS S:$G(CODE)="" CODE=$$OUTCOMP^W3VHOD' />

<style>
<m:if expr='+$$GET^%W1PRM("PR800")=0' >
td { padding:0.2cm }
</m:if>
<m:if expr='+$$GET^%W1PRM("PR800")' >
td { padding:0.1cm }
</m:if>
</style>

<script type="text/javascript">
var pswvlo="";
var pswfocus=false;

<%@ include file="w1proc.jsp" %>

<m:exec expr="D ^W3VLDRG" />
<m:exec expr="D ^W3VLDHD" />
<m:exec expr="D READONLY^%W1JS" />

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
  if ( IsMainCust() ) return MainCust()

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

function ChangeGroup()
{
 var vl=GetVl("GROUP")
 var prm="w3comp.ChangeGroup;"+vl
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
 var prm="w3comp.HideMe"
 var a=<m:serverExec expr='W $$CLWEB^%L1FRM($$GROUPSEL^W3COMP)' varName='PRM' varValue='prm' />
 GetId("GROUP").innerHTML=unescape(a)
 GetId("ifr").style.visibility="hidden"
}

function ViewData(Code)
{
 self.location.replace("w3comp.jsp?JB="+GetJB()+"&CODE="+Code)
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

function ChangeCity()
{
 var city=document.getElementById("CITY")
 //alert("ChangeCity: city.value="+city.value)
} 

function Find(idsrch,idto,gl)
{
 //alert("el="+el)
 noIfrHide=0;
 var elv=GetVl(idsrch);
 elv=elv.replace(/-/,"")
 //if ( elv == "") { ShowPage(""); return ; }
 if ( elv == "") { FindVl(elv,idto,gl); return ; }
 
 var a=TestCode(elv,"FND");
 if (!a) return;

 if ( a !== 'FIND' ) { ViewData(elv); return; }

 FindVl(elv,idto,gl);
}

function FindVl(elv,idto,gl)
{
 var fr=document.getElementById("ifr")

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+ClWeb(U2L(elv))+"&ID="+idto+"&GL="+gl+"&SHOWPAGE=1"
 fr.src=to

 fr.style.left="180px"
 fr.style.width="300px"
 fr.style.height="450px"
 fr.style.top="130px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function TestCd(elv)
{
 var prm="w3comp.TestCd;"+elv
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

function Back()
{
 if ( BackHref("HRFHB") ) { return; }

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
 fr.style.width="220px"
 fr.style.height="80px"
 fr.style.top="320px"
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
 //alert("prnew="+prnew+"  msd="+msd)
 //alert("pswvlo="+pswvlo)

 var a=1
 if ( !IsMainCust() )
 {
  a=TestCd(GetCodeVl())
 }
 //alert("Submit. TestCd="+a) 
 //alert("CityVl="+GetVl("CITY"))

 prm="w3comp.Submit;"+Clvl(GetCodeVl());
 prm=prm+"~"+Clvl(U2L(GetVl("NAME")));
 prm=prm+"~"+Clvl(U2L(GetVl("PSW")));
 prm=prm+"~"+Clvl(GetVl("NMB"));
 prm=prm+"~"+Clvl(GetVl("PELE"));
 prm=prm+"~"+Clvl(GetVl("EMAIL"));
 prm=prm+"~"+Clvl(GetVl("FAX"));
 prm=prm+"~"+Clvl(U2L(GetVl("STREET")));
 prm=prm+"~"+Clvl(GetVl("HOME"));
 prm=prm+"~"+Clvl(U2L(GetVl("ENTRANCE")));
 prm=prm+"~"+Clvl(U2L(GetVl("FLOOR")));
 prm=prm+"~"+Clvl(U2L(GetVl("CITY")));
 prm=prm+"~"+Clvl(GetVl("MIKUD"));
 prm=prm+"~"+Clvl(U2L(GetVl("COMMENT")));
 prm=prm+"~"+Clvl(GetVl("TZ"));
 prm=prm+"~"+Clvl(GetVl("DMSHNIS"));
 prm=prm+"~"+Clvl(U2L(GetVl("CONTACTMAN")));
 if ( !IsMainCust() )
 {
 prm=prm+"~"+Clvl(GetVl("GROUP"));
 prm=prm+"~"+Clvl(GetVl("MAZAV"));
 }
 //alert("prm="+prm)
 var a=<m:serverExec expr="S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W3COMP(PRM)" varName="PRM" varValue="prm" />;

 //alert("a="+a)

 if ( isNaN(a) )
 {
  MsgA("WRONGFIELDVALUE",a)
  var fld=ParseTxt(a,"!",1,1)
  if (fld == "TEL" ) { fld="NMB"; }
  FocSelID(fld)
  return
 }
 
 MsgA("SAVED")
 ViewData("")
}

function Clvl(fld)
{
  fld=fld.replace(/\~/g,"")  ;
  fld=Clear(fld);
  fld=ClWeb(fld);
  return fld;
}

function MainCust()
{
 return '<m:out expr='+$$OUTCOMP^W3VHOD'/>'
}

function IsMainCust()
{
 if ( MainCust()  ==  '0' ) return false
 return true
}

function OnLoad()
{
 <m:if expr='+$$OUTCOMP^W3VHOD=0' >
 CodeFocus()
 </m:if>
}

</script>
</head>

<body onLoad="OnLoad()" onMouseDown="ifrHide('body')" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

<m:exec expr='D ^W3COMP("IN",$G(CODE))' />

</m:session>
</body>
</html>






















































































































































































