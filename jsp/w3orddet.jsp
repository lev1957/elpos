<html>
<!-- -------------------- w3orddet.jsp --------------->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<title>Delivery Order</title>
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W3ORD")' />
</m:if>

<m:exec expr='N W3CSS D ^%W1ARG,^W3CSS,^W4CSS' />

<m:if expr='$G(%ARG("MSDFROM"))' >
 <m:exec expr='D PUT^%W1PRM("DLVCSR",1)' />
</m:if>

<m:if expr='$$^W4DLVCSR!$$TELEPHONE^W3ORDDET' >
 <m:exec expr='I $$MMCC^W4PRM,$G(%ARG("MSD")) D PUT^%W1PRM("MSDR",%ARG("MSD"))' />
 <m:exec expr='D INIT^W4DLVCSR' />
</m:if>

<m:exec expr='I $$DLVWEB^W4DLVCSR&$G(FIRST)&$G(W4LKH) K @$$^W3TMPORD@(JB) D KILL^%W1PRM("WINDLV")' />

<m:if expr='$G(%ARG("MSD"))' >
 <m:exec expr='D PUT^%W1PRM("MSD",%ARG("MSD"))' />
</m:if>

<style>
 td { padding:<m:out expr='$$PADDING^W4DLVCSR' />px }

 .clnd {
   position:absolute;
   background-color:white;
   left:100px;
   top:220px;
   visibility:hidden
 }

 table.compr td {padding:<m:out expr='$S($$1700^W4WDSCR:5-($$KBVRT^W4PRM*3),$$^W4TABLET=1:$$TABLETPAD1^W4PRM,$$^W4TABLET=2:25,1:2)' />px}

 table {
  <m:out expr='$$RAD^W3CSM' />
 }

 <m:if expr='$$SFC^W3CSS' >
  body { background-image : url('w3sfreka.jpg') }
 </m:if>

  body { height:98% }
</style>

<%@ include file="w3dhtml.jsp" %>

<script type="text/javascript">

var acnCount=0;
var tou;

<%@ include file="w1procg.jsp" %>
<%@ include file="w4lkadr.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4procl.jsp" %>
<%@ include file="w3procdet.jsp" %>
<%@ include file="w3dlvbut.jsp" %>
<%@ include file="w4city.jsp" %>
<%@ include file="w4mail.jsp" %>

<m:exec expr="D ^W3VLDHD" />


<m:exec expr="D READONLY^%W1JS,FORMAT^%W1JS" />

function MsgClose()
{
 var focid=getCookie("FOCID"+GetJB())
 setCookie("FOCID"+GetJB(),"",0)
 if (focid !== null && focid !== undefined )
 {
   FocSelTO(focid)
 } 
 ifrHide('MUST','ifrmsg')
} 

function CloseCity()
{
  //alert("CloseCity")
  GetId("divcity").style.visibility="hidden"
  LoadBt('1')
}

function ClickTblCity(i,Id)
{
  if ( typeof Id == 'undefined' ) Id="CITY"
  GetId(Id).value=GetId("ct"+i).innerHTML
  SetCity()
  ChangeCity()
  CloseCity()
}

function KeyPressCity(ev,el)
{
  var cd=0
  if (ev.keyCode ) cd=ev.keyCode
  else if ( ev.which ) cd = ev.which  
  //alert("cd="+cd)
  var i,vltr,eltd,vl,chr
  chr=""
  if ( cd == 32 || (cd > 64 && cd < 123) || (cd >1487) )
  {
   chr=String.fromCharCode(cd)
  }
  vl=el.value+chr
  if ( cd == 8 ) vl=vl.substr(0,vl.length-1)
  //alert("vl="+vl)
  var t=GetId("tblcity")
if ( vl.length > 1)
  {
   for ( i=1 ; i< t.rows.length ; i++ )
   {
    eltd=GetId("ct"+i)
    eltr=GetId("ctr"+i)
    vltd=eltd.innerHTML
    //if ( vl !== vltd.substr(0,vl.length) ) 
    if ( vltd.indexOf(vl) == -1 )
     { eltr.style.display="none" }
    else
     { eltr.style.display="" }
   }

   var div=GetId("divcity")
   div.style.top="250px"
   div.style.left="50%"
   div.style.height="400px" 
   div.style.width="250px" 
   div.style.backgroundColor="white"
   div.style.zIndex=200
   //alert("div="+div)
   div.style.visibility="visible"
 }
}

function OnKeyPress(ev,el)
{
 if ( ev.keyCode == 13 || ev.which == 13 )
 {
  <m:if expr='$$DLV^W4DLVCSR' >
   ifrHide("MUST","ifr")
   var nmb=GetVl("NMB")

   <m:if expr='$G(%ARG("CODE"))'>
   if ( nmb !== '' && !isNaN(nmb) )
   {
    var kind=""
    <m:if expr='$$NODLVORD^W4PRM!$$VVMSK^W4PRM'>
     kind="2"
    </m:if>
    ToOrder(kind)
    return
   }
   </m:if>

   NoChangeCd()
   TestCust('NMB')
   FindCust1('NMB','NMB','LKH','1')
   return
  
  </m:if>

  <m:if expr='$$ONLINE^W4DLVCSR' >
   ifrHide("MUST","ifr")
   TerminateOrd(GetJB())
   return
  </m:if> 
 }

 if ( el !== null && el !== undefined )
 {
  var curid=el.id
  if ( curid !== null && curid !== undefined )
  {
   if ( curid.indexOf("NMB") > -1) { return}
   if ( curid.indexOf("SHAA") > -1) { return}
   if ( curid.indexOf("DAT") > -1) { return }
   if ( curid.indexOf("HZMLAK") > -1) { return}
   if ( curid.indexOf("NAME") > -1) { return}
  }
  //alert("curid="+curid)
 }

 if ( curid.indexOf("CMHD") < 0 && curid.indexOf("MKRNOM") < 0 && curid.indexOf("HZMLAK") < 0)
 {
  ChangeFld()
 }
}


