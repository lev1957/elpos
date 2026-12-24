<!-- -------------------- w4virtkb.jsp ---------------- -->
var winp=parent
var frrowid="frrow"

function FirstIdFocus(cod)
{
  var prm="w4virtkb.FirstIdFocus;"+cod
  var fid=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$FIRSTID^%W1FREPA(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  fid=Trim(fid)
  if ( fid == '<PUSTO>' ) fid=""
  if ( fid !== "" )
  {
    var fel=GetId(fid)
    if ( fel !=="" && fel !== undefined ) fel.focus()
  }
}

function VirtMsg(txt)
{ 
  var el=GetId("virtmsg")
  if ( el !== null && el !== undefined )
  {
   el.innerHTML=Txt4Msg(txt)
  }
}

function VirtKB()
{
 var prm="w4virtkb.VirtKB"
 var a=<m:serverExec expr='W $$SWITCHVIRTKB^%W1FREPA' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("a="+a)

 GetId("virtkbtn").value=Txt4Msg(a)

 if ( a== "HIDEVIRTKB" )
 {
  VirtMsg("TOVIEWVIRTKBPRESSONFIELD")
 }

 if ( a == "SHOWVIRTKB" )
 {
  frrow=GetId(frrowid,winp)
  if ( !frrow )
  {
   winp=parent.parent
   frrow=GetId(frrowid,winp)
  }

  if ( !frrow )
  {
   winp=parent.parent.parent
   frrow=GetId(frrowid,winp)
  }

  ifrHide("MUST","ifr")
  
  if ( frrow )
  {
   w1procHideIframe(winp,"w4abcn.jsp")
   RestFrameSet()
  }

  VirtMsg(" ")
 }
}

function VirtKBDisabled()
{
 <m:if expr='$G(%ARG("VIRTKB"))'>
  return true
 </m:if>

 var prm="VirtKBDisabled"
 var a=<m:serverExec expr='W +$$GETP^%W1PRM("VIRTKB")' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a == '0' ) return true
 return false
}

function VirtTopKB(el)
{
  
 if ( Tablet() )
 {
  var Top=el.getBoundingClientRect().top
  if ( Top < 0.4*InnerHeight() ) return "50%"
  return "0%"
 }
 //var ParentTop=el.offsetParent.offsetTop
 var ElTop=el.offsetTop
 var ScrollY=GetScrollY()
 var ParentTop=el.getBoundingClientRect().top
 var InHeight=InnerHeight()

 //alert("  ParentTop="+ParentTop+" ElTop="+ElTop+"  ScrollY="+ScrollY +" InHeight="+InHeight )

 var Top=ElTop+50+ParentTop
 /*
 if ( Top < GetScrollY() ) 
 {
  scrollTo(0, GetScrollY() - 500 )
  return Top
 }
 if ( Top - 10 > GetScrollY() + InnerHeight() ) scrollTo(0,InnerHeight()+500)
 */

 if ( Top+ ScrollY > InHeight )
 {
  //alert("MaxTop="+Top)
  Top=ParentTop - 250
 }

 return Top
}

