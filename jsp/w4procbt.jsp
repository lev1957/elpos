function POrd()
{
 var pord=parent.ord
 if ( pord == null && pord == undefined )
 {
   pord=parent.parent.ord
 }
 if ( pord == null && pord == undefined )
 {
   pord=parent.parent.parent.ord
 }
 return pord
}

function MsgI(txt,prm)
{
 if ( typeof prm == 'undefined' ) prm=""
 POrd().MsgI(txt,prm)
}

function GrIt()
{
  <m:if expr='+$$GRITVW^W4PRM'>
  return true
  </m:if>

  return false
}

function Tfr(pr,noop)
{
 if ( typeof noop == 'undefined' ) noop=""
 //alert("Tfr.pr="+pr)

 if ( WindowWasOpened() && noop !=="1" )
 {
  //alert("Tfr.Opened")
  return self
 }

 
 if ( typeof pr == 'undefined' ) pr=""
 var mnp = parent.mnp

 if ( mnp !== null && mnp !== undefined )
 {
  if ( pr == "PARENT" ) return mnp
  if ( pr == "ITEMS" ) return mnp.prt
  return mnp.tfr
 }

 //alert("Tfr - parent.tfr")
 return parent.tfr
}

function ToTfr()
{
 var mnp = parent.mnp

 if ( mnp !== null && mnp !== undefined )
 {
  return "w3mnp.jsp?JB="+GetJB()+"&FIRST=1"
 }

 var to="w4hztfr.jsp?JB="+GetJB()+"&FIRST=1"

 if ( GrIt() ) to="w4grit.jsp?JB="+GetJB()+"&FIRST=1"

<m:if expr='$$^W6'>
 to="w6mnp.jsp?JB="+GetJB()+"&FIRST=1"
</m:if>

 return to
}

function ShowPswDisc()
{
  var mnpp=parent.mnp.prt
  if ( mnpp == null || mnpp == undefined ) return
  setCookie("PSW"+GetJB(),"DISC",1)

  var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL=H&DLV=1"

  CallIfr(to,"ifr",mnpp,10,"60%","80%","20%","10%")

}

function KillAIOrdCk()
{
 setCookie("AIORD"+GetJB(),"",0)
}

function GoToMenu()
{
 var prm="w4menubt.GoToMenu"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D KILL^%W1PRM("SCANER") W 1' varName='PRM' varValue='prm' />
 var to=ToTfr()
 parent.tfr.location.replace(to)
 self.location.reload()
 if ( POrd() !== null && POrd() !== undefined )
 {
  POrd().location.reload()
 }
}

function GoToScaner()
{
 var prm="w4menubt.GoToScaner"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("SCANER",1) W 1' varName='PRM' varValue='prm' />
 var to=ToTfr()
 parent.tfr.location.replace(to)
 self.location.reload()
 if ( POrd() !== null && POrd() !== undefined )
 {
  POrd().location.reload()
 }
}

function SearchByName()
{
 PutHrf("HRFO",HrefWithoutFirst(parent.tfr))
 var to="w4abc.jsp?JB="+GetJB()+"&SHID=SRCH&TXT=~~<TOFINDTYPEBEGNAME&MENUBT=1&FIRST=1"
 parent.tfr.location.replace(to)
}

function Msk(cd)
{
 var prm="w4procbt.Msk;"+cd
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$MSK^W4P(PRM)' varName='PRM' varValue='prm' /> 
 a=Trim(a)
 return a
}

function Msk2(cd)
{
 var prm="w4procbt.Msk2;"+cd
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$MSK2^W4PRM' varName='PRM' varValue='prm' /> 
 a=Trim(a)
 if ( a== '1' ) return true
 return false
}

function ItemNotExist()
{
  <m:if expr='+$$GETP^%W1PRM("SCANER")'>
   parent.tfr.MsgNotExist()
   return
  </m:if>

  <m:if expr='$$GRITVW^W4PRM=0'>

   <m:if expr='$G(@$$^W4PRM@("NOCHKIT1"))'>
    //Tfr("ITEMS").MsgI("ITEMNOTEXIST")
    //alert("top="+window.top.location.href)
    MsgA("ITEMNOTEXIST")
    ItFocus("CLEAR")
    return
   </m:if>

   <m:if expr='+$G(@$$^W4PRM@("NOCHKIT1"))=0'>
     var otb="0"
     while (otb !== "1") 
     {
       otb=prompt(Txt4Msg("ITEMNOTEXISTPRESS1"))
     }
   </m:if>

  </m:if> // $-- $GRITVW^W4PRM=0

  <m:if expr='$$GRITVW^W4PRM'>
   //alert('3')
   parent.tfr.tfr.MsgI("ITEMNOTEXIST")
  </m:if>

  ItFocus("CLEAR")
  return
}

function OnKeyPress(ev,el)
{
 var src
 var cd=ev.keyCode
 if ( !cd ) cd=ev.which

 //alert("w4procbt.OnKeyPress.cd="+cd)
 KeyCodePress(cd,el)
}

