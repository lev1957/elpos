var w1procgoldel=null
var PRINTDELAY=7000

<%@ include file="w1prcb.jsp" %>
 
<m:if expr='$$KBVRT^W4PRM'>
 <%@ include file="w4kbabc.jsp" %>
</m:if>

function HideSubMenu()
{
 var phrf=parent.location.href
 if ( phrf.indexOf("w4bo.jsp") > -1 || phrf.indexOf("w5bo.jsp") > -1 )
 {
  parent.ifrHide('MUST',window.frameElement.id)
  return
 }

 var msd=<m:out expr='+$$GETP^%W1PRM("MSD")' />
 if ( msd == 0 ) msd=1
 var to="w4main.jsp?MSD="+msd+"&NEW=1"
 parent.location.replace(to)
}

function LenDlm(Str,Dlm)
{
 return Str.split(Dlm).length ;
}

function Small()
{
 var a=getCookie("SMALL"+GetJB())
 //alert("Small.a="+a)
 if ( a == null || a == undefined ) return false
 if ( a !=="1" ) return false 
 return true
}

function W6()
{
 var a='<m:out expr='+$$^W6' />'
 //alert("Small.a="+a)
 if ( a !=="1" ) return false 
 return true
}

function SaveBackHref(codlink)
{
 if ( typeof codlink == "undefined" ) codlink=""
 if ( codlink == "" ) return

 if (codlink.indexOf("-S") < 0 ) codlink=codlink+"-S"
 var win=self
 <m:if expr='$$NEWMENU^W4PRM'>
 win=parent 
 </m:if>

 var link=HrefWithoutFirst(win)
 //alert("link="+link)
 link=HrefWithoutPrmS(link,"&PRSNLPROC")
 PutHrf(codlink,HrefWithoutFirst(win))
} 

function DoJspLink(to,Clear)
{
  if ( typeof Clear == "undefined" ) Clear=2
  var win=self
  <m:if expr='$$NEWMENU^W4PRM'>
  win=parent 
  var prm="w1prcg.DoJspLink;"+Clear
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLEARMENU^W4BO(PRM)' varName='PRM' varValue='prm' />
  </m:if>

  win.location.replace(to)
}

function FindElOld()
{
  var t=GetId("TblMenu")
  var el=""
  if (!t)return
  for ( var i=0 ; i < t.rows.length; i++ ) {
   var el=t.rows[i].cells[2]
   if ( el ) {
     if ( el.style.textDecoration == "underline" ) return el
   }
  }
  return el
}

var elmenuold=null

function SubMenu3(to)
{
  <m:if expr='+$$NEWMENU^W4PRM=0'>
   self.location.replace(to)
   return
  </m:if>

  elmenuold=FindElOld()
  if ( elmenuold !== null && elmenuold !== undefined && elmenuold !=="" ) elmenuold.style.textDecoration=""

  var el=null
  if ( event !== null && event !== undefined ) el=event.target

  if (el) {
   el.style.textDecoration="underline"
   elmenuold=el
}

  var ifr=GetId("ifr3",parent)
  ifr.style.visibility="visible"
  ifr.src=to
  var prm="w1prcg.SubMenu3;"+to
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("BOTO3",PRM) W $$CLEARMENU^W4BO(3)' varName='PRM' varValue='prm' /> 

  var ifr=GetId("ifr4",parent)
  ifr.style.visibility="visible"
  ifr.src=""
}

function SubMenu4(to)
{
  <m:if expr='+$$NEWMENU^W4PRM=0'>
   self.location.replace(to)
   return
  </m:if>

  elmenuold=FindElOld()
  if ( elmenuold !== null && elmenuold !== undefined && elmenuold !=="" ) elmenuold.style.textDecoration=""

  var el=null
  if ( event !== null && event !== undefined ) el=event.target

  if (el) {
   el.style.textDecoration="underline"
   elmenuold=el
  }

  var ifr=GetId("ifr4",parent)
  ifr.style.visibility="visible"
  ifr.src=to
  var prm="w1prcg.SubMenu4;"+to
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("BOTO4",PRM) W 1' varName='PRM' varValue='prm' /> 
}

function SaveScrSize()
{
 var wd=screen.availWidth
 var hg=InnerHeight(self)
 var prm="w4main.OnLoad;"+wd+";"+hg
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N WD,HG S WD=$P(PRM,";"),HG=$P(PRM,";",2) D:WD>1000!($$^W4TABLET=2) PUT^%W1PRM("WDSCR",WD),PUT^%W1PRM("HGSCR",HG) W 1' varName='PRM' varValue='prm' />
}

function GetHTML(idname,win)
 { 
   if ( typeof win == 'undefined' ) win=self
   var a=GetId(idname,win);
   var vl
   if ( a===null || a=== undefined ) return "";
   //return a.innerHTML// - 31/05/26
   return a.innerText
 }

function GetNumHTML(idname,win)
 {
   if ( typeof win == 'undefined' ) win=self
   var a=GetId(idname,win);
   var vl
   if ( a===null || a=== undefined ) return "" ;
   var vl=ClearNum(a.innerHTML)
   if ( vl== "" ) return ""
   return vl
 }

function GetLen(idname)
 { var a=GetId(idname);
   if ( a===null || a=== undefined ) return "";
   return a.length
 }

function LeadZero(nmb,len)
{
  var i
  nmb=nmb+""
  for ( i = nmb.length ; i<len ; i++ )
  {
   nmb="0"+nmb
  }
  return nmb
}

function FocSelID(ID,wnd)
{
 if ( typeof wnd == 'undefined' ) { wnd=self } 
 var el=wnd.document.getElementById(ID)
 FocSel(el)
}

function FocSelTO(ID,wnd)
{
 novld=true
 if ( typeof wnd == 'undefined' ) { wnd=self } 
 if ( wnd !== self ) return ; 
 var el = GetId(ID)
 if ( el == null || el == undefined ) return
 if (el.type !== 'text' && el.type !== 'password' ) return;
 setTimeout("FocSelID('"+ID+"')",100)
}

function isTextSelected(input) {
    if (typeof input.selectionStart == "number") {
        return input.selectionStart == 0 && input.selectionEnd == input.value.length;
    }
    return false
}

function Tablet()
{
  <m:if expr='$$^W4TABLET'>
   return true
  </m:if>
   return false
}

function TabletValue()
{
  return '<m:out expr='+$$^W4TABLET' />'
}

function SetMsgTop(top)
{
 var prm="w1procg.SetMsgTop;"+top
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("MSGTOP",PRM) W 1' varName='PRM' varValue='prm' />
}

function GetMsgTop()
{
 var prm="w1procg.GetMsgTop"
 var a=<m:serverExec expr='W +$$GET^%W1PRM("MSGTOP")' varName='PRM' varValue='prm' />
 a=Trim(a)
 return a
}

function KillMsgTop()
{
 var prm="w1procg.KillMsgTop"
 var a=<m:serverExec expr='D KILL^%W1PRM("MSGTOP") W 1' varName='PRM' varValue='prm' />
}