function ShowVirtKB(el,scrn,typ,len,K,win,Left,Top)
{
 if ( el ==null || el == undefined ) return
 var elid=el.id
 if ( elid == null || elid == undefined )  return
 if ( VirtKBDisabled() ) return
 if ( typeof typ == 'undefined' ) return

 if ( typeof win == 'undefined' ) win=self

 var typkb=typ
 if ( typ == 'H') typkb=""
 if ( typ == 'E' )
 {
  if ( len < 16 ) { typkb="N" ; el.select() }
  else typkb="E"
 }

 //console.log("typkb="+typkb)

 el.style.backgroundColor="lightyellow"
 if ( typkb !== "N" )
 {
  el.focus()
  if ( typkb == "E" )
  {
   el.setSelectionRange(el.value,0,0)
  }
  if ( typkb == "" )
  {
   el.setSelectionRange(el.value.length,el.value.length);
  }
 }
 if ( typeof Left == 'undefined' ) Left=el.offsetParent.offsetLeft+30 //+el.offsetLeft
 Left=Left+"px"

 if ( typeof Top == 'undefined' ) Top=VirtTopKB(el)

 Top=Top+"px"

 var nm="window."+w1procFramePath(self)
 if ( nm !=="" ) elid=nm+"."+elid
 var to="w4abcn.jsp?JB="+GetJB()+"&SCRN="+scrn+"&PARENTID="+elid+"&TYPKB="+typkb+"&K="+K+"&FIRST=1"
 //alert("to="+to)

 if ( typkb == 'N' ) 
 {
  setCookie("ABCSEL"+GetJB(),1,1)
 }

 //alert("Left="+Left+"  Top="+Top+" win.ref="+win.location.href)

 <m:if expr='$$1024^W4WDSCR'>
 CallIfr(to,"ifr",win,10,"600px","200px",Left,Top)
 </m:if>

 <m:if expr='+$$1024^W4WDSCR=0'>
 CallIfr(to,"ifr",win,10,"850px","280px",Left,Top)
 </m:if>
} 

function GetPrevNextKB(K,SCRN,ACT)
{
 if ( VirtKBDisabled() ) return
 //alert("GetPrevNextKB: K="+K+"  SCRN="+SCRN+" ACT="+ACT+" ARG(ABCN)=<m:out expr='$G(%ARG("ABCN"))' />")

 <m:if expr='$G(%ARG("ABCN"))' >
   var prm="w4virtkb.GetPrevNextKB0;"+K+";"+ACT+";"+SCRN
   a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$GETPREV^W4CASHC(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
   a=Trim(a)
   //alert("ID="+a) 
   if ( a !== "<PUSTO>" )
   { 
     var el=GetId(a)
     if ( el !== null && el !== undefined ) el.focus()
     return
   }
   return
 </m:if>

 var prm="w4virtkb.GetPrevNextKB;"+SCRN+";"+K
 //alert("prm="+prm+" ACT="+ACT )

 var a
 if ( ACT == "UP" )
 {
  a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$GETPREV^%W1FREPA(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 }
 if ( ACT == "DOWN" )
 {
  a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S A=$$GETNEXT^%W1FREPA(PRM) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
 }
 //alert("a="+a)
 a=Trim(a)
 if ( a == '0' || a == '<PUSTO>' ) return

 var elid=ParseTxt(a,";",1,1)
 if ( elid == "" ) return
 var typ=ParseTxt(a,";",2,2)
 var len=ParseTxt(a,";",3,3)
 var K=ParseTxt(a,";",4,4)
 if ( K == '' || K == 0 ) return
 var el=GetId(elid)
 if ( el == null || el == undefined ) return
 el.focus()
 //ShowVirtKB(el,SCRN,typ,len,K)
}

function ClickRkv(el)
{
 if ( !el ) return

 var frrow=GetId(frrowid,winp)
 if ( !frrow )
 {
  winp=parent.parent
  frrow=GetId(frrowid,winp)
 }

 if ( !frrow )
 {
  winp=parent.parent.parent
  frrow=GetId(frrowid,winp)
 }
 if ( !frrow ) return

 var frhd=winp['hd']
 if ( !frhd ) return

 var prm="w4abc.ClickRkv"
 var a=<m:serverExec expr='W +$$GETP^%W1PRM("VIRTKB")' varName='PRM' varValue='prm' />
 if ( a !== "1" ) return
 //alert("ClickRkv.a="+a)

 var prm="w4abc.ClickRkv;frrow^"+Kf(100)+",*,"+Kf(133)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("FRAMESET",PRM) W 1' varName='PRM' varValue='prm' />

 frrow.rows=Kf(270)+',*,90';

 ShowVirtKB(el,'MTB','H','120','-',frhd,Kf(250),4)
}




