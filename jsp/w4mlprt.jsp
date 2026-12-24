<html>
<!-- ------------------ w4mlprt.jsp ------------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<title>Item card</title>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4MLPRT")' />
</m:if>

<m:exec expr='D ^%W1ARG,^W3CSS D PUT^%W1PRM("MLPRT",1)' />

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
<%@ include file="w3calc.jsp" %>
<%@ include file="w4procl.jsp" %>
<%@ include file="w4mltree.jsp" %>

<m:exec expr="D READONLY^%W1JS,FORMAT^%W1JS" />

function OnChangeEm(ID)
{
 var emhz=GetVl("EMHZM")
 var emsfr=GetVl("EMSFR")
 var prm="w4mlprt.OnChangeEm;"+emhz+";"+emsfr
 //alert("prm="+prm)
 var kf=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$MKDM^W4MLPRT(PRM)' varName='PRM' varValue='prm' />
 kf=Trim(kf)
 //alert("kf="+kf)
 var mhal=GetNumHTML("mhal")
 GetId("mhhz").innerHTML=Fmt(mhal*kf,2)
}

function OnChangeInp(ID)
{
}

function ChangeMhAl()
{
 var cd=GetVl("CODE")
 if ( cd == "" ) return
 var prm="w4mlprt.ChangeMhAl;"+cd
 var ahmam=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$AHMAM^W4MLPRT(PRM)' varName='PRM' varValue='prm' />
 var vl= GetVl("MHAL")
 if ( vl == "" ) return
 if ( isNaN(vl) ) return 
 var ahrev=GetNumHTML("AH")
 if ( ahrev == "" ) ahrev=0
 if ( isNaN(ahrev) ) return
 //alert("vl="+vl+"  ahrev="+ahrev+" ahmam="+ahmam)
 var mhmum=(vl*(100+(+ahrev))*(100+(+ahmam)))/10000
 mhmum=Fmt(mhmum,2)
 //alert("mhmum="+mhmum)
 GetId("MUMLAZ").value=mhmum
}

function Recommended2Cust()
{
 GetId("MHMHIRA").value=GetVl("MUMLAZ")
}

function MsgClose()
{
 ViewData("")
 return true
}

function FullShow(vd,code,pr)
{
 if ( typeof pr == 'undefined' ) pr="1"
 var to,radid,rad

 if ( vd == 'MHR' )
 {
   to="w4mhspk.jsp?JB="+GetJB()+"&PRT="+code+"&FULL=1"
 }

 if ( vd !=='MHR' )
 {
  to="w4mlhist.jsp?JB="+GetJB()+"&CODE="+code+"&VD="+vd+"&FULL=1"
 }

 CallIfr(to,"ifr",self,10,"96%","90%","1%")

 radid="radio"+vd+"0"
 rad=GetId(radid)
 if ( rad !== null && rad !== undefined )
 {
  rad.checked=true
 } 
}

function NewPriceList()
{
 setCookie("RELOAD"+GetJB(),"1",1)
 var to="w4spkmh.jsp?JB="+GetJB()+"&FIRST=1"
 CallIfr(to,"ifr",self,10,"96%","96%")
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
  var code=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$FREE^W4MLPRT(PRM)' varName='PRM' varValue='prm' />
  ShowPage(code)
}

function KeyPress(el,e)
{
 if (e.keyCode===13 || e.which == 13)
 {
  if ( !isNaN(el.value))
  {
   var cd=ClearScanCode(el.value)
   //alert("cd="+cd)
   el.value=cd 
   return
  }
 } 
}

function ChangeGroup()
{
 var vl=GetVl("GROUP")
 var mhal=GetVl("MHAL")
 var prm="w4mlprt.ChangeGroup;"+vl+";"+mhal
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W:+PRM=0 0 I PRM W $$CHGR^W4MLPRT(PRM)' varName='PRM' varValue='prm' /> 
 a=Trim(a)
 //alert("a="+a)
 var ah=ParseTxt(a,";",1,1)
 var mumlaz=ParseTxt(a,";",2,2)
 var dep1=ParseTxt(a,";",3,3)
 var mam1=ParseTxt(a,";",4,4)
 //alert("dep1="+dep1)

 var ahel=GetId("AH")
 if ( ahel !== null && ahel !== undefined )
 { ahel.innerHTML=+ah }

 var mumlel=GetId("MUMLAZ")
 if ( mumlel !== null && mumlel !== undefined )
 { mumlel.value=mumlaz }

 var mldep=GetId("mldep")
 if ( mldep !== null && mldep !== undefined )
 { mldep.innerHTML=Txt4Inp(unescape(dep1)) }

 var mamyn=GetId("mamyn")
 if ( mamyn !== null && mamyn !== undefined )
 { mamyn.innerHTML=Txt4Inp(unescape(mam1)) }
}