function MsgA(Txt,Prm)
 {
  if ( typeof Txt == 'undefined' ) Txt=""
  if ( typeof Prm == 'undefined' ) Prm=""

  alert(Txt4Msg(Txt,Prm));
  //window.top.w1prcgAlert(Txt4Msg(Txt,Prm))
}

function MsgAN(Txt,Prm,Kind,PrmDial,DialogStyle)
{
  if ( typeof Kind == 'undefined' ) Kind=1 
  if ( isNaN(Kind) ) Kind=1
  if ( +Kind < 1 ) Kind=1

  if ( typeof PrmDial == 'undefined' ) PrmDial=""
  if ( typeof DialogStyle == 'undefined' )
  {
    DialogStyle=""
  }
  if ( DialogStyle !== "" )
  {
    var bgc=ParseTxt(DialogStyle,"~",1,1)
    var wd=ParseTxt(DialogStyle,"~",2,2)
    var hg=ParseTxt(DialogStyle,"~",3,3)
    var top=ParseTxt(DialogStyle,"~",4,4)
    var left=ParseTxt(DialogStyle,"~",5,5)
  }

  var Dialog=GetId("dialogMsga")
  //alert("Dialog="+Dialog)

  var TxtDialog=GetId("dialogMsgaTxt")

  var ButtonYes=GetId("dialogButtonYes")
  var ButtonNo=GetId("dialogButtonNo")
  var ButtonClose=GetId("dialogButtonClose")
  var TblYesNo=GetId("dialogTblYesNo")
  var DialogSelect=GetId("dialogSelect")
  var DivDialogSelect=GetId("dialogDivSelect")

  //alert("Kind="+Kind+"  Dialog="+Dialog+" Dialog.showModal="+Dialog.showModal )

  if ( Kind == 1 && (Dialog == null || Dialog ==undefined ) )
  {
    MsgA(Txt,Prm)
    return
  } 

  if ( typeof Dialog.showModal !== 'function' && Kind == 1 )
  {
      MsgA(Txt,Prm)
      return
  }

  if ( typeof Dialog.showModal !== 'function' && Kind == 2 )
  {
    var yes=confirm( Txt4Msg(Txt,Prm) )
    return yes
  }

  if ( Kind == 2 && (Dialog == null || Dialog ==undefined ) )
  {
    //alert("Dialog="+Dialog + "Kind="+Kind )
    var yes=confirm( Txt4Msg(Txt,Prm) )
    return yes
  } 

  if ( typeof Dialog.showModal !== 'function' && Kind == 3 )
  {
    var yes=prompt( Txt4Msg(Txt,Prm) )
    return yes
  }

  if ( Kind == 3 && (Dialog == null || Dialog ==undefined ) )
  {
    var yes=prompt(Txt4Msg(Txt,Prm) )
    return yes
  } 

  // -------------------------------------------------------------------

  if ( Kind == 1 )
  {
   if ( ButtonClose !== null && ButtonClose !== undefined ) 
   {
    GetId("dialogSpace2").innerHTML="&nbsp;"
    ButtonClose.style.display="block"
   }
  }
  
  if ( Kind == 2 )
  {
    if ( TblYesNo !== null && TblYesNo !== undefined ) 
    {
     var YesValue =ParseTxt(PrmDial,"~",1,1)
     if ( YesValue == '' ) YesValue='<m:out expr='$$^%W1DICT("SUBMIT")' />'
     ButtonYes.innerHTML=YesValue
 
     var NoValue =ParseTxt(PrmDial,"~",2,2)
     if ( NoValue == '' ) NoValue='<m:out expr='$$^%W1DICT("CANCEL")' />'
     ButtonNo.innerHTML=NoValue

     var prmDialYes=ParseTxt(PrmDial,"~",3,3)
     var prmDialNo=ParseTxt(PrmDial,"~",4,4)

     TblYesNo.style.display="block"
     GetId("dialogSpace2").innerHTML="&nbsp;"
    }
  }
  if ( Kind == 3 && DivDialogSelect !== null && DivDialogSelect !== undefined)
  {
    var prm="w1prcg.MsgAN;"+PrmDial
    var st=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$$OPTIONS^W4MSGDLG(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
    st=Trim(st)
    //alert("st="+st)
    DialogSelect.innerHTML=st
    DivDialogSelect.style.display="block"
  } 
  
  TxtDialog.innerHTML=Txt4Msg(Txt,Prm)

  if ( bgc !== "" ) Dialog.style.backgroundColor=bgc
  if ( wd !== "" ) Dialog.style.width=wd
  if ( hg !== "" ) Dialog.style.height=hg
  if ( top !== "" ) Dialog.style.top=top
  if ( left !== "" ) Dialog.style.left=left

  Dialog.showModal()

  //alert("bgc="+bgc+ " wd="+wd)

  return -2
}


function Sleep(sec)
{
 var prm="w1procg.Sleep;"+sec
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) H +PRM W 1' varName='PRM' varValue='prm' />
}

function SleepJS(sec)
{
var ms=sec*1000
  return new Promise(resolve => setTimeout(resolve, ms));
}

function WindowLeft(win)
{
  if ( typeof win == 'undefined' ) win=self
  if ( navigator.appName.indexOf("Explorer") > -1 )
   {
     return win.screenLeft+10
   }
   else
   {
     return win.screenX+10
   }
}

function WindowTop(win)
{
  if ( typeof win == 'undefined' ) win=self
  if ( navigator.appName.indexOf("Explorer") > -1 )
   {
     return win.screenTop+10
   }
   else
   {
     return win.screenY+10
   }
}

function InnerWidth(win)
{
  if ( typeof win == 'undefined' ) win=self
  if ( navigator.appName.indexOf("Explorer") > -1 )
   {
     return win.document.body.clientWidth
   }
   else
   {
     return win.innerWidth
   }
}

function InnerHeight(win)
{
  if ( typeof win == 'undefined' ) win=self
  if ( navigator.appName.indexOf("Explorer") > -1 )
   {
     return win.document.body.clientHeight
   }
   else
   {
     return win.innerHeight
   }
}

function Simul()
{
 var prm="w1procg.Simul"
 var a=<m:serverExec expr='W +$$^W4SIMUL' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a== '1' ) return true
 return false
}

function MsgFoc(id,Txt,Prm,Style,wd,hg,left,top,kind)
{
  if ( typeof Prm == 'undefined' ) prm=""
  if ( typeof id == 'undefined' ) id=""
  if ( id !=="" ) { setCookie("FOCID"+GetJB(),id,1)  }
  //alert("MsgFoc;id="+id+" Txt="+Txt+" Prm="+Prm)
  Msg(Txt,Prm,Style,wd,hg,left,top,kind)
}


