<html>
<!-- ----------- w4vvhbms.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4VVHBMS")' />
</m:if>
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<style>
 .digit {
  font-size:18pt;
 }

 td,select,span,input {
  font-size:<m:out expr='$S($$1024^W4WDSCR:18,1:22)' />pt;
 }
 
span { color:grey }
</style>

<script>
<%@ include file="w1proc.jsp" %>
<%@ include file="w4digit.jsp" %>
<%@ include file="w4virtkb.jsp" %>

function OnInput(Id)
{
  //alert("oninput.Id="+Id)
  if ( Id == "HB" )
  {
   var hb=GetVl("HB")
   //alert("OnInput.hb="+hb+" oldhb="+oldhb )
   //if ( hb == oldhb ) return

   <m:if expr='$G(%ARG("VVOD"))' >
    GetId("HBMAS").value=""
   </m:if>

   <m:if expr='+$G(%ARG("VVOD"))=0' >
    GetId("hbmasres").value=""
    if ( hb == "" || isNaN(hb) ) return

    var coddoc=GetVl("coddoc")
    var prm="w4vvhbms.OnInput;"+coddoc+";"+hb

    //alert("prm="+prm)
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$GETPRM^W4HBMAS(PRM)' varName='PRM' varValue='prm' />
    //alert("a="+a)

    var hbmas=ParseTxt(a,"^",1,1)
    var vatlk=ParseTxt(a,"^",2,2)
    GetId("CUSTTZ").value=vatlk
    GetId("HBMAS").value=hbmas
   </m:if>
   
   oldhb=hb
  } 

}

function OnChangeSel()
{
  GetId("HB").value=""
  var custtz=GetId("CUSTTZ")
  var hbmas=GetId("HBMAS")
  var sbmbtn=GetId("sbmbtn")
  
  if ( custtz !== null && custtz !== undefined ) custtz.value="" 
  if ( hbmas !== null && hbmas !== undefined ) hbmas.value="" 
  if ( sbmbtn) sbmbtn.style.display="block"
}

var oldhb=GetVl("HB")

function OnChnHb()
{
  var hb=GetVl("HB")
  //alert("hb="+hb+" oldhb="+oldhb )
  //if (hb !== oldhb ) { OnInput("HB") }
  OnInput("HB")
}

function OnChangeHb()
{
  var hb=GetVl("HB")
  oldhb=hb

  var coddoc=GetVl("coddoc")
  //alert("hb="+hb+"  coddoc="+coddoc)
  if ( hb == "" || isNaN(hb)) return 

  var prm="w4vvhbms.OnChangeHb;"+coddoc+";"+hb
  //alert("OnChangeHb.prm="+prm)

  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S CODDOC=$P(PRM,";"),HB=$P(PRM,";",2) S A=$G(@$$^W4GL("W4HBMAS")@(CODDOC,HB)) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  a=Trim(a)
  if ( a == "<PUSTO>" ) a=""
  //alert("a="+a)

  GetId("HBMAS").value=a
  GetId("HBMAS").select()
} 

function ShowInvoice()
{
 var coddoc=GetVl("coddoc")
 var hb=GetVl("HB")
 
 if ( coddoc == "HMK" )
 {
   var prm="w4vvhbms.ShowInvoice;"+hb
   //alert("prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM),A="" S:PRM A=$G(@$$^W4GL("P1HB")@(PRM)) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
   a=Trim(a)

   a=ParseTxt(a,"\\",1,1)
   //alert("a="+a)
   if ( a == "<PUSTO>" ) a=""

   if ( a !=="" && !isNaN(a) )
   {
     //w1procgShowOrd(a)
     var to="w4pchbp.jsp?JB="+GetJB()+"&ORD="+a+"&WIN=IFR"
     CallIfr(to,"ifrmsg",self,10,"90%","90%","5%","5%")
     return
   }
 }

 if ( coddoc !== "HMK" )
 {
   var prm="w4vvhbms.ShowInvoice;"+coddoc+";"+hb
   var a=<m:serverExec expr='N A,HB,CODDOC S PRM=$$^W4PRMSRV(PRM),A="" S CODDOC=$P(PRM,";"),HB=$P(PRM,";",2) S:$L(CODDOC)&$L(HB) A=$G(@$$^W4GL("KLIN")@(CODDOC,HB)) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
   var lk=Trim(a)
   
   if ( coddoc == "H" && lk.indexOf("+") > -1 )
   {
     lk=ParseTxt(lk,"+",1,1)
     var to="w4lhbvw.jsp?JB="+GetJB()+"&NOM="+hb+"&LKH="+lk
     CallIfr(to,"ifr",self,10,"90%","90%","5%","5%")
     return
   }

   if ( coddoc == "TZ" ) coddoc="HBZ"
   var to="w4hsbyvw.jsp?JB="+GetJB()+"&NOM="+hb+"&LKH="+lk+"&VD="+coddoc
   CallIfr(to,"ifr",self,10,"90%","90%","5%","5%")
   return
 }
}