function KeyCodePress(cd,el)
{
 if ( cd > 111 && cd < 116 )
 { 
  TermOrd(cd-111)
  ProcDelay()
  return
 }

 //if ( cd == 27 ) { Exit(); ProcDelay(); return }

 if ( cd !== 13 ) return

 var src=""

 Delay()
 var rkvl=GetVl("itemcode")
 var rkvl=el.value
 
 var qn=1
 if ( rkvl.indexOf("*") > -1 )
 {
   qn=ParseTxt(rkvl,"*",1,1)
   rkvl=ParseTxt(rkvl,"*",2,2)
 }
 
 //alert("rkvl0="+rkvl+" qn="+qn)

 var smb1=rkvl.substr(0,1)

 <m:if expr='$G(@$$^W4PRM@("BCPRINT"))'> 
  if ( smb1 == "&" && rkvl.substr(1,7) == "0000000" )
  {
   var len=rkvl.length
   rkvl=rkvl.substr(0,len-1)
  } 
 </m:if>

 var rkvl1=rkvl.substr(1)
 var rkvl2=rkvl.substr(1,12)
 var rkvl3=rkvl.substr(13)

 if ( isNaN(rkvl3) && rkvl3.length > 0 && rkvl2.length > 11 )
 {
  if ( !isNaN(rkvl2) ) { rkvl=rkvl2 ; rkvl1=rkvl2.substr(1) }
 }
 //alert("rkvl="+rkvl+" rkvl1="+rkvl1+" rkvl2="+rkvl2) 

 if ( rkvl == "" ) return

 src=rkvl

 if ( !isNaN(rkvl1) && smb1 == "&")
 {
  <m:if expr='$G(@$$^W4PRM@("BC2"))'>
   rkvl=ClearScanCode(rkvl)
   src=rkvl
  </m:if>

  <m:if expr='+$G(@$$^W4PRM@("BC2"))=0'>
  if ( rkvl1.substr(0,1) == "2" && rkvl1.length > 12 )
  {
    rkvl=+rkvl1.substr(1,6)
    qn=+rkvl1.substr(7,5)
    var msk=Msk(rkvl)
    if ( !Msk2() ) msk = '1'
    if ( msk == '1' && qn == 1000 ) qn=1000.01
    if ( msk == '1' ) qn=qn*.001
    //alert("rkvl="+rkvl+"  qn="+qn)
  }

  else if ( rkvl1.substr(0,2) == "02" && rkvl1.length > 12 )
  {
    rkvl=+rkvl1.substr(2,5)
    qn=+rkvl1.substr(7,5)
    var msk=Msk(rkvl)
    if ( !Msk2() ) msk = '1'
    if ( msk == '1' && qn == 1000 ) qn=1000.01
    if ( msk == '1' ) qn=qn*.001
    //alert("rkvl="+rkvl+"  qn="+qn)
  }

  else
  {
   rkvl=ClearScanCode(rkvl)
  }

  <m:if expr='$D(@$$^W4GL("W4BCODEI"))>9'>
   var prm="w4procbt.OnKeyPress;"+rkvl
   var bc=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A="" S:PRM A=$G(@$$^W4GL("W4BCODEI")@(PRM)) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
   if ( bc !== "<PUSTO>" ) rkvl=bc
  </m:if>

  src=rkvl
  </m:if>
 }

 if ( isNaN(rkvl1) && smb1 !== "&" )
 {
  src=ClrRkv(rkvl)
  //alert("src="+src+"  rkvl="+rkvl+"  rkvl1="+rkvl1)
 }

 if ( !isNaN(rkvl1) && smb1 !== "&" )
 {
  rkvl=CdSuper(rkvl)
  src=rkvl
  //alert("rkvl.1="+rkvl)
 }

 <m:if expr='$$MYCHECK^W4PRM' >
 if ( src == '<m:out expr='$$MYCHECK^W4PRM' />' )
 {
   ClickMyCheck(src)
   return
 }
 </m:if>

 <m:if expr='$$BSL^W4PRM' >
 if ( src == '<m:out expr='$$PARBON^WBPRM' />' || src == '<m:out expr='$$PARNKD^WBPRM' />' )
 {
   MsgFoc("parent.bot.itemcode","THESPECIALCODE4BL")
   return
 }
 </m:if>

 <m:if expr='$$GCOUPIT^W4PRM' >
 if ( src == '<m:out expr='$$GCOUPIT^W4PRM' />' )
 {
   MsgFoc("parent.bot.itemcode","THESPECIALCODEGCOUP")
   return
 }
 </m:if>

 var prm="w4menubt.OnKeyPress;"+rkvl+";"+qn

 var qnmsk=getCookie("QNMSK"+GetJB())
 if ( qnmsk !==null && qnmsk !== undefined )
 {
   if ( !isNaN(qnmsk) ) prm=prm+";"+(qnmsk*.001) 
   setCookie("QNMSK"+GetJB(),"",0)
 }

 //alert("rkvl="+rkvl+" qn="+qn+" qnmsk="+qnmsk+" prm="+prm)
 a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CODETYPED^W4MENUBT(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)

 //alert("w4procbt.OnKeyPress.a="+a)

 if ( a== "DESERT" )
 {
  MsgI("MESSAGESENDED2RESTORAN")
  ItFocus("CLEAR")
  return
 }

 if ( isNaN(a) )
 {
  MsgA(a)
  ItFocus("CLEAR")
  return
 }

 if ( a == '-1' )
 {
  setTimeout('Beep(1000)',20)
  var dly=100
  <m:if expr='$$GRITVW^W4PRM=0'>
   dly=1000
  </m:if>
  setTimeout('ItemNotExist()',dly)
  return
 }

 if ( a == '0'  )
 {
  var hrf =HrefWithoutFirst(Tfr("PARENT"))
  PutHrf("HRFBACK-S",hrf)
  setCookie("ITEMZEROARG"+GetJB(),'1',1)
  var to="w4opt.jsp?JB="+GetJB()+"&SOPT=POP&FIRST=1"
  ItFocus("CLEAR")
  //alert("to="+to)
  Tfr("PARENT").location.replace(to)
  return
 }

 if ( a == '.5'  )
 {
  var win=Tfr("PARENT")
  var hrf=win.location.href
  if ( hrf.indexOf("w3mnp.jsp") > -1 ) win=win.prt
  AskPrice("","",win)
  el.value=""
  return
 }

 if ( a == '1' )
 {
   //alert("rkvl="+rkvl)
   if ( DelimGr(rkvl) )
   {
     //alert("DelimGr") 
     AskTime('NEW')
     return
   }

   var to=OrdJsp()
   
   <m:if expr='$$GETP^%W1PRM("SCANER")'>
    parent.tfr.ScMsg("ITEMRECORDEDTOORDER","green")
    el.value=""
   </m:if>

   ItFocus("CLEAR")
   //alert("to="+to)
   POrd().location.replace(to)
   return
 }

 if ( +a>1 )
 {
  var p=""
  src=src+""
  //alert("src="+src) 
  if (src.substr(0,1) == "?" )
  {
    src=src.substr(1,src.length)
    p="CLEAR"
  }
  
  var to
  <m:if expr='$$^W4DLVNPR(JB)'>
   to="w3mnp.jsp?JB="+GetJB()+"&SRCH="+U2L(rkvl)+"&FIRST=1"
  </m:if>
  
  <m:if expr='+$$^W4DLVNPR(JB)=0'>
   to="w4hzprtn.jsp?JB="+GetJB()+"&SRCH="+src+"&FIRST=1"

   <m:if expr='+$$GRITVW^W4PRM'>
    //alert("w4procbt.gritvw.to="+to)
    parent.tfr.prt.location.replace(to)
    return
   </m:if>

  </m:if>

  //alert("to="+to)
  Tfr("PARENT").location.replace(to)

  ItFocus(p)
 }
}

function GuestsQn()
{
 if (SoadVis()) return

 <m:if expr='+$$GRITVW^W4PRM!$$W^W6ARG'>
  POrd().Soadim()
 </m:if>

 Tfr().Soadim()
}

function CustomerNumber(nomust)
{
 if (SoadVis()) return
 if (typeof nomust == 'undefined' ) nomust='1'

 <m:if expr='+$$GRITVW^W4PRM!$$W^W6ARG'>
  POrd().CustomerNumber(nomust)
  return
 </m:if>

 Tfr().CustomerNumber(nomust)
}

function CopyOrder()
{
 PutHrf("HREFLS-S",HrefWithoutFirst(parent))

 var ord='<m:out expr='+$$GETP^%W1PRM("HZM")' />'
 if ( ord > 0 )
 {
  var prm="w4procbt.Copyorder;"+ord
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("COPYTO",PRM) W 1' varName='PRM' varValue='prm' />
 }

 SaveTmpOrd()
 var to="w4fnddlv.jsp?JB="+GetJB()+"&COPY=1&FIRST=1"
 parent.location.replace(to)
}

function CustHist()
{
 PutHrf("HREFLS-S",HrefWithoutFirst(parent))
 SaveTmpOrd()
 var to="w4fnd.jsp?JB="+GetJB()+"&VP=FNDORD&VZ=HISTDATE&FIRST=1"
 parent.location.replace(to)
}


function ClickMOTH()
{
 if (SoadVis()) return
 var ptfr=Tfr("PARENT")
 if ( ptfr == null || ptfr == undefined ) return

 PutHrf("HRFBACK-S",HrefWithoutFirst(ptfr))
 var to="w4chkpsw.jsp?JB="+GetJB()+"&VT=DISCOTH&FIRST=1&WIDTH=<m:out expr='$$^W4KF(300,1)' />px"
 ptfr.location.replace(to)

 BotReload("","&NOFUNC=1")
}

function ClickDlvPay()
{
 if (SoadVis()) return
 var ptfr=Tfr("PARENT")
 if ( ptfr == null || ptfr == undefined ) return
 PutHrf("HRFBACK-S",HrefWithoutFirst(ptfr))

 Pop("DLVPAY=1")
}

function AskStayOrTake()
{
 //if ( W6() ) return false

 <m:if expr='$$ASK^W4LL&$$^W4MSD($$GETP^%W1PRM("NMB"))&($$NEWLINES^W4MENUBT!$$QUESMS^W4PRM)' >
  return true
 </m:if>

 return false
}

function StayOrTake()
{
  //alert("StayOrTake")
  var to="w4ll.jsp?JB="+GetJB()+"&VP=LL&VZ=ASK&NOBACK=1&FIRST=1"

  <m:if expr='+$$GRITVW^W4PRM'>
   parent.tfr.location.replace(to)
   return
  </m:if>

  var hg="80%" 
  if ( Tablet() )
  {
   hg="90%"
  }
  var win=parent.tfr

  <m:if expr='$$DLVMOUSE^W4PRM'>
   parent.ord.location.replace(to)
   return
   //win=parent.ord
  </m:if>

  //alert("StayOrTake.win="+win+" win.href="+win.location.href)
  CallIfr(to,"ifrmsg",win,100,"100%",hg)
}

function AskCustName()
{
 if ( W6() ) return false

 <m:if expr='$$SEFAHNM^W4PRM&$$^W4DLPK(+$$GETP^%W1PRM("NMB"))&($D(@$$^W4GL("W4NOSFH")@(+$$GETP^%W1PRM("NMB")))=0)' >
  var prm="w4menubt.AskCustName"
  var a=<m:serverExec expr='W $$ISMZMN^W4CSNM' varName='PRM' varValue='prm' />
  a=Trim(a)
  //if ( a=='1' ) return false
  return true
 </m:if>

 return false
}

function CustName()
{
  var to="w4custname.jsp?JB="+GetJB()+"&VP=CSNM&VZ=ASK&FIRST=1"
  if ( GrIt() )
  {
    var hrf=parent.tfr.location.href
    PutHrf("HRFTFR",hrf)
    parent.tfr.location.replace(to)
    return
  }
 
  var win=parent.tfr

  <m:if expr='$$W^W6ARG'> 
  win=parent.ord
  </m:if>

  CallIfr(to,"ifrmsg",win,100,"98%","80%")
}