function Msg(Txt,Prm,Style,wd,hg,left,top,kind)
 {
  //alert("Txt="+Txt+" kind="+kind)
  if (typeof kind == 'undefined' ) kind=''
  if ( kind !=='msg' )
  {
   MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
   return
  }

  var inwd=InnerWidth(parent)
  var inhg=InnerHeight(parent)

  if (typeof Prm == 'undefined') Prm="";
  if (typeof Style == 'undefined') Style="";

  if (typeof wd == 'undefined') wd="340";
  if (isNaN(wd) || wd =="") wd="340";
  if (wd<200) wd="200";
  if ( TabletValue() == '2' ) wd="520"
  if ( Simul() ) inwd=wd
  if ( Small() && !Simul() ) wd=0.8*inwd

  if (typeof hg == 'undefined') hg="180";
  if (isNaN(hg) || hg=="") hg="180";
  if (hg<100) wd="100";
  if ( Small() && !Simul()) hg="400px"
  if ( TabletValue() == '2' ) hg="400px"
  if ( Simul() ) inhg=hg

  if (typeof left == 'undefined') left=(screen.availWidth-wd)/2
  if (isNaN(left) || left=="" ) left=(screen.availWidth-wd)/2
  if ( Small() && !Simul() ) left=0.1*inwd
  ;
  var Top=((screen.availHeight-hg)/2)-50
  if ( GetMsgTop() >0 ) Top= GetMsgTop()
  if (typeof top == 'undefined') { top=Top }
  if (isNaN(top) || top=="")  { top=Top }
  if ( Small() && !Simul() ) top="100px";
  
  if ( Small() )
  {
    //MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
    MsgA(Txt,Prm)
    return
  }

  var tp=Txt+"~"+Prm;
  var msgtxt="w3msg.jsp?JB="+GetJB()+"&MSG="+Txt+"&PRM="+Prm+"&STYLE="+Style+"&KIND="+kind
  //alert("msgtxt="+msgtxt)
  msgwin=dhtmlwindow.open('msg', 'iframe', msgtxt,'Message','width='+wd+',height='+hg+',left='+left+',top='+top+',resize=0,scrolling=1','recal');
  return false

}


function MsgIWin() 
{
 if ( parent == null || parent == undefined ) return self

 <m:if expr='$$GETP^%W1PRM("W4BO")'>
 return self
 </m:if>


 <m:if expr='$$GRITVW^W4PRM'>
  if ( parent.ord !== null && parent.ord !==undefined ) return parent.ord
  if ( parent.parent.ord !== null && parent.parent.ord !==undefined ) return parent.parent.ord
  if ( parent.parent.parent.ord !== null && parent.parent.parent.ord !==undefined ) return parent.parent.parent.ord
 </m:if>

 if ( parent.tfr == null || parent.tfr == undefined ) return self
 if ( parent.tfr.tfr == null || parent.tfr.tfr == undefined ) return parent.tfr

 return parent.tfr.tfr
}


function MsgI(Txt,Prm,Style,wd,hg,left,top,kind,proc)
 {
  if ( typeof Prm == "undefined" ) Prm="" 
  if ( typeof Txt == 'undefined' ) Txt='***'
  var win=MsgIWin()

  var id="ifrmsg"
  //alert("w1prcg.MsgI.win="+win+" txt="+Txt)
  MsgIfr(win,id,Txt,Prm,Style,wd,hg,left,top,kind,proc)
 }

function MsgIfr(win,id,Txt,Prm,Style,wd,hg,left,top,kind,proc)
{
  if ( win == undefined || win == null ) win=self
  if ( id == undefined || id == null ) id="ifrmsg"
 
  var fr=win.document.getElementById(id)
  //alert("MsgIfr. id="+id+" fr="+fr)
  if (fr == undefined || fr == null ) return ;
  if (typeof Txt == 'undefined' ) Txt='***'
  if (typeof Prm == 'undefined') Prm="";

  if ( Txt.indexOf(";") > -1 && Prm=="" ) 
  {
    Prm=ParseTxt(Txt,";",2,20) ; Txt=ParseTxt(Txt,";",1,1)
    if ( Txt == '0' && Prm.length> 0 )
    { Txt=ParseTxt(Prm,";",1,1); Prm=ParseTxt(Prm,";",2,20) }
  }

  //alert("MsgIfr: Txt="+Txt+"  Prm="+Prm  )

  if (typeof Style == 'undefined') Style="";
  if (typeof wd == 'undefined') wd="400";
  if (isNaN(wd) || wd =="") wd="400";
  if (wd<200) wd="300";
  if ( Small() ) wd="80%"

  if (typeof hg == 'undefined' ) hg="250";
  if (isNaN(hg) || hg=="") hg="250";
  if (hg<100) wd="100";
  if ( Small() && !Simul() ) hg="450"

  if ( TabletValue() == '2' )
  {
    wd=wd*2
    hg=hg*2
  }

  if ( hg > ( InnerHeight(win) -50 )) hg=InnerHeight(win)-50
  if ( wd > ( InnerWidth(win) -50 )) wd=InnerWidth(win)-50

  //alert("IW="+InnerWidth(win)+"  IH="+InnerHeight(win) )
  if (typeof left == 'undefined') left=(InnerWidth(win)-wd)/2
  if (isNaN(left) || left=="" ) left=(InnerWidth(win)-wd)/2
  //if ( Small() && !Simul() ) left="10%"
  if ( Small() ) left="10%"
  //alert("left="+left)
  if (typeof top == 'undefined') top=(InnerHeight(win)-hg)/2-50
  //alert("shift="+GetScrollY(win) )
  top=+top+GetScrollY(win)
  if (isNaN(top) || top=="")  top=(InnerHeight(win)-hg)/2-50

  if ( top < 0 ) top="10%"
  if ( Small() && !Simul() ) top="10%"

  if (typeof kind == 'undefined') kind=1 
  if (kind == "" ) kind=1 
  if (typeof proc == 'undefined') proc="" 
  if ( proc == "" && ( id !=="ifrmsg" || Txt == "WEIGHTERROR" )) proc="parent.ifrHide('MUST','"+id+"')"
  ;
  var nm="w3msg"
  if ( Txt.substr(0,1) == "!" ) { nm="w4msg"; Txt=Txt.substr(1) }
  
  var msgtxt=nm+".jsp?JB="+GetJB()+"&MSG="+Txt+"&PRM="+Prm+"&STYLE="+Style+"&KIND="+kind+"&CLOSE="+proc+"&ID="+id
 //alert("w1prcg.MsgIfr.msgtxt="+msgtxt)
  
 fr.style.left=left
 fr.style.width=wd
 fr.style.height=hg
 fr.style.top=top
 fr.src=msgtxt
 fr.style.zIndex=1000
 fr.style.visibility="visible"

 //setTimeout('fr.focus()',100)
}

function ItemCodeFocus(Win,clr,vis)
{
 if ( typeof Win == 'undefined' ) Win=parent.bot
 if ( typeof clr == 'undefined' ) clr=""
 if ( typeof vis == 'undefined' ) vis=false

 var elfld=GetId("itemcode",Win)

 if ( elfld !== null && elfld !== undefined )
 {
  if ( clr == 'CLEAR' ) elfld.value=""
  if ( vis ) elfld.style.visibility="visible"

  if ( ElVisible(elfld))  elfld.focus()
 }
}

