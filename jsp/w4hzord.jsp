<html>
<!-- -------------- w4hzord.jsp ------------ -->
<head>

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4HZORD" D ^%W1ARG,^W3CSS,^W4CSS'  />

<style>

<%@ include file="w1scroll.jsp" %>

th:first-child {
border-top-right-radius: 6px;
}


th:last-child {
border-top-left-radius: 6px;
}

<m:if expr='$G(%ARG("ZAG"))'>

body {
 margin:0;
 height:100vh;
 background: linear-gradient(to bottom,<m:out expr='$G(@$$^W4PRM@("ZAG","BDBG1"),"black")' />,<m:out expr='$G(@$$^W4PRM@("ZAG","BDBG2"),"white")' />);
}

th {
 background-color:<m:out expr='$G(@$$^W4PRM@("ZAG","THBG"),"brown")' />;
 color:<m:out expr='$G(@$$^W4PRM@("ZAG","THFG"),"white")' />;
}
</m:if>

#inithd {
 position:fixed;
 left:7px;
}

#initbl { position:fixed; top:<m:out expr='$$^W4KF(32)' />px }

td {
      border:1px lightgrey dotted
   }

<m:exec expr='D BGBTN^W3CSM(0)' />

input[type=checkbox] {
   display: none;
}

#TblOrd  {
 <m:exec expr='D NOSEL^W4CSS1'/>
}
/*
#TblOrd th:first-child {
 border-top-right-radius: 8px;
}

#TblOrd th:last-child {
 border-top-left-radius: 8px;
}
*/
</style>

<script type="text/javascript" >
<m:exec expr="D DELROW^%W1JS,PARSE^%W1JS,LEN^%W1JS,CLRNMB^%W1JS,ASC^%W1JS,FORMAT^%W1JS,READONLY^%W1JS" />

<%@ include file="w1proc.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4procord.jsp" %>
<%@ include file="w4soadim.jsp" %>
<%@ include file="w4showend.jsp" %>
<%@ include file="w4addmenu.jsp" %>
<%@ include file="w4ascflag.jsp" %>
<%@ include file="w4mychcode.jsp" %>
<%@ include file="w5proc1.jsp" %>

var asciold

function MustTerminateInput()
{
 MsgI("MUSTTERMINATEINPUT")
}

function Place(rkv) 
{ 
 if (rkv==='Cd') {return 0;}
 if (rkv==='Qn') {return 2;}
 if (rkv==='Mh') {return 3;}
 return -1;
}

function GetTblOrd()
{
 return GetId("TblOrd")
}

function BLCard()
{
 if ( parent.bot.SoadVis() ) return

 var prm="w4opt.BLCard"
 var hrf=HrefWithoutFirst(parent)
 PutHrf("HRFHZ",hrf)

 var a=<m:serverExec expr='D ^WBINIT D SET^WBPARAM("ORD",1) W 1' varName='PRM' varValue='prm' />

 var to="wbcard.jsp?JB="+GetJB()
 parent.tfr.location.replace(to)
}

function LKMCard(lk)
{
 if ( parent.bot.SoadVis() ) return
if ( typeof lk == "undefined" ) lk=""
 var hrf=HrefWithoutFirst(parent)
 PutHrf("HRFHZ",hrf)

 var prm="w4opt.LKMCard;"+lk
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D ^WLMINIT D SET^WLMPARAM("ORD"),SET^WLMPARAM("MAZAV","ORD"),SET^WLMPARAM("LKMCARD",PRM) W 1' varName='PRM' varValue='prm' />

 var to="wlmcard.jsp?JB="+GetJB()
 parent.tfr.location.replace(to)
}

function FictIfr()
{
 var to="w3stam.jsp?JB="+GetJB()
 CallIfr(to,"ifr",self,10,"1px","1px","0px","0px")
}

function PswOk()
{
  var prot=getCookie("PROTECT"+GetJB())
  //alert("w4hzord.PswOk.prot="+prot)
  if ( prot !==null && prot !== undefined )
  {
    if ( prot !== "" )
    {
      parent.tfr.prt.PswOk()
    }
  } 
}

function ChnOrd(opt)
{
 if ( parent.bot.SoadVis() ) return

 if ( typeof opt == 'undefined' ) opt=0 
 //alert("w4hzord.ChnOrd.opt="+opt)

 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&CHNORD")
 hrf=hrf+"&CHNORD="+opt

 if ( opt == '1' )
 {
  BotReload("","&NOFUNC=1")
  self.location.replace(hrf)
  return
 }

 var prm="w4hzord.ChnOrd"
 var a=<m:serverExec expr='D KILL^%W1PRM("CHNORD"),KILL^%W1PRM("CHNORD1") W 1' varName='PRM' varValue='prm' />

 BotReload()
 self.location.replace(hrf)
}

function ClickChnLine(nom)
{
 var prm="w4hzord.ClickChnLine;"+nom
 //alert("ClickChnLine.nom="+nom)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETCHNLINE^W4HZORD(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 if ( isNaN(a) )
 {
   MsgI(a)
   return
 }

 if ( a=='1')
 {
   var kot=GetId("chnord")
   var lnel=GetId("LV0"+nom)
   if ( lnel !== null && lnel !== undefined )
   {
    lnel.style.backgroundColor="lightgreen"
    nom=+nom+1
    var lnel1=GetId("LV1"+nom)
    while ( lnel1 !== null && lnel1 !== undefined )
    {
     lnel1.style.backgroundColor="lightgreen"
     nom=+nom+1
     lnel1=GetId("LV1"+nom)
    }

    if ( kot !== null && kot !== undefined )
    {
      kot.innerHTML='<m:out expr='$$^%W1DICT("PRESSLINE2MOVEBEFORE")'/>'
      kot.style.color="yellow"
    }
   }
   return
 }

 self.location.reload()
}

