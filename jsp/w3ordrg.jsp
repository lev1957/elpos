<html>
<!-- ------------------ w3ordrg.jsp ------------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<title>Registry</title>

<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" />

<style>
<m:if expr='+$$GET^%W1PRM("PR800")=0' >
td { padding:0.2cm }
</m:if>
<m:if expr='+$$GET^%W1PRM("PR800")' >
td { padding:0.1cm }
</m:if>
</style>

<%@ include file="w3dhtml.jsp" %>

<script type="text/javascript">
var pswvlo="";
var pswfocus=false;
<%@ include file="w1proc.jsp" %>
<%@ include file="w4lkadr.jsp" %>

<m:exec expr="D ^W3VLDRG" />
<m:exec expr="D ^W3VLDHD" />
<m:exec expr="D READONLY^%W1JS" />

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
  var psw=document.getElementById("PSW")
  //alert("CodeFocus:TERMORD=<m:out expr='$G(%ARG("TERMORD"))' />")
  if (!CheckCode(code)) return;
  
  //alert("code.value="+code.value)
  //alert("code.length="+code.value.length)
  if (code.value.length>3)
   {name.focus();return;}
  else
   {code.focus();return;}

}


function KeyPress(el,e)
{
 if (e.keyCode===13) { CheckCode(el) ; return ;}
 if (e.which===13) { CheckCode(el) ; return ;}
}

function ViewData(Code)
{
 self.location.replace("w3ordrg.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&CODE="+Code+"&TERMORD=<m:out expr='$G(%ARG("TERMORD"))' />")
}

function TestCust(custid)
{
 var custv=GetVl(custid)
 var custvold=custv
 var prm="w4procl.TestCust;"+custv
 custv=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4TSTLKH(PRM)' varName='PRM' varValue='prm' />
 if ( custv == "OLD" ) custv = custvold
 GetId(custid).value=custv
}

function CheckCode(CodeEl)
{
 var Code=CodeEl.value
 //alert("Code="+Code+" arg=<m:out expr='$G(%ARG("CODE"))'/>" )
 Code=Code+"";
 if (Code=="") {return false};
 var a=<m:serverExec expr="W $$CHECKCODE^W3L(CODE)" varName="CODE" varValue="Code" />
 
 if ( a>0 && Code !=='<m:out expr='$G(%ARG("CODE"))' />') // - customer exist
  {
   MsgA("CUSTEXIST","");
   //CodeEl.focus();
   //CodeEl.select();
   return false;
  }
 ;
 if ( a>0 && Code =='<m:out expr='$G(%ARG("CODE"))' />') return true; // member
 ;
 if ( Code =='<m:out expr='$P($G(%ARG("CODE")),"!")' />') return true ; // new -> fill
 ;
  a=<m:serverExec expr='W $$D^W3L(CODE,$$^W3GL("LKHA"))' varName='CODE' varValue='Code' />
 //alert("a="+a)

 if (+a!==0) 
   { 
    var to="w3ordrg.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&CODE="+Code+"!&TERMORD=<m:out expr='$G(%ARG("TERMORD"))' />"
    //alert("to="+to)
    self.location.replace(to)
   }

 return true;
}

function Back(prnew,msd)
{
 Back2Psw(msd)
}

function Back2Psw(msd)
 {
 <m:if expr='$G(%ARG("TERMORD"))=1' >
  //alert("Back2Psw:close")
  self.close()
  return;
 </m:if>

 if ( BackHref("HRFBACK") ) return
 
 <m:if expr='+$G(%ARG("TERMORD"))=0!($G(%ARG("TERMORD"))=2)' >
  var to="w3menu.jsp?JB=<m:out expr='$G(JB)' />&MSD="+msd+"&FULLWIN=1&PR800=<m:out expr='+$$GET^%W1PRM("PR800")' />"

 <m:if expr='+$G(%ARG("TERMORD"))=0' >
  var code=GetCodeVl()
  if (CheckCode(code))
  { to=to+"&CODE="+code }
 </m:if>

  self.location.replace(to)
 </m:if>
 }

function ChangeCity()
{
 var city=document.getElementById("CITY")
 //alert("ChangeCity: city.value="+city.value)
} 