function SetFocus2Id()
{
 var idfld=getCookie("FOCID"+GetJB())
 //alert("idfld="+idfld)
 if ( idfld !== null && idfld !== undefined )
 { 
  if ( idfld !=="" )
  {
   var prsel=false
   if ( idfld.indexOf("!") > -1 ) 
   {
    idfld=ParseTxt(idfld,"!",1,1)
    prsel=true
   }

   var elfld=GetId(idfld)
   if ( elfld !== null && elfld !== undefined )
   {
    elfld.focus()
    if ( prsel ) elfld.select()
    setCookie("FOCID"+GetJB(),"",0)
    return
   }
  }
  ItemCodeFocus()
  return
 } 
 ItemCodeFocus()
}

function MsgClose(idifr)
 {
  if ( typeof idifr == 'undefined' ) idifr='ifrmsg'

  var ifrmsg=GetId(idifr)
  if ( ifrmsg !== null && ifrmsg !== undefined )
  {
   if ( ifrmsg.style.visibility == "visible" ) 
   {
     ifrmsg.style.visibility = "hidden"
     SetFocus2Id()
     return
   }
  }

  var tfrm=parent.tfr
  if (tfrm !== null && tfrm !== undefined ) 
  {
   var tfrmel=tfrm.document.getElementById("ifrmsg")
   if ( tfrmel !== null && tfrmel !== undefined )
   {
    tfrmel.style.visibility = "hidden"
    SetFocus2Id()
    return true
   }
  }

  var idtfrel=document.getElementById(idifr)
  if ( idtfrel !== null && idtfrel !== undefined )
  {
   idtfrel.style.visibility = "hidden"
  }

  SetFocus2Id()
  return true
}

function GetScrollY(wnd)
{
 if ( typeof wnd == 'undefined' ) wnd=self
 if (navigator.appName == "Microsoft Internet Explorer")
 { return wnd.document.body.scrollTop;}
 else
 { return wnd.pageYOffset;}
}

function GetScrollX(wnd)
{
 if ( typeof wnd == 'undefined' ) wnd=self
 if (navigator.appName == "Microsoft Internet Explorer")
 { return wnd.document.body.scrollLeft;}
 else
 { return wnd.pageXOffset;}
}

function SaveScrollY(wnd,pre)
{
 if (typeof wnd=="undefined" ) wnd=self
 if (typeof pre=="undefined" ) pre="SYIS"
 var scrollY=GetScrollY(wnd);
 //alert("scrollY="+scrollY)
 setCookie(pre+"<m:out expr='$G(JB)' />",scrollY,1);
}

function SetScrollY(pre)
{
  if (typeof pre=="undefined" ) pre="SYIS"
  var scrY=getCookie(pre+"<m:out expr='$G(JB)' />");
  setCookie(pre+"<m:out expr='$G(JB)' />",0,0);
  //alert("SetScrollY.pre="+pre+"  scrY="+scrY)
  if (scrY==null) scrY=0;
  if (scrY==undefined) scrY=0;
  if (scrY=="") scrY=0;
  setTimeout(function() {scrollTo(1,scrY) },200 )
  if ( scrY == 0 ) return false
  return true 
}
var noIfrHide=0 

function ifrHide(who,ifrid)
{
 //alert("ifrHide.ifrid="+ifrid)
 var Reload=false
 if ( typeof ifrid == 'undefined' ) ifrid='ifr'
 if ( ifrid == '' ) ifrid='ifr'

 if ( ifrid.indexOf("!") > -1 ) 
 {
   Reload=true
   ifrid=ParseTxt(ifrid,"!",1,1)
 }

 if (noIfrHide===1 && who !== 'MUST') return;

 var fr=document.getElementById(ifrid)
 //alert( "ifrHide:ifrid="+ifrid +" fr="+fr) 
 
 if (fr !== null && fr !== undefined)
 {
  if ( fr.style.visibility == "visible" )
  {
   var prm="w1prcg.ifrHide"
   var a=<m:serverExec expr='D KILL^%W1PRM("WIN") W 1' varName='PRM' varValue='prm' />
   IfrUrMinus()
  }

  fr.style.visibility="hidden"
  if ( Reload ) 
  {
    var hrf=HrefWithoutFirst(parent)
    parent.location.replace(hrf)
  }
 }

 noIfrHide=1
 //setCookie("PSW"+GetJB(),"",0)

 <m:if expr='$$GETP^%W1PRM("W4BO")&$$NEWMENU^W4PRM'>
  if ( ifrid == "ifr2" ) { ifrHide("MUST","ifr3") ; ifrHide("MUST","ifr4") }
  if ( ifrid == "ifr3" ) { ifrHide("MUST","ifr4") }
 </m:if>
 SetFocus2Id()
}

function MsgIfrClose(win,id)
{
  var fr=win.document.getElementById(id)
  if (fr == undefined || fr == null ) return ;
  fr.style.visibility="hidden"
}

function Txt4Inp(Txt)
 {
  //alert("Txt4Inp: Txt="+Txt)
  Txt=ClWeb(Txt)
  var txt=<m:serverExec expr='S A=$$H2J^%L1FRM(TXT) S:A="" A="<PUSTO>" W A' varName='TXT' varValue='Txt' />
  txt=Trim(txt)
  if ( txt == '<PUSTO>' ) txt=""
  //alert("Txt4Inp: txt="+txt)
  return HTML2JS(txt);
 }

function Txt4Msg(CodeMsg,Prm)
 {
  if ( typeof Prm == 'undefined' ) Prm=""
  var tp=CodeMsg+"~"+Prm;
  var txt=<m:serverExec expr='S A=$$H2J^%L1FRM($$^W3MSG(TXT)) S:A="" A="<PUSTO>" W A' varName="TXT" varValue="tp" />
  //alert("Txt4Msg: txt="+txt)
  if (txt == '<PUSTO>' || txt == '' ) { return CodeMsg }
  var st=HTML2JS(txt);
  st=st.replace(/<BR>/g,"\n")
  return st
 }
 
function HTML2JS(txt)
{ 
  var dir=1;
  //if (navigator.userAgent.indexOf("Safari")>-1) {dir=-1;}
  var a="";
  var txt1;;
  for (var i0=0;i0<txt.split("<>").length;i0++)
   { txt1=ParseTxt(txt,"<>",i0+1,i0+1);
     //alert("Txt4Msg: txt1="+txt1)
     for (var i=0;i<txt1.split(",").length;i++)
      {
        var a0=ParseTxt(txt1,",",i+1,i+1)
        if (isNaN(a0)) {continue}
        if (+a0<32) {continue}
        //alert("a0="+a0)
        var a1=String.fromCharCode(a0)
        if (dir>0)
         {
          a=a+a1+"";
         }
         else
          {a=a1+a;}
       }
      a=a+"\n"
      //alert("Txt4Msg: a="+a)
   }
   return a; 
 }


