<%@ include file="w4askpsw.jsp" %>
<%@ include file="w4itcard.jsp" %>

<m:exec expr="D FORMAT^%W1JS" />

function JB()
{
 var jb='<m:out expr='+$G(JB)' />' ;
 return +jb ;
}

function PHd()
{ 
  var wnd=parent.hd
  if ( wnd==null || wnd== undefined ) wnd=parent.parent.hd
  if ( wnd==null || wnd== undefined ) wnd=parent.parent.parent.hd
  return wnd
}

function PTfr()
{
 var ptfr=parent.tfr
 if (ptfr == null || ptfr == undefined) { ptfr=parent.parent.tfr }
 if (ptfr == null || ptfr == undefined) { ptfr=parent.parent.parent.tfr }
 return ptfr
}

function PBot()
{ 
  var wnd=parent.bot
  if ( wnd==null || wnd== undefined ) wnd=parent.parent.bot
  if ( wnd==null || wnd== undefined ) wnd=parent.parent.parent.bot
  return wnd
}

function POrd()
{
 var pord=parent.ord
 if (pord == null || pord == undefined) { pord=parent.parent.ord }
 if (pord == null || pord == undefined) { pord=parent.parent.parent.ord }
 return pord
}

function SugSh(sh)
{
  var prm="w4proc.SugSh;"+sh
  var sugsh=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SUGL1^W4L(PRM)' varName='PRM' varValue='prm'/>
  sugsh=Trim(sugsh)
  if ( sugsh.indexOf("UNDEF") > -1) { sugsh="" }
  return sugsh
}

function HnhSh(sh)
{
  var prm="w4proc.SugSh;"+sh
  var hnhsh=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$AH^W4L(PRM)' varName='PRM' varValue='prm'/>
  hnhsh=Trim(hnhsh)
  return hnhsh
}

function Cdkv()
{
  var prm="w4proc.Cdkv"
  var cdkv=<m:serverExec expr='W $$GETP^%W1PRM("CDKV")' varName='PRM' varValue='prm'/>
  cdkv=Trim(cdkv)
  if ( cdkv.indexOf("UNDEF") > -1) { cdkv="" }
  return cdkv
}

function CD(txt)
{
  var cd=ParseTxt(txt,"~",2,2)
  return cd
}

function OneGr()
{
 var prm="w4hztfr.Onegr"
 var a=<m:serverExec expr='W $$ONEGR^W4MENU' varName='PRM' varValue='prm' />
 a=Trim(a) 
 return a
}

function AIOrd()
{
 var prm="w4proc.AIOrd"
 var a=<m:serverExec expr='W $G(@$$^W4TMPORD@(1))?1"0~A".E' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("AIORD="+a)
 if ( a== '1' ) return true
 return false 
}

function ItemNotExist(cd)
{
 var prm="w4proc.ItemNotExist;"+cd
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$NOTEX^W4P(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a== '1' ) return true
 return false 
}

function IsWeight(cd)
{
 var prm="w4proc.ItemIsWeight;"+cd
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$MSK^W4P(PRM)&$$MSK^W4POSPRM' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a== '1' ) return true
 return false 
}

function IsPizza(cd)
{
 var prm="w4proc.IsPizza;"+cd
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$^W4PIZZA(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 return +a 
}

function W4ItemColor(cd,kind)
{
 var prm="w4proc.BgItemColor;"+cd+";"+kind
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N KIND,CD S CD=$P(PRM,";"),KIND=$P(PRM,";",2) N A S A="" S:KIND="BG" A=$$BGIT^W4P(CD) S:KIND="FG" A=$$FGIT^W4P(CD) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a == '<PUSTO>' ) a=""
 return a 
}

function OneSet()
{
  var prm="w4proc.OneSet"
  var a=<m:serverExec expr='W $$ONESET^W4HZTSF' varName='PRM' varValue='prm'/>
  a=Trim(a)
  return a
}

function AllSetChoiced()
{
  var prm="w4proc.OneSet"
  var a=<m:serverExec expr='W $$ALLSETS^W4HZTSF' varName='PRM' varValue='prm'/>
  a=Trim(a) 
  if ( a == '1' ) return true
  return false
}

function Ur()
{
  var prm="w4proc.Ur"
  var a=<m:serverExec expr='N A S A=$$UR^W4MENU S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  a=Trim(a)
  if (a == '<PUSTO>' ) a = ' '
  return a
}

function UrMenu()
{
  var prm="w4proc.UrMenu"
  var a=<m:serverExec expr='W +$$GETP^%W1PRM("URMENU")' varName='PRM' varValue='prm' />
  a=Trim(a)
  return a
}

function UrComment(ur)
{
 if (typeof(ur) == 'undefined' ) {ur="";}
 ur=ur+""
 if ( ur.indexOf("C")> -1 ) return true ;
 return false;
}

function NewAI()
{
  return true
}

function IsStPar0()
{
 var prm="w4proc.StPar0"
 var ain=<m:serverExec expr='W $$ISST0^W4AIN($$GETP^%W1PRM("STPAR0"))' varName='PRM' varValue='prm' />
 ain=Trim(ain)
 if ( +ain == 1 ) return true
 return false
}

function AIN()
{
 var Super=getCookie("SUPER"+GetJB())
 if ( Super !== null && Super !== undefined )
 {
  if ( Super == '1' ) return false
 }

 var prm="w4proc.AIN"
 var ain=<m:serverExec expr='W $$^W4AIN' varName='PRM' varValue='prm' />
 ain=Trim(ain)
 if ( +ain == 1 ) return true
 return false
}

function VarPrice(cd)
{
 if ( AIN() ) return false

 <m:if expr='$$^W4ASKPRC' >
  return true
 </m:if>

 var prm="w4proc.VarPrice;"+cd 
 var prcvar=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PRCVAR^W4P(PRM)' varName='PRM' varValue='prm' /> 
 prcvar=Trim(prcvar)
 if ( prcvar == '1' ) return true

 return false
}

function ShId()
{
 var prm="w4proc.ShId"
 var shid=<m:serverExec expr='S A=$$GETP^%W1PRM("SHID") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 shid=Trim(shid)
 if ( shid == '<PUSTO>' ) shid = ' '
 if ( shid.indexOf("<UNDEF") > 0 ) shid=""
 return shid
}

function ShId0()
{
 var prm="w4proc.ShId"
 var shid=<m:serverExec expr='S A=$$GETP^%W1PRM("SHID0") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 shid=Trim(shid)
 if ( shid == '<PUSTO>' ) shid = ' '
 if ( shid.indexOf("<UNDEF") > 0 ) shid=""
 return shid
}


function ShId4()
{
 var prm="w4proc.ShId4"
 var shid4=<m:serverExec expr='S A=$$GETP^%W1PRM("SHID4") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 shid4=Trim(shid4)
 if ( shid4 == '<PUSTO>' ) shid4 = ' '
 if ( shid4.indexOf("<UNDEF") > 0 ) shid4=""
 return shid4
}