function DelBslCard()
{
 if ( parent.bot.SoadVis() ) return
  DelYesNo('BSL')
} 

function BLShowBonus()
{
 var prm="w4opt.BLCard"
 var hrf=HrefWithoutFirst(parent.tfr)
 PutHrf("HRFHZ",hrf)

 var a=<m:serverExec expr='W $$^WBSHOWBN($$^W4TMPORD)' varName='PRM' varValue='prm' />

 var to="wbshow.jsp?JB="+GetJB()+"&NOBACK=1&FIRST=1"
 to=to+"&PROC=BackHref('HRFHZ',parent.tfr)&PAD=5"

 parent.tfr.location.replace(to)
}

function BLShowDots()
{
 var prm="w4opt.BLCard"
 var hrf=HrefWithoutFirst(parent.tfr)
 PutHrf("HRFHZ",hrf)

 var a=<m:serverExec expr='D ^WBINIT D SET^WBPARAM("ORD",3) W 1' varName='PRM' varValue='prm' />

 var to="wbshow.jsp?JB="+GetJB()
 parent.tfr.location.replace(to)
}

function DelLkmCard()
{
 if ( parent.bot.SoadVis() ) return
  DelYesNo1('parent.ord.DelLkmCard1()')
} 

function DelLkmCard1()
{
 //alert("DelLkmCard1")
 var prm="w4hzord.DelLkmCard1"
 var a=<m:serverExec expr='K @$$^W4TMPORD@("LKM") D CLRCARD^W4CLRINV W 1' varName='PRM' varValue='prm' />
 ShowMenu()
}

function ClickValueCard()
{
 PutHrf("HRFWVPOP",HrefWithoutFirst(parent))
 var to="w4card.jsp?JB="+GetJB()+"&VP=VCARD&VZ=DETAILS&HD=GETDETAILSCARD&FIRST=1"
 parent.location.replace(to)
}

function ClearImg() // --- LEVATEL EDIT & DELETE IMAGES
{
 //alert("ClearImg")
 var t=GetTblOrd()
 var i,imgcell,updcell,hd ; 
 updcell=t.rows[0].cells.length-1

 for ( i=1; i < t.rows.length ; i++ )
  {
    imgcell=t.rows[i].cells[updcell]
    if ( imgcell !== null && imgcell !== undefined )
    {
     imgcell.innerHTML="&nbsp;"
    }
  }
}

function Review(Nodown)
{
 if ( typeof Nodown == 'undefined' ) Nodown='0'

 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&NODOWN")
 hrf=hrf+"&NODOWN="+Nodown
 //alert("hrf="+hrf)
 self.location.replace(hrf)
}

function HideIfr() 
{
 setTimeout(function(){ClearIfrCookie()},100)
 ifrHide('MUST')
}

function ClearIfrCookie()
{
 setCookie("WASIFR"+GetJB(),'0',0);
}

function WasIfr()
{
 var wasifr=getCookie("WASIFR"+GetJB())
 if ( wasifr !== null && wasifr !== undefined )
 {
   if (wasifr == '1' )
    { ClearIfrCookie()
      return true
    }  
   return false
 }
 return false
}

function Plus(qnid,zn)
{
    if ( WasIfr() ) return

    if (Ur() == '5')
    {
     MustTerminateInput()
     return
    }

    if ( typeof zn == "undefined" ) zn=1

    var vl=+GetVl(qnid)+zn
    if ( vl < 1 ) vl =1 

    var trid='LV0'+qnid.substr(4)
    //alert("Plus. trid="+trid+"  vl="+vl+"  zn="+zn+"  qnid="+qnid)

    if ( Change('TblOrd', trid ,vl , zn) )
    {
     var qnel= document.getElementById(qnid)
     if ( qnel !== null && qnel !== undefined ) qnel.value=vl 
    }

}

function MultyLine(Ns)
{
 var i=Ns.substr(3) 
 //alert("i="+i)
 GetId("LV0"+i).style.backgroundColor="orange"
 MultyYesNo(Ns)
}

function VldToAI(i)
{
 var prm="w4hzord.VldToAI;"+i
 //alert("VldToAI.prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4VLDAI(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("VldToAI.a="+a)
 return a
}

function SetAsc(i)
{
  if ( asciold !== undefined && asciold !== null )
  {
   if ( !isNaN(asciold) ) CncAsc(asciold)
  }
  SetAscFlag(i)
  asciold=i

  MsgI("SIGNLUNCH2ASC")
}

function CncAsc(i)
{
  ClearAscFlag()
  GetId("LV0"+i).style.backgroundColor="white"
  MsgI("ASCCANCELLED")
}

function Associate(i)
{
 var toai=GetAscFlag()
 if ( toai == undefined || toai == null ) { SetAsc(i); return }

 if ( toai == i ) { CncAsc(i) ; return }

 SetAsc(i) 
}

function ChangeSum(i,vl)
{
 //alert("ChangeSum:i="+i+" vl="+vl)
 var el=GetId("idsum"+i)
 if ( el == undefined || el == null ) return
 el.innerHTML=Format(vl,2)
} 