function FindCust(idsrch,idto,gl,show)
{
 ChangeCd()
 <m:if expr='$D(@$$^W4TMPORD)' >
  var del=confirm(Txt4Msg("SURECANCEL"))
  if ( !del )
  {
   var prm=''
   var cd=<m:serverExec expr='W $$NMB^W3HZMST(JB)' varName='PRM' varValue='prm' />
   cd=Trim(cd)
   var elto=GetId(idsrch)
   if ( elto !== null && elto !== undefined ) elto.value=cd
   GetId(idto).value=cd
   return false
  }

 </m:if>

 FindCust1(idsrch,idto,gl,show)
}

function FindCust1(idsrch,idto,gl,show)
{
 var top,hg
 <m:if expr='$$^W4DLVCSR' >
  top="<m:out expr='$$^W4KF(130)'/>px"
  hg="<m:out expr='$$^W4KF(600)'/>px"
  wd="<m:out expr='$$^W4KF(600)'/>px"
 </m:if>

 <m:if expr='$$^W4DLVCSR=0' >
  top=""
  hg=""
  wd=""
 </m:if>

 var prm="w3orddet.FindCust" 
 if ( GetVl(idsrch) !== '<m:out expr='$G(%ARG("LKH"))' />' )
 {
  var a=<m:serverExec expr='D KILL^%W1PRM("COPYORD") K ^[$$^W3MAIN]TMPCOPY(JB) D ^W4KORD(JB) W 1' varName='PRM' varValue='prm' />
}

 //alert("show="+show)
 Find(idsrch,idto,gl,"100",top,wd,hg,show)
 return false 
}

function FindCustAdv()
{
 PutHrf("HRFLK",HrefWithoutFirst(self))
 self.location.replace("w3fndlk.jsp?JB="+GetJB())
}

function CustCard()
{
 <m:if expr='$G(@$$^W4PRM@("NOPSWLKH"))'  >
  setCookie("PSW"+GetJB(),"LKH",1)
  PswOk()
  return
  </m:if>

  ShowPsw("L")
} 

function CustSyst()
{
  ShowPsw("C")
} 


function ClickDate(sh)
{
  sh=sh+""
  var dtparent=document.getElementById("DAT")
  var dtv=<m:serverExec expr='N A S A=$$^%L1DC($P($G(^[$$^W3MAIN]TMPCLN(JB,SH)),"~"),1) S:+A=0 A="NOK" W A' varName='SH' varValue='sh' />
  if (dtv=="NOK") {dtv="";}
  dtparent.value=dtv
  document.getElementById("clnd").style.visibility="hidden"
  ChangeDat("<m:out expr='$$GETP^%W1PRM("CODE")' />")
}

var datold="",timold=""

function ChangeDat(code)
{
 //alert("ChangeDat.code="+code)
 if ( code == undefined || code == null ) return
 if ( code == "" ) return
 if ( code.length < 4 ) return

 var dat=document.getElementById("DAT")
 if (dat===null || dat=== undefined) return
 var datv=dat.value
 //alert("ChangeDat.datv="+datv)

 var hzm=+GetPrmOrd() 
 var prm=hzm+""

 datold=<m:serverExec expr='S A=$$TRH^W4HZMST(PRM) S:A?.P A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 if ( datold == "<PUSTO>" ) datold=""

 <m:if expr='$$NDTNTM^W4PRM' >
  var nd=""
  var a=<m:serverExec expr='N A D PUT^W3HZMST(JB,"SHAA",":") W 1' varName="ND" varValue="nd" />
 </m:if>

 var td=<m:serverExec expr='N A S A=$$FILLTM^W3ORDDET(PRM) S:A="" A="NOK" W A' varName="PRM" varValue="datv" />
 if (td=="NOK") { td=""; }
 //alert("td="+td)
 var tdtm=document.getElementById("SHAATD")
 tdtm.innerHTML=td

 NoChangeCd()

 if (!ValidateHD()) return false;

 //CallTfr(code)
 LoadBt()
}

function getClnd(el)
{
 //alert("el="+el)
 el.readOnly=true;
 document.getElementById("clnd").style.visibility="visible"
}


function SetSnif ()
{
 var a=1
}

function ToDay()
{
 var el=document.getElementById("DAT")
 if ( el == null || el == undefined ) return false
 var dat=el.value
 var a=<m:serverExec expr='W $$TODAY^W3ORDHD(DAT)' varName='DAT' varValue='dat' />
 if (+a===0) return false;
 return true;
}

function ToRest(Nom)
{
 //MsgI("MV2REST")
 //setTimeout(function() { ToRest1(Nom) },1000) 
 
 ToRest1(Nom)
}

function ToRest1(Nom)
{
 var prm="w3orddet.ToRest"
 var a=<m:serverExec expr='W $$^W4TO("REST")' varName='PRM' varValue='prm' />

 var to="w4totables.jsp?JB="+GetJB()+"&NOM="+Nom+"&DLVCSR=0"
 self.location.replace(to) 
}

function Back2Menu()
{
 <m:if expr='$$MSDFROM^W3ORDDET!$$CCWEBR^W4PRM!$$MMCC^W4PRM!$G(%ARG("MMCC"))' >
  var prm="w3orddet.Back2Menu"
  var a=<m:serverExec expr='D KILLCC^W3ORDDET W 1' varName='PRM' varValue='prm' />
  //alert("close")
  self.close()
  return
 </m:if>

 <m:if expr='$$^W4DLVCSR!$$GETP^%W1PRM("ELPOS")!$G(%ARG("DLVEDIT"))'> 
  var prm="w3orddet.Back2Menu;<m:out expr='$G(%ARG("ORD"))' />"
  var a=<m:serverExec expr='N HZM S PRM=$$^W4PRMSRV(PRM) S HZM=PRM D TMPORD^W4GETHZ,W4HZM^W4GETHZ D:$$^W4ISORD(HZM) KOT^W4GETHZ W 1' varName='PRM' varValue='prm' />

  <m:if expr='$$^W4HUZ'>
   ExitHuz()
   return
  </m:if>

  <m:if expr='$G(%ARG("DLVEDIT"))' >
    BackHref("DLVEDIT")
    return
  </m:if>

  var ed=getCookie("DLVEDIT"+GetJB())
  if ( ed !== null && ed !== undefined )
  {
   setCookie("DLVEDIT"+GetJB(),"",0)
   //alert("dlvedit.ed="+ed)
   if ( ed == '1' ) { BackHref("DLVEDIT") ; return }
  }

  var to=GoHome4()
  //alert("w3orddet.Back2menu.to="+to)
  parent.location.replace(to)
  return
 </m:if>

 var to='w3menu.jsp?JB=<m:out expr='+$G(JB)' />&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&CODE=<m:out expr='$G(%ARG("CODE"))' />&PR800=<m:out expr='+$$GETP^%W1PRM("PR800")' />'
 //alert(to)
 self.location.replace(to)
}

