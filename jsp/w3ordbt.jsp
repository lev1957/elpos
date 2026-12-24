<html>
<!-- ----------------- w3ordbt.jsp ----------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG S W3CSS("NOBODY")="" D ^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>
<m:exec expr='D MOD^%W1JS' />

var tout=null;

function ShowGallery(el)
{
  var a;
  if (el.checked) a=1;
  else a=0; 
  a=a+""
  var a1=<m:serverExec expr='D PUT^%W1PRM("GLRY",A) W $$GET^%W1PRM("NMB")_";"_$$GET^%W1PRM("CDKV")' varName="A" varValue="a" />
  var nmb=ParseTxt(a1,";",1,1)
  var cdkv=ParseTxt(a1,";",2,2)
  <m:if expr='$$FAST^W3PRM&($$^W3MENU=0)' >
   parent.prt.location.replace("w3hzprt.jsp?JB=<m:out expr='+$G(JB)' />&NMB="+nmb+"&CDKV="+cdkv)
  </m:if>
  <m:if expr='+$$FAST^W3PRM=0!$$^W3MENU' >
  parent.prt.location.replace("w3hzprtn.jsp?JB=<m:out expr='+$G(JB)' />&NMB="+nmb+"&CDKV="+cdkv)
  </m:if>
}

var showcolor=0 
function ShowColor()
{
 
 var clrtbl=document.getElementById("clrtbl")
 document.getElementById("painttbl").style.zIndex=100
 clrtbl.style.visibility="visible"
 showcolor=1
}

function TblBotClick()
{
 if (showcolor===0) return;
 var clrtbl=document.getElementById("clrtbl")
 document.getElementById("painttbl").style.zIndex=-1
 clrtbl.style.visibility="hidden"
 showcolor=0;
}


function ChangeColor(jb,CV)
{
 var prm=jb+";"+CV
 //alert("prm="+prm)
 var a=<m:serverExec expr='D CHNCLR^W3PRM(PRM) W 1' varName='PRM' varValue='prm' />
 setCookie("COLOR",CV,10)

 parent.location.reload()
}


function LoadBt()
{ 
 //alert("LB1")

 //GlrBlink()

 var ord=null;
 if (parent.ord !== null && parent.ord !== undefined)
  { parent.ord.ShowSum();
   ord=parent.ord.document.getElementById("TblOrd")
  }

 var tbpaint=document.getElementById("painttbl")
 if (tbpaint !== null && tbpaint !== undefined)
 {
  tbpaint.style.position="absolute"
  tbpaint.style.top=0
  <m:if expr='$$^%W1DIR="RTL"' >
  tbpaint.style.left=(+screen.availWidth-120)+"px"
  </m:if>
  <m:if expr='$$^%W1DIR="LTR"' >
  tbpaint.style.left=0
  </m:if>
 }
 //alert("LB2")
 if (tout !==null && tout !== undefined) {clearTimeout(tout);}
 var term=document.getElementById("termid")
 //alert("LB3")
 var city=null; 
 if (parent.hd !== null && parent.hd !== undefined)
 { var city=parent.hd.document.getElementById("CITY") }
 //alert("city="+city)
 if (city===null || city ===undefined) {tout=setTimeout(function(){LoadBt()},1000);return;}
 //alert("LB4")
 var taw=0 
 var cityv=ClWeb(city.value)
 //alert("LoadBt: cityv="+cityv)
 var prc=<m:serverExec expr='S A=$$GETMH^W3HZTFR(CITY) S:A?.P A="NOK" W A' varName="CITY" varValue="cityv" />
 if (prc=="NOK") {prc="";}
 //alert("LoadBt: prc="+prc)
 var tdmh=document.getElementById("mhmincnc")
 if (tdmh===null || tdmh===undefined) return;
 tdmh.style.fontSize="12pt"
 tdmh.style.color="black"
 if (city.value==="TAKEAWAY") {tdmh.innerHTML="&nbsp;"}
 else { tdmh.innerHTML=prc;}

 if (term===null) return;
 if (term===undefined) return;
 
 if ( ord === null || ord === undefined) { term.style.visibility="hidden"; return; }
 if ( ord.rows.length<2) {term.style.visibility="hidden";return;}

 term.style.visibility="visible"

 //alert("LB5")
}