function PartDeleting(Ns,vl)
{
 if ( NoMod(Ns) )
 {
  DelRowOrd( Ns )
  return
 }

 var to="w4kb.jsp?JB="+GetJB()+"&HEAD=QNDA&NS="+Ns+"&MAXL=3&VL=1&PLUSMIN=1:"+(vl-1)

 //alert("to="+to)

 var fr=GetId("ifr",parent.tfr)
 fr.src=to
 fr.style.left="<m:out expr='$$^W4KF(100)'/>px"
 fr.style.width="<m:out expr='$$^W4KF(300)' />px"
 fr.style.height="<m:out expr='$$^W4KF(250)' />px"
 fr.style.top="<m:out expr='$S($$^W4TABLET=1:50,1:$$^W4KF(100))'/>px"

 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
 
}


function OpenAdd(Ns,Prm) // --- OPEN ADDONS
{
  OpenAddSrv(Ns,Prm)
  Review('1')
}

function OpenAddSrv(Ns,Prm)
{
  SaveScrollY(self,"ORD")
  var prm="w4hzord.OpenAdd;"+Ns+";"+Prm
  //alert("w4hzord.OpenAdd: Ns="+Ns+" Prm="+Prm)

  var a=<m:serverExec expr='N NS S NS=$P(PRM,";",2) S SH=$$FINDSH^W4HZORD(NS) S:SH @$$^W4MAIN("TMPOP")@(SH)=$S($P(PRM,";",3):2,1:1) W +SH' varName='PRM' varValue='prm' />

  //alert("w4hzord.OpenAdd: a="+a)
} 

function CloseAdd(Ns) // --- CLOSE ADDONS
{
  CloseAddSrv(Ns)
  Review('1')
}

function BasicColor(i)
{ 
 var t=GetTblOrd() ;
 if ( t == undefined || t == null ) return;

 var Ns=t.rows[i].id
 if ( NoMod(Ns) ) return "white"
 return "e5e5e5" 
} 

function Click(Id,Dop) // ----------- Click on quantity
{
 //alert("w4hzord.Click.Id="+Id+"  Dop="+Dop)
 //--- Id = "QNSH"+I

 if (typeof(Dop) == 'undefined') { Dop='' } 

 //alert("w4hzord:Click - Id="+Id+" Dop="+Dop+"  AIN="+AIN() +" Ur="+Ur() )

 if (NoEd() && !AIN() )
 {
    MustTerminateInput()
    return
 }

 var wasmvc=false

 <m:if expr='$$VLDDT^W4MVC3'>
  var Nst=Id.substr(4)
  var prm="w4hzord.Click;"+Nst
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$ITWASMVC^W4SALE(PRM)' varName='PRM' varValue='prm' />   
  //alert("a="+a)
  if ( +a > 0 ) wasmvc=true 
 </m:if>

 var vl=GetVl(Id)
 noIfrHide=0;
 var fr=parent.tfr.document.getElementById("ifr")
 <m:if expr='+$$GRITVW^W4PRM'>
  fr=GetId("ifr")
 </m:if>

 var Nst=Id.substr(4)

 var IdRow="LV0"+Nst

 if (NoMod(IdRow) && Dop=='' || vl < 0 )
  {
    MsgI("NOCHANGEITEM")
    return;
  }

 if ( !AIN() || Ur() == '5' )
 {
  if ( Ur() !=='1' && Ur() !=='2') 
  { 
    MustTerminateInput()
    return;
  }
 }

 var IdSt=IdRow

//alert( "w4hzord.Click: IdSt="+IdSt+" IsAddOpen ="+IsAddOpen(IdSt) )
 
 if ( IsAddOpen(IdSt) == 0 ) // -- if addons closed -- > open it
 {
  OpenAdd(IdSt,1)
 }
 else
 {
  GetId(Id).style.backgroundColor="lightyellow"
 }

 var hd="QUANTITY"
 if ( Dop.indexOf('DEL')>-1 ) hd="QNDEL"

 var qln=5

 <m:if expr='$$GETP^%W1PRM("STAGE")=1'>
 qln=14 
 </m:if>

 var to="w4kb.jsp?JB="+GetJB()+"&HEAD="+hd+"&ELID="+Id+"&NS="+IdRow+"&MAXL="+qln+"&VL="+vl+Dop
 if ( wasmvc ) to=to+"&DELMVC=1" 

 //alert("Click: to="+to+" fr="+fr)

 if ( Dop =='' && fr !== null && fr !== undefined ) //--- change Quantity
  {
   //alert("Change")
   fr.src=to
   fr.style.left="30%"
   <m:if expr='$$GRITVW^W4PRM'>
    fr.style.left="<m:out expr='$S($$1024^W4WDSCR:12,1:25)' />%"
   </m:if>

   fr.style.width="<m:out expr='$$^W4KF(340,1)'/>px"

   <m:if expr='$$^W4TABLET=2' >
    fr.style.width="500px"
   </m:if>

   fr.style.height="<m:out expr='$$^W4KF(540,1)'/>px"
   fr.style.top=GetScrollY(self)+20

   <m:if expr='+$$GRITVW^W4PRM=0'>
    fr.style.top=100
   </m:if>

   <m:if expr='+$$^W4TABLET=1' > 
    fr.style.top=50
   </m:if>

   <m:if expr='$$GETP^%W1PRM("STAGE")'>
    fr.style.left="<m:out expr='$$^W4KF(80)'/>px"
    fr.style.width="<m:out expr='$$^W4KF(300)' />px"
    fr.style.height="<m:out expr='$$^W4KF(550)' />px"
    fr.style.top="<m:out expr='$$^W4KF(30)' />px"
   </m:if>

   fr.style.backgroundColor="white"
   fr.style.visibility="visible"

   return
 }

 // ------------- Deleting
 if ( IsAddOpen(Id) == 0 )
  {
    OpenAdd(Id,1)
  }

 parent.tfr.location.replace(to)
}