var b=-1; c=null;

function IsTimeValid()
{
 <m:if expr='$$DLVWEB^W4DLVCSR'>
  return true
 </m:if>

 var prm="w3orddet.IsTimeValid;"+GetVl("DAT")+";"+GetVl("SHAA:T")+";"+GetVl("ADSHAA:T")
 //alert("IsTimeValid.prm="+prm)
 var bdkdt=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$VLD^W3BDKDTM(PRM)' varName="PRM" varValue="prm"/>

 //alert("bdkdt="+bdkdt)
 
 //if (+bdkdt<-10 && +bdkdt !==-13) {MsgFoc("SHAAhrid","INVALIDTIME","");return false;} 
 if (+bdkdt<1 && +bdkdt !==-13) {MsgFoc("SHAAhrid","INVALIDTIME","");return false;} 
 if (+bdkdt==-13) {MsgFoc("SHAAhrid","INVALIDDATE","");return false ;} 

 return true

} 

function KindMkrOrd()
{
 var kindord=GetVl("KINDORD")
 var mkrdlv=GetVl("MKR")
 //alert("KINDORD="+kindord+"  MKRDLV="+mkrdlv)
 if ( kindord == "C" || mkrdlv == "C")
 {
   MsgA("FILLKINDORDANDMKRDLV")
   return false
 }
 return true
}

function TerminateOrd(jb)
{
 var prm="w3orddet.TerminateOrd"
 var code=<m:serverExec expr='S A=$$GETP^%W1PRM("CODE") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 var svlk=false
 <m:if expr='$G(@$$^W4PRM@("NOSVLKCH"))=-1'>
  svlk=true
 </m:if>
 
 if ( !IsTimeValid() ) return
 if( !KindMkrOrd() ) return

 <m:if expr='+$$MUSTREGISTRY^W3PRM=0' >
  if (!ValidateHD()) return ;

  if ( FldWasChanged() && GetVl("taw") !=='1' )
  {
   KillChangeFld()

   var a=<m:serverExec expr='S:$G(CODE)="" CODE=" " W $S(CODE=$$LKKLALI^W4PRM:0,$D(^[$$^W3MAIN]LKH(CODE)):1,1:0)' varName='CODE' varValue='code' />
   if (+a > 10)
   {
    if ( !TakeAwayOrder() )
    {
     <m:if expr='+$$D^W4L($G(%ARG("LKH")))=0'> 
     svlk=true 
     </m:if>

     <m:if expr='+$G(@$$^W4PRM@("NOSVLKCH"))=0&$$D^W4L($G(%ARG("LKH")))'> 
     svlk=confirm(Txt4Msg("SAVECUSTDETAILS"))
     </m:if>
    }
   } 
  } 
 </m:if>

 CallTfr(code,svlk)

 var to= PayPage()+'?JB='+jb+'&COMPRVIEW=1'
 var wn=self.location.replace(to)
}

function InitPrcOfr()
{
   var prm="w3orddet.InitPrcOfr"
   var a=<m:serverExec expr='D INIT^W3PRCOFR(JB) W 1' varName='PRM' varValue='prm' />
}

var shdm=0
var street0

function SetDms()
{
 var dmsvl=GetId("DMSH").value 
 if ( dmsvl.indexOf("!") > -1 ) return // -- 20/10/23

 <m:if expr='$G(%ARG("LKH"))'>
  <m:if expr='$D(@$$^W4GL("W4DMSPEC")@(%ARG("LKH")))'>
   var dms='<m:out expr='$G(@$$^W4GL("W4DMSPEC")@(%ARG("LKH")))' />'
   GetId("DMSH").value=dms
  </m:if>
  <m:if expr='$D(@$$^W4GL("P1LKDM")@(%ARG("LKH")))'>
   var dms=0
   GetId("DMSH").value=dms
  </m:if>

  <m:if expr='$D(@$$^W4GL("W4PIZULI")@(+$$GETP^%W1PRM("HZM")))&($$GETP^%W1PRM("HZM")>0)'>
   var dms=0
   GetId("DMSH").value=dms
  </m:if>

 </m:if>
}

function IsInput(Id)
{
 var el=GetId(Id)
 if ( el == null || el == undefined ) return false
 if ( el.tagName == "INPUT" && el.type == "text" && !el.readOnly && !el.disabled) return true
 if ( el.tagName == "SELECT" && !el.disabled) return true
 return false
}

