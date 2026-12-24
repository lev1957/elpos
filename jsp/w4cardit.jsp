
<html>
<!-- ------------------ w4cardit.jsp ------------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<title>Item card</title>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CARDIT")' />
</m:if>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<%@ include file="w3dhtml.jsp" %>

<style>
input:focus { background-color:lightyellow }
</style>

<script type="text/javascript">
var pswvlo="";
var pswfocus=false;

<%@ include file="w1proc.jsp" %>
<%@ include file="w3calc.jsp" %>
<%@ include file="w4procl.jsp" %>
<%@ include file="w4mltree.jsp" %>

<m:exec expr="D READONLY^%W1JS,FORMAT^%W1JS" />

function OnChangeInp(ID)
{
}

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

function Free()
{
  var prm="w4mlprt.jsp;"+GetVl("CODE")
  var code=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$FREE^W4CARDIT(PRM)' varName='PRM' varValue='prm' />
  ShowPage(code)
}

function KeyPress(el,e)
{
 if (e.keyCode===13 || e.which == 13)
 {
  var cd=ClearScanCode(el.value)
  //alert("cd="+cd)
  el.value=cd 
  return
 } 
}

function ChangeGroup()
{
 var vl=GetVl("GROUP")
 var prm="w4cardit.ChangeGroup;"+vl
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$H2U^%L1FRM($$DEPG1^W4P(PRM)) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' /> 
 a=Trim(a)
 if ( a=="<PUSTO>" ) a=""
 //alert("a="+a)
 var dep=GetId("dep")
 if ( dep !== null && dep !== undefined )
 { dep.innerHTML=a }
}

function GroupEdit()
{
 var ifr="ifr"
 var to="w4sp.jsp?JB="+GetJB()+"&GLOB=PARSUG&FIRST=1&WIN="+ifr
 CallIfr(to,ifr,self,100,"90%","90%")
}

function ViewData(Code)
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&CODE")
 self.location.replace(hrf+"&CODE="+Code)
}

function ShowPage(Code)
{
 ViewData(Code)
}

function Find(idsrch,idto,gl)
{
 //alert("el="+el)
 noIfrHide=0;
 var elv=GetVl(idsrch);
 elv=ClearScanCode(elv)
 //elv=elv.replace(/-/,"")
 //alert("elv="+elv)
 if ( elv == "") { FindVl(elv,idto,gl); return ; }
 
 var a=TestCode(elv,"FND");
 //alert("a="+a)
 if (!a) return;

 if ( a !== 'FIND' ) { elv=elv.toUpperCase(); ViewData(elv); return; }

 FindVl(elv,idto,gl);
}