function EndOrderAsk(to,prm,vt)
{
 if ( typeof prm == 'undefined' ) prm=1
 if ( typeof vt == 'undefined' ) vt=""
 //alert("EndOrderAsk.vt="+vt)

 if ( vt !== "" )  setCookie("vt"+GetJB(),vt,prm)

 if ( W6() ) return false

 if ( AskStayOrTake() ) 
 {
   setCookie("to"+GetJB(),to,prm)
   StayOrTake()
   return true
 }

 if ( AskCustName() ) 
 {
   setCookie("to"+GetJB(),to,prm)
   CustName()
   return true
 }

 return false
} 

function GetComment()
{
  var prm="w4menubt.GetComment"
  var a=<m:serverExec expr='N A S A=$$CMHD^W3HZMST(JB) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  if ( a=="<PUSTO>") a=" "
  return a
}

function Comment(hd)
{
 if ( typeof hd == "" ) hd=""
 var hrf=Tfr("PARENT").location.href
 PutHrf("HRFO",hrf)
 parent.tfr.location.replace("w4abc.jsp?JB="+GetJB()+"&SHID=CMHD&VL="+GetComment()+"&TXT=~~"+hd+"&MAXL=66&FIRST=1")
}

function Set(Vl,ID)
 { 
  Vl=Vl+"";
  var sum=document.getElementById(ID);
  if (sum===null) {return;}
  if (sum===undefined) {return;}
  sum.value=Format(Vl,2);
 }

function PageDown()
{
 if (SoadVis()) return
 var prm="w4menubt.PageDown"
 //alert("PD")
 var a=<m:serverExec expr='S SEFROM="W4MENUBT" W $$PGDN^W4MENUBT' varName='PRM' varValue='prm'/>
 //alert("a="+a)
 if (a =="END") 
  {MsgI("LASTPAGE");return }

 var ur=parseInt(Ur())

 if ( ur == 4 )
 {
   var to=HrefWithoutFirst(parent.tfr.tfr)
   parent.tfr.tfr.location.replace(to)
   BotReload()
   return
 }

 ShowPage()
 BotReload()
}

function PageUp()
{
 if (SoadVis()) return
 var prm="w4menubt.PageUp"
 var a=<m:serverExec expr='S SEFROM="W4MENUBT" W $$PGUP^W4MENUBT' varName='PRM' varValue='prm'/>
 //alert("a="+a)

 if (a =="START") 
  {MsgI("FIRSTPAGE");return }

 if ( parseInt(Ur()) == 4 )
 {
   var to=HrefWithoutFirst(parent.tfr.tfr)
   parent.tfr.tfr.location.replace(to)
   BotReload()
   return
 }

 ShowPage()
 BotReload()
}

function Misc()
 {
  if (SoadVis()) return
  var hrf=HrefWithoutFirst(Tfr("PARENT"))

  PutHrf("HRFBACK-S",hrf)

  Pop()
 }

function Pop(dop)
 {
  if ( typeof dop == "undefined" ) dop=""
  if ( dop !== "" && dop.indexOf("&") < 0 ) dop="&"+dop
  var to="w4opt.jsp?JB="+GetJB()+"&SOPT=POP&FIRST=1"+dop
  Tfr("PARENT").location.replace(to)
  BotReload("","&SOPT=POP")
 }

function SmallShowOrd()
{
  PutHrf("HRFO",Tfr("PARENT").location.href)

  var prm="w4menubt.SmallShowOrd"
  
  var a=<m:serverExec expr='N A S A="SMALLSHOW" S:$$^W6 A="W6" D PUT^%W1PRM(A,"ORD") W 1' varName='PRM' varValue='prm' />

  <m:if expr='$$^W6'>
   ToKioskOrder()
   return
  </m:if>

  //alert("a="+a)
  HdReload()
  Tfr("PARENT").location.replace("w4hzord.jsp?JB="+GetJB())
  self.location.reload()
}

function SmallShowMenu(cdkv)
{
  if ( typeof cdkv=='undefined' ) cdkv=""

  var dop=""
  if ( cdkv !=="" ) dop="&CDKV="+cdkv+"&UR=2"

  <m:if expr='$$^W6'>
   ToKioskMenu()
   return
  </m:if>

  var prm="w4menubt.SmallShowMenu"
  var a=<m:serverExec expr='N A S A="SMALLSHOW" D PUT^%W1PRM(A,"MENU") D:$$^W4AIN KILL^W3TMPTF(3),KILL^W3TMPTF(4),KILL^W3TMPTF(5),PUT^%W1PRM("TXT1",$$GETP^%W1PRM("STPAR0")),PUT^%W1PRM("TXT2",$$CURGRAI^W4HZAIN) W 1' varName='PRM' varValue='prm' />
  //alert("a="+a)

  var to="w4mnsmall.jsp?JB="+GetJB()+dop

  //alert("to="+to)

  parent.location.replace(to)
}

function Back2Menu(opt)
{
 var prm="w4menubt.Back2Menu"
 a=GetHrf("HRFBACK")
 //var a=<m:serverExec expr='D RESTUR^W4SCASK W $$GET^%W1PRM("HRFBACK") D KILL^%W1PRM("HRFBACK")' varName='PRM' varValue='prm' />
 var a1=<m:serverExec expr='D RESTUR^W4SCASK W 1' varName='PRM' varValue='prm' />
 //a=unescape(a)

 //alert("Back2Menu")
 if (a.indexOf("<UNDEF") >-1 )  
 { 
   parent.location.reload()
   return
 }

 Tfr("PARENT").location.replace(a)

 BotReload()
}


function SubmitAdd(prm) // ---- SUBMIT NORMAL ADDONS  ( W4HZTSF )
{
 if (typeof prm == 'undefined' ) prm=""

 var ur=Ur()
 //alert("w4procbt.SubmitAdd.ur="+ur)

 if ( isNaN(ur) ) 
 {
  ur=<m:serverExec expr='D RESTUR^W4SCASK W $$UR^W4MENU' varName='PRM' varValue='prm' /> 
 }

 ur=Trim(ur)
 ur=parseInt(ur) 

 if ( ur == 5 && !AIN() ) ur=4
 //alert("SubmitAdd. ur2="+ur)

 DelNoEd()

 if (ur == 4 ) { Exit() ; return; }
 
 if (ur == 3 && EzatStPar() ) { Exit() ; return }
 
 //alert("NotEzat")
 
 shid=ShId()

 if (shid.indexOf("LV0") == -1 ) shid=""

 //alert("SubmitAdd:shid="+shid)

 var prm1="w4menubt.SubmitAdd;"+shid

 // ---------- !! SET ADDONS !! ----------------

 var a=<m:serverExec expr='S SHID=$$^W4PRMSRV(PRM1) W $$SETGR^W4HZTSF(SHID)' varName='PRM1' varValue='prm1' />
 //alert("SubmitAdd.SetAddons:a="+a)

 if ( RemaindError(a,parent.tfr) ) return
 //alert("After RemaindError.ur="+ur)

 if ( ur == 3 && shid == "" && !AIN() )
 {
   <m:if expr='$$VLDTIME^W4MVC11' >
    prm="w4menubt.SubmitAdd;"
    var us11=<m:serverExec expr='W $$UST^W4SET11' varName='PRM' varValue='prm' />
    //alert("w4procbt.SubmitAdd.us11="+us11)
    if ( +us11 > 0 )
    { 
     AskSale11(us11)
     return
    } 
   </m:if>
 }

 Exit()
}

function AskSale11(us)
{
 if ( WindowWasOpened() )
 {
  <m:if expr='$$KUPA^W4PLUK!$G(@$$^W4PRM@("NOASK11"))'>
  //alert("w4hzprtn.AskSale11.a="+a+"  txt="+txt)
   SetSale11()
   return
  </m:if>

  var fr=document.getElementById("ifr")
  var to="w4yesno.jsp?JB="+GetJB()+"&ASK=SALE11,"+us
  to=to+"&YES=parent.SetSale11()&NO=parent.CncSale11()"

  CallIfr(to,"ifr",self,10,"50%","70%","25%","25%")
  return
 }

 <m:if expr='$$KUPA^W4PLUK!$G(@$$^W4PRM@("NOASK11"))'>
 //alert("w4hzprtn.AskSale11.a="+a+"  txt="+txt)
  parent.bot.SetSale11()
  return
 </m:if>

 var fr=document.getElementById("ifr")
 var to="w4yesno.jsp?JB="+GetJB()+"&ASK=SALE11,"+us
 to=to+"&YES=parent.parent.bot.SetSale11()&NO=parent.parent.bot.CncSale11()"

 CallIfr(to,"ifr",parent.tfr,10,"50%","70%","25%","25%")
}

function SetSale11()
{
 //alert("bot.SetSale1")
 ifrHide('MUST')

 var prm="w4menubt.SetSale11;"
 var res=<m:serverExec expr='W $$SET^W4SET11' varName='PRM' varValue='prm' />

 Exit()
}