function ClickGList(stid)
{
 //alert("stid="+stid)

 var nomod=NoEditMod(stid)
 if (nomod) return ;
 if ( WasIfr() ) return;
 
 var Nst=stid.substr(3)
 var Qn=GetVl("QNID"+Nst)
 var prm
 if ( Qn == "" )
 {
   prm="w4hzord.ClickGList;"+stid
   //alert("prm="+prm)
   Qn=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$GETQN^W4HZORD(PRM)' varName='PRM' varValue='prm' />
   //alert("Qn="+Qn)
   Qn=Trim(Qn)
 }

 if ( isNaN(Qn) ) return 
 if ( +Qn < 1 ) return

 setCookie("WASIFR"+GetJB(),'1',1)

 var tblordrow=GetId(stid)

 if ( tblordrow == null || tblordrow == undefined ) return ;
 //alert(1)

 GetId(stid+"glist").style.border="2px solid red"

 var prm=stid+";"+Qn
 //alert("ClickGList: prm="+prm)
 CallGList(prm)

}

function CallGList(prm)
{
 var soad=GetSoad()
 var stid=ParseTxt(prm,";",1,1)
 var max=ParseTxt(prm,";",2,2)
 var to="w4glist.jsp?JB="+GetJB()+"&STID="+stid+"&SOAD="+soad+"&MAX="+max
 //alert("to="+to)
 CallIfr(to,"ifr",self,10,"65%","450","",30)
}

function ClickMana(stid)
{
 //alert("stid="+stid)

 var nomod=NoEditMod(stid)
 if (nomod) return ;
 if ( WasIfr() ) return ;
 setCookie("WASIFR"+GetJB(),'1',1)

 var tblordrow=GetId(stid)

 if ( tblordrow == null || tblordrow == undefined ) return ;

 GetId(stid+"mana").style.border="2px solid red"
 var Nst=stid
 var to="w4mana.jsp?JB="+GetJB()+"&NST="+Nst
 var hg=<m:out expr='$$^W4KF(580)' />
 var max="<m:out expr='+$G(@$$^W4PRM@("MAXMANA"))' />"
 if ( max > 15 ) max=15
 if ( +max > 0 && +max<10 ) hg=<m:out expr='$$^W4KF(80)'/>*max
 hg=hg+""
 CallIfr(to,"ifr",self,10,"45%",hg)
}

function ClickOTH(elid,lbid,lbnmid,nm,rad)
{
 var i=elid.substr(3)
 var prm="w4hzord.ClickOTH;"+i
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETOTH^W4HZORD(PRM)' varName='PRM' varValue='prm' />

 //ClickSmallChk(elid,lbid,lbnmid,nm,rad)
 var Img
 if ( a== '1' ) { Img="w4bonrndfull.png" }
 else { Img="w4bonrnd.png"  }

 var lbel=GetId(lbid)
 if ( lbel !== null && lbel !== undefined )
 {
  GetId(lbid).innerHTML="<img src='"+Img+"' >"
 }
}

function Lv(nst)
{
  var t=GetTblOrd()
  if (t == null || t == undefined ) return -1
  if (isNaN(nst)) return -1
  if ( nst+1 >t.rows.length) return -1
  var st=t.rows[nst].id;
  var lv=st.substring(2,3) // - 3-st simbol
  return lv
}

function LvNext(NstTb)
{
 if ( Code(+NstTb+1).indexOf("-C") >0 && Lv(+NstTb+2) < 1 ) return 0 ;
 return Lv(+NstTb+1) 
} 

function Code(NstTb)
{
  //alert("Code: NstTb="+NstTb)
  var t=GetTblOrd()
  if (t == null || t == undefined ) return "NOK"
  if (isNaN(NstTb)) return "NOK"
  if ( NstTb+1 >t.rows.length) return "NOK"

  var stid=t.rows[NstTb].id;

  stid="w4hzord.Code;"+stid
  var a=<m:serverExec expr='S STID=$$^W4PRMSRV(STID) W $$CODE^W4HZORD(STID)' varName='STID' varValue='stid' />
  //alert("Code: a="+a)
  return a+""
}


function GetScrY()
{
   var scrY=getCookie("SYIS<m:out expr='$G(JB)' />")
   if (scrY==null) scrY=0;
   if (scrY==undefined) scrY=0;
   if (scrY=="") scrY=0;
   return scrY;
}

function TableHistory() // -- Find table history
{
 PutHrf("HREFLS-S",HrefWithoutFirst(parent))
 SaveTmpOrd()

 <m:if expr='$$^W4POSMSK(+$$GETP^%W1PRM("NMB"))'>
 var to="w4posmskhist.jsp?JB="+GetJB()
 parent.location.replace(to)
 return
 </m:if>

 var to="w4fnd.jsp?JB="+GetJB()+"&VP=FNDORD&VZ=HISTDATE&FIRST=1"
 parent.location.replace(to)
}