function NumberOnly(ev,id)
{
 var kc=ev.keyCode
 var tx=document.getElementById(id)
 var txv=tx.value
 if (txv.length>0)
 { txv=txv.substr(0,txv.length-1) }
 
 //alert("kc="+kc) 
 if (kc>95 && kc<106) { kc=kc-48 }
 if (kc>47 && kc<58) 
 {
 txv=txv+String.fromCharCode(kc)
  }
 //alert(txv)
 tx.value=txv
}

var hbreg=0

function ClrNmb(Vl) 
{
  var a=Vl+'';
  if (a.length === 0) {return '';}
   var i ;
   var a1='' 
   for (i=0 ; i <a.length ; i++ )
     {
       if (Vl.charCodeAt(i) <45 || Vl.charCodeAt(i) > 57 ) continue ;
       if (Vl.charCodeAt(i) == 47 ) continue ;
       a1=a1+a.substr(i,1)
      }
   return a1;
}

function ClrSmb(Vl) 
{
  var a=Vl+'';
  if (a.length === 0) {return '';}
   var i,smb ;
   var a1='' 
   for (i=0 ; i <a.length ; i++ )
     {
       smb=Vl.charCodeAt(i)
       //alert("smb="+smb) 
       if (smb <32 || smb > 122 && smb < 1488 ) continue ;
       a1=a1+a.substr(i,1)
      }
   return a1;
}

function MainSite()
{
 var mainsite="<m:out expr='$G(^[$$^W3MAIN]W3MAIN("MASK"))' />"
 if ( mainsite == "" ) { mainsite="<m:out expr='$$SITE^W3MAIN' />" }

 var ln = mainsite.length
 if ( mainsite.substr(ln-1,1) == "/" ) mainsite=mainsite.substr(0,ln-1)
 return mainsite
}

function MainPage()
{ 
 return MainSite()+"/mumps-examples/jsp/"
}

function OnChangeW1Dat(code)
{
  var dayId=GetId(code+"day")
  var prm=GetVl(code+":D")
  //alert("prm="+prm)
  if ( prm !== "")
  {
   var day=<m:serverExec expr='W $$^W3DAY(PRM)_"~"_$$LMM^%L1DC(PRM)' varName='PRM' varValue='prm' />
   var last=ParseTxt(day,"~",2,2)
   var dd=prm.substr(0,2)
   //alert("day="+day+" dd="+dd+"  last="+last)
   if ( dd > last ) GetId(code+"IDdd").value=last

   if ( dayId !== null && dayId !== undefined )
   {
    day=ParseTxt(day,"~",1,1)
    dayId.innerHTML=" "+day+" "
   }
  }
}

function Dat(DatId,wnd)
    {
      if ( typeof wnd == 'undefined' ) { wnd=self } 
      var Date=GetVl(DatId,wnd)
      //alert("Dat.Date="+Date)
      if ( Date.indexOf(".") > -1 && Date.length == 8 ) return Date

      var dt=""
      var dd=wnd.document.getElementById(DatId+"IDdd")
      if (dd !==null) dt=dt+dd.value
      var mm=wnd.document.getElementById(DatId+"IDmm")
      if (mm !==null) dt=dt+"."+mm.value
      var yy=wnd.document.getElementById(DatId+"IDyy")
      if (yy !==null) dt=dt+"."+yy.value
      return dt;
    }

function Time(TimeId,wnd)
    {
      if ( typeof wnd == 'undefined' ) { wnd=self } 
      var tm=""
      var hr=wnd.document.getElementById(TimeId+"hr")
      if ( hr == null || hr == undefined )
      {
       hr=wnd.document.getElementById(TimeId+"hrid")
      } 
      if (hr !==null && hr !== undefined )
      {
       var hrvl=hr.value
       if ( hrvl.length == 1 ) hrvl="0"+hrvl
       tm=tm+hrvl
      }
      //alert("hr="+hr.value)   
      var mm=wnd.document.getElementById(TimeId+"mn")
      if ( mm == null || mm == undefined )
      {
       mm=wnd.document.getElementById(TimeId+"mnid")
      } 
   
      //alert("mm="+mm.value)   
      if (mm !==null && mm !== undefined )
      {
       mmvl=mm.value
       if ( mmvl.length == 1 ) mmvl="0"+mmvl
       tm=tm+":"+mmvl
      }
      return tm;
    }

function IfrUrClear()
{
 setCookie("IFRUR",0)
}

function IfrUrPlus()
{
 var a=getCookie("IFRUR")
 if ( a== undefined || a== null ) a=0
 if ( isNaN(a) ) a=0
 if ( +a < 1 ) a=0
 a=+a+1
 //alert("a="+a)
 setCookie("IFRUR",a)
}

function IfrUrMinus()
{
 //alert("IfrUrMin")
 var prm="w1prcg.IfrUrMinus"
 //var a=<m:serverExec expr='N UR S UR=$$GETP^%W1PRM("IFRUR") D:UR>0 PUT^%W1PRM("IFRUR",UR-1) D:UR<1 KILL^%W1PRM("IFRUR") W 1' varName='PRM' varValue='prm' />
 var a=getCookie("IFRUR")
 if ( a== undefined || a== null ) return
 if ( isNaN(a) ) return
 if ( +a < 1 ) return
 a=+a-1
 //alert("a="+a)
 setCookie("IFRUR",a)
}

function IfrUr()
{
 var prm="w1prcg.IfrUr"
 var a=getCookie("IFRUR")
 if ( a== undefined || a== null ) return 0
 if ( isNaN(a) ) return 0
 if ( +a < 1 ) return 0
 return a
}