function StPar(param)
{ 
 var prm="w4proc.StPar"
 var a=<m:serverExec expr='S A=$$GETP^%W1PRM("STPAR") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a.indexOf("<UNDEF") > -1 ) { a="" }
 if ( a.indexOf("<PUSTO") > -1 ) { a="" }
 if ( param == "CD" ) { a=ParseTxt(a,"~",2,2) }
 if ( param == "QN" ) { a=ParseTxt(a,"~",5,5) }

 if ( param == "PIZZA" )
 {
  var nm=ParseTxt(a,"~",3,3)
  if ( nm.indexOf("()") > -1 || nm.indexOf("[]")>-1 ) a=true
  else { a=false }
 } 
 return a
}

function StPar0(param)
{ 
 if ( typeof param == "undefined" ) param=""

 var prm="w4proc.StPar0"
 var a=<m:serverExec expr='S A=$$GETP^%W1PRM("STPAR0") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a.indexOf("<UNDEF") > 0 ) { a="" }
 if ( a.indexOf("<PUSTO") > 0 ) { a="" }
 
 if ( param == "CD" ) { a=ParseTxt(a,"~",2,2) }
 if ( param == "QN" ) { a=ParseTxt(a,"~",5,5) }

 return a
}

function TxtSt(stid)
{
 //alert("TxtSt.stid="+stid)
 var prm="w4proc.TxtSt;"+stid
 var a=<m:serverExec expr='N A S STID=$$^W4PRMSRV(PRM) S A=$$^W4CLWTXT($$TXT^W4HZORD(STID)) S:A=""!(A=" ") A="NOK" W A' varName='PRM' varValue='prm' />
 //alert("TxtSt.a="+a)
 a=Trim(a)
 //alert("TxtSt.a1="+a)
 if ( a == "NOK" || a == " ") { a="" }
 return a
}

function TxtStNext(stid)
{
 var prm="w4proc.TxtStNext;"+stid
 var a=<m:serverExec expr='N A,STID S STID=$$^W4PRMSRV(PRM) S A=$$^W4CLWTXT($$TXTNEXT^W4HZORD(STID)) S:A?.P A="NOK" W A' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a == "NOK" || a == " ") { a="" }
 return a
}

function ParentItem(stid)
{
 var prm="w4proc.ParentItem;"+stid
 var a=<m:serverExec expr='N A,STID S STID=$$^W4PRMSRV(PRM) S A=$$PARENT^W4HZORD(STID) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a == '<PUSTO>' ) a = ' '
 return a
}

function CodeNs(stid)
{
 return CD(TxtSt(stid))
}

function NoMulty(cd)
{
 <m:if expr='+$$^W4MULTY=0' >
  if ( Ezat(cd) || AIN() ) return true
 </m:if>
 return false
}


function Ezh(cd)
{
 var prm="w4proc.Ezh;"+cd
 var ezh=<m:serverExec expr='N CD S CD=$$^W4PRMSRV(PRM) W $$D^W4EZH(CD)' varName='PRM' varValue='prm' />
 ezh=Trim(ezh)
 if ( isNaN(ezh) ) return false 
 if (+ezh > 0) return true
 return false
}

function EzhMust(cd)
{
 var prm="w4proc.EzhMust;"+cd
 var ezh=<m:serverExec expr='N CD S CD=$$^W4PRMSRV(PRM) W $$MUST^W4EZH(CD)' varName='PRM' varValue='prm' />
 ezh=Trim(ezh)
 if ( isNaN(ezh) ) return false 
 if (+ezh > 0) return true
 return false
}

function Ezat(cd)
{
 var prm="w4proc.Ezat;"+cd
 var ezat=<m:serverExec expr='N CD S CD=$$^W4PRMSRV(PRM) W $$^W4EZAT(CD)' varName='PRM' varValue='prm' />
 ezat=Trim(ezat)
 if (ezat == '1') return true
 return false
}

function EzatUr(cd)
{
 var prm="w4proc.Ezat;"+cd
 var ezat=<m:serverExec expr='N CD S CD=$$^W4PRMSRV(PRM) W $$^W4EZAT(CD)&($$UR^W4MENU<4)' varName='PRM' varValue='prm' />
 ezat=Trim(ezat)
 if (ezat == '1') return true
 return false
}

function NoTsfUr(cd)
{
 var prm="w4proc.Tsf;"+cd
 var notsf=<m:serverExec expr='N CD S CD=$$^W4PRMSRV(PRM) W $$^W4EZAT(CD)&($$UR^W4MENU>3)!($$^W4TSF(CD)=0)' varName='PRM' varValue='prm' />
 notsf=Trim(notsf)
 if (notsf == '1') return true
 return false
}

function EzatNewAI(cd)
{
 var prm="w4proc.Ezat;"+cd
 var ezat=<m:serverExec expr='N CD S CD=$$^W4PRMSRV(PRM) W $$^W4EZAT(CD)&$$NEWAI^W4PRM' varName='PRM' varValue='prm' />
 ezat=Trim(ezat)
 if (ezat == '1') return true
 return false
}

function EzatStPar()
{
 var prm="w4proc.EzatStPar;"
 var ezat=<m:serverExec expr='W $$STPAR^W4EZAT' varName='PRM' varValue='prm' />
 ezat=Trim(ezat)
 if (ezat == '1') return true
 return false
}

function NoInpEzatStPar()
{
  if ( !EzatStPar() ) return true

  <m:if expr='$G(%ARG("SHID"))=""'>
   return false
  </m:if>

  return true
}

function Tsf(cd)
{
  if ( typeof cd == 'undefined' ) cd="" 
  if ( cd == "" ) return false 

  <m:if expr='$$^W6&($G(@$$^W4PRM@("W6NOADD")))'>
   return false
  </m:if>

  var prm="w4proc.Tsf;"+cd
  var tsf=<m:serverExec expr='N CD S CD=$$^W4PRMSRV(PRM) W $$TSF^W4HZPRTN(CD)' varName='PRM' varValue='prm' />
  tsf=Trim(tsf) 
  if ( +tsf > 0) return true
  return false
}

function TsfNs(Ns)
{
 var txt=TxtSt(Ns)
 //alert("TsfNs.txt="+txt)
 if ( txt == "" ) return 0
 var cd=CD(txt)
 //alert("TsfNs.cd="+cd)
 if (cd == "" ) return 0
 return Tsf(cd)
}

function DelimGr(cd)
{
  var prm="w4proc.DelimGr;"+cd
  var dlm=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DELIM^W4P(PRM)' varName='PRM' varValue='prm'/>
  dlm=Trim(dlm)
  //alert("w4proc.DelimGr.dlm="+dlm)
  if ( dlm == '1' ) return true
  return false
}

function AskTime(prm)
{
  var pord=POrd()
  if (parseInt(prm) < 1 ) return
  if ( pord == null || pord == undefined ) return
  //alert("AskTime.pord.href="+pord.location.href)
  var to="w4pzltm.jsp?JB="+GetJB()+"&W4SBM="+prm
  //alert("w4proc.AskTime.to="+to)

  CallIfr(to,"ifr",pord,"10","70%","40%","15%","20%","1")
}