function DelRowOrd(Ns,del) { // --------- nomod deleting
   if ( typeof del == 'undefined' ) del=0

   //alert("DelRowOrd.Ns="+Ns)
   var t=GetTblOrd()

   var tbrow=GetId(Ns)
   if ( tbrow == null || tbrow == undefined ) { return ;}

   var qnid="QNID"+Ns.substring(3)

   //var qnel=GetId(qnid)
   //if ( qnel== null || qnel == undefined) { return } 

   NstTb=tbrow.rowIndex;

   if (NstTb >= t.rows.length)
     { NstTb=t.rows.length-1; }

   NstTb=NstTb+"";

   //alert("NstTb="+NstTb)

   var prm="w4hzord.DelRowOrd1;"+Ns
   //alert("prm="+prm)
   var qnvl=<m:serverExec expr='N NS S NS=$$^W4PRMSRV(PRM),NST=+$$FINDSH^W4HZORD(NS) W +$$ITRAST^W3HZMST(JB,NST,"",1)' varName='PRM' varValue='prm' />
   //alert("qnvl="+qnvl) 
   if ( +qnvl <0 || +qnvl == 0 ) return

   var bgcolor="white"

   prm="w4hzord.DelRowOrd2;"+Ns
   var mrg=<m:serverExec expr='N NS S NS=$$^W4PRMSRV(PRM),NST=+$$FINDSH^W4HZORD(NS) W +$$MRG^W3HZMST(JB,NST)' varName='PRM' varValue='prm' />
   if ( +mrg > 0) { bgcolor = "ffe8e8" }
    
   prm="w4hzord.DelRowOrd3;"+Ns+";"+NstOrd(Ns)+";"+qnid+";"+qnvl+";PLUSMIN=1:"+qnvl+";"+bgcolor
   //alert("DelRowOrd.DELITM.prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("DELITM",PRM) D CLRMVC2^W3MVC,CLRMVC^WLMSALE W 1' varName='PRM' varValue='prm' />

   prm=escape(HrefWithoutFirst(parent.tfr))
   var a=<m:serverExec expr='D PUT^%W1PRM("HRFN",PRM) W 1' varName='PRM' varValue='prm' />
   //alert("w4chkpsw.VD=DEL")
   parent.tfr.location.replace("w4chkpsw.jsp?JB="+GetJB()+"&ORD=<m:out expr='$$GET^%W1PRM("HZM")' />&VT=DEL&LVL=B&PRMDEL=4&WD=<m:out expr='$$^W4KF(330,1)' />px")

   if ( IsAddOpen(Ns) == 0 )
    {
      OpenAdd(Ns,1)
    }
   else { ClearImg() }

   return;
   
} 


function Change(Tbl,Ns,Vl,zn) // ---- change quant in main inp.box & addons
 {
  if ( typeof zn == "undefined" ) zn=1
  //alert("w4hzord.Change: Ns="+Ns+" Vl="+Vl +" zn="+zn )
  var t,i ;
  
  t=document.getElementById(Tbl);
  //alert("Change.Tbl="+Tbl+"  t="+t+"  Ns="+Ns )

  var NsEl = document.getElementById(Ns)
  //alert("NsEl="+NsEl)
  var NstTb=NsEl.rowIndex
  //alert("Ns="+Ns+"  NstTb="+NstTb)

  var cm=Vl


  if (+cm == 0 || isNaN(cm))
   { alert("Wrong !");
     var ta=document.getElementById("QNID"+Ns.substr(3));
     ta.select();
     return false;
   }
  var cd0=CodeNs(Ns)
  //alert("cd0="+cd0)

  var vlo=GetVl("QNID"+NstTb)
  var vln=+cm-vlo
  //alert("w4hzord.Change.cm="+cm+" vlo="+vlo+"  vln="+vln)
  var prm="w4hzord.Change;"+NstOrd(Ns)+";"+vln

  //alert("w4hzord.Change.prm="+prm)

  if ( zn > 0 )
  {
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHECKREMAIND^W4KB(PRM)' varName='PRM' varValue='prm' />
   //alert("CheckRemaind.a="+a) 

   var ptfr=parent.tfr.tfr
   if ( ptfr == undefined || ptfr == null ) { ptfr = parent.tfr }
   if ( RemaindError(a,ptfr) ) { return false }
  }

  if (NstTb<(t.rows.length-1)) // -- change in addons
   {
    i=NstTb+1;

    var cd,iht,rest,cm1;

    while (Lv(i)>0)
     {
      iht=t.rows[i].cells[Place('Qn')].innerHTML;

      if (iht !=="" && iht !=="&nbsp;" && iht !=="&NBSP;")
        {
         rest="";
         if (iht.indexOf("*")>-1)
          {
           var len=LenDlm(iht,"*")
           rest=Parse(iht,"*",2,3);
          }
         //alert("iht="+iht + " rest="+rest+" zn="+zn + " cm="+cm)

         cm1=cm;

         if (rest.length>0) {cm1=cm1+"*"+rest;}
         else if ( !NoMulty(CodeNs(Ns)) )
           {cm1=cm1+"*"+iht;}
         else  { cm1=cm}

         t.rows[i].cells[Place('Qn')].innerHTML=cm1;
         t.rows[i].cells[Place('Qn')].style.direction="ltr"
        }

       if ( i === (t.rows.length - 1) ) { break; }
       i++;

     } // - while
   } // if (NstTb

   var Nst1="w4hzord.Change;"+Ns+"~"+cm;
   //alert ("w4hzord.Change: Nst1="+Nst1)
   var a=<m:serverExec expr='S NS=$$^W4PRMSRV(NS) W $$CHANGE^W4HZORD(NS)' varName='NS' varValue='Nst1' />
   a=Trim(a)
   //alert("a="+a)
   ChangeSum(NstTb,a)
   
   var prm="w4hzord.Change;"+Ns
   var cdit=<m:serverExec expr='S NS=$$^W4PRMSRV(NS) W $$CDIT^W4HZORD(NS)' varName='NS' varValue='prm' />
   //alert("cdit="+cdit)

   var it=ParseTxt(cdit,";",2,2)
   var cd=ParseTxt(cdit,";",1,1)
   var ptfr=parent.tfr

   if ( cd !=="" && !(isNaN(it)) && it !=="" && ptfr !== null && ptfr !== undefined )
   {
    var elend=GetId("itend"+cd,ptfr)
    if ( elend !== null && elend !== undefined ) elend.innerHTML="["+it+"]"
   }

   <%@ include file="w4mvc3.jsp" %>

   //alert("Change.ShowSum")
   ShowSum()

   return true
  }