function CncSale11()
{
 //alert("bot.CncSale1")
 ifrHide('MUST')

 var prm="w4menubt.SetSale11;"

 Exit()
}

function SubmitTreeAdd(prm) // SUBMIT TREE ADDONS ( W4HZTSFA )
{
 if (typeof prm == 'undefined' ) prm=""

 var prm1="w4menubt.SubmiTreeAdd"

 shid4=<m:serverExec expr='S A=$$GET^%W1PRM("SHID4") S:A="" A="<PUSTO>" W A' varName='PRM1' varValue='prm1' />

 if ( shid4 == '<PUSTO>' ) shid4 =" "

 //alert("SubmitTreeAdd. shid4="+shid4+" SETGR4")

 if (shid4.indexOf("LV") == -1 ) shid4=""

 prm1="w4menubt.SubmiTreeAdd1;"+shid4

 var a=<m:serverExec expr='N SHID4 S SHID4=$$^W4PRMSRV(PRM1) W $$SETGR4^W4HZTSFA(SHID4)' varName='PRM1' varValue='prm1' />

 //alert("SubmitTreeAdd:a="+a)

 if ( RemaindError(a,parent.tfr ) ) return

 Exit()
}


function Account(Eng)
{
 if ( typeof Eng == 'undefined' ) Eng=""

 if (SoadVis()) return
 if ( !ChkMinOrd() ) return 

 <m:if expr='$$ASKHBMDP^W4OPT'>
  var to="w4choiceprn.jsp?JB="+GetJB()+"&HSB=1&FIRST=1&FUNC=parent.parent.bot.PrintBill("+Eng+")"
  //alert("to="+to)
  CallIfr(to,"ifr",parent.ord,100,"90%","90%","5%","5%")
  return
 </m:if>

 PrintBill(Eng)
 }

function PrintBill(Eng)
{
 var prm="w4menubt.PrintBill;"+Eng

 if ( OrderHasParts(GetPrmOrd()) )
 {
   TermOrd()
   return
 } 

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("HSBENG",PRM) D PUT^%W1PRM("PCHSB",+$$GETP^%W1PRM("HZM")) W 1' varName='PRM' varValue='prm' />

 <m:if expr='$$DMSHMSD^W4PRM' >
  var prm="w4menubt.Account"
  var dmsah=<m:serverExec expr='W $$DMSAH^W3HZMST(JB)' varName='PRM' varValue='prm' />
  if ( dmsah == "" ) dmsah='<m:out expr='$$DMSHMSD^W4PRM' />'
  Tfr().location.replace("w4kb.jsp?JB="+GetJB()+"&HEAD=DMSHMSD&VL="+dmsah+"&MAKOR=BT" )
  return
 </m:if>

 setCookie("BPS"+GetJB(),'1',1)
 ExitWindow(GetJB())

}

var b=-1
function NotItems()
{
 var prm="w4menubt.NotItems"
 var a=<m:serverExec expr='W $$^W4NOTITM' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a =='1' ) return true
 return false
}

function NotItems2()
{
 var prm="w4menubt.NotItems"
 var a=<m:serverExec expr='W $$^W4NOTITM' varName='PRM' varValue='prm' />
 a=Trim(a)
 return +a
}

function NotItemsMsg()
{
 if ( NotItems() )
 {
   MsgI("NOORDERITEMS"); Sleep(2); return true
 }
 return false
}

function Jump2Tbl(NewTbl,hzmsk)
{
  var prm,a
  if ( typeof hzmsk == 'undefined' ) hzmsk=""
  if ( typeof(NewTbl) == null || typeof NewTbl == undefined ) return
  //if ( isNaN(NewTbl)) return
  //alert("Jump2Tbl.NewTbl="+NewTbl+" hzmsk="+hzmsk)

  //alert("JUMP")
  if ( !NotItems() )
  {
     if ( hzmsk !== "" ) 
     {
      prm="w4procbt.Jump2Tbl;"+hzmsk
      a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4POSMSK("",1)' varName='PRM' varValue='prm' />
      //alert("Jump2Tbl.a="+a)
     }
     else
     { if ( SaveOrderError() ) { Sleep(3) } }
  }

  prm="w4procbt.Jump2Tbl"
  a=<m:serverExec expr='D PUT^%W1PRM("DLVCSR",0) D KORD^W4MENUBT(JB) W 1' varName='PRM' varValue='prm' />

  ClickTable(NewTbl)
}

function ToDlv()
{
  if ( !NotItems() )
  {
   if ( SaveOrderError() ) { Sleep(2) }
  }

  //MsgI("MV2DLV")
  //setTimeout("ToDlv1()",1000)
  ToDlv1()
}

function ToDlv1()
{
  var prm="w4procbt.ToDlv"
  var a=<m:serverExec expr='W $$^W4TO("DLV")' varName='PRM' varValue='prm' />

  var to=OrdDetFirst()
  parent.location.replace(to)
}

function AskSale(mtn)
{
 var fr=parent.mnp
 if ( fr == null || fr == undefined ) return
 var frprt =fr.prt
 if ( frprt == null || frprt == undefined ) return
 frprt.AskSale(mtn)
}

function AskSaleTouch(win,mvc)
{
 var jsp
 if ( typeof mvc == undefined ) mvc='2'
 if ( mvc == '2' || mvc == "LM" ) jsp="w3sale" // PER SUM
 if ( mvc == '3' ) jsp="w4sale"// PER KAMUT

 noIfrHide=0;
 var wd,hg
 
 //alert("wd="+wd+" hg="+hg)

 var to=jsp+".jsp?JB="+GetJB()+"&TOUCH=1&MVC="+mvc
 //alert("AskSaleTouch.to="+to) 

 CallIfr(to,"ifr",parent.ord,10,"96%","96%","1%","2%")

 ShowBottom( GetJB(), "NOFUNC")
}


function EndOrdItemsRest()
{
 var pord=POrd()
 if ( typeof pord.EndOrdItemsRest !== 'function' ) return false
 pord.EndOrdItemsRest()
 return true
} 

function EndOrdItems()
{
 var prm=""
 var endit=<m:serverExec expr='W $$WAS^W4ORDENR' varName='PRM' varValue='prm' />
 var endit=Trim(endit) 
 if ( endit == '1' ) return false

 <m:if expr='$$^W4MSD(+$$GETP^%W1PRM("NMB"))!(+$$^W4DLVNPR(JB)=0)'>
  return ( EndOrdItemsRest() )
 </m:if>

 var fr=parent.mnp
 if ( fr == null || fr == undefined ) return false
 var frprt =fr.prt
 if ( frprt == null || frprt == undefined ) return false
 if ( typeof frprt.EndOrdItems !== 'function' ) return false
 frprt.EndOrdItems()
 return true
}

function TotOrd(param)
{
  if ( typeof param == 'undefined' ) param=""
  var prm="w4procbt.TotOrd;"+param
  var tot=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$TOTORD^W4GETSUM(JB,PRM)' varName='PRM' varValue='prm' />
  return tot
}

function TermPosMsk()
{
  if ( NotItems() )
  {
   MsgA("NOORDERITEMS")
   return
  }

  var prm="w4procbt.TermPosMsk"
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4POSMSK' varName='PRM' varValue='prm' />
  //alert("a="+a)
  if ( a !== "1" )
  {
   MsgA(a)
   return
  }

  var hrf=parent.location.href
  hrf=HrefWithoutPrmS(hrf,"&ORD")
  hrf=HrefWithoutPrmS(hrf,"&NEW")
  hrf=hrf+"&NEW=1"
  parent.location.replace(hrf)
}

function HzmMsk()
{
  var to="w4chchzmmsk.jsp?JB="+GetJB()
  parent.tfr.location.replace(to)
}