function SetCity()
{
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
 var elv=el.value
 var fr=document.getElementById("ifr")
 fr.src="w3street.jsp?JB=<m:out expr='+$G(JB)' />&CITY="+U2L(cityv)+"&FIND="+U2L(elv)
 //alert("src="+fr.src)
 fr.style.left="90px"
 <m:if expr='$$^%W1DIR="LTR"'> 
 fr.style.left="72%"
 </m:if>
 fr.style.width="240px"
 fr.style.height="260px"
 fr.style.top="300px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"

}


function Submit(prnew,msd)
{
 //alert("prnew="+prnew+"  msd="+msd)
 //alert("pswvlo="+pswvlo)

 if ( !CheckCode(GetCode())) return ;

 var psw=document.getElementById("PSW")
 var psw1=document.getElementById("PSW1")
 var pswv=psw.value
 var pswv1=psw1.value
 if (psw.value.length<4) { MsgA("PSWMIN",4);psw.focus();psw.select();return; }
 if (pswv !==pswv1)
  { MsgA("PSWINVALID"); psw.focus();psw.select(); return; } 

 if (ValidateRG()==false) return;

 prm=Clvl(GetCodeVl());
 prm=prm+"~"+Clvl(U2L(document.getElementById("NAME").value));
 prm=prm+"~"+Clvl(U2L(pswv))
 prm=prm+"~"+Clvl(document.getElementById("NMB").value);
 prm=prm+"~"+Clvl(document.getElementById("PELE").value);
 prm=prm+"~"+Clvl(document.getElementById("EMAIL").value);
 prm=prm+"~"+Clvl(document.getElementById("FAX").value);
 prm=prm+"~"+Clvl(U2L(document.getElementById("STREET").value));
 prm=prm+"~"+Clvl(document.getElementById("HOME").value);
 prm=prm+"~"+Clvl(document.getElementById("FLAT").value);
 prm=prm+"~"+Clvl(U2L(document.getElementById("ENTRANCE").value));
 prm=prm+"~"+Clvl(U2L(document.getElementById("FLOOR").value));
 prm=prm+"~"+Clvl(U2L(document.getElementById("CITY").value));
 prm=prm+"~"+Clvl(U2L(document.getElementById("COMMENT").value));
 prm=prm+"~"+Clvl(document.getElementById("YOMHIDdd").value);
 prm=prm+"."+Clvl(document.getElementById("YOMHIDmm").value);
 prm=prm+"."+Clvl(document.getElementById("YOMHIDyy").value);
 prm=prm+"~"+Clvl(U2L(document.getElementById("COMP").value));
 prm=prm+"~"+GetVl("AGREE")
 //alert("prm="+prm)
 var a=<m:serverExec expr="D ^W3ORDLK W 1" varName="PRM" varValue="prm" />;

 Back2Psw(msd)
}

function SubmOut(prnew,msd)
{
 if ( !CheckCode(GetCode())) return ;
 var prm="w3ordrg.SubmOut;"
 prm=prm+Clvl(GetCodeVl());
 prm=prm+"~"+Clvl(U2L(document.getElementById("NAME").value));
 prm=prm+"~"+Clvl(U2L(document.getElementById("DEP").value));
 prm=prm+"~"+Clvl(U2L(document.getElementById("ROLE").value));
 prm=prm+"~"+Clvl(U2L(document.getElementById("FLOOR").value));
 prm=prm+"~"+Clvl(document.getElementById("ROOM").value);
 prm=prm+"~"+Clvl(document.getElementById("EMAIL").value);
 prm=prm+"~"+Clvl(U2L(document.getElementById("COMMENT").value));
 //alert("prm="+prm)
 var a=<m:serverExec expr="S PRM=$$^W4PRMSRV(PRM) D PUTOUT^W3ORDLK(PRM) W 1" varName="PRM" varValue="prm" />;

 Back2Psw(msd)
}

function Clvl(fld)
{
  fld=fld.replace(/\~/g,"")  ;
  fld=Clear(fld);
  return fld;
}
</script>
</head>

<body class="bodynext" onLoad="CodeFocus()" onClick="ifrHide('body')" >

<m:exec expr='D ^W3ORDRG("IN",$G(CODE))' />
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>






















































































































































