function Comment(stid) // --- if click on item name (addons too)
{
 if (NoEd())
 {
    MustTerminateInput()
    return
 }
 SetNoEd()

 //alert("Comment: stid="+stid)
 var tblordrow=document.getElementById(stid)

 if ( tblordrow == null || tblordrow == undefined ) return ;

 var NstTb=tblordrow.rowIndex;
 var nomod=NoEditMod(stid)
 //alert("nomod="+nomod)
 if (nomod) return ;
 var ur=  Ur()
 var shid=ShId()
 var txt=TxtSt(stid)
 var txt1=TxtStNext(stid)
 var cd=CD(txt)
 //alert("cd="+cd)

 if (cd.indexOf("A")>-1) { return ; }
 if (cd.indexOf("-C")>-1) { MsgI("PRESSONITEMCMTN") ;return; }

 //alert("ur="+ur+"  UrComment(ur)="+ UrComment(ur) )

 <m:if expr='+$$^W4AIN=0' >
 if ( parseInt(ur) > 2 )
  {
    //alert(2)
    MustTerminateInput()
    return;
  }

 if (ur ==3 && stid.indexOf("LV0") > -1 )
  {
    //alert(3)
    MustTerminateInput()
    return;
  } 

 //alert("w4hzord: Comment:ParentItem="+ParentItem(stid)+"  stpar="+StPar()+" ur="+ur)
 if (ur ==3 && ParseTxt(ParentItem(stid),";",1,1) !== CD(StPar()) )
  { 
    MustTerminateInput();
    return ;
  } 
 </m:if>

 //alert("shid="+shid)
 //if ( shid.indexOf("LV") > -1 ) return ;

 tblordrow.style.backgroundColor="yellow"

 //alert("nextst="+TxtStNext(stid))
 if (CD(txt1).indexOf("-C")>-1 )
  { GetTblOrd().rows[NstTb+1].style.backgroundColor="yellow" }
  //alert("Comment")
  SetScrY()
  EditComment(stid)
}


function ClickDiscSt(stid) // --- if click on discount
{
 var prm="w4hzord.ClickDiscSt0"
 var a=parent.tfr.location.href
 //alert("a="+a)
 if ( a !== null && a !== undefined )
 {
  if ( a.indexOf("w4opt.jsp") > -1 )
  {
   MsgI("EXITMISCOPTION")
   return
  }
 }

 //alert("stid="+stid)

 var nomod=NoEditModRes(stid)
 //alert("nomod="+nomod)

 if (+nomod >1 ) return ; // -- DELETED

 var tblordrow=GetId(stid)

 if ( tblordrow == null || tblordrow == undefined ) return ;

 GetId(stid+"disc").style.border="2px solid red"

 var Nst=stid.substr(3)
 var prm="w4hzord.ClickDiscSt;"+Nst
 //alert("prm="+prm)
 a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("SHIDH",PRM) W 1' varName='PRM' varValue='prm' />
 
 if ( parent.bot == null || parent.bot == undefined ) return

 parent.bot.Misc()
}