function CallIfr(to,idifr,win,zi,wd,hg,left,top,noscroll)
{
 if (typeof noscroll=='undefined' ) noscroll='0'
 var nour=false
 
 if ( typeof win == 'undefined' ) win=self
 if ( win == '' ) win=self
 if ( typeof zi == 'undefined' ) zi=10
 if ( zi == '' ) zi=10
 if ( typeof idifr == 'undefined' ) idifr="ifrmsg"
 if ( idifr == "" ) idifr="ifrmsg"

 var prm="w1prcg.CallIfr"
 var a=<m:serverExec expr='W +$$GETP^%W1PRM("IFRURSH")' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a == '0' ) nour=true

 if ( idifr.indexOf("!") > -1 ) { idifr= ParseTxt(idifr,"!",1,1) ; nour=true }

 var fr=win.document.getElementById(idifr)
 //alert("CallIfr.fr="+fr)
 if (fr == undefined || fr == null ) return ;

 //alert('ifrur='+IfrUr()+" nour="+nour)
 if ( !nour && +IfrUr() > 5 ) return
 if ( !nour) IfrUrPlus()

 if ( typeof wd == 'undefined'  ) wd="";
 if ( wd == ''  ) wd="<m:out expr='$$^W4KF(350,1)' />";
 if ( typeof hg == 'undefined'  ) hg="";
 if ( hg == ''  ) hg="<m:out expr='$$^W4KF(500,1)' />";

 var iwd=InnerWidth(win)
 var ihg=InnerHeight(win)

 if ( wd.indexOf("%") > -1 ) 
 {
   if ( wd == "100%" ) wd="99%"
   wd=Math.round(iwd*ParseTxt(wd,"%",1,1)*.01)
 }

 if ( hg.indexOf("%") > -1 ) 
 {
   if ( hg == "100%" ) hg="99%"
   hg=Math.round(ihg*ParseTxt(hg,"%",1,1)*.01)
 }

 if ( typeof left == 'undefined' )
 {
   left=(iwd-wd)/2
 } 

 var left1 
 if (typeof left == 'undefined' ) left=""
 left1=left+""
 if ( left1.indexOf("%") > -1 ) 
 {
   left1=Math.round(iwd*ParseTxt(left,"%",1,1)*.01)
 }
 if (left == '' )
 {
  left=+((iwd-wd)/2)+GetScrollX(win)
 }
 else { left=+parseInt(left1)+GetScrollX(win) }

 var top1 
 if (typeof top == 'undefined' ) top=""
 top1=top+""
 if ( top1.indexOf("%") > -1 ) 
 {
   top1=Math.round(ihg*ParseTxt(top,"%",1,1)*.01)
 }

 if (top == '' )
 {
  top=+((ihg-hg)/2)+GetScrollY(win)
 }
 else { top=+parseInt(top1)+GetScrollY(win) }

 //alert("iwd="+iwd+" ihg="+ihg+" left="+left+" top="+top+"  zi="+zi+" fr="+fr)


 fr.style.backgroundColor="white"

 fr.style.left=left

 //alert('wd='+wd+" iwd="+iwd)
 if ( !(+wd < +iwd*0.95 ) && ( noscroll == '1' )) wd=0.95*iwd
 fr.style.width=wd

 if (!(+hg < +ihg*0.95) && noscroll == '1' ) hg=0.95*ihg

 if ( to.indexOf("w4chkpsw.jsp") > -1 )
 {
  if ( hg < <m:out expr='+$$^W4KF(580,1)' /> ) hg = <m:out expr='+$$^W4KF(580,1)' />
  if ( TabletValue() == "1" ) hg=540
  if ( TabletValue() == "2" ) hg=1100
 }

 fr.style.height=hg

 fr.style.top=top


 if ( noscroll == '1' ) fr.scrolling="no"
 if ( to.indexOf("&NODOP=") == -1 )
 {
  if ( to.indexOf("&WIN") == -1 ) to=to+"&WIN=IFR"
  if ( to.indexOf("&MYID") == -1 )to=to+"&MYID="+idifr
 }

 if ( to.indexOf("&NODOP=") > -1 )
 {
  to=HrefWithoutPrmS(to,"&NODOP")
 }

 fr.src=to
 fr.style.zIndex=zi
 //alert("left="+left+" top="+top+" wd="+wd+"  hg="+hg+" noscroll="+noscroll+" to="+to)
 fr.style.visibility="visible"

}


function IsCode(txt)
{
 if (txt.length == 0 ) return false
 var j,smb
 var ok=true
 var nmb=false
 for ( j=0 ; j < txt.length ; j++ )
 {
  smb=txt.charCodeAt(j) 
  if ( smb < 45 && smb !== 38 && smb !== 13 && smb !==9 ) { ok=false; break }
  //if ( smb >57 && smb < 65 && smb !== 61) { ok=false; break }
  if ( smb >57 && smb < 65 ) { ok=false; break }
  if ( smb >47 && smb < 58 ) nmb=true
  if ( smb == 38 ) nmb=true
  /*
  if ( smb == 61 && (j==0 || j== txt.length-1) ) nmb=true
  if ( smb == 61 && (j>1 && j < txt.length-1) ) { ok=false; break }
  */
  if ( smb == 63 && (j>1 && j < txt.length-1) ) { ok=false; break }
  if ( smb == 191 && (j>1 && j < txt.length-1) ) { ok=false; break }
  if ( smb > 90 && smb<97 ) { ok=false; break }
  if ( smb > 122 && smb !== 191) { ok=false; break }
 }
 if (!nmb) { ok=false }
 return ok
}

function LenDelim(Str,Dlm) 
{
 return Str.split(Dlm).length
}

function ChangeFontSizeEl(el,nom,win)
{
 if ( typeof win == 'undefined' ) win=self

 var style = win.getComputedStyle(el, null).getPropertyValue('font-size');
 var fontSize = parseFloat(style); 

 if ( nom < 0 )
 { 
  if ( fontSize>17 ) { fontSize=+fontSize-2 }
  else if ( fontSize>15 ) { fontSize=+fontSize-1.5 }
  else if ( fontSize>13 ) { fontSize=+fontSize-1 }
 }

 if ( nom > 0 )
 { 
  if ( fontSize>15 ) { fontSize=+fontSize+2 }
  else if ( fontSize>11 ) { fontSize=+fontSize+1 }
 }

 el.style.fontSize = (fontSize + (+nom)) + 'px';
}

function ChangeFontSize(nom,win)
{
 var i
 if ( typeof win == 'undefined' ) win=self

 var a1=win.document.getElementsByTagName("table")
 var a2=win.document.getElementsByTagName("tr")
 var a3=win.document.getElementsByTagName("th")
 var a4=win.document.getElementsByTagName("td")
 var a5=win.document.getElementsByTagName("span")
 var a6=win.document.getElementsByTagName("input")
 var a7=win.document.getElementsByTagName("p")
 var a8=win.document.getElementsByTagName("select")

 //for ( i=0 ; i< a1.length ; i++ ) ChangeFontSizeEl(a1[i],nom,win)
 //for ( i=0 ; i< a2.length ; i++ ) ChangeFontSizeEl(a2[i],nom,win)
 for ( i=0 ; i< a3.length ; i++ ) ChangeFontSizeEl(a3[i],nom,win)
 for ( i=0 ; i< a4.length ; i++ ) ChangeFontSizeEl(a4[i],nom,win)
 for ( i=0 ; i< a5.length ; i++ ) ChangeFontSizeEl(a5[i],nom,win)
 for ( i=0 ; i< a6.length ; i++ ) ChangeFontSizeEl(a6[i],nom,win)
 for ( i=0 ; i< a7.length ; i++ ) ChangeFontSizeEl(a7[i],nom,win)
 for ( i=0 ; i< a8.length ; i++ ) ChangeFontSizeEl(a8[i],nom,win)

 <m:if expr='$$PRINTBW^W4PRM'>
  if ( nom < 0 )
  {
   ChangeColor2BW(win)
  } 
 </m:if>
}

