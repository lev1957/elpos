<html>
<!-- ------------------ w4spktb.jsp ------------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<title>Supplier card</title>

<m:exec expr='S EEFROM="W4SPKTB" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4SPKTB")' />
</m:if>

<m:exec expr="D ^%W1ARG,^W3CSS" />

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
<%@ include file="w4city.jsp" %>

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

function ViewData(Code)
{
 var to="w4spktb.jsp?JB="+GetJB()+"&CODE="+Code
 <%@ include file="w1backifr.jsp" %>

 self.location.replace(to)
}

function ShowPage(Code)
{
 ViewData(Code)
}

function ChangeCity()
{
 var city=document.getElementById("CITY")
 //alert("ChangeCity: city.value="+city.value)
} 

function ClickTblCity(i)
{
  GetId("CITY").value=GetId("ct"+i).innerHTML
  CloseCity()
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

 fr.style.left="210px"
 fr.style.width="300px"
 fr.style.height="380px"
 fr.style.top="150px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function TestCd(elv)
{
 var prm="w4spktb.TestCd;"+elv
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$TEST^W4SPDOC(PRM)' varName='PRM' varValue='prm' />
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
 <m:if expr='$G(%ARG("WIN"))="IFR"' >
  //alert('2')
  parent.ifrHide('MUST','<m:out expr='$G(%ARG("MYID"))'/>')
  return
 </m:if> 

 //alert('3')
 if ( BackHref("HRFBMLT") ) { return; }
 if ( BackHref("HRFHB") ) { return; }
 if ( BackHref("HRFB") ) { return; }

 var to="w4spk.jsp?JB="+GetJB()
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
 fr.style.height="380px"
 fr.style.top="320px"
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
 var msd='<m:out expr='$$GETP^%W1PRM("MSD")' />'
 if ( !Submit('0',msd,'1') ) return

 PutHrf("HRFBACK-S",HrefWithoutFirst(self))
 var to="w4sp.jsp?JB="+GetJB()+"&CODE="+GetCodeVl()+"&GLOB=TMPACM&SCR=W4SPKACM&FIRST=1"
 self.location.replace(to)
} 

function Submit(prnew,msd,cont)
{
 if ( typeof cont == 'undefined' ) cont=""

 //alert("prnew="+prnew+"  msd="+msd)
 //alert("pswvlo="+pswvlo)

 var a=TestCd(GetCodeVl())
 //alert("Submit. TestCd="+a) 
 //alert("CityVl="+GetVl("CITY"))
 
 prm="w4spktb.Submit;"+Clvl(GetCodeVl());
 prm=prm+"~"+Clvl(U2L(GetVl("NAME")));
 prm=prm+"~"+Clvl(GetVl("CONTACTMAN"));
 prm=prm+"~"+Clvl(GetVl("ROLE"));
 prm=prm+"~"+ClrVl("NMB");
 prm=prm+"~"+Clvl(GetVl("SHLUHA"));
 prm=prm+"~"+Clvl(GetVl("PELE"));
 prm=prm+"~"+Clvl(GetVl("EMAIL"));
 prm=prm+"~"+Clvl(GetVl("FAX"));
 prm=prm+"~"+Clvl(U2L(GetVl("STREET")));
 prm=prm+"~"+Clvl(GetVl("HOME"));
 prm=prm+"~"+Clvl(GetVl("FLAT"));
 prm=prm+"~"+Clvl(U2L(GetVl("FLOOR")));
 prm=prm+"~"+Clvl(U2L(GetVl("CITY")));
 prm=prm+"~"+Clvl(U2L(GetVl("COMMENT")));
 prm=prm+"~"+Clvl(GetVl("HESB"));
 prm=prm+"~"+Clvl(GetVl("MIKUD"));
 prm=prm+"~"+Clvl(GetVl("TZ"));
 
 var mazav
 if ( GetId("MAZAV").checked ) { mazav='1' }
 else { mazav='0' }

 prm=prm+"~"+mazav

 prm=prm+"~"+Clvl(GetVl("SHOTEF"));
 prm=prm+"~"+Clvl(GetVl("AHNIKMAS"));
 prm=prm+"~"+Clvl(Dat("NIKMASAD"));

 //alert("prm="+prm)
 var a=<m:serverExec expr="S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4SPKTB(PRM)" varName="PRM" varValue="prm" />;

 //alert("a="+a)

 if ( isNaN(a) )
 {
  MsgA("WRONGFIELDVALUE",a)
  var fld=ParseTxt(a,"!",1,1)
  if (fld == "TEL" ) { fld="NMB"; }
  FocSelID(fld)
  return false
 }
 
 if ( cont == '1' ) return true

 MsgA("SAVED")
 ViewData("")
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

<m:exec expr='D ^W4SPKTB("IN",$G(CODE))' />
<m:exec expr='D ^W4CITY' />

</m:session>
</body>
</html>






















































































































































