function ToOrder(ordkind)
{
 //alert("w3orddet.ToOrder") 

 var streetvl=GetVl("STREET")

 var dat=GetVl("DAT:D")
 var shaa=GetVl("SHAA:T")

 var hzm=+GetPrmOrd() 
 var prm=hzm+""

 var prm1=""
 if ( (dat !== "" && datold !== "" && dat !== datold && +hzm>0 ) || ( timold !=="" && shaa !=="" && shaa !== timold && +hzm>0 )  )
 {
  var who="<m:out expr='$$GETP^%W1PRM("MLZR")' />"

  prm1="w3orddet.ToOrder;"+hzm+"~"+datold+"~"+dat+"~"+timold+"~"+shaa+"~"+ClrRkv(who)
  //console.log("prm1="+prm1)
  a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETPROTTM^W3ORDDET(PRM)' varName='PRM' varValue='prm1' />
 }

 if ( dat == "" && dathz !== "" ) dat=dathz

 //alert("DAT="+dat+" SHAA="+shaa)
 var prm="w3orddet.ToOrder;"+dat+";"+shaa
 //alert("prm="+prm)

 var taw=GetId("taw")
 if ( taw )
 {
  if ( !taw.checked )
  {
   var dif=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DIFTIME^W3ORDDET(PRM)' varName='PRM' varValue='prm' />
   //alert("dif="+dif)
   if ( dif == "MIN" )
   {
    if ( IsInput("DAT") && IsInput("SHAAhrid") && IsInput("SHAAmnid") )
    {
     var yes=confirm(Txt4Msg("DLVMINTIM","<m:out expr='+$G(@$$^W4PRM@("TIMEHZ"))' />"))
     if ( yes )
     {
      var prm="w3orddet.ToOrder"
      var newtime=<m:serverExec expr='N NT S NT=$$PLUS^%L1TIME($H,"0:"_$G(@$$^W4PRM@("TIMEHZ"))) W $ZD(NT,"DD.MM.YY 24:60")' varName='PRM' varValue='prm' />
      var dat=ParseTxt(newtime," ",1,1)
      var tim=ParseTxt(newtime," ",2,2)

      var elhrid=GetId("SHAAhrid")
      var elmnid=GetId("SHAAmnid")
      var eldat=GetId("DAT")
      //alert("dat="+dat+" tim="+tim)
      eldat.value=dat
      elhrid.value=+ParseTxt(tim,":",1,1)
      elmnid.value=+ParseTxt(tim,":",2,2)
     } // yes
    } //-- isinput
   } // dif="MIN"
  } // -- !taw.checked
 }// taw

 SetDms()

 <m:if expr='$$POLYGON^W4PRM'>
  if ( City() == "" )
  {
   MsgA("CITYMUSTBEFILLED")
   GetId("STREET").focus()
   return
  }
  //alert("streetvl="+streetvl+"  street0="+street0)
  if ( streetvl !== street0 )
  {
   street0=streetvl
   setCookie("ERRDET"+GetJB(),"",1)
   //alert("ChangeStreet")
   ChangeStreet()
   return
  } 

 </m:if>

 if ( typeof ordkind == 'undefined' ) ordkind=""
 var correct=ValidateHD()
 //alert("w3orddet.ToOrder.correct="+correct )

 if (!correct) return ;
 if ( !KindMkrOrd() ) return

 var err=getCookie("ERRDET"+GetJB())
 if (err == null || err == undefined ) { err=""  }
 //alert("ToOrder.err="+err)

 if ( err !== "" )
 {
   <m:if expr='$$NODLVER^W4PRM'>
    MsgA("WASDATAERRORS!")
    return
   </m:if>

   var sbm=confirm(Txt4Msg("WASDATAERRORS"))
   if ( !sbm ) return
   var dms=GetVl("DMSH")+""
   //alert("dms1="+dms) 
   if ( dms.indexOf("!") < 0 )
   {
    if ( +dms == 0 && !TakeAwayOrder() && City() !== "" )
    {
      //alert("id dms=0")
      dms=Dms(TotOrd(),1) // without polygon
      //alert("dms2="+dms) 
      GetId("DMSH").value=dms
    }
   }
   setCookie("ERRDET"+GetJB(),"",0)
 } // ------------------------------ err !=""

 <m:if expr='$$POLYGON^W4PRM'>
  var prm="w3orddet.ToOrder"

  if ( !TakeAwayOrder() )
  {
   var azrplgn=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$GETP^%W1PRM("AZRPLGN") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
   azrplgn=Trim(azrplgn) 
   //alert("azrplgn="+azrplgn) 
   if ( azrplgn !== "<PUSTO>" )
   {
    var chntm=getCookie("CHNTM"+GetJB())
    setCookie("CHNTM"+GetJB(),"",0)
    if (chntm !=='1' ) ChangeTime()
   }

   <m:if expr='$D(@$$^W4GL("W4PLGN"))>9'>
   if ( azrplgn == "<PUSTO>" )
   {
    if ( err=="" && shdm < 1 )
    {
     shdm = shdm+1
     return
    } 
   }
   </m:if>
  }

  var dms=GetVl("DMSH")+""

  if ( TakeAwayOrder() )
  {
   dms="0"
   var chntm=getCookie("CHNTM"+GetJB())
   setCookie("CHNTM"+GetJB(),"",0)
   if (chntm !=='1' ) ChangeTime()
  }

  if ( dms.indexOf("!") < 0 )
  {
  <m:if expr='+$G(@$$^W4PRM@("DLVDMSH0"))=0'>
   if ( +dms == 0 && !TakeAwayOrder() )
   {
    //alert("err="+err)
    sbm=confirm(Txt4Msg("DLVPAYZERO"))
    if ( !sbm ) return
   }
  </m:if> 
  }
 </m:if> // -- POLYGON

 <m:if expr='+$$POLYGON^W4PRM=0'>
  var dms=GetVl("DMSH")+""
  //alert("dms="+dms)
  if ( dms.indexOf("!") < 0 )
  {
   <m:if expr='+$G(@$$^W4PRM@("DLVDMSH0"))=0'>
   if ( +dms == 0 && !TakeAwayOrder() )
   {
    //alert("err="+err)
    sbm=confirm(Txt4Msg("DLVPAYZERO"))
    if ( !sbm ) return
   }
   </m:if> 
  }
 </m:if>

 var changecd=getCookie("CHANGECD"+GetJB())
 if (changecd == null || changecd == undefined ) { changecd=""  }

 //alert("changecd="+changecd) 

 if ( changecd=='1') 
 {
  NoChangeCd()
  return
 }

 var code=GetVl("NMB")

 if ( code == "" )
 {
   var prm=""
   <m:if expr='$$GETP^%W1PRM("HZM")<1'>
    code=<m:serverExec expr='W $$NMB^W3HZMST(JB)' varName='PRM' varValue='prm' />
   </m:if>

   <m:if expr='$$GETP^%W1PRM("HZM")>0'>
    code=<m:serverExec expr='W $$NMB^W4HZMST(+$$GETP^%W1PRM("HZM"))' varName='PRM' varValue='prm' />
   </m:if>
 }

 if ( code == "" )
 {
  MsgFoc("NMB","TYPECODE","")
  return
 }

 if ( code.length <4 || code.length == 8 || isNaN(code) )
 {
  MsgFoc("NMB","WRONGCUSTNUMBER","")
  return
 }
 
 <m:if expr='$$CLOSED^W4L($G(%ARG("CODE")))'>
  MsgFoc("NMB","CUSTCLOSED")
  return
 </m:if>

 <m:if expr='$$ASM^W4L($G(%ARG("CODE")))'>
  if ( GetVl("HZMLAK") == "" )
  {
   MsgFoc("HZMLAK","MUSTAUTHNO")
   return
  }
 </m:if>

 <m:if expr='$$DELIS^W4PRM'>
 if ( GetVl("MKR") == "10" && GetVl("HZMLAK") == "")
  {
   MsgFoc("HZMLAK","MUSTAUTHNO")
   return
  }
 </m:if>


 var prm="w4lkadr.ToOrder;"+code
 
 <m:if expr='$$DLVWEB^W4DLVCSR'>
 if ( streetvl == '0' ) 
 {
   MsgA("CHOICEBRANCH")
   return false
 }
 
 if ( !isNaN(streetvl) && streetvl !=="" ) //-- VIBRAN SNIF
 {
  var prm="w3orddet.Toorder;"+streetvl
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("MRKTO",PRM) W 1' varName='PRM' varValue='prm' />
 }

 </m:if>


 var prm="w3orddet.ToOrder" 
 var shaa=GetVl("SHAAhrid")
 var min=GetVl("SHAAmnid")
 if ( shaa == "" || parseInt(shaa) < 0 )
 {
   MsgFoc("SHAAhrid","INVALIDTIME")
   return
 }

 if ( min == "" || parseInt(min) < 0 )
 {
   MsgFoc("SHAAmnid","INVALIDTIME")
   return 
 }

 <m:if expr='$D(@$$^W4TMPORD)<11' >
 if ( !IsTimeValid() ) return
 </m:if>

 //alert("svlk0")
 var svlk=false
 <m:if expr='$G(@$$^W4PRM@("NOSVLKCH"))=-1'>
  svlk=true
 </m:if>

 var prm="w4lkadr.ToOrder-1;"+code
 var deflk=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("ORDDET",1) W $$D^W3L(PRM)' varName='PRM' varValue='prm' />
 deflk=Trim(deflk)
 
 if ( FldWasChanged() &&  GetVl("taw") !=='1' )
 {
  <m:if expr='+$$POLYGON^W4PRM=0'>
   LoadBt('1') // -- 13/06/23// -- 26/08/23 -- IF POLYGON=0
  </m:if>

  KillChangeFld()
  if ( +deflk == 0 ) svlk=true

  if ( +deflk == 11 )
  {
   if ( !TakeAwayOrder() )
   {
    <m:if expr='+$$D^W4L($G(%ARG("LKH")))=0'> 
    svlk=true
    </m:if>

    <m:if expr='+$G(@$$^W4PRM@("NOSVLKCH"))=0&$$D^W4L($G(%ARG("LKH")))'> 
    svlk=confirm(Txt4Msg("SAVECUSTDETAILS"))
    if ( svlk ) 
    {
     ShowPsw("S;"+code+";"+ordkind)
     return
    } 
    </m:if>
   }
  }
 }

 //alert("svlk="+svlk)

 SaveAndGo(code,svlk,ordkind) 
}