function TermOrd(vt)
{
 setCookie("MOUSEVT"+GetJB(),"",0)
 setCookie("PROCEND"+GetJB(),"",0)

 if ( typeof vt == 'undefined' )
 { 
  vt=""
 }
 vt=vt+""
 //alert('w4procbt.TermOrd.1')
 if (SoadVis()) return
 //alert('2')
 if ( NotItemsMsg() ) return
 //alert('3')
 if ( !ChkMinOrd() ) return
 //alert('4')
 setCookie("BPS"+GetJB(),'1',1)

 var prm="w4procbt.Termord"
 var mouse=<m:serverExec expr='W $$^W4DLVNPR(JB)' varName='PRM' varValue='prm' />
 //alert("mouse="+mouse)

 setCookie("MOUSEVT"+GetJB(),vt,1)
 setCookie("vt"+GetJB(),vt,1)
 //alert("vt="+ vt )

 var ussak=<m:serverExec expr='W $$USSAK^W4MENUBT' varName='PRM' varValue='prm' />
 //alert("ussak="+ussak)
 if ( ussak == '1' )
 {
   setCookie("SAK"+GetJB(),vt,1)
   GuestsQn()
   return
 }

 var us=<m:serverExec expr='W $$US^W4SALE(3)' varName='PRM' varValue='prm' />

 //alert("w4procbt.TermOrd.us="+us)

 if ( us == "1" )
 {
  var pord=parent.ord
  if ( pord !== null && pord !== undefined )
  {
   AskSaleTouch(pord,"3")
   return
  }
 }

 //var usah=<m:serverExec expr='W $$USAH^W4SALE' varName='PRM' varValue='prm' />
 //usah=Trim(usah) 
 //alert("w4procbt-Termord.usah="+usah)

 var totord=TotOrd()
 var prm=totord+""
 //alert("totord="+totord)
 var mtn=<m:serverExec expr='W $$MVC2^W3MVC(PRM)' varName='PRM' varValue='prm' />

 //alert("w4procbt.TermOrd.mtn="+mtn)

 if ( mtn !== "<PUSTO>" )
 {
  if ( mouse == '1' )
  {
   AskSale(mtn)
   return
  } 

  var pord=parent.ord
  //if ( pord !== null && pord !== undefined && !W6() )

  if ( pord !== null && pord !== undefined )
  {
   AskSaleTouch(pord,"2")
   return
  }
 }

 prm=""
 var endit=<m:serverExec expr='W $$WAS^W4ORDENR' varName='PRM' varValue='prm' />
 var endit=Trim(endit) 
 //alert("endit="+endit)
 if ( endit !== '1' )
 {
  if ( EndOrdItemsRest() ) return 
 }
 //alert('1')

 var prm=totord+""
 //alert("prm="+prm)
 var us=<m:serverExec expr='W $$US^WLMSALE(PRM)' varName='PRM' varValue='prm' />

 //alert("w4procbt.TermOrd.us="+us)

 if ( us == "1" )
 {
  var pord=parent.ord

  if ( pord !== null && pord !== undefined )
  {
   AskSaleTouch(pord,"LM")
   return
  }
 }

 if ( (!AskStayOrTake() && !AskCustName()) || W6() )
 {
  if ( SaveOrderError() ) return
 }

 //alert('2')
 <m:if expr='$$USRESTEMV^W4OPT&($D(@$$^W4ORD@(+$$GETP^%W1PRM("HZM"),"RESTEMV"))=0)'>
  var restemv=confirm(Txt4Msg("RESTEMV?"))
  if ( restemv )
  {
    var prm="w4opt.RestEMV"
    var a=<m:serverExec expr='W $$RESTEMV^W4OPT' varName='PRM' varValue='prm' />
    if ( a !=='0' ) { MsgA("ERROR "+a) }
    else { MsgA("DONE") }
  }
 </m:if>

 var to = "w4pay.jsp?JB=<m:out expr='$G(JB)' />&FAST=1"
 var prm='TermOrd;'+vt
 //alert("FAST") 
 var a=<m:serverExec expr='S VT=$$^W4PRMSRV(PRM) D PUT^%W1PRM("FASTPAY",VT) W 1' varName='PRM' varValue='prm' />

 if ( vt == "" ) to=to+"&FIRST=1"

 if ( vt !== "" )
 {
   var vz="SUM"
   if ( vt =='3' )
   {
    <m:if expr='$$EMV^W4PRM=0!($$EMV^W4PRM=2)'>
    vz='CRCARD'
    </m:if>

    <m:if expr='($$EMV^W4PRM=1!($$EMV^W4PRM=3)!($$EMV^W4PRM=4))&($$FCASUM^W4PRM!$$TAKEAWAY^W4HZMST(+$$GETP^%W1PRM("HZM")))'>
     vz='SUM'
    </m:if>

    <m:if expr='($$EMV^W4PRM=1!($$EMV^W4PRM=3)!($$EMV^W4PRM=4))&(+$$HZM^W4MSD(+$$GETP^%W1PRM("HZM"))&($$FCASUM^W4PRM=0))'>
     vz='CRCARD'
    </m:if>

    <m:if expr='$$CAJ^W4PRM=1'>
    vz='SUMCAJ'
    </m:if>
   }

   if ( vt =='4' ) vz='CUST'

   if ( vt == '7' )
   { 
    setCookie("FASTCIB"+GetJB(),"1",1)
   }

   if ( vt == '81' )
   { 
    setCookie("FASTVC"+GetJB(),"1",1)
   }

   if ( vt == '10' )
   { 
    setCookie("FASTTB"+GetJB(),"1",1)
   }

   to=to+"&VT="+vt+"&VZ="+vz
 }  

 if ( vt == "81" )
 {
   to="w4card.jsp?JB="+GetJB()+"&VP=VCARD&VZ=BONUS&HD=VCPAYMENT"
   var hrf="w4pay.jsp?JB="+GetJB()+"&FIRST=1"
   PutHrf("HRFWVPOP",hrf)
 }
 //alert('4')
 if ( EndOrderAsk(to,1,vt) ) return
 //alert('5')

 if ( vt !=="" ) PayInit(vt)

 <m:if expr='$$EMV^W4PRM&(+$$EMVARM^W4PAYKB=0)&($$EMVARM^W4PRM=0)' >
 if ( vt == '3' )
 {
  var prm='TermOrd;'
  var a=<m:serverExec expr='D SETTMPPAY3^W4PAYKB W 1' varName='PRM' varValue='prm' />
  //alert("a="+a)
 }
 </m:if>

 //alert("w4procbt.TermOrd.to="+to)
 parent.location.replace(to)
}

function PaymInLocal(kind)
{
 if ( typeof kind == 'undefined' ) kind=""
 if ( !ChkMinOrd() ) return

 var prm="w4menubt.PaymInLocal;"+kind
 //alert("PaymInLocal.kind="+kind)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^W3HZMST(JB,"CODTS",PRM) W 1' varName='PRM' varValue='prm' />
 //alert("SetKind")
 setCookie("BPS"+GetJB(),'1',1)

 var ussak=<m:serverExec expr='W $$USSAK^W4MENUBT' varName='PRM' varValue='prm' />
 //alert("ussak="+ussak)
 if ( ussak == '1' )
 {
   setCookie("SAK"+GetJB(),"S",1)
   GuestsQn()
   return
 }

 SaveAndExit()
}

function SaveAndExit(el)
{
 <m:if expr='$$GETP^%W1PRM("STAGE")=1'>
  var prm="w4procbt.SaveAndExit"
  var yes=confirm(Txt4Msg("AREYOUSURE"))
  if ( !yes ) return

  if (el) el.style.display="none"

  var a=<m:serverExec expr='W $$SBMSTG^W4MENUBT' varName='PRM' varValue='prm' />
  console.log("a="+a)
  if ( isNaN(a) ) 
  {
    var msg=ParseTxt(a,"<>",1,1)
    var prm=ParseTxt(a,"<>",2,2)
    MsgA(msg,prm)
    return
  }
  //alert("a="+a)
 </m:if>

 <m:if expr='$G(@$$^W4PRM@("PCOPNDRW"))'>
  var prm="SaveAndExit"
  var a=<m:serverExec expr=' D ^W4MDPPC D ^W4SETPC(PRINT,$G(%MDP("P"))) D ^W4PTHDLY W 1' varName='PRM' varValue='prm' />
 </m:if>

 <m:if expr='$$STAGE^W4PRM&$$HZM^W4MSL($$GETP^%W1PRM("HZM"))'>
 MsgI("DONE")
 </m:if>

 setTimeout(function(){ExitWindow(GetJB())},1000)
}

function SaveAndExitNoPrint()
{
 var prm="w4menubt.SaveAndExitNoPrint"
 var a=<m:serverExec expr='D PUT^%W1PRM("NOPRINT",1) W 1' varName='PRM' varValue='prm' />

 ExitWindow(GetJB())
}

function KillWasPsw()
{
 var prm="w4menubt.KillWasPsw" 
 var a=<m:serverExec expr='D KILL^%W1PRM("WASPSW") W 1' varName='PRM' varValue='prm' />
}