function FindVl(elv,idto,gl)
{
 var fr=document.getElementById("ifr")

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+ClWeb(U2L(elv))+"&ID="+idto+"&GL="+gl+"&SHOWPAGE=1&MYID=ifr"
 //alert("FindVl.to="+to)

 fr.src=to

 fr.style.left="180px"
 fr.style.width="<m:out expr='$$^W4KF(450)' />px"
 fr.style.height="<m:out expr='$$^W4KF(500)'/>px"
 fr.style.top="130px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function TestCd(elv)
{
 var prm="w4cardit.TestCd;"+elv
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$TEST^W4CARDIT(PRM)' varName='PRM' varValue='prm' />
 return a
}

function TestCode(elv,func)
{
 if ( typeof func=='undefined' ) func='FND'

 var a=TestCd(elv)

 if ( a !== "FIND" ) elv=elv.toUpperCase()

 //alert("a="+a+" elv="+elv ) 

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

var testifr =false

function TestIfr()
{
  if ( GetId("ifr").style.visibility == "hidden" )
  {
   clearTimeout(testifr)
   window.frames[2].location.reload()
   return
  }
  testifr=setTimeout("TestIfr()",1000)
}

function EditItemTree(item)
{
 var hrf=HrefWithoutFirst(self)
 var to="w4ezmed.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&NEW=1"
 var prm="w4mlprt.EditItemTree;"+item
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("MAIN",PRM) W 1' varName='PRM' varValue='prm' />
 CallIfr(to,"ifr",self,10,"100%","100%")
 TestIfr()
}

function ProductTree(code)
{
  var to="w4ezmidk.jsp?JB="+GetJB()+"&MAIN="+code+"&VIEW=2&NEW=1"
  CallIfr(to,"ifr",self,10,"94%","94%","3%","3%")
}

function Show2Tree(selid)
{
  var to
  var vl=GetVl(selid)
  if ( vl == "" || vl == '0' ) return

  to="w4ezmidk.jsp?JB="+GetJB()+"&MAIN="+vl+"&PRKUP=1&VIEW=2&NEW=1"
  CallIfr(to,"ifr",self,10,"94%","94%","3%","3%")
}

function Back()
{
 var prm="w4cardit.Back"
 <m:if expr='$G(%ARG("WIN"))="IFR" ' >
  var myid="<m:out expr='$G(%ARG("MYID"))' />"
  parent.ifrHide('MUST',myid)
  return
 </m:if>

 <m:if expr='$G(%ARG("W3TABLES"))' >
  parent.hd.Stam()
  return
 </m:if>
 
 BackHref("HRFB")
}

function CheckCode(CodeEl)
{
 var Code=CodeEl.value
 TestCode(Code)
}

function Submit(prnew,msd)
{
 var code=Clvl(GetCodeVl());
 prm="w4cardit.Submit;"+code
 prm=prm+"~"+ClrVl("NAME")
 prm=prm+"~"+ClrVl("ENGNAME")
 prm=prm+"~"+GetVl("MAZAV");
 prm=prm+"~"+Clear(GetVl("GROUP"))
 prm=prm+"~"+Clear(GetVl("subgr"+code))
 prm=prm+"~"+Clear(GetVl("PRICE"))
 prm=prm+"~"+Clear(GetVl("PRICETAW"))
 prm=prm+"~"+Clear(GetVl("PRICEDLV"))
 prm=prm+"~"+Clear(GetVl("MSK"))
 prm=prm+"~"+ClrVl("desc")
 prm=prm+"~"+Clear(GetVl("link"))
 prm=prm+"~"+ClrVl("HRA")
 prm=prm+"~"+GetVl("PRINTER")
 prm=prm+"~"+GetId("itclr").style.backgroundColor
 prm=prm+"~"+GetId("itclr").style.color
 prm=prm+"~"+GetVl("nohnh")
 prm=prm+"~"+GetVl("psw")
 prm=prm+"~"+GetVl("varprc")
 prm=prm+"~"+GetVl("prtend")

 //alert("prm="+prm)
 var a=<m:serverExec expr="S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4CARDIT(PRM)" varName="PRM" varValue="prm" />;
 a=Trim(a)
 //alert("a="+a)

 Saving(a)

 <m:if expr='$G(%ARG("BACK"))'>
  parent.ifrHide('MUST')
 </m:if>
}

function ShowPrinters(el,ev)
{ 
 var to=""
 var Y=ParseTxt(GetMouseXY(ev),";",2,2)
 var top=+Y-90
 var divprn=GetId("divprn")
 divprn.style.top=top+"px"
 divprn.style.left="20%"
 divprn.style.visibility="visible"
}

function ClosePrinters()
{ 
 GetId("divprn").style.visibility="hidden"
}

function ShowLink(par,sug)
{
 var to=""
 var el=GetId("link")
 
 var vl=GetVl("link")

 //alert("par="+par+" vl="+vl)
 setCookie("RELOAD"+GetJB(),1,1)

 if ( vl == '.5' )
 { 
  var cdfrom=prompt(Txt4Msg("COPYFROM"))
  if ( cdfrom == null) return 
  if ( cdfrom == "") return 
  var prm='w4cardit.ShowLink;'+cdfrom
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $D(@$$^W3GL("PAR")@(PRM))' varName='PRM' varValue='prm' />
  a=Trim(a)
  if ( +a == 0 ) 
  { 
    MsgI("CODENOTEXIST")
    return
  }

  prm='w4cardit.ShowLink-2;'+cdfrom+";"+par
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D COPYLINK^W3PRTIDK($P(PRM,";"),$P(PRM,";",2)) W $$SELLINK^W4PARLNK($P(PRM,";",2))' varName='PRM' varValue='prm' />
  a=Trim(a)
  GetId("link"+par).innerHTML=a
  return
 }

 if ( vl == '1' || vl== '2')
 { 
  to="w3treeed.jsp?JB="+GetJB()+"&PARENT="+par+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&FIRST=1"
  if ( vl=='2' ) to=to+"&EZT=1"
 }

 if ( vl == '3' )
  {
    to="w3ptsed.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&GRADD=0&NEW=1&MAIN="+par
  }

 if ( vl == '5' )
  {
    to="w3ptsed.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&GRADD=1&NEW=1&MAIN="+sug
  }

 if ( vl == '6' )
  {
    to="w3phred.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&GRADD=0&NEW=1&MAIN="+par
  }

 if ( vl == '7' )
  {
    var d=new Date()
    to="w4ezmed.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&NEW=1&MAIN="+par+"&PRKUP=2&TIME="+d.getSeconds()
  }


  if ( to == "" )
  {
    MsgI("NODATA!")
    return
  }

  CallIfr(to,"ifr",self,10,"98%","98%","1%",10)
}

function CloseColor()
{
 GetId("ifrcolor").style.visibility="hidden"
}

function ItemColor(ev,it)
{
 var ifrc=GetId("ifrcolor")

 var crd=GetMouseXY(ev)
 //alert("crd="+crd)
 var x=ParseTxt(crd,";",1,1)
 var y=ParseTxt(crd,";",2,2)
 y=y>300?+y-150:+y+20

 var iditclr="itclr"
 var bg=GetId(iditclr).style.backgroundColor
 var fg=GetId(iditclr).style.color

 var to="w3itclr.jsp?JB="+GetJB()+"&BG="+bg+"&FG="+fg+"&IDTO="+iditclr
 ifrc.src=to

 ifrc.style.top=y
 ifrc.style.left="8%"
 ifrc.style.width="360px"
 ifrc.style.height="280px"
 ifrc.style.zIndex=100
 ifrc.style.visibility="visible"
}

function Saving(a)
{
 if ( isNaN(a) )
 {
  if ( a.indexOf("!") > -1 )
  {
   MsgA("WRONGFIELDVALUE",a)
   var fld=ParseTxt(a,"!",1,1)
   FocSelID(fld)
   return
  } 

   var prm=""
   if ( a.indexOf(";") > -1 )
   {
    prm=ParseTxt(a,";",2,50)
    a=ParseTxt(a,";",1,1)
   }

   //alert("a="+a+" prm="+prm)
   MsgA(a,prm)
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

function Movements(code)
{
 GetId("meaddat").style.display=""
 var divmdb=GetId("divmdb")
 if ( divmdb !== null && divmdb !== undefined )
 {
  divmdb.style.display="none"
 }
 GetId("MEDATIDdd").focus()
}

function ShowMv()
{
  var medat=GetVl("MEDAT:D")
  var addat=GetVl("ADDAT:D")
  var cd=GetVl("CODE")
  if ( cd =="" ) cd='<m:out expr='$G(%ARG("CODE"))' />'

  var to="w4repscrto.jsp?JB="+GetJB()+"&REPN=W4DITEMS&MEPAR="+cd+"&ADPAR="+cd+"&DAT1="+medat+"&DAT2="+addat+"&FIRST=1"
  var hrf=HrefWithoutFirst(self)
  PutHrf("REPBACK-S",hrf)

  self.location.replace(to)
}

function PrintLabels(cd,bc)
{
  if (typeof bc == "undefined" ) bc=""
  if (bc == "1") setCookie("BC"+GetJB(),"1",1)

  var meaddat=GetId("meaddat")
  if ( meaddat !== null && meaddat !== undefined )
  {
   meaddat.style.display="none"
  }

  GetId("divmdb").style.display=""
  GetId("qnlabs").focus()
}

function PrintLabs(cd,bc)
{
  if (typeof bc == "undefined" ) bc=""

  var col=GetVl("qnlabs")
  if ( col == 0 )
  {
   GetId("divmdb").style.display="none"
   return
  }

  var bc=getCookie("BC"+GetJB())
  setCookie("BC"+GetJB(),"",0)

  var prm="w4cardit.PrintLabels;"+cd+";"+col+";1"
  if ( bc !== "1" )
  {
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4MDBPAR(PRM)' varName='PRM' varValue='prm' />
  } 
  else 
  {
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4BCODE(PRM)' varName='PRM' varValue='prm' />
  } 

  if ( a !== '1' )
  {
    MsgA(a)
    return
  }

  MsgA("DONE")
  GetId("divmdb").style.display="none"
}

function OnLoad()
{
 <m:if expr='+$G(%ARG("VIEW"))=0&$G(%ARG("CODE"))'>
 GetId("NAME").focus()
 </m:if>
 <m:if expr='+$G(%ARG("VIEW"))=0&($G(%ARG("CODE"))?.P!($G(%ARG("CODE"))=0))'>
 GetId("CODE").focus()
 </m:if>
}

function OnUnload()
{
}

</script>
</head>

<body class="noselect" onLoad="OnLoad()" onMouseDown="ifrHide('body')" >

<%@ include file="w1toltip.jsp" %>

<m:exec expr='D ^W4CARDIT($G(%ARG("CODE")),$G(%ARG("MODE")))' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe id="ifrcolor" class="ifr"></iframe>

<div id="divprn" style="width:200px;height:300px;visibility:hidden;position:absolute;background-color:lightyellow;color:black;border:1px solid black">
 <m:exec expr='D ^W4PRNLST' />
</div> 

</m:session>
</body>
</html>