function NoMod(Ns) // -- check if item was printed
{
 //alert("w4hzord: Ns="+Ns)
 var prm="w4hzgord.NoMod;"+Ns
 var nomod=<m:serverExec expr='N NS,NST S NS=$$^W4PRMSRV(PRM),NST=+$$FINDSH^W4HZORD(NS) W $$NOMOD^W4HZORD(NST)' varName='PRM' varValue='prm' />
 nomod=Trim(nomod)
 if ( +nomod > 0) return true;
 return false;
}

function IsAddOpen(Ns)
{
  if ( TsfNs(Ns) == 0 ) return -1

  var prm="w4proc.IsAddOpen;"+Ns
  var a=<m:serverExec expr='N NS,SH,A S A=-1 S NS=$$^W4PRMSRV(PRM) S SH=$$FINDSH^W4HZORD(NS) S:SH A=$$OPENADD^W4HZORD(SH) W A' varName='PRM' varValue='prm' />
  a=Trim(a)
  return a
}

function NstOrd(Ns)
{
  var prm="w4proc.NstOrd;"+Ns
  var a=<m:serverExec expr='N NS,SH,A S A=-1 S NS=$$^W4PRMSRV(PRM) S SH=$$FINDSH^W4HZORD(NS) W +SH' varName='PRM' varValue='prm' />
  a=Trim(a)
  return a
}

function Nmb()
{
 var nmb="<m:out expr='$$GETP^%W1PRM("NMB")' />"
 return nmb
}


function KillScrY()
{
 var scry="w4proc.KillScrY"
 var a=<m:serverExec expr='K @$$^W4TMPORD@("SCRY") W 1' varName='SCRY' varValue='scry' />
}

function RestUr()
{
 var prm="w4proc.RestUr;"
 var ur=<m:serverExec expr='D RESTUR^W4SCASK W $$UR^W4MENU' varName='PRM' varValue='prm' />
 ur=Trim(ur)
 //alert("RestUr="+ur)
 return ur
}

function ShowPage()
{
 var prm="w4proc.ShowPage"
 var a=Ur()
 //alert("a="+a)
 if (a.indexOf("C")>-1) // ------------- comments
  {
    var tocmnt=<m:serverExec expr='W $$GETP^%W1PRM("TOCMNT")' varName='PRM' varValue='prm' />
    if (tocmnt.indexOf("w4cmnt")<0) return;
    tocmnt=tocmnt.replace(/%26/g,"&")
    //alert("tocmnt="+tocmnt)
    ShowCmntPage(ClWeb(tocmnt))
    return
  }

 // -------------  no comments
 if ( parent.tfr !== null && parent.tfr !== undefined )
 {
  var to=HrefWithoutFirst(parent.tfr)
  var toe=escape(to)
  if ( toe.indexOf("SRCH")>-1)
  { 
   to=ParseTxt(to,"&SRCH",1,1)+"&CDKV="+Cdkv()
  }
  //alert("to="+to) 
  parent.tfr.location.replace(to) // --- rest old page
 }
}

function TblGrItHidden()
{
  var tbl=GetId("TblGrIt",parent)
  if ( tbl == null || tbl == undefined ) return
  tbl.style.visibility="hidden" 
}

function RestTblGrIt()
{
  var tbl=GetId("TblGrIt",parent)
  if ( tbl == null || tbl == undefined ) return
  tbl.style.visibility="visible" 
}

function OpenAddWindow(to)
{ 
   TblGrItHidden()
   var prm="w1prcg.OpenAddWindow"
   //alert("OpenAddWindow.PUT2")
   var a=<m:serverExec expr='D PUT^%W1PRM("OPNWND",1) D INITUR^W4MENU(3) W 1' varName='PRM' varValue='prm' />
   //var wnd=window.top.tfr
   var wnd=parent.parent.tfr
   //alert("OpenAddWindow.to="+to+"  wnd="+wnd+"  wnd.ref="+wnd.location.href) 
   var noscroll='0'
   //if ( to.indexOf("w4cmnt.jsp") > -1 ) noscroll = '1'

   CallIfr(to,"ifrtsf",wnd,100,"100%","100%","0%","0%",noscroll) // WAS ifrtsf

   //var ifr=self.document.getElementsByName("ifrtsf")[0]
}

function ShowCmnt(jb,txt,shid) // shid - ID of main item; txt - edit string
{
 //alert("w4proc.ShowCmnt: txt="+txt+" shid="+shid)
 var ptfr=self 
 //alert("w4proc.ShowCmnt.WindowWasOpened="+WindowWasOpened() )

 if ( !WindowWasOpened() )
 { 
  var hrf=self.location.href
  if ( hrf.indexOf("w4hzprtn.jsp") > -1 )
  {
   <m:if expr='+$$GRITVW^W4PRM=0'>
    ptfr=parent.tfr
   </m:if>

   <m:if expr='+$$GRITVW^W4PRM'>
    ptfr=parent.parent.tfr
   </m:if>
  }

  if ( hrf.indexOf("w4hzord.jsp") > -1 )
  {
    ptfr=parent.tfr
  }
 } // -- !WindowWasOpened
 else
 {
  ptfr=self
 }

 var prm="w4menuhd.ShowCmnt;"+txt
 if (typeof shid == 'undefined' ) shid=''

 var a=<m:serverExec expr='N TXT S TXT=$$^W4PRMSRV(PRM) N UR S UR=$$UR^W4MENU S:UR?1N.N UR=UR_"C" D INITUR^W4MENU(UR) D PUT^%W1PRM($S(UR>2:"STPAR4",1:"STPAR"),TXT) W 1' varName='PRM' varValue='prm' />

 var prm="w4proc.ShowCmnt;"+shid+";"+txt
 //alert("prm="+prm)
 var nomod=<m:serverExec expr='N TXT S TXT=$$^W4PRMSRV(PRM) W $$NOMODADD^W4HZORD(TXT)' varName='PRM' varValue='prm' />
 nomod=Trim(nomod)

 if ( nomod == '1' )
 {
  MsgA("ABOUTCHANGESAY2KITCHEN") 
 }
 //alert("nomod="+nomod)

 PutHrf("TOOLD",HrefWithoutFirst(ptfr))

 var txtto=txt.replace(/\%/g,"$1$")
 txtto=ClWeb(txtto)

 var to="w4cmnt.jsp?JB=<m:out expr='$G(JB)' />&TXT="+escape(txtto)+"&SHID="+shid+"&FIRST=1"

 PutHrf("TOCMNT",to)

 var cd=CD(txt)
 var small="<m:out expr='+$$^W4SMALL' />"

 var ezh=Ezh(cd)
 //alert("w4proc.ShowCmnt.ezh="+ezh)

 if ( ezh )
 {
   ShowCmntPage(to)
   //alert("ShowCmnt.ur="+Ur())
   ShowBottom(jb,"NOFUNC")
   return
 }

 //if ( small == '1' ) return 

  var cmnt=""
  if ( shid.length >0 && ParseTxt(txt,"~",1,1) == '0' )
  {
   var txt1=TxtStNext(shid)
   var cd1=CD(txt1)
   if (cd1.indexOf("-C") > -1)
    { cmnt= ParseTxt(txt1,"~",3,3) }
  }

  if ( shid.length >0 && ParseTxt(txt,"~",1,1) > 0 )
  {
   prm="w4proc.ShowCmnt3;"+shid+";"+txt
   cmnt=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$FINDCMNT^W4HZTSF(PRM)' varName='PRM' varValue='prm' />
   //alert("cmnt= "+cmnt)
   if ( cmnt == "NOK" ) { cmnt="" }
  }

  if ( shid.length == 0 && ParseTxt(txt,"~",1,1) > 0 )
  {
   prm="w4proc.ShowCmnt4;"+txt
   cmnt=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$FNDCMNT3^W4HZTSF(PRM,$$UR^W4MENU)' varName='PRM' varValue='prm' />
   //alert("cmnt= "+cmnt)
   if ( cmnt == "NOK" ) { cmnt="" }
  }

   var to="w4abc.jsp?JB="+jb+"&TXT="+ClWeb(txt)+"&SHID="+shid+"&VL="+ClWeb(cmnt)+"&FIRST=1"
   //alert("to="+to)

   ptfr.location.replace(to)
}