function SaveAndShowOrd(act,el)
{
 if ( typeof act == "undefined" ) act=""
 if ( AITest() ) return

 setCookie("PROCEND"+GetJB(),"SaveAndShowOrd("+act+")")
 if ( EndOrdItems() ) return

 if ( !ChkMinOrd()) return

 KillWasPsw()

 if ( typeof act == 'undefined' ) act=""

 var notitems=+NotItems2()
 //alert("notitems="+NotItems2())

 if ( notitems > 1 )
 {
  var prm="w4procbt.SaveAndShowOrd"
  var a=<m:serverExec expr='D ^W4CLORD W 1' varName='PRM' varValue='prm' />
 }

 if ( notitems == 1 )
 {
  var to=ExitTo(GetJB())
  PutHrf("HREFLS-S",to)
  parent.location.replace("w4fnd.jsp?JB="+GetJB()+"&VP=FNDORD&VZ=ORDNMB&FIRST=1&TABLE="+Nmb())
  return
 }
 
 //if ( NotItemsMsg() ) return

 prm="w4menubt.SaveAndShowOrd"

 <m:if expr='$$STAGE^W4PRM'>
  var a0=<m:serverExec expr='W $$SETNOMOD^W4MENUBT' varName='PRM' varValue='prm' />
 </m:if>

 if ( act == '2' )
 {
  var a=<m:serverExec expr='D PUT^%W1PRM("SBMORD",1) W 1' varName='PRM' varValue='prm' />
 }

 if ( !AskStayOrTake() && !AskCustName() )
 {
  var hz=SaveOrder()
  if (hz<1)
  {
   MsgI("ORDERSAVEERROR")
   Sleep(2)
   Back2Mlz()
   return
  }
 }

 var to="w4ordvw.jsp?JB="+GetJB()+"&FIRST=1"

 if ( act == '2' )
 {
  if ( hz !== null && hz !== undefined )
  {
    if ( hz > 0 )
    {
      CustCmntIn(hz)
    }
  }

  var who="AUTO" 

  <m:if expr='+$$GETP^%W1PRM("STAGE")=1'>
   var prm="w4procbt.SaveAndExit"
   var yes=confirm(Txt4Msg("AREYOUSURE"))
   if ( !yes ) return
   if (el) el.style.display="none"
   var a=<m:serverExec expr='W $$SBMSTG^W4MENUBT' varName='PRM' varValue='prm' />
   //alert("a="+a)
   if ( isNaN(a) ) 
   {
     var msg=ParseTxt(a,"<>",1,1)
     var prm=ParseTxt(a,"<>",2,2)
     MsgA(msg,prm)
     return
   }

   if ( EndOrderAsk(to,1) ) return
    
   parent.location.replace(OrdDetFirst())
   return
   //alert("a="+a)
  </m:if>

  <m:if expr='+$$NOPERMIT^W4PRM=0'>
   var who=prompt(Txt4Msg("WHOPERMIT"))
   if ( who == "" ) return
  </m:if>

  to=to+"&VT=PAYORD&WHO="+ClrRkv(who)
 }

 if ( act == '1' ) // -- hazaat mahir
 {
  var hrf=OrdDetFirst()
  PutHrf("HRFHB-S",hrf)
  to="w4pchbp.jsp?JB="+GetJB()+"&HZMH=1&EDIT=1"

  <m:if expr='$$DELIS^W4PRM'>
   to=to+"&DESCR=1"
  </m:if>
 }

 if ( EndOrderAsk(to,1) ) return

 to=to+"&ORD="+hz
 //alert("to="+to)
 parent.location.replace(to)
}


function Back2OrdHeader()
{
 var hrf=HrefWithoutFirst(parent)
 PutHrf("DLVEDIT",hrf)
 setCookie("DLVEDIT"+GetJB(),"1")
 var to="w3orddet.jsp?JB="+GetJB()+"&LKH=<m:out expr='$$NMB^W3HZMST(JB)' />&W4LKH=1"
 parent.location.replace(to)
}

function Show(jb,ur,to)
{
  //alert("w4menubt.Show; to="+to+" ur="+ur)
  if ( typeof ur == 'undefined' ) return 
  if ( typeof to == 'undefined' ) return 

  if (to.indexOf("undefined") > -1 ) return

  <m:if expr='$$FASTGRD^W4HD'>
   HdReload()
  </m:if> 
  
  Tfr("PARENT").location.replace(to)
  OrdReload(jb,ur)

}

function CancelAI()
{
  var prm="w4menubt.CancelAI"
  var a=<m:serverExec expr='W $$CANCELAI^W4MENUBT' varName='PRM' varValue='prm' />
  var pttfr=Tfr("PARENT").tfr
  if ( pttfr !== null && pttfr !== undefined )
  {
   pttfr.MsgI("ACTIONCANCELLED")
   Sleep(2) 
  }

  var href=parent.location.href
  //alert("CancelAI: href="+href)
  parent.location.replace(href)
}

function MsgAI(txt)
{
  var to="w4msgai.jsp?JB="+GetJB()+"&TXT="+txt
  //alert("MSGai. to="+to)
  var ptt=Tfr("PARENT").tfr 
  if ( ptt !== null && ptt !== undefined )
  {
   CallIfr(to,"ifr",parent.tfr.tfr,100,"90%","90%")
   return
  }
  var ptfr=parent.tfr
  if ( ptfr !== null && ptfr !== undefined )
  {
   CallIfr(to,"ifr",ptfr,100,"90%","90%")
   return
  }
}

function Back2Ur(jb,ur)
{ 
 var to
 //alert("Back2Ur")
 if ( Small() )
  {
    to=ToMnSmall('0','ORD')
    parent.location.replace(to)
    return
  }

  var cdkv=Cdkv()
  //var srch="<m:out expr='$$GETP^%W1PRM("SRCH")' />"
  var prm="w4menubt.Back2Ur"
  var srch=<m:serverExec expr='S A=$$CLWEB^%L1FRM($$GETP^%W1PRM("SRCH")) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  srch=Trim(unescape(srch))
  //alert("srch="+srch)

  if ( cdkv =="" || cdkv == "0" || isNaN(cdkv) || GrIt() )
  { 
    to=ToTfr()
  }
  else if ( srch == "<PUSTO>" )
  { 
    to="w4hzprtn.jsp?JB="+jb+"&CDKV="+cdkv+"&SHID=&FIRST=1";
  } 
  else
  { 
     to="w4hzprtn.jsp?JB="+jb+"&SRCH="+srch+"&FIRST=1"
     //alert("to="+to)
  }

  Tfr("PARENT").location.replace(to)
}

function ClickTable(sh)
{
 //alert("w4procbt.ClickTable.sh="+sh)
 var mlz=""
 if ( sh.indexOf(",") > -1 )
 {
   mlz=ParseTxt(sh,",",2,2)
   sh=ParseTxt(sh,",",1,1)
 }
 var prm="w4menubt.ClickTable;"+sh

 var a=<m:serverExec expr='S NMB=$$^W4PRMSRV(NMB) W $$D^W4L(NMB)' varName='NMB' varValue='prm' />
 if ( a == '0' )
  {
    MsgI("TABLENOTEXIST",sh)
    return;
  }
 
 a=<m:serverExec expr='S NMB=$$^W4PRMSRV(NMB) W $$BUSY^W4KLFL(NMB)' varName='NMB' varValue='prm' />
 if ( a !== '0' )
  {
    MsgI("TABLEISBUSY",a)
    return;
  }
  var prm="w4hzgsh.ClickTable1;"+sh+";"+mlz

  //alert("Click2Table-JUMP.prm="+prm)
  a=<m:serverExec expr='S NMB=$$^W4PRMSRV(NMB) W $$JUMP^W4HZGSH(NMB)' varName='NMB' varValue='prm' />
  
  if ( parseInt(a) > 0 )
  {
   parent.location.replace("w4menu.jsp?JB="+GetJB()+"&ORD="+a+"&FIRST=1")
  }
  else
  {
   parent.location.replace("w4menu.jsp?JB="+GetJB()+"&NMB="+sh+"&FIRST=1")
  }
}

function Mv2Tbl()
{
  var prm="w4ordvwfn.MvTblAllFree"
  var a=<m:serverExec expr='W $$MVALL^W4MENUBT' varName='PRM' varValue='prm' />
  parent.location.replace("w4hzgmlz.jsp?JB="+GetJB())
}

function Exit1()
{
  var prm="Exit1.1"
  var noex=<m:serverExec expr='W +$$NOCONTENT^W4MENUBT&($$GETP^%W1PRM("HZM")>0)' varName='PRM' varValue='prm' />
  if ( +noex > 0 )
  {
    var prm="Exit1.2"
    MsgA("TODELPRESSDELORD")
    var a=<m:serverExec expr='W $$^W4GETHZ($$GETP^%W1PRM("HZM"))' varName='PRM' varValue='prm' />
    POrd().location.reload()
    return 
  }

  setCookie("EXIT1"+GetJB(),1,1)
  Exit()
}