function GroupEdit()
{
 var ifr="ifr"
 var to="w4sp.jsp?JB="+GetJB()+"&GLOB=MLSUGP&FIRST=1&WIN="+ifr

 <m:if expr='$$ONEGLPAR^W4MLPRT'>
 to="w4sp.jsp?JB="+GetJB()+"&GLOB=PARSUG&FIRST=1&SEARCH=1"
 </m:if>

 CallIfr(to,ifr,self,100,"90%","90%")
}

function EmEdit()
{
 var ifr="ifr"
 var to="w4sp.jsp?JB="+GetJB()+"&GLOB=MLMIDA&FIRST=1&WIN="+ifr
 CallIfr(to,ifr,self,100,"90%","90%")
}

function ShowKfTbl()
{
  var to="w4mlmkdm.jsp?JB="+GetJB()+"&FIRST=1"
  CallIfr(to,"ifr",self,10,"96%","96%")
}

function HideMe()
{
 var prm="w4mlprt.HideMe"
 var a=<m:serverExec expr='W $$CLWEB^%L1FRM($$GROUPSEL^W4MLPRT)' varName='PRM' varValue='prm' />
 GetId("GROUP").innerHTML=unescape(a)
 var prm="w4mlprt.HideMe;EMHZM"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLWEB^%L1FRM($$SELEM^W4MLPRT(PRM))' varName='PRM' varValue='prm' />
 GetId("EMHZM").innerHTML=unescape(a)
 var prm="w4mlprt.HideMe;EMSFR"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLWEB^%L1FRM($$SELEM^W4MLPRT(PRM))' varName='PRM' varValue='prm' />
 GetId("EMSFR").innerHTML=unescape(a)
 GetId("ifr").style.visibility="hidden"
 GetId("ifr").src=""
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

function Find(idsrch,idto,gl,spr)
{
 if ( typeof spr == "undefined" ) spr=""
 //alert("el="+el)
 noIfrHide=0;
 var elv=GetVl(idsrch);
 var elv1=elv.substr(1)
 if ( !isNaN(elv1) ) elv=ClearScanCode(elv)
 //elv=elv.replace(/-/,"")
 //alert("Find.elv="+elv)

 <m:if expr='$$SUPER^W3PRM'>
 if ( elv == "") return
 </m:if>

 if ( elv == "") { FindVl(elv,idto,gl); return ; }
 
 var a=TestCode(elv,"FND");
 //alert("w4mlprt.Find.a="+a+"  elv="+elv)
 if (!a) return;

 if ( a !== 'FIND' ) { elv=elv.toUpperCase(); ViewData(elv); return; }

 FindVl(elv,idto,gl,spr);
}

function FindVl(elv,idto,gl,spr)
{
 if ( typeof spr == "undefined" ) spr=""
 var fr=document.getElementById("ifr")

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+ClWeb(U2L(elv))+"&ID="+idto+"&GL="+gl+"&SUPER="+spr+"&SHOWPAGE=1&MYID=ifr"
 //alert("FindVl.elv="+elv+"  to="+to)

 fr.src=to

 fr.style.left="180px"
 fr.style.width="50%"

 <m:if expr='$$1024^W4WDSCR'>
 fr.style.width="60%"
 </m:if>

 fr.style.height="80%"
 fr.style.top="130px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function TestCd(elv)
{
 var prm="w4mlprt.TestCd;"+elv
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$TEST^W4MLPRT(PRM)' varName='PRM' varValue='prm' />
 return a
}

function TestCode(elv,func)
{
 if ( typeof func=='undefined' ) func='FND'

 var a=TestCd(elv)
 //alert("TestCode.a="+a)
 if ( a == 'SHORT' )
 {
  MsgI("NUMBERTOOSHORT");
  //ViewData(elv);
  return false;
 }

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

function ShowDoc(org,vd,nom,par)
{
  ShowSupplInvoice(org,nom,'ifr',vd,'1',par)
}

function ShowPriceList(spk,dat,par)
{
 var to="w4spkmharh.jsp?JB="+GetJB()+"&SPK="+spk+"&DAT="+dat+"&PRT="+par+"&FIRST=1"
 CallIfr(to,"ifr",self,10,"90%","90%","5%")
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

  if ( selid == "treemly" )
  {
   to="w4ezmidk.jsp?JB="+GetJB()+"&MAIN="+vl+"&PRKUP=0&VIEW=2&NEW=1"
  } 
  if ( selid == "treekup" )
  {
   to="w4ezmidk.jsp?JB="+GetJB()+"&MAIN="+vl+"&PRKUP=1&VIEW=2&NEW=1"
  } 
  CallIfr(to,"ifr",self,10,"94%","94%","3%","3%")
}

function Back()
{
 var prm="w4mlprt.Back"
 var a=<m:serverExec expr='K @$$^W4MAIN("TMPACM") W 1' varName='PRM' varValue='prm' />

 var prm="CatalogUpdate"
 var a=<m:serverExec expr='K @$$^W4PARCAT D CRSUG^W4HZTFR J:$$SUPER^W3PRM&$$ONEGLPAR^W4MLPRT ^W4TMPWRD(JB) J:$$NEWMLY^W4PRM ^W4IDKMLP(JB) W 1' varName='PRM' varValue='prm' />

 <m:if expr='$G(%ARG("WIN"))="IFR" ' >
  var myid="<m:out expr='$G(%ARG("MYID"))' />"
  parent.ifrHide('MUST',myid)
  return
 </m:if>

 <m:if expr='$$SUPER^W3PRM!$G(%ARG("YASHAR"))'>
 if ( BackHref("HRFB") ) { return; }
 </m:if>

 if ( BackHref("HRFML") ) { return; }
 if ( BackHref("HRFBMLT") ) { return; }

 var to="w4suppl.jsp?JB="+GetJB()
 //alert("to="+to)
 self.location.replace(to)
}

function CheckCode(CodeEl)
{
 var Code=CodeEl.value
 TestCode(Code)
}

function ParentSet()
{
  var cd='<m:out expr='$P($G(%ARG("MODE")),"CR-",2)' />'
  var ParentHrf=parent.location.href
  //alert("cd="+cd+ "   ParentHrf="+ParentHrf ) 

  if ( ParentHrf.indexOf("w4mlprttbbd.jsp") > -1 )
  {
   if ( cd.length > 0 )
   {
    GetId("name"+cd,parent).value=GetId("NAME").value
    GetId("gr"+cd,parent).value=GetId("GROUP").value
    GetId("emhzm-"+cd,parent).value=GetId("EMHZM").value
    GetId("emsfr-"+cd,parent).value=GetId("EMSFR").value
    GetId("mlmin-"+cd,parent).value=GetId("MIN").value
    GetId("nkhzm-"+cd,parent).value=GetId("NKHZM").value
    GetId("rama-"+cd,parent).value=GetId("RAMA").value
   }
  }
}

function Submit(prnew,msd)
{
 prm="w4mlprt.Submit;"+Clvl(GetCodeVl());
 prm=prm+"~"+Clvl(U2L(GetVl("NAME")));
 prm=prm+"~"+Clvl(GetVl("GROUP"));
 prm=prm+"~"+Clvl(GetVl("EMHZM"));
 prm=prm+"~"+Clvl(GetVl("EMSFR"));
 prm=prm+"~"+Clvl(U2L(GetVl("MIN")));
 prm=prm+"~"+Clvl(GetVl("NKHZM"));
 prm=prm+"~"+Clvl(GetVl("RAMA"));
 prm=prm+"~"+Clvl(U2L(GetVl("MAZAV")));
 prm=prm+"~"+GetVl("MHMHIRA");
 prm=prm+"~"+GetVl("WEIGHT");
 prm=prm+"~"+GetVl("MHAL");
 prm=prm+"~"+ClrVl("CMNT");

 //alert("prm="+prm)
 var a=<m:serverExec expr="S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4MLPRT(PRM)" varName="PRM" varValue="prm" />;
 a=Trim(a)
 //alert("a="+a)

 Saving(a)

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

 <m:if expr='$G(%ARG("MODE"))["CR-"'>
  ParentSet()
  <m:if expr='$L($G(%ARG("WIN")))'> 
   parent.ifrHide('MUST','<m:out expr='$G(%ARG("MYID"))' />')
  </m:if>
  return 
 </m:if>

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
 GetId("meaddat").style.display="block"
 GetId("MEDATIDdd").focus()
}

function ShowMv()
{
  var medat=GetVl("MEDAT:D")
  var addat=GetVl("ADDAT:D")
  var cd=GetVl("CODE")
  if ( cd =="" ) cd='<m:out expr='$G(%ARG("CODE"))' />'

  var to="w4partn.jsp?JB="+GetJB()+"&PAR="+cd+"&MEDAT="+medat+"&ADDAT="+addat+"&FIRST=1"
  var hrf=HrefWithoutFirst(self)
  PutHrf("HRFPT",hrf)
  self.location.replace(to)
}

function ChangeItra(code)
{
 var to="w4chnitra.jsp?JB="+GetJB()+"&CODE="+code+"&FIRST=1"
 CallIfr(to,"ifr",self,10,"30%","40%","35%","30%",1)
}

function OnLoad()
{
 CodeFocus()
}

function OnUnload()
{
 var prm="w4mlprt.OnUnload"
 var a=<m:serverExec expr='D KILL^%W1PRM("MLPRT") W 1' varName='PRM' varValue='prm' />
}

</script>
</head>

<body onLoad="OnLoad()" onUnload="OnUnload()" onMouseDown="ifrHide('body')" >

<%@ include file="w1toltip.jsp" %>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

<m:exec expr='D ^W4MLPRT($G(%ARG("CODE")),$G(%ARG("MODE")))' />

</m:session>
</body>
</html>






















































































































































