function ShowCmntPage(to)
{
 //alert("ShowCmntPage. to="+to +" Ur="+Ur() )

 //alert("NoInpEzatStPar="+ NoInpEzatStPar() )

 if ( PossibleOpenWindow() && ( !EzatStPar() || to.indexOf("&SHID=LV")>0 ) )
 { 
  if ( parseInt(Ur()) < 3 )
  {
   //alert("ShowCmntPage.OpenAddWindow")
   OpenAddWindow(to)
   return
  }
 }

 var ptfr=parent.tfr

 <m:if expr='+$$GRITVW^W4PRM'> 
  var hrf=self.location.href
  //alert("ShowCmntPage.hrf="+hrf)
  if ( hrf.indexOf("w4hzprtn.jsp")>-1 )
  { 
   ptfr=parent.parent.tfr
   ptfr.location.replace(to)
   return
  }

  if ( hrf.indexOf("w4hzord.jsp")>-1 )
  { 
   ptfr=parent.tfr
   ptfr.location.replace(to)
   return
  }

 </m:if>

 if ( ptfr !==null && ptfr !== undefined ) ptfr=parent.tfr.tfr
 if ( ptfr == null || ptfr == undefined ) ptfr=parent.tfr

 if ( WindowWasOpened() )
 {
  var hrf=HrefWithoutFirst(self)
  PutHrf("HRFTFR",hrf)
  ptfr=self
 }

 //alert("ShowCmntPage.ptfr="+ptfr) 
 if ( ptfr == null || ptfr == undefined ) return

 var fr=ptfr.document.getElementById("ifrcmnt")

 fr.style.left="28%"
 if ( AIN() ) fr.style.left="2%"
 
 fr.style.width="360px"
 fr.style.height="525px"
 fr.style.top="3px"

 <m:if expr='$$^W4SMALL'>
  fr.style.left="15%"
  fr.style.width="70%"
  fr.style.top="5%"
  fr.style.height="90%"
 </m:if>

 <m:if expr='$$^W4TABLET'>
  fr.style.left="25%"
  fr.style.width="50%"
  fr.style.top="10%"
  fr.style.height="80%"
 </m:if>

 fr.style.backgroundColor="white"
 //alert("ShowCmntPage: to="+to)
 self.scrollTo(0,0)
 fr.src=to
 fr.style.visibility="visible"
} 

function ShowBottom(jb,param)
{
  if ( typeof jb == 'undefined' ) { jb=GetJB(); }
  if ( jb == "" ) { jb=GetJB(); }
  if ( jb == 0 ) { jb=GetJB(); }
  if ( isNaN(jb) ) { jb = GetJB() } 
  //alert("hrf="+self.location.href)
  var pbot=parent.bot
  if ( pbot == null || pbot == undefined )
  {
    pbot=parent.parent.bot
  }
  if ( pbot == null || pbot == undefined )
  {
    pbot=parent.parent.parent.bot
  }

  //alert("pbot="+pbot)
  if ( pbot == null || pbot == undefined ) return

  //alert("ShowBottom: jb="+jb)
  if ( typeof param == 'undefined' ) { param=""; }

  var to="w4menubt.jsp?JB="+jb+"&W6=<m:out expr='$$^W6ARG' />" ;
  if ( param == "NOFUNC" ) { to=to+"&NOFUNC=1"; }
  
  pbot.location.replace(to) ;
}


function AskCustNumber(nomust)
{
  if ( typeof nomust == 'undefined' ) nomust=""

  //-- TAW : SOAD=1, IF ^P1PRM("LKHN") ASK CUSTOMNUMBER
  <m:if expr='$D(^[$$^W3MAIN]TMPORD(JB,1))=0&$$^W4MSD($$GETP^%W1PRM("NMB"))' >
   <m:if expr='$$ASKCUST^W4SUGS(+$$GETP^%W1PRM("NMB"))' >
    var to="CustomerNumber('"+nomust+"')"
    //alert("AskCustNumber.to="+to)
    setTimeout(to,100)
   </m:if>
  </m:if>
}