var arrclr=new Array(2) 
arrclr[0]="yellow" 
arrclr[1]="white" 
var nomcolor=0;
var intv;

function GlrBlink()
{
 var a=1
 clearInterval(intv)
 //alert("nomcolor="+nomcolor)
 var glrtxt=document.getElementById("tdglr")
 nomcolor=Mod(nomcolor,arrclr.length)
 glrtxt.style.color=arrclr[nomcolor]
 nomcolor=nomcolor+1
 intv=setInterval("GlrBlink()",3000)
}

<m:exec expr="D READONLY^%W1JS" />
<m:exec expr="D PARSE^%W1JS" />
<m:exec expr="D FORMAT^%W1JS" />


function Set(Vl,ID)
 { 
  Vl=Vl+"";
  var sum=document.getElementById(ID);
  if (sum===null) {return;}
  if (sum===undefined) {return;}
  sum.value=Format(Vl,2);
 }
 
function Back(prnew,msd)
{
 var back=confirm(Txt4Msg("SURECANCEL"))
 if (!back) return;
 <m:if expr='$$MM^W3PRM(+$$GET^%W1PRM("MSD"))' >
  parent.close()
 </m:if>

 //alert("prnew="+prnew+"  msd="+msd)
  var code="<m:out expr='$$GET^%W1PRM("CODE")' />"
  if (code.indexOf("!")>-1)
   {
    if (parent.hd !== null && parent.hd !== undefined)
     { var home=parent.hd.document.getElementById("HOME").value }
    parent.location.replace("w3guest.jsp?JB=<m:out expr='$G(JB)' />&MSD="+msd+"&FULLWIN=1&PHONE="+ParseTxt(code,"!",1,1)+"&HOME="+home )
   }
  else
   { parent.location.replace("w3member.jsp?JB=<m:out expr='$G(JB)' />&MSD="+msd+"&FULLWIN=1") }
}

function Back2Psw(msd)
 {
  parent.location.replace("w3psw.jsp?MSD="+msd+"&FULLWIN=1' />")
 }

function BotFld(RKV)
{ var rkv=document.getElementById(RKV);
  if (rkv===null) {return 0;}
  if (rkv===undefined) {return 0;}
  return +rkv.value;
}

var b=-1; c=null;
function TerminateOrd(jb)
{
 var a=parent.tsf.CheckTermGr(99999)
 //alert("a="+a)
 if (!a) return;
 //alert("b="+b)
 if (b<0) { b=b+1; setTimeout('TerminateOrd('+jb+')',1000) ; return ;}
 if (!parent.prt.Bdika("0")) return;
 
 var ord=parent.ord.document.getElementById("TblOrd")

 if (ord===null || ord ===undefined) {MsgA("NOORDERITEMS"); return;}
 //alert (ord.rows.length)
 if ( ord.rows.length<2) {MsgA("NOORDERITEMS"); return;}

 var code="<m:out expr='$$GET^%W1PRM("CODE")' />"

 if (parent.hd !== null && parent.hd !== undefined) 
  { parent.hd.CallTfr(code)
   if (!parent.hd.ValidateHD()) return ;
  }
 var jb1=jb+""
 var bdkdt=<m:serverExec expr='W $$^W3BDKDTM' varName="JB" varValue="jb1"/>

 if (parent.hd !== null && parent.hd !== undefined)
 {
  //if (+bdkdt===-10.1) {MsgA("INVALIDTIME","");parent.hd.hrfocus();return;} 
  //if (+bdkdt===-10.2) {MsgA("INVALIDTIME","");parent.hd.mnfocus();return;} 
  //if (+bdkdt===-10) {MsgA("TIMEOUT","");parent.hd.hrfocus();return;} 
  if (+bdkdt<-10 & +bdkdt !== -11) {MsgA("INVALIDTIME","");parent.hd.hrfocus();return;} 
 }
 var wn=parent.location.replace(PayPage()+'?JB='+jb);
}

</script>
</head>

<body style="<m:out expr='$$BGHDORD^W3CSS($$COLOR^W3PRM)' />" onLoad="LoadBt()" >
<m:exec expr='D ^W3ORDBT' />

</body>
</m:session>
</html>




















