function Exit()
{
 //alert("Exit")
 var cnc=getCookie("QNATCNC"+GetJB())
 if ( cnc == null || cnc == undefined ) cnc='0'
 setCookie("QNATCNC"+GetJB(),"",0)

 var to,a
 var prm=""
 //alert("tfr="+Tfr("PARENT") )
 var hrf=Tfr("PARENT").location.href
 //alert("Exit.hrf="+hrf)
 var jb=GetJB()
 var txt=StPar()
 //alert("txt="+txt)
 var lv=ParseTxt(txt,"~",1,1)
 var cd=CD(txt)
 var shid=ShId()
 var ur=Ur()

 if ( ur == 5 && !AIN() ) ur=4

 prm="w4menubt.Exit-0;"+ur
 a=<m:serverExec expr='N UR S UR=$$^W4PRMSRV(PRM) D KILL^%W1PRM("NOFUNC") W 1' varName='PRM' varValue='prm' />

 var nmb=Nmb()

 //alert("w4procbt.Exit: ur="+ur+" hrf="+hrf+" cd="+cd+" shid="+shid)

 if ( UrComment(ur)) // -- comments edit process
  {
   ur=ParseTxt(ur,"C",1,1)
   if ( ur =='' ) return ;
   // --- back to old level

   prm="w4menubt.Exit;"+ur
   a=<m:serverExec expr='N UR S UR=$$^W4PRMSRV(PRM) D KILLTMPCI^W4MENU(UR) D SETUR^W4MENU(UR) W 1' varName='PRM' varValue='prm' />
   //alert("Exit.comments.ur="+Ur())
   ShowBottom(jb)
   
   var cmnt=Tfr().document.getElementById("ifrcmnt") // hide cmnt
   //alert("Exit.comments.cmnt="+cmnt) 
   if (cmnt !== undefined && cmnt !== null )
    { cmnt.style.visibility = 'hidden' ; }

   tsf=0
   if ( lv == 0 )
    {
     var tsf=Tsf(cd)
    }
   if ( shid.indexOf("LV") < 0 ) return // --- not edit

   if (( ur == 2  && ( tsf || Ezat(cd) )) || (ur == 4 && tsf )) // -- after comments from items level --> show addons
   {
     Tfr().ShowAdd(jb,nmb,txt)
   }

   return ;
  }   // -------------------------------- end comments


 // ----------------------- was items level ----------

 //alert("Exit.items.hrf="+hrf+"  ur="+ur)
 ur=parseInt(ur)

 if ( hrf.indexOf("w4hzprtn.jsp")>-1 && ur < 3 && OneGr()=="" ) 
 {
  prm="w4menubt.Exit1"
  a=<m:serverExec expr='D VOZVR2^W4MENU W +$$GETP^%W1PRM("FULLFAST") D KILL^%W1PRM("FULLFAST"),KILL^%W1PRM("CDKV")' varName='PRM' varValue='prm' />
  //alert("Exit-vozvr2:"+a)

  <m:if expr='+$$GRITVW1^W4PRM'>
   to="w4grit.jsp?JB="+GetJB()+"&FIRST=1"
   //alert("Exit.items.grit.to="+to)
   parent.tfr.location.replace(to)
   return
  </m:if>

  <m:if expr='$$^W6'>
   ToKioskMenu()
   return
  </m:if>

  to="w4hztfr.jsp?JB="+jb //+"&FIRST=1"

  Tfr().location.replace(to);
  HdReload()
  //alert("Exit2.ur="+Ur())
  ShowBottom(jb)
  return;

 } // ------------------------- end items level --------------


 // ------------------- was addons level ---------------------

 if ( hrf.indexOf("w4hztsf.jsp")>-1 || hrf.indexOf("w4hzai.jsp") > -1 || hrf.indexOf("w4menubt.jsp")>-1 || (hrf.indexOf("w4hzord.jsp")>-1 && Small()) )
 {
  //alert("w4procbt.w4hztsf.addons.ur="+ur)

  if ( ur == 5 ) // was addons of item of busyness lunch
  {
   var prm="w4menubt.Exit-5"
   var stpar0=<m:serverExec expr='D VOZVR5^W4MENUBT W $$^W4RSTPAR' varName='PRM' varValue='prm' />
   
   //alert("cd="+cd+"  txt="+txt )
   if ( IsPizza(cd) > 0 )
   {
    to="w4menu.jsp?JB="+GetJB()
    parent.parent.location.replace(to)
    return
   }
   to="w4hzai.jsp?JB="+jb+"&TXT1="+stpar0+"&TXT2="+CurGrAI()
   //alert("to="+to)
   Show(jb,ur,to)
   return
  } // -- ur=5

  var cdkv=Cdkv()

  var prm=""
  //alert("w4procbt.Exit.addons.shid="+shid)
  if ( shid.indexOf("LV1") > -1 && ur == 4 ) // -- was edit of tree addons level
  {
    ur=3
  }

  if ( ur == 4 && OneSet() !=='0' ) { ur=3 } // -- one set of tree addons level

  if ( ur == 4 && AllSetChoiced() ) { ur=3 } // -- all sets was choiced

  if ( ur == 4 && NewAI() ) { ur=3 }

  //alert("w4procbt.Exit2.addons.ur="+ur)

  if ( ur == 3 ) // --- group addons level or normal addons
   {
     prm="w4procbt.Exit2;"+cnc
     //alert("ur3.prm="+prm) 
     var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVEAI^W4MENUBT(PRM)' varName='PRM' varValue='prm' />
     a=Trim(a)
     //alert("w4procbt.ur3.a="+a) 
    
     if (a !== '1' )
     { 
      MsgAI(a)
      return
     }

    var wasopen= WindowWasOpened()
    //alert("wasopen="+wasopen)

    if ( wasopen )
    {
     CloseIfrWindow()
     HdReload()
     OrdReload(jb,ur)
     //alert("Exit.OrdReload.jb="+jb+"  ur="+ur)
     BotReload()
     return
    }

    var hrfp=parent.location.href
    //alert("w4procbt.Exit.hrfp="+hrfp)

    if ( hrfp.indexOf("w4menu.jsp?") > -1 )
    {
     var itshow=ParseTxt(hrfp,"&ITEMSHOW=",2,2)
     itshow=ParseTxt(itshow,"&",1,1)
     var shid=ParseTxt(hrfp,"&SHID=",2,2)
     shid=ParseTxt(shid,"&",1,1)
     //alert("itshow="+itshow)
     if ( itshow !=="" || shid !=="" )
     { 
       ReviewW4Menu()
       return
     }
    } 

    Back2Ur(jb,ur) 
    <m:if expr='$$FASTGRD^W4HD'>
     HdReload()
    </m:if> 
    OrdReload(jb,ur)
    BotReload()
    return 
  } // -- ur=3

  if ( ur == 4 ) // -- was tree addons level
   {
    prm="w4menubt.Exit3"
    var prt=<m:serverExec expr='S A=$P($$^W4RSTPAR,"~",2) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
    if ( prt == "<PUSTO>" ) prt = " "
    //alert("w4menubt.Exit3.prt="+prt)
    prm="w4menubt.Exit4"
    var a=<m:serverExec expr='D VOZVR4^W4MENUBT W 1' varName='PRM' varValue='prm' />
    //alert("Exit4.a="+a)
    to="w4hztsf.jsp?JB="+jb+"&SHID="+shid+"&TXT=0~"+escape(prt)
   }

  //alert("to="+to)
  Show(jb,ur,to)

  return;
 } // -------------------- end addons level -------------------------

 // ----------------- ( groups : exit without updates ) -------

 KillAIOrdCk()

 prm="w4menubt.Exit"
 var a=<m:serverExec expr='W $$NEWLINES^W4MENUBT' varName='PRM' varValue='prm' />
 a=Trim(a)

 //alert("without updates.a="+a)

 if ( a=='0' )
 {
  SaveNoMod()
  return
 }

 if ( a=='2' )
 {
  var Del=getCookie("EXIT1"+GetJB())
  if ( Del !== null && Del !== undefined )
  {
   if ( Del == '1' )
   {
    if ( parent.bot !== null && parent.bot !== undefined )
    {
     setCookie("EXIT1"+GetJB(),"",0)
     Tfr("PARENT").location.replace("w4yesno.jsp?JB="+GetJB()+"&YES=parent.bot.ExitFromOrder()&NO=RestMenu()&ASK=ORDBECANCELLED")
     return
    }
   }
  }
 }

 LevelUp(jb)
}

function ExitFromOrder()
{
 <m:if expr='$$SUPER^W3PRM!$$GETP^%W1PRM("W4CP")'>
  var prm="ExitFromOrder"
  if ( !NotItems() )
  {
   var prm="ExitFromOrder"
   var a=<m:serverExec expr='D ^W4CLEAR W 1' varName='PRM' varValue='prm' />
   var to="w4menu.jsp?JB="+GetJB()+"&NMB="+Nmb()+"&ORD=0&FIRST=1"

   <m:if expr='$$GETP^%W1PRM("W4CP")'>
   to=ExitTo(GetJB())
   //alert("to="+to)
   parent.location.replace(to)
   return
   </m:if>

   return
  }
 </m:if>

 SaveNoMod()
}