function ChangeColor2BW(win)
{
 var i
 if ( typeof win == 'undefined' ) win=self

 //var a1=win.document.getElementsByTagName("table")
 //var a2=win.document.getElementsByTagName("tr")
 var a3=win.document.getElementsByTagName("th")
 var a4=win.document.getElementsByTagName("td")
 var a5=win.document.getElementsByTagName("span")
 var a6=win.document.getElementsByTagName("input")
 var a7=win.document.getElementsByTagName("p")

 for ( i=0 ; i< a3.length ; i++ ) { a3[i].style.color="black" }
 for ( i=0 ; i< a4.length ; i++ ) { a4[i].style.color="black" }
 for ( i=0 ; i< a5.length ; i++ ) { a5[i].style.color="black" }
 for ( i=0 ; i< a6.length ; i++ ) { a6[i].style.color="black" }
 for ( i=0 ; i< a7.length ; i++ ) { a7[i].style.color="black" }
}


function ClearFromButtons(win)
{
 var i
 if ( typeof win == 'undefined' ) win=self
 var a=win.document.getElementsByTagName("input")
 for ( i=0 ; i< a.length ; i++ )
 {
   if ( a[i].type == "button" ) a[i].style.display="none"
 }
}

function UpdateTime()
{
  var period=30000

  <m:if expr='$$NEWINET^W4PRM'>
  var prm="w1prcg.UpdateTime"
  var inet=<m:serverExec expr='W $$NEWINET^W4MAIN' varName='PRM' varValue='prm' />
  //alert("inet="+inet)

  if ( inet == '1' ) 
  {
   //alert("newinet")
   Beep(2000,410,30)
  }
  </m:if>

  var el=GetId("curtime")
  if ( el !== null && el !== undefined )
  {
   var prm="UpdateTime"
   var t=<m:serverExec expr='W $ZD($H,"24:60")' varName='PRM' varValue='prm' />
   el.innerHTML=Trim(t)
  }

  var el=GetId("callid")
  //alert("el="+el)
  if ( el !== null && el !== undefined )
  {
   period=7000

   var el1=GetId("NMB")
   //alert("el1="+el1)
   if ( el1 !== null && el1 !== undefined )
   {
    var el1vl=el1.value
    //alert("elvl="+el1vl) 
    if ( el1vl =="" || el1vl == " " )
    {
     var prm="UpdateTime"
     var c=<m:serverExec expr='W $$GET^W4CALLID($$^W4MYDVN)' varName='PRM' varValue='prm' />
     c=Trim(c) 
     //alert("c="+c)
     if (c.length >3 )
     {
       var hrf=self.location.href
       hrf=HrefWithoutPrmS(hrf,"&CODE")
       hrf=HrefWithoutPrmS(hrf,"&LKH")
       hrf=hrf+"&CODE="+c+"&LKH="+c  
       //alert("hrf="+hrf) 
       self.location.replace(hrf)
     }
    } //  -- el1vl
   } // el1
  } // el

  var msgbrd=GetId("msgbrd")
  if ( msgbrd !== null && msgbrd !== undefined )
  {
   prm="w1proc.UpdateTime"
   var a=<m:serverExec expr='W $$MSGBRD^W4PCPROG($$^W4MYDVN)' varName='PRM' varValue='prm' />
   a=Trim(a)
   //alert("a="+a)
   if ( a=="<PUSTO>" ) { GetId("msgbrd").innerHTML="" }
   else { msgbrd.innerHTML=a }
   period=15000
  }

  if ( UpdateItEnd() ) period=5000

  setTimeout(function(){UpdateTime()},period)
}

function UpdateItEnd()
{
 var a,cd,qn,i,ok,elend,coup
 ok=0
 var a=ItEndStatus()
 //alert("a="+a)
 if ( a == "" || a==" NO" ) return
 var arr=new Array(80);
 arr=a.split(";");
 //alert("arr.length="+arr.length)
 for ( i=0 ; i < arr.length ; i++ )
 { 
  //alert("i="+i)
  coup=arr[i]
  cd=ParseTxt(coup,":",1,1)
  qn=ParseTxt(coup,":",2,2)
  //alert("coup="+coup+"  cd="+cd+"  qn="+qn)
  if ( cd == "" ) break
  elend=GetId("itend"+cd)
  if ( elend !== null && elend !== undefined )
  {
   elend.innerHTML="["+qn+"]"
   ok = 1
  } 
 } 
 if ( ok == 1 ) return true
 return false 
}

function ItEndStatus()
{
  var prm="w4proc.ItEndStatus"
  var a=<m:serverExec expr='S A=$$STATUS^W4ITEND(PRM) S:A="" A="NO" W A' varName='PRM' varValue='prm'/>
  a=Trim(a)
  return a
}

function EnglishOnly(ev,id)
{
 <m:if expr='$$^%W1LNG="EN"' >
   return;
 </m:if>


 var kc=ev.keyCode
 //alert("kc="+kc)
 if ( kc<32 ) return
 if (kc>47 && kc < 59 ) return
 
 var tx=document.getElementById(id)
 var txv=tx.value
 var last=txv.substr(txv.length-1)

 var lastcode= last.charCodeAt(0)
 //alert("lastcode="+lastcode)
 if ( hbreg > -1 ) 
 { 
  if ( lastcode > 1000 ) hbreg=1
  if ( lastcode > 64 && lastcode < 91 ) hbreg=0
  if ( lastcode > 96 && lastcode < 123 ) hbreg=0
 }

 if (kc == 113 )
 { 
  if ( hbreg > -1 ) hbreg = -1
  else ( hbreg = 0 )
 }

 if ( hbreg<1 ) return

 if (txv.length>0)
 { txv=txv.substr(0,txv.length-1) }

 if (kc == 46 ) kc=8
 if (kc == 188 ) kc=34
 if (kc == 190 ) kc=47
 if (kc == 60 ) kc=46
 if (kc == 62 ) kc=44
 if (kc == 219 ) kc=93
 if (kc == 221 ) kc=91

 if (kc>64 && kc<91) { kc=kc+32 }

 var smb=String.fromCharCode(kc)
 tx.value=txv+smb

}

function GoHome4(first)
{
 if ( typeof first == 'undefined' ) first=""
 var to="w4hzgmlz.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$MSD^W4MAIN' />"

 <m:if expr='$$^W4DLVCSR'>
 to=to+"&DLVCSR=<m:out expr='$S($$TELEPHONE^W4PRM:2,1:1)' />"
 </m:if>

 if ( first == '1' ) to=to+"&FIRST=1"
 return to
}

function ClickLabelChk(IdL,IdC,Rz)
{
  var ell=GetId(IdL)
  if ( ell == null || ell == undefined ) return

  var elc=GetId(IdC)
  if ( elc == null || elc == undefined ) return

  if ( elc.checked )
  {
    ell.innerHTML="<img src='w4chkboxn.png' height='"+Rz+"px' width='"+Rz+"px'>"
  }
  else
  {
    ell.innerHTML="<img src='w4chkboxc.png' height='"+Rz+"px' width='"+Rz+"px'>"
  }
} 