function SaveAndGo(code,svlk,ordkind)
{
 CallTfr(code,svlk) // --------- !!!!!!!!!!!!!!

 var prm="1"

 <m:if expr='$G(%ARG("ORD"))>0&(+$$DELIS^W4PRM=0)'>
  var print=confirm(Txt4Msg("PRINT2DISPATHER?"))
  if (print) prm="3"// -- was 2 - 13/10/26
  else( prm="-1" )// -- WAS 1
 </m:if>

 prm="w3orddet.SaveAndGo;"+prm
 var a=<m:serverExec expr='N HZM S PRM=$$^W4PRMSRV(PRM),HZM=$$GETP^%W1PRM("HZM"),A=0 S:HZM>0 A=$$^W4NEWHZ(JB,HZM,PRM) W A' varName='PRM' varValue='prm' />

 var ed=getCookie("DLVEDIT"+GetJB())
 //alert("SaveAndGo. ed="+ed)
 if ( ed !== null && ed !== undefined )
 {
   setCookie("DLVEDIT"+GetJB(),"",0)
   if ( ed == '1' ) { BackHref("DLVEDIT") ; return }
 }
 //alert('2')
 <m:if expr='$$MM^W4PRM'>
  var hrf=HrefWithoutFirst(self)
  //alert("hrf="+hrf)
  PutHrf("HRFB-S",hrf)
  var to="w3msd.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$$MSDR^W4PRM' />"
  self.location.replace(to)
  return
 </m:if>

 //alert('3')
 <m:if expr='$$DLV^W4DLVCSR'>
  //alert('SaveAndGo.1')
  if (ordkind == '2' ) // PRICE OFFER
  {
   setCookie("BIGORDTIME"+GetJB(),'1',1)
   InitPrcOfr()
  }

  var to="w4menu.jsp?JB="+GetJB()+"&NMB="+code+"&FIRST=1"
  if (ordkind == '2' ) { to=to+"&HZMH=1" }

  //alert('SaveAndGo.to='+to+"  ordkind="+ordkind)

  parent.location.replace(to)
  return
 </m:if>

 <m:if expr='$$DLVWEB^W4DLVCSR&($$GETP^%W1PRM("ELPOS")=0)!$$TELEPHONE^W3ORDDET!$$CCWEBR^W4PRM'>
  if (ordkind == '2' ) // PRICE OFFER
  {
   InitPrcOfr()
  }

  var hrf=HrefWithoutFirst(self)
  if ( hrf.indexOf("JB=") == -1 ) hrf=hrf+"&JB="+GetJB()

  PutHrf("HRFDET",hrf)
  to='w3menu.jsp?JB='+GetJB()+'&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&CODE='+code+'&DLVCSR=2&COLOR=DRW'

  <m:if expr='$$CCWEBR^W4PRM!$$MMCC^W4PRM'>
   to='w3menu.jsp?JB='+GetJB()+'&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&CODE='+code
  </m:if>

  parent.location.replace(to)
  return
 </m:if>
}

