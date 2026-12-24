<html>
<!-- ------------------ w5ordrg.jsp ------------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<title>Registry</title>

<m:exec expr="D ^%W1ARG,^W3CSS" />

<style>

 td { padding:<m:out expr='$S($$^W4SIMUL:6,1:16)' />px }

 body {
      <m:out expr='$$BGBDSMALL^W3CSM(1)' />
      }

</style>

<%@ include file="w3dhtml.jsp" %>

<script type="text/javascript">
var pswvlo="";
var pswfocus=false;

<%@ include file="w1proc.jsp" %>
<%@ include file="w4lkadr.jsp" %>
<%@ include file="w5proc.jsp" %>

<m:exec expr="D ^W3VLDRG" />
<m:exec expr="D ^W3VLDHD" />
<m:exec expr="D READONLY^%W1JS" />

function OnInpClick(el)
{
  if ( el == null || el == undefined ) return
  el.style.backgroundColor="lightyellow"
}

function OnInpBlur(el)
{
  if ( el == null || el == undefined ) return
  el.style.backgroundColor="white"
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
 if (e.keyCode===13) { CheckCode(el) ; Delay(); return ;}
 if (e.which===13) { CheckCode(el) ; Delay() ; return ;}
}

function ViewData(Code)
{
 self.location.replace("w5ordrg.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&CODE="+Code+"&TERMORD=<m:out expr='$G(%ARG("TERMORD"))' />")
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
 if ( CodeEl == null || CodeEl == undefined ) return

 var Code=CodeEl.value

 Code=Code+"";
 if (Code=="") {return false};

 var a=<m:serverExec expr="W $$CHECKCODE^W3L(CODE)" varName="CODE" varValue="Code" />
 
 if ( a>0 && Code !=='<m:out expr='$G(%ARG("CODE"))' />') // - customer exist
  {
   MsgA("CUSTEXIST","");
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
    var to="w5ordrg.jsp?JB=<m:out expr='$G(%ARG("JB"))' />&CODE="+Code+"!&TERMORD=<m:out expr='$G(%ARG("TERMORD"))' />"
    self.location.replace(to)
   }

 return true;
}


function Back()
{
 Back2Rest()
}

function ChangeCity()
{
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
 fr.style.width="220px"
 fr.style.height="280px"
 if ( !Simul() )
 {
  fr.style.top="320px"
 }
 if ( Simul() )
 {
  fr.style.top="500px"
 }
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
 prm=prm+"~"+ClrVl("NAME")
 prm=prm+"~"+Clvl(U2L(pswv))
 prm=prm+"~"+ClrVl("NMB")
 prm=prm+"~"+ClrVl("PELE")
 prm=prm+"~"+ClrVl("EMAIL")
 prm=prm+"~"+ClrVl("FAX");
 prm=prm+"~"+ClrVl("STREET")
 prm=prm+"~"+ClrVl("HOME")
 prm=prm+"~"+ClrVl("FLAT")
 prm=prm+"~"+ClrVl("ENTRANCE")
 prm=prm+"~"+ClrVl("FLOOR")
 prm=prm+"~"+ClrVl("CITY")
 prm=prm+"~"+ClrVl("COMMENT")
 prm=prm+"~"+ClrVl("YOMHIDdd")
 prm=prm+"."+ClrVl("YOMHIDmm")
 prm=prm+"."+ClrVl("YOMHIDyy")
 prm=prm+"~"+ClrVl("COMP")
 prm=prm+"~"+GetVl("AGREE")
 //alert("prm="+prm)
 var a=<m:serverExec expr="D ^W3ORDLK W 1" varName="PRM" varValue="prm" />;

 Back2Rest()
}

function Clvl(fld)
{
  fld=fld.replace(/\~/g,"")  ;
  fld=Clear(fld);
  return fld;
}
</script>
</head>

<body onLoad="CodeFocus()" onClick="ifrHide('body')" >
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

<m:exec expr='D ^W5ORDRG("IN",$G(CODE))' />

</m:session>
</body>
</html>






















































































































































