function EditRowOrd(Ns)  // -- edit or del
{
  //alert("EditRowOrd.Ns="+Ns) 
  if (NoEd())
  {
    MustTerminateInput()
    return
  }

  SetNoEd()
  //alert("EditRowOrd")
  SetScrY()
 
  <m:if expr='$L($G(%ARG("SHID")))' >
    alert("You don't terminate previous edit !")
    return;
  </m:if>

  var t=GetTblOrd() ;
  if ( t == undefined || t == null ) return;

  var prm,i ;
  var Nst1;
  var NsEl=GetId(Ns) 

  if ( NsEl== null || NsEl == undefined )
  {
    alert ("NsEl [ "+Ns+" ] undefined !")
    return
  }

  var NstTb=NsEl.rowIndex;

  //alert("NstTb="+NstTb)

  var nomod=NoMod(Ns)

  var code=Code(NstTb);
  var code1=Code(NstTb+1);
  var ezat=EzatUr(code)
  //alert("Lv="+Lv(NstTb))
 
  var ur=Ur()
  setCookie("BGUR"+GetJB(),ur,1)

  var multy='<m:out expr='+$$^W4MULTY' />'

  if ( Lv(NstTb) == 0 ) PrepEdit(Ns)

  var small='<m:out expr='$$^W4SMALL' />'

  if ( small == '1' ) // ---- iPode
  {
   if ( Lv(NstTb) == '0' && !nomod && !ezat )
   {
     DelRow(Ns)
     return
   } 
  }

  //alert ("nomod="+nomod)
  //alert("t="+t+"  Ns="+Ns+" NstTb="+NstTb+" ln="+t.rows.length+" lv="+Lv(NstTb))
 
  var tsf=Tsf(code)
  
  for ( i=1 ; i < t.rows.length ; i++ )
  {
    t.rows[i].style.backgroundColor=BasicColor(i)
  }

  t.rows[NstTb].style.backgroundColor="lightyellow"

  for (NstTb1=NstTb+1 ; NstTb1 < t.rows.length ; NstTb1++ )
  {
    if (Lv(NstTb1)== 0) break;
    t.rows[NstTb1].style.backgroundColor="lightyellow"
  }

  if (LvNext(NstTb)== 0 || NstTb+1 == t.rows.length || nomod || small == '1') // prost stroka or nomod or iPode
  {

    //alert("ezat="+ezat+"  tsf="+tsf+ " nomod="+nomod+"  multy="+multy ) 
    if ( !ezat && ( !tsf || nomod )  ) // ----   delete prost str   -----------
    {
      prm="w4hzord.EditRowOrd1"
      var a=<m:serverExec expr='D TMPSNEW^W4MENUBT W 1' varName='PRM' varValue='prm' />
      //parent.tfr.location.replace(to)

      if ( nomod )
       {
         DelRowOrd(Ns) // -- ud-e s zaprosami i sismoy
         //KillScrY()
         return;
       }

     setCookie("NEWLINES"+GetJB(),"",0) 

      <m:if expr='$$^W4SMALL' >
       AddMin(Ns)
       return
      </m:if>  

       DelYesNo(Ns)
       return

    } // -------------- end delete prost stroki
   
  }  // --- end prost stroki

 // ----------------- edit parit+ tosaf------------------------

 //alert("code1="+code1)

 if ( code1.indexOf("-C") >0 ) // --- if next line is comment - save it ^%W1PRM("CDCMNT")
  { 
   prm="w4hzord.EditRowOrd2;"+code1
   a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SVCMNT^W4HZORD(PRM) W 1' varName='PRM' varValue='prm' />
  }

 //alert('3')

 SetCur(Ns)

 if ( !AIN() )
 {
  //alert('4')
  OpenAddSrv(Ns,1)  // --- OPEN ADDONS
  //alert("code="+code+" Ezat="+Ezat(code) +" WindowWasOpened="+WindowWasOpened() )
 }
 //alert('5')
 ShowMenu(Ns) // -- perevysv
}


function QnDisable()
{
 var i,qnid,img;
 for ( i=1 ; i< 1000 ; i++ )
 {
  qnid=GetId("QNID"+i)
  if (qnid !== null && qnid !== undefined )
   { qnid.disabled = true }
 }
}


function QnEnable()
{
 var i,qnid;
 for ( i=1 ; i< 1000 ; i++ )
 {
  qnid=GetId("QNID"+i)
  if (qnid !== null && qnid !== undefined )
   { qnid.disabled = false }
 }
}

function ShowPizuim(ord)
{
  var hrf=self.location.href
  PutHrf("HREF-S",hrf)
  var to="w4pizuim.jsp?JB="+GetJB()+"&ORD="+ord+"&MIMUSH=1"

  self.location.replace(to)
} 

function ScrollDown(bot,getsum)
{
 if ( typeof getsum == 'undefined' ) getsum=GetSum()
 if ( typeof bot == 'undefined' ) bot=false
 //alert("ScrollDown.bot="+bot)

 var scry='<m:out expr='$G(%ARG("SCRY"))' />'
 if ( scry == '' ) scry='<m:out expr='$G(@$$^W4TMPORD@("SCRY"))' />'
 var nodown='<m:out expr='$G(%ARG("NODOWN"))' />'

 //alert("ScrollDown.scry="+scry+" bot="+bot)

 if ( scry !== '' && !bot)
 {
  //alert("scry="+scry)
  self.scrollTo(10,parseInt(scry)+30)
 }
 else if ( nodown !=='1' )
 {
  x=100
  var tb=document.getElementById("TblOrd")
  if ( tb !==null && tb !== undefined )
  {
   //alert('2')
   self.scrollTo(x,5000)
  }
 }
 else
 {
  //alert('3')
  SetScrollY("ORD")
 }


 ShowSum(getsum)

 return
} 