var ellold=null
function ClickLabelRadio(IdL,IdC,Rz,nm)
{
  var ell=GetId(IdL)
  //console.log("ell="+ell)
  if ( ell == null || ell == undefined ) return

  var elc=GetId(IdC)
  //console.log("elc="+elc+" elc.checked="+elc.checked) 
  /*
  if ( elc == null || elc == undefined ) return

  if ( elc.checked )
  {
    ell.innerHTML="<img src='w4radn.png' height='"+Rz+"px' width='"+Rz+"px'>"
  }
  else
  {
  */
    ell.innerHTML="<img src='w4radc.png' height='"+Rz+"px' width='"+Rz+"px'>"
    if ( ellold ) 
    {
     ellold.innerHTML="<img src='w4radn.png' height='"+Rz+"px' width='"+Rz+"px'>"
    }
    ellold=ell
    //console.log("ellold.id="+ellold.id)
  //}
  
} 

function FindText(txtid,back,win)
{
  var txt=GetVl(txtid)
  if ( txt == "" ) return
  if ( typeof win == 'undefined' ) win=self
  if ( typeof back == 'undefined' ) back=false

  //alert("txt0="+txt)

  if ( !isNaN(txt) && txt.length>8 )
  {
    txt=txt.substr(txt.length-8,txt.length )
  } 

  var tx1=txt.substr(0,1)
  var tx2=txt.substr(1)
  var txln=tx2.length
  
  if ( tx1 == "&" && txln > 7&& !isNaN(tx2) )
  {
    txt=tx2.substr(txln-8,8)
  }

  //alert("txt="+txt)
  
  win.find(txt,false,back)
}

function WhatInFocus()
{
  var focused_element = null;
  if (
    document.hasFocus() &&
    document.activeElement !== document.body &&
    document.activeElement !== document.documentElement
     ) {
         focused_element = document.activeElement;
       }
  return focused_element
}

function GetTbTxtEl(t,sh,col)
{
  var tr=t.rows[sh]
  if (!tr) return
  var td=tr.cells[col]
  var els=td.querySelector('input[type="text"], input[type="checkbox"], select')
  return els
}

function GetTbTxtVl(t,sh,col)
{
  var el=GetTbTxtEl(t,sh,col)
  if (!el) return ""
   if ( el.type == "checkbox" || el.type == "radio" )
      {
        if ( el.checked ) { vl = '1' }
        else { vl='0' }
      }

   else if ( el.type == "select" )
     { vl=el.options[selectedIndex].value }

   else { vl= el.value }

   return vl
}

function TbRowIndex(el)
{
 var parentRow = el.parentNode
 while (parentRow.tagName !== "TR")
 {
  parentRow = parentRow.parentNode;
 }
 var sh = parentRow.rowIndex;
 return sh
}

function ElVisible(el)
{
 const computedStyle = window.getComputedStyle(el);
 const display = computedStyle.getPropertyValue('display');
 const visibility = computedStyle.getPropertyValue('visibility');

 if (display !== 'none' && visibility !== 'hidden') return true
 return false
}

function SelIndByVl(el, vl) {
  var elopt
  if ( el == null || el == undefined ) return -1

  for (var i = 0; i < el.options.length; i++) {
    elopt=el.options[i]
    if ( elopt ) {
      if (elopt.value === vl) {
        return i;
      }
    }
  }
  return -1;
}

var CellChBxClicked=false

function handleCellChBxClick(event) {
  const checkbox = event.currentTarget.querySelector('input[type="checkbox"]');
  if (checkbox) {
    event.stopPropagation();
    if (!CellChBxClicked) checkbox.click();
  }
}

function RestChBox(Id,Wnd)
{
  if ( typeof Wnd == 'undefined' ) Wnd=self
  var el=GetId(Id,Wnd)
  if ( el == null || el == undefined ) return
  if ( el.checked ) { el.checked=false; return }
  el.checked=true
}

function FetchIfr(to)
{
 //console.log("FetchIfr.to="+to);
 var prm="FetchIfr;"+to
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^%L1CURL(PRM,"GET")' varName='PRM' varValue='prm' />
 a=Trim(a)
 //console.log("HTTP Code="+a)

 if ( a == 200 )
 {
  //MsgA("DONE")
  return true
 }

 if ( isNaN(a) )
 { 
   MsgA(a)
   return false
 }

 if ( a > 300 || a < 0 )
 {
   if ( a == 500 )
   {
    MsgA("BUSY")
    return false
   }

   MsgA("ERROR "+a)
   return false
 }

 return true
}

function OnKeyPressHd(ev)
{
 var cd=ev.keyCode
 if ( cd == 0 ) cd=ev.which

 //alert("cd="+cd)
 if ( cd == 76 || cd ==  108 || cd == 1044 || cd == 1076 || cd == 1498 )
 {
   setCookie("HDOPT"+GetJB(),"1",1)
   return
 }

 if ( cd == 86 || cd ==  118 || cd == 1052 || cd == 1084 || cd == 1492 )
 {
   var a=getCookie("HDOPT"+GetJB())
   setCookie("HDOPT"+GetJB(),"",0)

   if ( a == "1" )
   {
     var prm="w4opt.OnKeyPress"
     var a=<m:serverExec expr='D PUT^%W1PRM("HDOPT",1) W 1' varName='PRM' varValue='prm' />
     self.location.reload()
   } 

   return
 }

  setCookie("HDOPT"+GetJB(),"",0)
}

function BasePath(url)
{
 var res=url.split("?")[0].split("/").slice(0, -1).join("/") + "/";
 return res
}

function w1prcgClearInput()
{
    document.querySelectorAll('input[type="text"]').forEach(input => {
        var htmlValue = input.getAttribute('value');

        if (htmlValue === "" || htmlValue === null) {
            input.value = "";
        }
    });
}

function w1prcgAlert(msg) {
  document.getElementById("alertBox").style.width="350px"
  document.getElementById("alertBox").style.height="180px"
  document.getElementById("alertText").innerText = msg;
  document.getElementById("alertOverlay").style.display = "flex";
}

function w1prcgCloseAlert() {
  document.getElementById("alertOverlay").style.display = "none";
}

function w1prcgVisRows(tableOrId) {
   var table;

    if (tableOrId instanceof HTMLTableElement) {
        table = tableOrId;
    } else if (typeof tableOrId === 'string') {
        table = document.getElementById(tableOrId);
    }

    if (!table) return 0;


    var count = 0;
    var rows = table.querySelectorAll('tr');

    rows.forEach(tr => {

        // 2. HTML-hidden
        if (tr.hidden) return;

        // 3. (td / th) . DOM
        if (!tr.cells || tr.cells.length === 0) return;

        // 4. layout (display:none)
        if (tr.offsetParent === null) return;

        var style = getComputedStyle(tr);

        // 5. visibility: collapse
        if (style.visibility === 'collapse') return;

        // 6. height:0
        var rect = tr.getBoundingClientRect();
        if (rect.height === 0 || rect.width === 0) return;

        count++;
    });

return count;
}