function SaveNoMod()
{
 var prm="w4menubt.SaveNoMod"
 var a=<m:serverExec expr='W $$^W4RSTEND($$^W4TMPORD,$$^W4MAIN("TMPORDO"))' varName='PRM' varValue='prm' />

 LevelUp(GetJB(),'0')
}

function ToOrdVw(jb)
{
 return "w4ordvw.jsp?JB="+jb+"&ORD=<m:out expr='$$GETP^%W1PRM("HZM")' />&FIRST=1"
} 

function Exit2MM()
{
 var fex=parent.parent.ifrHide
 //alert("Exit2MM.typeof fex="+(typeof fex))
 if ( typeof fex == 'function' )
 { 
  parent.parent.ifrHide('MUST')
  return
 }

 BackHref("HRF",parent)
}

function ExitTo(jb)
{
 KillAIOrdCk()
 KillWasPsw()

 var prm="w4menubt.ExitTo;"+Nmb()
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D ^W4KLFL(PRM) W 1' varName='PRM' varValue='prm' />

 var to=""
 //alert("ExitTo.jb="+jb)
 var dlvweb='<m:out expr='$$GETP^%W1PRM("DLVWEB")' />'
 //alert("w4menubt.dlvweb="+dlvweb)
 if ( dlvweb !== "" )
 {
   return ToOrdVw(jb)
 }

 <m:if expr='$$GETP^%W1PRM("DLVCSR")'>
   to=OrdDetFirst()
   var ed=getCookie("DLVEDIT"+GetJB())

   if ( ed !== null && ed !== undefined )
   {
    setCookie("DLVEDIT"+GetJB(),"",0)
    
    if ( ed == 1 ) 
     {
      to=ToOrdVw(jb)
     }
   }

 </m:if>

 
 <m:if expr='$$^W4MTAW&(+$$POS^W4MTAW=0)!$$TOTABLES^W4PAYFN!($$TOITEMS^W4PAYFN&(+$$KUPA^W4PLUK($$^W4MYDVN)=0))' >
  if ( to == "" )
  {
   to="w4hzgsh.jsp?JB="+jb+"&MLZR=<m:out expr='$$GET^%W1PRM("MLZR")' />&NEW=1"
  }
 </m:if>

 //alert("ExitTo.to="+to)
 if ( to == "")
 { 
  to=GoHome4()
 }
 //alert("ExitTo.to1="+to)
  
 return to
}

function AITest()
{
 //return false
 if ( parseInt(Ur()) > 2 ) return false

 if ( AIOrd() )
 {
  var prm="w4menubt.AITest"
  var a=<m:serverExec expr='D VOZVR3^W4MENUBT W 1' varName='PRM' varValue='prm' />
 }

 if ( AIOrd() )
 { 
  var a=getCookie("AIORD"+GetJB())
  if ( a !== null && a !== undefined )
  {
   if ( a=='1' ) 
   { 
     KillAIOrdCk()
     return false
   }
  }

  MsgA("ORDERSAVEERROR")
  setCookie("AIORD"+GetJB(),1,1)
  return true 
 
 }

 return false 
}

function ExitWindow(jb)
{ 
 if ( typeof jb == "undefined" ) jb = GetJB()
 
 if ( AITest() ) return

 setCookie("PROCEND"+GetJB(),"ExitWindow("+jb+")",1)
 if ( EndOrdItems() ) return
 
 if ( typeof hesh == 'undefined' ) hesh=""
 if ( !NotItems() )
 {
  if ( !AskStayOrTake() && !AskCustName())
   { 
    if ( SaveOrderError() ) { Sleep(2) }
   } 
 }

 //alert("E-W4")
 
 LevelUp(jb)
}

function LevelUp(jb,ask,hesh)
{

 KillAIOrdCk()
 setCookie("PSW"+GetJB(),"",0)

 if ( typeof ask == 'undefined' ) ask = '1'
 if ( typeof hesh == 'undefined' ) hesh = ''

 if ( +NotItems2() > 1 )
 {
  var prm="w4procbt.LevelUp"
  var a=<m:serverExec expr='D ^W4CLORD W 1' varName='PRM' varValue='prm' />
 }

 <m:if expr='$$^W6' >
 var ur=Ur()
 if ( ur == '2')
 { 
  ToKioskMenu()
  return
 }
 </m:if>
 
 <m:if expr='$$^W4HUZ' >
 var ur=Ur()
 //alert("LevelUp.ur="+ur) 
 if ( !isNaN(ur) )
 { 
  if ( +ur < 3 )
  {
   ExitHuz()
   return
  }
 }
 </m:if>
 
 //alert("LevelUp")
 var to=ExitTo(jb)

 if ( ask == "0" )
 {
  <m:if expr='$$MM^W4PRM'>
   Exit2MM()
   return 
  </m:if>
 }

 if ( !NotItems() && ask == '1')
 {
  if ( AskStayOrTake() ) 
  {
   setCookie("to"+GetJB(),to,1)
   //alert("StayOrTake")
   StayOrTake()
   return
  }

  if ( AskCustName() ) 
  {
   //alert("AskCustName")
   setCookie("to"+GetJB(),to,1)
   CustName()
   return
  }
 }
 //alert("LevelUp.to="+to)

 var prm='w4menubt.LevelUp' 
 var a=<m:serverExec expr='N HZM,A S HZM=$$GETP^%W1PRM("HZM") S A=HZM_"^"_($$HZM^W4MSL(HZM)&$$CODTS^W4HZMST(HZM)<3&$$ITRA^W4HZMST(HZM)) W A' varName='PRM' varValue='prm' /> 
 a=Trim(a)
 //alert("a="+a)
 var hzm=ParseTxt(a,"^",1,1)
 var codts=ParseTxt(a,"^",2,2)

 if ( codts=='1' && to.indexOf("w3orddet.jsp") > -1 )
 {
  to="w4ordvw.jsp?JB="+jb+"&ORD="+hzm+"&FIRST=1"
 }

 parent.location.replace(to)
}

function Back2Mlz()
{
 //var to="w4hzgmlz.jsp?JB="+GetJB()+"&FIRST=1"
 var to=GoHome4('1')
 parent.location.replace(to)
}

function SaveSmallOrder()
{
 SaveOrder()
 Back2Mlz()
}

function ItFocus(clr)
{
 if ( typeof clr == 'undefined' ) clr=""

 var ptfr=parent.tfr
 if ( ptfr !== null && ptfr !== undefined ) 
 {
  var ifr=GetId("ifr",ptfr)
  if ( ifr !== null && ifr !== undefined )
  {
   if ( ifr.style.visibility == "visible" ) return
  }
 }

 //alert("focus.clr="+clr)
 ItemCodeFocus(self,clr)
}

function MvIt2TbDel(ord)
{
  var hrf=parent.location.href
  PutHrf("HRFMENU",hrf)
  var to="w4itd.jsp?JB="+GetJB()+"&ORD="+ord+"&NEW=1&TBDEL=1"
  parent.location.replace(to)
} 

function SoadVis()
{
  if ( Tfr() == undefined || Tfr()== null ) { return false }
  var ifr=Tfr().document.getElementById("ifr")
  if ( ifr == null || ifr == undefined ) return false
  //alert("SoadVis.href="+ifr.location.href)
  if ( ifr.style.visibility == 'visible' ) { return true }
  return false
}


function JuncOrd(ord)
{
  var hrf=parent.location.href
  PutHrf("HRFMENU-S",hrf)
  var prm="w4procbt.JuncOrd;"+ord
  setCookie("JUNC"+GetJB(),"1",1)
  var a=<m:serverExec expr='N ORD S ORD=$$^W4PRMSRV(PRM) D PUT^%W1PRM("MOVEFROM",$$NMB^W4HZMST(ORD)_";"_ORD_";"_$$MKBL^W4HZMST(ORD))  N A S A=$$MVALLBUSY^W4ORDVFN D:A<1 KILL^W4MVFROM W +A' varName='PRM' varValue='prm' />
  //alert("a="+a) 
  if ( +a<1 )
   { 
    setCookie("JUNC"+GetJB(),"",0)
    ShowMsg(a)
    BackHref("HRFMENU",parent)
    return
   }

  to="w4hzgsh.jsp?JB="+GetJB()+"&MLZR=<m:out expr='$$GETP^%W1PRM("MLZR")' />&NEW=1"
  parent.location.replace(to)
} 