function ErrorHbMasList()
{
 var to="w4hbmaserrlist.jsp?JB="+GetJB()+"&CODDOC="+GetVl("coddoc")+"&FIRST=1"
 CallIfr(to,"ifr",self,10,"50%","90%","3%","5%")
}

function Cnc()
{
 Back()
}

function Submit()
{
 MsgI("WAIT")
 setTimeout('Submit1()',500)
} 

function Submit1()
{
 var coddoc=GetVl("coddoc")
 var hb=GetVl("HB")

 var prm="w4vvhbms.Sbm;"+coddoc+";"+hb

 <m:if expr='$G(%ARG("VVOD"))'>
  prm=prm+";;1;"+GetVl("HBMAS")
 </m:if>

 <m:if expr='+$G(%ARG("VVOD"))=0'>
  prm=prm+";"+GetVl("CUSTTZ")
  prm=prm+";;;"+GetVl("OPRTRTZ")
 </m:if>

 //alert("prm="+prm)

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W4VVHBMS(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)

 if ( a !== "OK" )
 {
   MsgA(a)
   return
 }

 <m:if expr='$G(%ARG("VVOD"))'>
  MsgA("DONE")
  Back()
  return
 </m:if>

 var prm="w4vvhbms.Submit;"+hb+";"+coddoc

 if ( coddoc == "HMK" )
 {
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S HB=$P(PRM,";") S A=$G(@$$^W4GL("W4HBMAS")@("HMK",HB,"ERROR")) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 }
 else
 {
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$ERHBMAS^W4LHBNEW(PRM)' varName='PRM' varValue='prm' />
  //alert("w4vvhbms.Submit-erhbmas.a="+a)
 }

 a=Trim(a)
 if ( a == "<PUSTO>" ) a=""

 var ermas=ParseTxt(a,"*",1,1)  
 var ermasmsg=ParseTxt(a,"*",2,2)  

 if ( isNaN(ermas) && ermas !=="" )
 {
   MsgA(ermas)
   return
 }

 if ( !isNaN(ermas) && ermas !=="" )
 {
   GetId("hbmasres").value=ermas+" "+ermasmsg
   if ( +ermas == 200 ) GetId("hbmasres").style.color="green"
   else { GetId("hbmasres").style.color="red" }
 }
 
 if ( +ermas == 422 ) 
 {
  MsgA("VATLKMUST")
  GetId().focus("CUSTTZ")
  return
 }

 if ( +ermas !== 0 && +ermas !==200 ) return

 var prm="w4vvhbms.Submit-2;"+hb+";"+coddoc
 //alert("prm2="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S CODDOC=$P(PRM,";",2),HB=$P(PRM,";",1) S A=$G(@$$^W4GL("W4HBMAS")@(CODDOC,HB)) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 //alert("w4vvhbms-2.a="+a)
 a=Trim(a)

 var hbmas=a

 if ( !isNaN(hbmas) && hbmas !=="" )
 {
  GetId("HBMAS").value=hbmas.slice(-9)
  GetId("hbmasres").value="INVOICE APPROVED"

  GetId("hbmasres").style.color="green"
  GetId("sbmbtn").style.display="none"
 }
}


function Back()
{
  <m:if expr='$G(%ARG("WIN"))="IFR"'>
   parent.ifrHide('MUST')
   return
  </m:if>

  BackHref("HRFB",parent)
  return
}

var t 
function OnLoad()
{
}

function OnUnload()
{
}

</script>

</head>
<body onUnload='OnUnload()' onLoad='OnLoad()' >
<m:exec expr='D ^W4VVHBMS' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</body>
</html>