function ToPriceOffer()
{
 ToOrder('2')
}

function ClearOrder()
{
 var prm="w3orddet.ClearOrder;"+prm
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) K @$$^W4TMPORD W 1' varName='PRM' varValue='prm' />
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&LKH")
 hrf=HrefWithoutPrmS(hrf,"&CODE")
 self.location.replace(hrf+"&FIRST=1")
}


function LastOrder()
{
  var ord="<m:out expr='+$$GETP^%W1PRM("LASTORD")' />"
  if ( ord =="0" )
  {
    Msg("LASTORDERNOTEXIST")
    return
  }

  var back=HrefWithoutFirst(self)+"&FIRST=1"
  //alert("back="+back)
  PutHrf("HRF-S",back)
  self.location.replace("w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord)
} 

function UpdateProfile()
{
 PutHrf("HRFBACK-S",HrefWithoutFirst(self) )
 var to="w3ordrg.jsp?JB="+GetJB()+"&CODE=<m:out expr='$G(%ARG("CODE"))' />"
 self.location.replace(to)
}

function ShowPsw(lvl)
{
 if ( lvl =='H' ) setCookie("PSW"+GetJB(),"AHUZ",1)

 if ( lvl =='L' )
 {
  setCookie("PSW"+GetJB(),"LKH",1)
  lvl=2
 }

 if ( lvl =='C' )
 {
  setCookie("PSW"+GetJB(),"CUST",1)
  lvl=2
 }

 if ( ParseTxt(lvl,";",1,1) =='S' )
 {
  setCookie("PSW"+GetJB(),lvl,1)
  lvl=2
 }

 var wd,hg
 wd=InnerWidth(self)
 hg=InnerHeight(self)

 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL="+lvl
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="30%"
 fr.style.width="<m:out expr='$$^W4KF(320,1)' />"
 fr.style.height="<m:out expr='$$^W4KF(580,1)' />px"
 fr.style.top="8%"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function PswOk()
{
 var opt=getCookie("PSW"+GetJB())
 ClrPsw()
 if ( opt == null || opt== undefined ) return
 
 if ( opt == "AHUZ" )
 {
  GetId("AHUZ").readOnly=false
  GetId("AHUZ").select()
  GetId("AHUZ").focus()
  return
 }

 if ( opt == "LKH" )
 {
    Sv()
    var hrf=HrefWithoutFirst(self)
    PutHrf("HRFB-S",hrf)
    var nmbel=GetId("NMB")
    if ( nmbel == null || nmbel == undefined )
    {
     nmb='<m:out expr='$$NMB^W3HZMST(JB)' />'
    } 
    else nmb=GetVl('NMB')

    var to="w4custtb.jsp?JB="+GetJB()+"&CODE="+nmb+"&ONE=1&FIRST=1"
    self.location.replace(to)
    return 
 }

 if ( opt == "CUST" )
 {
    Sv()
    var hrf=HrefWithoutFirst(self)+"&FIRST=1"
    PutHrf("HRFB-S",hrf)
    var to="w4cust.jsp?JB="+GetJB()+"&DLV=1&FIRST=1"
    self.location.replace(to)
    return 
 }

 //alert("opt="+opt)
 if ( ParseTxt(opt,";",1,1) == "S" )
 { 
   var code = ParseTxt(opt,";",2,2)
   var ordkind = ParseTxt(opt,";",3,3)
   SaveAndGo(code,true,ordkind) 
 }
}

function Sv()
{
 var code=GetVl("NMB")
 CallTfr(code,false)
}

function ClrPsw() 
{
 setCookie("PSW"+GetJB(),"",0)
}

function PswCnc()
{
 var opt=getCookie("PSW"+GetJB())
 if ( opt == null || opt== undefined ) return

 ClrPsw()

 if ( opt == "AHUZ" )
 { 
  GetId("AHUZ").readOnly=true
  GetId("AHUZ").selected=false
  ifrHide("MUST") 
  return
 } 

 //alert("PswCnc.opt="+opt)
 if ( ParseTxt(opt,";",1,1) == "S" )
 { 
   var code = ParseTxt(opt,";",2,2)
   var ordkind = ParseTxt(opt,";",3,3)
   SaveAndGo(code,false,ordkind) 
 }
}

function ShowLastCust()
{
 var prm="w3orddet.ShowlastCust"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$^W4LASTLK S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a!=="" && a !== "<PUSTO>" )
 {
   var to=self.location.href
   to=HrefWithoutPrmS(to,"&LKH")
   to=HrefWithoutPrmS(to,"&CODE")
   to=to+"&LKH="+a+"&CODE="+a
   self.location.replace(to) 
 }
}

function ShowMapLocation()
{
 var adr=document.getElementById("STREET").value
 var to="w4maploc.jsp?JB="+GetJB()+"&ADR="+adr+"&CLOSE=1"
 var WD=0.9*InnerWidth(self)
 var HG=0.9*InnerHeight(self)
 var L=0.05*InnerWidth(self)
 var T=0.1*InnerHeight(self)
 //alert("ShowMapLocation.L="+L+" T="+T+" WD="+WD+"  HG="+HG)

 var prm="w3orddet.ShowMapLocation"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("NPLGN",$P($$GETP^%W1PRM("AZRPLGN"),";",2)) S A=$$GETP^%W1PRM("NPLGN") S:A="" S="<PUSTO>" W A' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 OpenNewWindow(to,L+"px",T+"px",WD+"px",HG+"px",true)
}

function BodyLoad()
{
 <m:if expr='$$KBVRT^W4PRM'>
  <%@ include file="w4kbabcfoc.jsp" %>
  KbVrtShow()
 </m:if>

 var prm="w3orddet.BodyLoad"
 var setdms=setTimeout('SetDms()',1500)

 <m:if expr='+$$HUZ^W3ORDDET=0&(+$G(@$$^W4PRM@("NODLVBDN"))=0)'>
 var a=<m:serverExec expr='W $$BDNOCH^W3ORDDET'/> 
 if ( a == '0' )
 {
   MsgA("NOPRESENTINWORK")
   Back2Menu()
   return
 }
</m:if>

 <m:if expr='$$AUTOUT^W4PRM&$G(@$$^W4PRM@("SLHOV"))&(+$G(%ARG("LKH"))=0)'>
  var prm="w4hzgmlz.OnLoad;" 
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$NOSGSL^W4HZGMLZ S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  if ( a == "<PUSTO>" ) a="" 
  if ( a !== "" ) MsgA(a)
 </m:if>
 var prm='<m:out expr='$G(%ARG("LKH"))' />'
 var bsy=<m:serverExec expr='W $$^W4MSHBSY(PRM)' varName='PRM' varValue='prm' />
 bsy=Trim(bsy)
 //alert("bsy="+bsy)
 <m:if expr='+$$^W4DLVCSR&(+$G(%ARG("MMCC"))=0)'>
 if ( +bsy > 0 )
 {
  MsgA("WORKWITHCUST4OTHERPOS",bsy)
  Back2Menu()
  return
  //var bsy=<m:serverExec expr='D SET^W4MSHBSY(PRM) W 1' varName='PRM' varValue='prm' />
 }
 </m:if>

 street0=GetVl("STREET")
 
 setCookie("ERRDET"+GetJB(),"",1)
 setCookie("CHNTM"+GetJB(),"",0)

 <m:if expr='$G(%ARG("MKBL"))'>
  setCookie("MKBL"+GetJB(),"<m:out expr='%ARG("MKBL")' />",1)
 </m:if>

 <m:if expr='+$G(%ARG("MKBL"))=0'>
  var mkbl=getCookie("MKBL"+GetJB())
  if ( mkbl !=="" && mkbl !== null && mkbl !== undefined ) 
  {
   var prm="w3orddet.BodyLoad;"+mkbl
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D:PRM PUT^%W1PRM("MLZR",PRM) W 1' varName='PRM' varValue='prm' />
  }
 </m:if>

 <m:if expr='$$GETP^%W1PRM("MSDFROMSAVED")' >
  <m:exec expr='D KILLCC^W3ORDDET' />
  //alert("close")
  self.close()
  return
 </m:if>

 KillChangeFld()

 setCookie("CHANGECD"+GetJB(),'0',1)

 var no10 =getCookie("NO10"+GetJB())

 if ( no10 == "1" ) 
 {
  setCookie("NO10"+GetJB(),0,0)
  var el=GetId("NMB")
  if ( el )
  {
   el.select()
   el.focus()
   return
  }
 }

 //console.log("SHAA1="+GetVl("SHAAhrid"));
 ChangeAdShaa("SHAA");
 //console.log("SHAA2="+GetVl("SHAAhrid"));

 <m:if expr='$G(%ARG("LKH"))&($G(%ARG("MULTYADR"))="")&(+$$ORDINPROGRESS^W3ORDDET=0)'>
  if ( !TakeAwayOrder() )
  {
    var elv="<m:out expr='$G(%ARG("LKH"))' />"
    var prm="w3orddet.BodyLoad;"+elv
    var adr=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$MULTYADR^W4L(PRM)' varName='PRM' varValue='prm' />
    //alert("adr="+adr)
    if ( adr=='1')
    {
      GetId("DMSH").value=Dms(TotOrd())
      //alert("after adr=1")
      var to="w4adrlst.jsp?JB="+GetJB()+"&LK="+elv
      CallIfr(to,"ifr",self,10,"40%","40%","10%","20%")
      return
    }
  }
 </m:if>
 //console.log("SHAA3="+GetVl("SHAAhrid"));

 if ( TakeAwayOrder() )
 {
   //alert("BodyLoad -> changeCity")
   //ChangeCity()// --> comment 23.09.26
 }

 //console.log("SHAA4="+GetVl("SHAAhrid"));
 <m:if expr='+$$ORDINPROGRESS^W3ORDDET=0' >
  var prdm='1' // was '0' 08.12.17

  LoadBt(prdm) // -- 13/06
  //console.log("SHAA5="+GetVl("SHAAhrid"));

  <m:if expr='$$^W4DLVCSR' >

  var nmb=GetId("NMB")
  if (nmb !== null && nmb !== undefined )
  { 
   var nmbvl=nmb.value
   if ( nmbvl == "" || isNaN(nmbvl) ) { nmb.focus() }
   else
   { 
    GetId("NAME").focus()
   }
  }

  <m:if expr='$$TAWDLV^W4PRM'>
   var taw=GetId("taw")
   if (taw)
   {
    if (!taw.checked ) taw.click()
   }
  </m:if>
  //console.log("SHAA6="+GetVl("SHAAhrid"));

  UpdateTime() 
  SetMsgTop('100')
 </m:if> // -- end w4dlvcsr
</m:if> // -- end !orderinprogress
}

function DiscPerc(el)
{
 var ah=el.value
 var totord=GetVl("idtotord")
 var prm="w3orddet.DiscPerc;D"
 var sumd=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$TOTORD^W4GETSUM(JB,PRM)' varName='PRM' varValue='prm' />
 var disc=Format(sumd*ah*.01,2)
 var dmsh=+GetVl("DMSH")
 //alert("disc="+disc)
 GetId("iddiscont").value=disc
 GetId("idsum").value=Format(+totord-disc+dmsh,2)
}

function GetHnh(sum)
{
 if (sum === undefined) return 0;
 if (typeof sum === 'undefined') return 0;
 if (+sum===0) return 0;
 var prm="w3orddet.GetHnh"
 var ahuz=<m:serverExec expr='W +$$AHUZ^W3MENUBT' varName="PRM" varValue="prm" />
 if ( !isNaN(ahuz) )
 { 
  if ( +ahuz > 0 ) return (ahuz*sum*.01)
 }
 var hnh=<m:serverExec expr='W +$$HNH^W3HZMST(JB)' varName="PRM" varValue="prm" />
 return hnh
}

<m:if expr='$$DLVWEB^W4DLVCSR'>
function Misc()
{
 var code=GetVl("NMB")
 if (code !== "" )
 {
  CallTfr(code)
 }

 var to="w4opt.jsp?JB="+GetJB()+"&SOPT=POP3&FIRST=1"
 CallIfr(to,"ifr",self,10,"60%","60%","20%","10%")
} 
</m:if>

function ChangeStreet()
{
   setTimeout('ChangeStreet1()',300)
}

function ChangeStreet1()
{
   var street=Street()
   var city=City()
   //console.log("Change-Street.Choiced="+window["streetchoiced"])
   ChangeFld() // -- 13/06/23

   //alert("w3orddet.ChangeStreet.street="+street+"  city="+city)
   <m:if expr='$G(@$$^W4PRM@("GGLSTRT"))&($$GETP^%W1PRM("HZM")<1)'>
    /*
    if ( window["streetchoiced"] !== "1" )
    {
      var yes=confirm(Txt4Msg("SBMSTREETNOTFOUND")) 
      if ( !yes ) { GetId("STREET").value=""";GetId("STREET").focus() }
      return
    }
    */
   </m:if>

   <m:if expr='+$$POLYGON^W4PRM=0&$D(^[$$^W3MAIN]P1STREET)'>
   if ( street !== "" && city !== "" )
   {
     var prm='w3orddet.ChangeStreet;'+ClrRkv(city)+';'+ClrRkv(street)
     //alert("ChangeStreet.prm="+prm) 
     var exst=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$EXSTREET^W3SP(PRM)' varName='PRM' varValue='prm' />
     exst=Trim(exst)
     //alert("exst="+exst)
     var err=getCookie("ERRDET"+GetJB())
     if ( err == 'STREETNOTFOUND' ) setCookie("ERRDET"+GetJB(),"",0)
     if ( exst == '0' ) 
     {
       var res=confirm(Txt4Msg("SBMSTREETNOTFOUND"))
       if ( !res )
       {
         FocSelID("STREET")
         setCookie("ERRDET"+GetJB(),"STREETNOTFOUND",1) 
         return 
       }
       
       var res1=confirm(Txt4Msg("ADDSTREETNOTFOUND",street))
       if ( res1 )
       {
        var prm1="w3orddet.ChangeStreet;"+ClWeb(GetVl("STREET"))+"~"+ClWeb(GetVl("CITY"))
        //alert("prm1="+prm1)
        var a1=<m:serverExec expr='N IR,ST S PRM1=$$^W4PRMSRV(PRM1) S IR=$$CNWEB^%L1FRM($P(PRM1,"~",2)),ST=$$CNWEB^%L1FRM($P(PRM1,"~")) W $$SETSTREET^W3C2M(IR,ST,1)' varName='PRM1' varValue='prm1' />
        if ( a1 !== '1' )
        {
          MsgA(a1)
        }
       }
     }
   }  // -- street !=="" & city !==""
  </m:if> // POLYGON=0
 LoadBt('1')  // --> Change Dms
}

function ShowPizuim(ord)
{
  var to0="w4pizuim"
  <m:if expr='$$DLVWEB^W4DLVCSR'>
  to0="w3pizuim"
  </m:if>

  var to=to0+".jsp?JB="+GetJB()+"&ORD="+ord+"&MIMUSH=0&NOSUBMIT=1"

  CallIfr(to,"ifr",self,10,"70%","80%","15%","10%")

}

function OnFocus(el)
{
 <m:if expr='$$^W4TABLET'>
  el.focus()
</m:if> 
}

function LoadBt(chncity)
{ 
 //alert("LoadBt.chncity="+chncity)

 if ( GetId("divcity").style.visibility == "visible" ) return

 if ( typeof chncity == 'undefined' ) chncity=""
 //alert("JB="+GetJB())
 var cityv=ClrCity()
 var streetv=ClrVl("STREET")
 var taw=0 
 var homev=ClrVl("HOME")

 var tot=TotOrd()
 var sumd=TotOrd('D')

 var prm=cityv+":"+streetv+":"+homev
 prm="w3orddet.LoadBt;"+prm
 prc=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$GETMH^W3HZTFR(PRM) S:A?.P A="NOK" W A' varName="PRM" varValue="prm" />
 if (prc=="NOK") {prc="";}
 //alert("prc="+prc)
 var tdmh=document.getElementById("mhmincnc")

 //alert("tdmh="+tdmh)

 if (tdmh !==null && tdmh !== undefined)
 {
  tdmh.style.color="<m:out expr='$$FGODHD2^W3CSS' />"
  // ------- Insert details about delivery time, price min , dlv cnc
  if ( TakeAwayOrder() ) {tdmh.innerHTML="&nbsp;"}
  else { tdmh.innerHTML=prc;}
 }

 //alert("LoadBt.chncity="+chncity+"  City="+City())
 if ( chncity == '1' && City() !=="") 
 {
  //alert("LoadBt1 -> Dms")
  dms=Dms(tot)
  //alert("after loadbt1. dms="+dms)
  var code=GetVl("NMB")
  if (code !== "" )
  {
   CallTfr(code)
  }
 }
 else dms=GetVl("DMSH")

 //alert("dms="+dms)
 var hnh=GetHnh(sumd)
 var sum=+tot+(+dms)-hnh

 //alert("tot="+tot+" dms="+dms+"  hnh="+hnh)

 SetVl(tot,"idtotord")
 SetVl(dms,"DMSH")
 SetVl(hnh,"HNH")
 SetVl(sum,"idsum")
}

function OnUnload()
{
 KillMsgTop()
}

</script>

</head>

<m:if expr='+$$NOMOD1^W3ORDDET(JB)=0' >
 <body class="bodynext" onLoad="BodyLoad()" style="overflow:hidden" >
</m:if>

<m:if expr='$$NOMOD1^W3ORDDET(JB)' >
 <body>
</m:if>

<m:if expr='$$POLYGON^W4PRM' >
 <%@ include file="w4mapdet.jsp" %>
</m:if> 

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

<m:exec expr='N CODE S PRM="IN" S:$G(%ARG("SHOW")) PRM="VW" S CODE=$S($$^W4DLVCSR:$G(%ARG("LKH")),1:$G(%ARG("CODE"))) D ^W3ORDDET(PRM,CODE)' />

<m:exec expr='D ^W4CITY' />

</m:session>

</body>
</html>