function InsertTbl(sh,txt)
{
 //alert("w4hzord.InsertTbl.txt="+txt)
 var t=GetId("TblOrd",POrd())
 var last=t.rows.length

 var tr=t.insertRow(last)
 tr.id="LV0"+sh

 var prm="w4gzord.InsertTbl;"+sh+"^1^"+txt
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$TDINS^W4HZORD(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' /> 
 a=Trim(a)

 var getsum=ParseTxt(a,"<>",2,2)
 a=ParseTxt(a,"<>",3,120)
 if ( a == "<PUSTO>" ) a=""
 //alert("w4hzord.InsertTbl.a="+a)
 tr.innerHTML=a

  ScrollDown(true,getsum) 
 //alert("scroll")
}

function ShowNewLines()
{ 
  var i,txt
  var prm="W4HZORD.ShowNewLines0"
  var jbfrom=<m:serverExec expr='W $$JBFROM^W4ZAG' varName='PRM' varValue='prm' />
  jbfrom=Trim(jbfrom)
  prm="W4HZORD.ShowNewLines;"+jbfrom
  //alert("ShowNewLines.prm="+prm)
/*
  var ain=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$^W4AIN' varName='PRM' varValue='prm' />
  ain=Trim(ain) 
  if ( ain !== window["ainold"] )
  {
    window["ainold"]=ain
    var hrf=self.location.href
    self.location.replace(hrf)
    return
  }
*/

  var dif=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DIF^W4ZAG(PRM)' varName='PRM' varValue='prm' />
  dif=Trim(dif)
  var last=ParseTxt(dif,":",1,1)
  var lastprev=ParseTxt(dif,":",2,2)
  //alert("ShowNewLines.last="+last+"  lastprev="+lastprev+" JB="+GetJB())

  if ( +last < +lastprev )
  {
    var prm="W4HZORD.ShowNewLines-reload"
    var a=<m:serverExec expr='D INIT^W4ZAG W 1' varName='PRM' varValue='prm' />
    self.location.reload()
    return
  } 

  if ( +last > +lastprev ) 
  {
   for ( i=+lastprev+1; i < (+last+1) ; i++ )
   {
     prm=i+""
     //alert("prm="+prm)
     txt=<m:serverExec expr='W $$TXT^W4ZAG(PRM)' varName='PRM' varValue='prm' />
     //alert("i="+i+"  txt="+txt)
     InsertTbl(i,txt)
   }
   self.scrollTo(10,10000)
  }

  t=setTimeout("ShowNewLines()",1000)
}

function EndOrdItemsRest()
{
 noIfrHide=0;
 var wd,hg
 wd=InnerWidth(self)
 hg=InnerHeight(self)
 
 var fr=document.getElementById("ifr")
 var prm=""
 var a=<m:serverExec expr='D PUT^%W1PRM("ORDEND",1) W 1' varName='PRM' varValue='prm' />

 var to="w4ordenr.jsp?JB="+GetJB()

 fr.src=to
 fr.style.left=(0.04*wd)+"px"
 fr.style.width=0.9*wd+"px"
 fr.style.height=0.9*hg+"px"
 fr.style.top=GetScrollY(self)+20

 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function OnLoad()
{
 //alert("zag=<m:out expr='$G(%ARG("ZAG"))'/>  JBFROM=<m:out expr='$G(%ARG("JBFROM"))' />")

 //alert("OnLoad")
 DelNoEd()

 <m:if expr='$G(%ARG("CHNORD"))'>
 FictIfr()
 </m:if>

 //alert("OnLoad-ShowSum")
 ShowSum()

 SaveTmpOrd1()

 <m:if expr='$$^W4MSD($$GETP^%W1PRM("NMB"))&($$DEFSD^W4HZTFR="")&(+$$GRITVW^W4PRM)&($$SOAD^W3HZMST(JB)="")&(+$$^W4AIN=0)&(+$$^W6=0)&(+$$^W4ZAG=0)'>
  Soadim()
 </m:if>

 var prm="w4hzord.OnLoad"
 var a=<m:serverExec expr='W $$GET^%W1PRM("FIRSTNEW")' varName='PRM' varValue='prm' />
 //alert("FIRSTNEW="+a)
 a=Trim(a)
 if ( a=='1') 
 {
  var pbot=parent.bot
  if ( pbot !== null && pbot !== undefined )
  {
    //alert("botref="+pbot.location.href)
    pbot.location.reload()
    var prm="w4hzord.OnLoad"
    var a=<m:serverExec expr='D KILL^%W1PRM("FIRSTNEW") W 1' varName='PRM' varValue='prm' />
  }
 }
 //alert('2')
 setCookie("ORDDOWN"+GetJB(),"",0)
 
 var aidflt=getCookie("AIDFLT"+GetJB())
 //alert("w4hzord.onLoad.aidflt="+aidflt)
 if ( aidflt !== null && aidflt !== undefined && aidflt !== "" )
 {
   setCookie("AIDFLT"+GetJB(),"",0) 
   <m:if expr='$$EDAIDFLT^W4PRM!$$GETP^%W1PRM("DFLTERR")' >
   var prm="w4hzord.OnLoad"
   var a=<m:serverExec expr='D KILL^%W1PRM("DFLTERR") W 1' varName='PRM' varValue='prm' /> 
   aidflt="0"+aidflt
   EditRowOrd("LV"+aidflt)
   </m:if>
 } 

 <m:if expr='$G(%ARG("ZAG"))' >
  ShowNewLines()
  self.scrollTo(10,10000)
 </m:if>

 var itel=GetId("itemcode",PBot())
 if ( itel !== null && itel !== undefined ) itel.style.visibility="visible"
 var windowtop = window.top
 if ( windowtop["scrollord"] !== "NO" )
 {
   self.scrollTo(10,10000)
 }
  delete windowtop["scrollord"]
}

</script>
</head>

<body onLoad="OnLoad()"
 <m:if expr='+$$SUPER^W3PRM=0'>
 style="height:<m:out expr='$S($G(%ARG("ZAG")):100,1:96)'/>%;overflow-x:hidden" 
 </m:if>

 <m:if expr='$$SUPER^W3PRM'>
 style="overlow-x:hidden;width:96%;height:<m:out expr='$S($G(%ARG("ZAG")):100,1:96)' />%;<m:out expr='$$GRAD^W3CSM("#E0CFB5","#FFFFFF")' />"
 </m:if>
>

<script>
 //DelNoEd()
</script>

<div id="maindiv"
>
<m:exec expr="D ^W4HZORD($G(TXT)) K TXT" />
</div>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifrcmnt" class="ifr"></iframe>
<iframe name="cwindow" id="ifrend" class="ifr"></iframe>
<iframe name="cwindow" id="ifrtsf" class="ifr"></iframe>

</m:session>
</body>
</html>