function CustomerNumber(nomust)
{
 if ( typeof nomust == 'undefined' ) nomust=""
 ProcDelay()
 noIfrHide=0;

 var fr=document.getElementById("ifr")

 <m:if expr='+$$GRITVW^W4PRM'>
 var pord=POrd()

 if ( pord !== null && pord !== undefined )
 {
  fr=GetId("ifr",pord)
 }
 </m:if>
 var to="w4kb.jsp?JB=<m:out expr='$G(JB)' />&HEAD=CUSTOMNUMBER&VL=&MAXL=11"
 to=to+"&NOMUST="+nomust
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="20%"
 fr.style.width="60%"
 var b=navigator.appName;
 fr.style.height="90%"
 fr.style.top="5%"

 <m:if expr='+$$GRITVW^W4PRM'>
 fr.style.top=20+GetScrollY(pord)
 fr.style.height="85%"
 </m:if>

 if ( Tablet() )
 {
  fr.style.height="98%"
  if ( +TabletValue() == 2 ) 
  {
   fr.style.width="450px"
   fr.style.height="65%"
  }
  fr.style.top="10%"
 }

 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function AskPrice(pr,prc,win)
{
 if ( typeof pr == 'undefined' ) pr=""
 if ( typeof prc == 'undefined' ) prc=""
 if (  typeof win == 'undefined' ) win=self

 noIfrHide=0;
 var fr=GetId("ifr",win)

 var pord=POrd()
 fr=GetId("ifr",pord)

 var dl=15
 <m:if expr='$$SUPER^W3PRM'>
 dl=8
 </m:if>

 var to="w4kb.jsp?JB="+GetJB()+"&HEAD=ASKPRICE-"+pr+"&MAXL="+dl+"&PAD=14&WIDTH=90" //+"&CALC=2!"
 //alert("to="+to)
 if ( prc !=="" ) to=to+"&VL="+prc
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="130px"
 fr.style.width="350px"

 <m:if expr='+$$1024^W4WDSCR'>
  fr.style.left="35px"
 </m:if>

 fr.style.height="480px"
 fr.style.top=50+GetScrollY(pord)

 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function FirstItGr()
{
 return '<m:out expr='$$FIRSTITGR^W4HZGMLZ' />'
 //return 5
}


function ColItGr()
{
 return '<m:out expr='$$COLITGR^W4HZGMLZ' />'
 //return 1
}


function EditComment(stid)
{
 //alert("w4proc.EditComment: stid="+stid)
 var jb=JB()
 var txt="";var txt1="" ;var cd=""

 if ( typeof stid == 'undefined' ) { stid='' }

 if ( stid.indexOf("LV") > -1 )
  {
   txt=TxtSt(stid)
   txt1=TxtStNext(stid)
   //alert("txt1="+txt1)
   cd=CD(txt)
   PutHrf("TOOLD",HrefWithoutFirst(parent.tfr))
  }
 
 var cd=CD(txt)

 var ezh=Ezh(cd)

 //alert("w4hzord.EditComment; ezh="+ezh)

 if (ezh )
  { ShowCmnt(jb,txt,stid);return; }

 if ( !ezh )
  {
    var cmnt=""
    var cd1=CD(txt1)
    if (cd1.indexOf("-C") > -1)
     { cmnt= ParseTxt(txt1,"~",3,3) }

    var to="w4abc.jsp?JB="+jb+"&TXT="+ClWeb(txt)+"&SHID="+stid+"&VL="+ClWeb(cmnt)+"&TAW=1&FIRST=1"
    var ptfr=parent.tfr
    if ( ptfr !== null && ptfr !== undefined )
    {
     PutHrf("HRFO",HrefWithoutFirst(ptfr))
     //alert("to="+to)
     ptfr.location.replace(to)
    }
  }
    
}

function BotReload(jb,prm,win)
{
 if (typeof jb == 'undefined' ) jb=GetJB()
 if ( jb =="" ) jb=GetJB()
 if ( jb ==0 ) jb=GetJB()

 if (typeof prm == 'undefined' ) prm=''
 if ( typeof win == 'undefined' ) win=parent

 var pbot=PBot() //win.bot

 if ( pbot == null || pbot == undefined ) return

 var to="w4menubt"

 <m:if expr='$$DLVWEB^W4DLVCSR'>
 to="w3menubt" 
 </m:if>

 //Sleep(".3")
 to=to+".jsp?JB="+jb+prm
 //alert("BotReload.to="+to)
 pbot.location.replace(to)
}

function HdReload()
{
 var phd=parent.hd
 if ( phd == null || phd == undefined ) phd=parent.parent.hd
 if ( phd == null || phd == undefined ) return

 phd.location.replace("w4menuhd.jsp?JB="+GetJB())
}

function OrdJsp()
{
 var to="w4hzord.jsp?JB="+GetJB()+"&TXT="
 var prm="w4proc.OrdJsp"
 var a=<m:serverExec expr='W $$OLDORD^W4PRM' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("ORDJSP.a="+a)
 if ( a !== '0' )
 {
   to="w3hzord.jsp?JB="+GetJB()+"&TXT=&W6=<m:out expr='$$^W6ARG' />"
 }
 return to 
}

function OrdReload(jb,ur)
{
  if ( typeof jb == 'undefined' ) jb = GetJB()
  if ( typeof ur == 'undefined' ) ur = Ur()

  var to=OrdJsp()
  if ( parseInt(ur) > 3 && !NewAI() ) { to=to+"&NOIMG=1" }

  var pord=POrd()

  //alert("w4proc.OrdReload.pord="+pord+"  to="+to+" pord.href="+pord.location.href)

  if ( pord !== null && pord !== undefined )
  { 
   //alert("ordreload.ur="+Ur())
   ShowBottom(jb)
   pord.location.replace(to)
   return
  }
} 

function OrderReload()
{
 var pord=POrd()
 if ( pord == null || pord == undefined ) return

 pord.location.replace(OrdJsp())
}

function TotOrder(ord)
{
 var prm="w4proc.TotOrd;"+ord
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$TOT^W4HZMST(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 return a
}

function ToKioskMenu(win)
{
  if ( typeof win == 'undefined' ) win=parent
  var prm="ToKioskMenu"
  var a=<m:serverExec expr='D PUT^%W1PRM("W6","TFR") W 1' varName='PRM' varValue='prm' />

  <m:if expr='+$$W6FRM^W4PRM=0'>
   var to="w6mnp.jsp?JB="+GetJB()+"&CDKV=<m:out expr='$$GETP^%W1PRM("CDKV")' />&FIRST=1"
  </m:if>

  <m:if expr='+$$W6FRM^W4PRM'>
   var to="w6mnp1.jsp?JB="+GetJB()+"&CDKV=<m:out expr='$$GETP^%W1PRM("CDKV")' />&FIRST=1"
  </m:if>

  //alert("w4proc.ToKioskMemu.to="+to)
  win.location.replace(to)
  return 
}

function ToKioskOrder(win)
{
  if ( typeof win == 'undefined' ) win=parent

  var prm="ToKioskOrder"
  var a=<m:serverExec expr='D PUT^%W1PRM("W6","ORD") W 1' varName='PRM' varValue='prm' />
  var to="w6mnp.jsp?JB="+GetJB()+"&FIRST=1"
  //alert("w4proc.ToKioskOrder.to="+to)
  win.location.replace(to)
  return 
}


function GetPrmOrd()
{
  var prm="w4proc.UrMenu"
  var a=<m:serverExec expr='W +$$GETP^%W1PRM("HZM")' varName='PRM' varValue='prm' />
  a=Trim(a)
  return Clear(a)
}

function GetRkvOrd(ord,rkv)
{
 var prm="w4proc.GetRkvOrd;"+ord+";"+rkv
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N ORD,RKV S ORD=$P(PRM,";",1),RKV=$P(PRM,";",2) X "W $$"_RKV_"^W4HZMST(ORD)"' varName='PRM' varValue='prm' />
 a=Trim(a)
 return a
}

function MsgC(msg,prm)
{
 if ( typeof prm == 'undefined' ) prm=""

 MsgI(msg,prm,"","","","","",2)
}

function ChkMinOrd()
{
 var prm="w4proc.ChkMinOrder" //---- check order minimum
 var a=<m:serverExec expr='W $$CHKMIN^W4MENUBT' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 if ( a.substr(0,3) == "ER:" )
 {
  var msger=ParseTxt(a,":",2,5)
  var prm=ParseTxt(msger,";",2,2)
  msger=ParseTxt(msger,";",1,1)
  
  var yes=confirm(Txt4Msg(msger,prm))
  return yes
 }

 return true
}

function SaveOrder()
{
 //alert("w4proc.SaveOrder")
 var prm="w4menubt.SaveOrder"
 //alert("w4proc.SaveOrder0")
 var a=<m:serverExec expr='W $$SAVE^W4MENUBT' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("w4proc.SaveOrder: a="+a)
 if ( !isNaN(a) )
 {
  if ( +a.substr(0,1) > 0 )
  {
   var bps=getCookie("BPS"+GetJB())
   if ( bps !== null && bps !== undefined )
   {
    if ( bps == '1' )
    {
     BeforePaySending() // -- was 'T' - 11/05/17
    }
    setCookie("BPS"+GetJB(),"",0)
   }
  }
 }
 return a
}

function SaveOrderError()
{ 
  var a=SaveOrder()
  //alert("w4proc.SaveOrderError.a="+a)
  if ( a.substr(0,3) == "ER:" )
  {
   var msger=ParseTxt(a,":",2,5)
   var prm=ParseTxt(msger,";",2,2)
   msger=ParseTxt(msger,";",1,1)
   MsgI(msger,prm)
   return true
  }

  if (a<1)
   {
    MsgI("ORDERSAVEERROR")
    Sleep(2)
    return true
   }
  return false
}

function GetSoad()
{
  var prm="w4proc.GetSoad"
  var a=<m:serverExec expr='W +$$SOAD^W3HZMST(JB)' varName='PRM' varValue='prm' />
  a=Trim(a)
  return a
}

function CurGrAI()
{
  var prm="w4proc.GetSoad"
  var a=<m:serverExec expr='W $$CURGRAI^W4HZAIN' varName='PRM' varValue='prm' />
  a=Trim(a)
  return a
}

function Scaner()
{
 <m:if expr='$$SCANER^W4HZTFR' >
  return true
 </m:if>
 return false
}

function FindCust(idsrch,idto,itra,padding,win,wd,hg,top)
{
 if ( typeof idto == 'undefined' ) idto=idsrch

 var gl="LKH"
 if ( idto.indexOf("^") > -1 )
 {
  gl=ParseTxt(idto,"^",2,2)
  idto=ParseTxt(idto,"^",1,1)
 }

 if ( typeof win == 'undefined' ) win=self

 if ( typeof padding == 'undefined' ) padding=5
 if (padding=="") padding=5

 if ( typeof itra == 'undefined' ) itra=0
 if (itra=="") itra=0

 if ( typeof wd == 'undefined' ) wd=380
 if (wd=="") wd=380
 if ( typeof hg == 'undefined' ) hg=650
 if (hg=="") hg=650
 if ( typeof top == 'undefined' ) top=70
 if (top=="") top=70

 wd=wd+"";hg=hg+"";top=top+"";

 if (wd.indexOf("%") == -1 && wd.indexOf("px")== -1 ) wd=wd+"px" 
 if (hg.indexOf("%") == -1 && hg.indexOf("px")== -1 ) hg=hg+"px" 
 if (top.indexOf("%") == -1 && top.indexOf("px")== -1 ) top=top+"px" 

 noIfrHide=0;
 var elv=GetVl(idsrch)

 var fr=document.getElementById("ifr")

 var to="w4find.jsp?JB="+GetJB()+"&FIND="+ClWeb(U2L(elv))
 to=to+"&ID="+idto+"&GL="+gl+"&PADDING="+padding+"&ITRA="+itra
 to=to+"&NOADDR=1"

 //alert("to="+to) 
 fr.src=to
 fr.style.left=(InnerWidth(self)-wd)/2
 fr.style.width=wd
 fr.style.height=hg
 fr.style.top=top

 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function ToMnSmall(first,show)
{
 var to="w4mnsmall.jsp?JB="+GetJB()+"&FIRST="+first+"&SMALLSHOW="+show
 return to
}

function PutLkhnTmpord(vl)
{
 var prm="w4proc.PutLkhnTmpord;"+vl
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUTLKHN^W3HZMST(JB,PRM) W 1' varName='PRM' varValue='prm' />
 var pord=POrd()
 if ( pord==null || pord==undefined ) return
 //pord.ShowSum() 
 pord.location.reload()
 BotReload()
}

function w4procToAI()
{
 var prm="w4procToAI"
 var toai=<m:serverExec expr='W $$TOAI^W4HZTSF' varName='PRM' varValue='prm' />
 toai=Trim(toai)
 return toai
}

function MsgToAI(ptfr)
{
   var toai=w4procToAI()
   //alert("MsgToAI.toai="+toai+" ptdr="+ptfr)
   if ( ParseTxt(toai,";",1,1) == "1" )
   {
     setCookie("TOAIQNM"+GetJB(),"",0)
     var nm=ParseTxt(toai,";",2,2)
     var qnm=ParseTxt(toai,";",3,3)
     var to="w4kb.jsp?JB="+GetJB()+"&HEAD=!"+nm+"&MAXL=3&PLUSMIN=1:"+qnm+"&VL="+qnm+"&ASCITEM2LUNCH=1"
     CallIfr(to,"ifr",self,10,"80%","80%","10%","10%")

   }
}

function w4procQnAt(rkvl,pbot,pord,ptfr)
{
   var prm="w4proc.w4procQnAt;"+rkvl;
   //alert("prm="+prm)
   a=<m:serverExec expr='N STPAR S PRM=$$^W4PRMSRV(PRM) D KILL^%W1PRM("NOFUNC") D PUT^%W1PRM("QNAT",PRM) W $$QNAT^W4HZTSF(PRM)' varName='PRM' varValue='prm' />
   a=Trim(a)
   //alert("w4kb. a="+a)
   if ( pbot !== null && pbot!=undefined )
   {
     pbot.location.reload()
   }

  if ( RemaindError(a,ptfr,"&HD=QNAT") ) { return false }

  //alert("pord="+pord)
  if ( pord !== null && pord !== undefined )
  {
   var pordqn=pord.GetId("qnpar0")
   if (pordqn !== null && pordqn !== undefined )
   { 
    pordqn.innerHTML=rkvl
   }

   var pordtot=pord.GetId("totpar0")
   if (pordtot !== null && pordtot !== undefined )
   { 
     var mh=GetNumHTML("mhpar0",pord)
     //alert("mh="+mh) 
     pordtot.innerHTML=Format(+rkvl*mh,2)
     pord.ShowSum()
   }
   
   //MsgToAI(ptfr)

  }
  return true
}

function PayInit(vt) 
{
  var prm="w4menubt.TermOrd;"+vt
  var vl=<m:serverExec expr='N VT S VT=$$^W4PRMSRV(PRM) W $$INITVT^W4PAY(VT)' varName='PRM' varValue='prm' />
  vl=Trim(vl)
  //alert("PayInit.VL="+vl)
  if ( vl !== '1' )
  {
   MsgI(ParseTxt(vl,";",2,2))
   return
  }
}


function PosTaw()
{
 <m:if expr='+$$POS^W4MTAW=0'>
  return false
 </m:if>

 <m:if expr='+$$POS^W4MTAW'>
  return true
 </m:if>
}

function RestoranDesert()
{
 var prm="w4proc.RestoranDesert"
 var a=<m:serverExec expr='W $$^W4DESERT' varName='PRM' varValue='prm' />
 MsgI("MESSAGESENDED2RESTORAN")
}

function BeforePaySending(pr)
{
 if ( typeof pr == 'undefined' ) pr=""
 //alert("BeforePaySending.pr="+pr)

 <m:if expr='$$BSL^W4PRM'>
  var prm="w4proc.BeforePaySending;"+pr
  var usl=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^WBCHKSND(+$$GETP^%W1PRM("HZM"),PRM)' varName='PRM' varValue='prm' />
  usl=Trim(usl)
  //alert("w4proc.BeforePaySending.usl="+usl)
  if ( usl !== '1' ) return

  MsgI("SENDINGORDER2BL")
  prm="w4proc.BeforePaySending"
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$^WBSNDORD(+$$GETP^%W1PRM("HZM")) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  a=Trim(a)
  //alert("BeforePaySending.a="+a)
  if ( a !== '1' && a !== "<PUSTO>")
  {
   WbMsg(a)
   Sleep(1)
  }

  if ( a == '1' )
  {
   var po=POrd()
   if ( po !== null && po !== undefined )
   {
    po.location.reload()
    Sleep(1)
   }
  }
 </m:if>
}

function OrderHasParts(ord)
{ 
 if ( typeof ord == 'undefined' ) ord=""
 var prm="w4proc.OrderHasParts;"+ord
 var part=<m:serverExec expr='N HZM S HZM=+$$^W4PRMSRV(PRM),OK=0 S:(HZM=0) HZM=+$$GETP^%W1PRM("HZM") S:$D(@$$^W4ORD@(HZM,"PART"))>9 OK=1 W OK' varName='PRM' varValue='prm' />
 part=Trim(part)
 if ( part == '1' ) return true
 return false
}

function PartBill(ord)
{ 
 if ( typeof ord == 'undefined' ) ord=""
 var prm="w4proc.PartBill;"+ord
 var part=<m:serverExec expr='N HZM S HZM=+$$^W4PRMSRV(PRM) W $$^W4ISPART(HZM)' varName='PRM' varValue='prm' />
 part=Trim(part)
 if ( part == '1' ) return true
 return false
}

function LastPartBill(ord)
{ 
 if ( typeof ord == 'undefined' ) ord=""
 var prm="w4proc.LastPartBill;"+ord
 var part=<m:serverExec expr='N NOM S NOM=$$GETP^%W1PRM("HZMMAIN") S A=$S(NOM&($P(NOM,"-",2)=0):1,1:0) W A' varName='PRM' varValue='prm' />
 part=Trim(part)
 if ( part == '1' ) return true
 return false
}

function SetLastPartBill()
{ 
 var prm="w4proc.LastPartBill;"
 var res=<m:serverExec expr='N NOM W $$NEWTS^W4PARTGT' varName='PRM' varValue='prm' />
 res=Trim(res)
 return res
}

function RestFullOrd()
{
  var prm="w4proc.RestFullOrd"
  var a=<m:serverExec expr='W $$REST^W4PARTGT' varName='PRM' varValue='prm' />
}

function RestFrameSet()
{
 var prm="w4proc.RestFrameSet"
 var frset=<m:serverExec expr='N A S A=$$GETP^%W1PRM("FRAMESET") D KILL^%W1PRM("FRAMESET") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 if ( frset == "<PUSTO>" ) return

 var frrowid=ParseTxt(frset,"^",1,1) 
 if ( frrowid == "" ) return

 var sz=ParseTxt(frset,"^",2,2)
 if ( sz == "" ) return

 var win=parent
 var frrow=GetId(frrowid,win)

 if (!frrow)
 {
  win=parent.parent
  frrow=GetId(frrowid,win)
 }
 if (!frrow)
 {
  win=parent.parent.parent
  frrow=GetId(frrowid,win)
 }

 if ( frrow)
 {
  GetId(frrowid,win).rows=sz
  w1procHideIframe(win)
 }
}

function ReturnToPay()
{
  //alert("ReturnToPay")
  RestFullOrd()

  var ord=GetPrmOrd()
  var to
  if ( OrderHasParts(ord) )
  {
   to="w4pay.jsp?JB="+GetJB()
   parent.location.replace(to)
   return
  }

  to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&FIRST=1"
  parent.location.replace(to)
}

function Ashram()
{
  return '<m:out expr='$$^W4ASHRAM' />'
}

function ExitAshram()
{ 
  var prm="w4proc.ExitAshram"
  var a=<m:serverExec expr='N HZM S HZM=-JB X "I $D(@$$^W4ORD@(HZM,""CB"",""V"")) D PCHB5^W4T1(0) H 1" K @$$^W4ORD@(HZM) D KILL^W4TMPPAY W 1' varName='VRM' varValue='prm' />
  BackHref("HRFA",parent)
  return
}

function OrdDetFirst()
{ 
  var JB=GetJB()
  var to="w3orddet.jsp?JB="+JB+"&W4LKH=1&FIRST=1"

  <m:if expr='$$DLVWEB^W4DLVCSR'>
  var mkbl=getCookie("MKBL"+GetJB()) 
  if ( mkbl !== null && mkbl !== undefined )
  {
    to=to+"&MKBL="+mkbl
  }
  </m:if>

  return to
}

function ViewOrder(ord,win,vwdlv,copy)
{
 if ( typeof win == 'undefined' ) win=self
 if ( win == '' ) win=self
 if ( typeof vwdlv == 'undefined' ) vwdlv=0
 if ( typeof copy == 'undefined' ) copy=0

 if ( ord.substr(0,1) =="W" || ord.substr(0,1) == "w" )
 {
  var prm="w4proc.ViewOrder;"+ord
  //alert("prm="+prm)
  var ord1=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S:$$FUNC^%UCASE($E(PRM))="W" PRM=+$E(PRM,2,20) W +$G(@$$^W4GL("HZLINKI")@(PRM))' varName='PRM' varValue='prm' />
  ord1=Trim(ord1)
  //alert("ord1="+ord1)
  if ( +ord1 > 0 ) ord=ord1
 }

 if ( ord.substr(0,1) =="M" || ord.substr(0,1) == "m" || ord.substr(0.1) == "L" || ord.length > 7 )
 {
  var prm="w4proc.ViewOrder;"+ord
  //alert("prm="+prm)
  var ord1=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S:$$FUNC^%UCASE($E(PRM))="M"!($$FUNC^%UCASE($E(PRM))="L") PRM=+$E(PRM,2,20) W +$G(@$$^W4GL("W4LNKUID")@(PRM))' varName='PRM' varValue='prm' />
  ord1=Trim(ord1)
  //alert("ord1="+ord1)
  if ( +ord1 > 0 ) ord=ord1
 }

 var to
 if ( !isNaN(ord) )
 { 
   if ( +ord > 0 )
   {
     to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&FIRST=1"
     <m:if expr='$G(%ARG("COPY"))'>
      copy=1
     </m:if>
     
     if ( copy ) { to=to+"&HIST=2" ; vwdlv=0 }

     if ( vwdlv )
     {
      var prm=ord
      var msl=<m:serverExec expr='W $$HZM^W4MSL(PRM)' varName='PRM' varValue='prm' />
      if ( msl == '1' )
      {
       to="w4dlvord.jsp?JB="+GetJB()+"&ORDER="+ord+"&FIRST=1"
      }
     }

     win.location.replace(to)
     return true
   }
 }
 return false
}

function CreditAck(ord,temp,back)
{
 if ( typeof temp == 'undefined' ) temp=0
 if ( typeof back == 'undefined' ) back='HRFVW'

 var prm="w4proc.CreditAck;"+ord+";"+temp

 if ( +temp == 1 ) // --- HAKAFA ZMANIT
 { 
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$ACK^W4ACKCR(PRM)' varName='PRM' varValue='prm' />
  if ( a !=='1' )
  {
    MsgI(a) ;
    Sleep(2)
    BackHref(back)
    return
  }

  MsgI("DONE")
  BackHref(back)
  return
 }

 self.location.replace("w4ackcr.jsp?JB="+GetJB()+"&ORD="+ord)
}

function Jump2Nmb(nmb)
{
 var prm="w4proc.Jump2Nmb;"+nmb
 var ord=<m:serverExec expr='S NMB=$$^W4PRMSRV(NMB) D:NMB PUT^%W1PRM("NMB",NMB),PUT^%W1PRM("LASTNMB",NMB) D SET^W4KLFL(NMB) W $$^W4HZFR(NMB)' varName='NMB' varValue='prm' />
 ord=Trim(ord)
 //alert("w4proc.Jump2Nmb.ord="+ord)
 var to="w4menu.jsp?JB="+GetJB()+"&NMB=<m:out expr='$$POS^W4MTAW' />&ORD="+ord+"&FIRST=1"

 if ( ColItGr() <2 )
 {
  to=to+"&CDKV="+FirstItGr()+"&UR=2"
 }

 self.location.replace(to)
 return
}

function ReviewW4Menu(wnd,clear)
{
 if ( typeof wnd == 'undefined' ) wnd=parent
 if ( typeof clear == 'undefined' ) clear=true

 var hrfp=wnd.location.href
 //alert("ReviewW4Menu.hrfp="+hrfp)
 if ( hrfp.indexOf("w4menu.jsp") > -1 )
 {   
   hrfp=HrefWithoutPrmS(hrfp,"&ITEMSHOW")
   if ( clear )
   {
    hrfp=HrefWithoutPrmS(hrfp,"&UR")
    hrfp=HrefWithoutPrmS(hrfp,"&CDKV")
   }
   hrfp=HrefWithoutPrmS(hrfp,"&SHID")
   hrfp=HrefWithoutPrmS(hrfp,"&FIRST")
   hrfp=HrefWithoutPrmS(hrfp,"&BACK")
   <m:if expr='$$GRITVW1^W4PRM'>
   var prm="w4proc.ReviewW4Menu"
   var a=<m:serverExec expr='D KILL^%W1PRM("FULLFAST") W 1' varName='PRM' varValue='prm' />
   </m:if>
   wnd.location.replace(hrfp)
 }
}

function FrameOrdReload(txt)
{
  setCookie("NOEDIT"+GetJB(),"",0)

  if ( typeof txt == 'undefined' ) txt=""

  var to='w4hzord.jsp?JB='+GetJB()+'&TXT='+txt
  
  var pord=POrd()
  if (pord !== null && pord !== undefined)
   { pord.location.replace(to)  }
}

function AIDflt(qnai,cd)
{
 if ( typeof qnai == 'undefined' ) qnai = 1
 var prm='w4proc.AIDflt;'+qnai+";"+cd
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4AIDF(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)
 setCookie("AIDFLT"+GetJB(),a,1)

 FrameOrdReload()
} 

function IfrOrdVis()
{
  var IfrOrd=GetId("ifr",POrd())
  //alert("IfrOrd="+IfrOrd)
  if ( IfrOrd !== null && IfrOrd !== undefined )
  {
    if ( IfrOrd.style.visibility == "visible" ) return true
  }
 return false
}

function IfrQnVis()
{
  var winaig=parent.aig
  if ( winaig !== null && winaig !== undefined )
  {
   var ifrqn=GetId("ifr",winaig)
   if ( ifrqn !== null && ifrqn !== undefined )
   {
    if ( ifrqn.style.visibility == "visible" )
    {
      return true
    } 
   }
  }
  return false
}

function openDesc(cd)
{
  var a=<m:serverExec expr='H .1 S A=$$DESC1^W3HZPRTN(CD) S:A="" A="NOK" W A' varName="CD" varValue="cd" />;
  a=Trim(a)
  //alert("a="+a)
  if (a=="NOK") { a=""; }
  a=a.replace(/'/g,"\'")
  ddrivetip(a)
}

function closeDesc()
{
 hideddrivetip()
}

function CustCmntIn(ord)
{
  var prm="CustCmntIn;"+ord
  var cmntlk=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$CMNTIN^W4L($$NMB^W4HZMST(PRM)) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  if ( cmntlk !== "<PUSTO>" )
  {
   MsgA(cmntlk)
  }
}

function ExitHuz()
{
 var to="w3stam.jsp"
 var prm="ExitHuz"
 var a=<m:serverExec expr='N NMB S NMB=$$GETP^%W1PRM("NMB") D:NMB KILLFLAG^W4KLFL(NMB) D ^W4CLEAR W 1' varName='PRM' varValue='prm' />
 parent.location.replace(to)
 parent.close()
}

function PswLvl(lvl,proc)
{
  var lvlbo='<m:out expr='$G(@$$^W4GL("W4OPT")@("BO",0,"PSWLVL"))' />'
  if ( !isNaN(lvl)  )
  {
   if ( !(+lvl > +lvlbo) )
   {
     if ( proc == "" ) return
     if ( proc.indexOf("(") == -1 ) return
     eval(proc)
     return
   }
  }

  setCookie("LVLPROC"+GetJB(),proc,1)
  ShowPsw(lvl)
}

function ShowPsw(lvl)
{
 if ( typeof lvl == 'undefined' ) lvl='2'
 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL="+lvl
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="35%"
 fr.style.width="<m:out expr='$$^W4KF(320,"1!")' />px"
 fr.style.height="<m:out expr='$$^W4KF(580,"1!")' />px"
 fr.style.top="<m:out expr='$$^W4KF(120)'/>px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function MsgZicEr()
{
 var prm="w4proc.MsgZicEr"
 var a=<m:serverExec expr='N A S A=$$GETP^%W1PRM("BITZICER") D KILL^%W1PRM("BITZICER") S:A="" A="PUSTO" W A' varName='PRM' varValue='prm' />
 if ( a == "PUSTO" ) return false
 if ( a == "" ) return false
 
 var ok=ParseTxt(a,"~",1,1)
 var er=ParseTxt(a,"~",2,2)
 var er1=ParseTxt(a,"~",3,3)

 if ( ok == "0" ) 
 {
   MsgA(er1)
   return true
 }

 MsgA("INTERNET REFUND OK")
 return false
}



