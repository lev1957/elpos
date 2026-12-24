
<html>
<!--  ----------- w4crulam.jsp ------------- -->      
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:exec expr='S EEFROM="W4CRULAM" D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4CRULAM")' />
</m:if>

<%@ include file="w1jbarg.jsp" %>
<%@ include file="w3dhtml.jsp" %>


<m:exec expr='D ^W3CSS D:$G(%ARG("FIRST"))!$G(%ARG("NEW")) INIT^W4CRULAM' />

<script>
var winprm
var divbrdvis=false 
var divbrdmove=false 
var divbrdoffsetx=0
var divbrdoffsety=0
var curcellleft=0
var curcelltop=0

<%@ include file="w1procg.jsp" %>

function GeneralPrm()
{
  var to="w4crulgen.jsp?JB="+GetJB()+"&FIRST=1"
  //alert("to="+to) 
  CallIfr(to,"ifr",'','','450','400','420','180')
}

function ShulhanPrm()
{
  var to="w4crulsh.jsp?JB="+GetJB()+"&FIRST=1"
  //alert("to="+to) 
  CallIfr(to,"ifr",'','','950','600')
}

function Grid(el)
{
  var hrf=self.location.href 
  hrf=HrefWithoutPrmS(hrf,"&FIRST")
  hrf=HrefWithoutPrmS(hrf,"&NOGRID")
  if ( !el.checked )
  { 
    hrf=hrf+"&NOGRID=1"
  } 
  self.location.replace(hrf)
}

function ShowOption()
{ 
  var a="<m:out expr='+$G(%ARG("SHOW"))' />"
  a=Trim(a)
  if ( a=='1' ) return true
  return false
} 

function ClickCell(i,j,el)
{
  MouseDown(el,i,j,false)

  var prm="w4crulam.ClickCell;"+i+";"+j
  var crd=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$GETMAIN^W4CRULAM(PRM)' varName='PRM' varValue='prm' /> 
  crd=Trim(crd)
  var to="w4crulprm.jsp?JB="+GetJB()+"&CRD="+crd
  //alert("crd="+crd)
  var crdcol=ParseTxt(crd,"-",2,2)
  var wd='550',hg='550'
  var iwd=InnerWidth(self)
  var ihg=InnerHeight(self)
  var left
  if (crdcol > 14 || crdcol < 5 ) left=(iwd-wd)/2
  else if (crdcol > 9 )  left=(iwd-wd-(crdcol*10))
  else left=10+(crdcol*5)

  //var top=+(ihg-hg)+GetScrollY()
  //var top=GetScrollY()
  var top=ihg-hg

  if ( TabletValue() == 2 ) top=200

  winprm=dhtmlwindow.open('winprm', 'iframe', to,'Parameters','width='+wd+',height='+hg+',left='+left+',top='+top+',resize=0,scrolling=1','recal');
  winprm.onclose=function() { KillUplFile(); HideDivBrd();return true }

  return false

}

function MouseDown(el,line,col,busy,ev)
{
  if ( el == null || el == undefined ) return

  HideDivBrd()

  SaveScrollY(self,"UL")
  setCookie("OLDCRD"+GetJB(),(line+"-"+col),1)
  var divbrd=GetId("divbrd")
  if ( el == null || el == undefined ) return

  curcellleft=el.offsetParent.offsetLeft+el.offsetLeft
  divbrd.style.left=curcellleft+"px"

  curcelltop=el.offsetParent.offsetTop+el.offsetTop

  divbrd.style.top=curcelltop+"px"

  divbrd.style.width=(el.offsetWidth-3)+"px"
  divbrd.style.height=(el.offsetHeight-3)+"px"
  divbrd.style.height=(el.offsetHeight-3)+"px"
  divbrd.style.zIndex=10

  divbrd.style.visibility="visible"

  if (busy)
  { 
   divbrdvis=true
   if ( typeof ev !== 'undefined' )
   {
     divbrdoffsetx=ev.clientX-curcellleft
     if ( divbrdoffsetx <0 ) divbrdoffsetx=-divbrdoffsetx
     divbrdoffsety=curcelltop-(ev.clientY+GetScrollY())
     if ( divbrdoffsety <0 ) divbrdoffsety=-divbrdoffsety
   }
  }
  return false
}

function MouseMove(ev)
{
 if ( !divbrdvis) return
 setCookie("ACT"+GetJB(),"M",1)
 divbrdmove=true
 var divbrd=GetId("divbrd")
 var Left=ev.clientX-divbrdoffsetx
 var evcY=ev.clientY
 var Top=evcY+GetScrollY()-divbrdoffsety
 var IHg=InnerHeight(self)
 var divHg=divbrd.offsetHeight
 var MaxHeight=GetId("TblUlam").offsetTop+GetId("TblUlam").offsetHeight
 //alert ( "MaxHeight="+MaxHeight)
 //alert("IHg="+IHg+" evcY="+evcY+"  divHg="+divHg )
 var Bottom=evcY + divHg - divbrdoffsety

 if ( GetScrollY() > 10 && evcY -divbrdoffsety < 50 && Top < curcelltop )
 {
   self.scrollBy(1,-20)
 }

 if ( IHg - Bottom < 50 && Top > curcelltop )
 {
  if ( Bottom+GetScrollY() < ( MaxHeight + 100 ) )  self.scrollBy(1,20)
 }

 //alert("Left="+Left+"  Top="+Top)
 divbrd.style.left=Left+"px"
 divbrd.style.top=Top+"px"
}

function HideDivBrd()
{
 var divbrd=GetId("divbrd")
 divbrd.style.visibility="hidden"
 divbrdvis=false
 divbrdmove=false
 divbrdoffsetx=0
 divbrdoffsety=0
}

function MouseUp(ev)
{
 SaveScrollY(self,"UL")
 if ( !divbrdvis) return

 var divbrd=GetId("divbrd")
 var y=divbrd.offsetParent.offsetTop+divbrd.offsetTop+5
 var x=divbrd.offsetParent.offsetLeft+divbrd.offsetLeft+divbrd.offsetWidth-5
 //var x=ev.clientX
 //var y=ev.clientY

 var i,cell,cellY,cell1,cellY1
 var j,cellX,cellX1

 var Tbl=GetId("TblUlam")
 var mi=0
 var mj=0

 for (i=1; i<Tbl.rows.length-1 ; i++)
 {
  cell=Tbl.rows[i].cells[0]
  if ( cell == undefined || cell == null ) { break }
  cellY=cell.offsetParent.offsetTop+cell.offsetTop
  cell1=Tbl.rows[i+1].cells[0]
  if ( cell1 == undefined || cell1 == null ) { break}
  cellY1=cell1.offsetParent.offsetTop+cell1.offsetTop
  if ( y > cellY && y <= cellY1 ) { mi=i; break }
 }

 for (j=1; j < Tbl.rows[0].cells.length ; j++)
 {
  cell=Tbl.rows[0].cells[j]
  if ( cell == undefined || cell == null ) {break}
  cellX=cell.offsetParent.offsetLeft+cell.offsetLeft+cell.offsetWidth
  cellX1=cell.offsetParent.offsetLeft+cell.offsetLeft
  //alert("j="+j+" cellX="+cellX+"  cellX1="+cellX1+"  x="+x)
  if ( cellX<cellX1 )
   if ( x > cellX && x <= cellX1 ) { mj=j; break }
  if ( cellX>cellX1 )
   if ( x > cellX1 && x <= cellX ) { mj=j; break }
 }
 
 
 //alert ("mi="+mi+"  mj="+mj)
 if ( mi == 0 || mj == 0 ) { HideDivBrd(); return }

 if (!divbrdmove)
 {
   divbrdvis=false
   ClickCell(mi,mj)
   return
 }

 var prm="w4crulam.MouseUp"
 <m:serverExec expr='D SET^W4CRULCN W 1' varName='PRM' varValue='prm' />

 HideDivBrd()
 
 Action(mi,mj)

 setCookie("OLDCRD"+GetJB(),"",0)
 setCookie("ACT"+GetJB(),"",0)
}

function WinPrmHide()
{
 winprm.close()
}

function KillUplFile()
{
  //alert("Kill")
  var prm="KillUplFile"
  var a=<m:serverExec expr='D KILL^%W1PRM("UPLPICFILE") W 1' varName='PRM' varValue='prm' />
}

function WasChanges()
{
  var prm="w4crulam.WasChanges"
  var a=<m:serverExec expr='W $$^W4CRULCN' varName='PRM' varValue='prm' />
  a=Trim(a) 
  if ( a=='0' ) return false
  return true
}

function AskSave()
{
  if ( !WasChanges() ) { Back(); return }

  var sv=confirm(Txt4Msg("SAVECHANGES"))
  if (sv) { Save(); return }

  Back()
}

function Back()
{
 //alert("Back")
 var prm="w4crulam.Back;"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D BACK^W4CRULAM W 1' varName='PRM' varValue='prm' />
 if ( BackHref("HRFSRV") ) return
 var to="w4service.jsp?JB="+GetJB()
 self.location.replace(to)
}

function ChangeUlam(ulam)
{
 ////var ur=GetVl("level")
 if ( WasChanges() )
 {
  var sv=confirm(Txt4Msg("SAVECHANGES"))
  if (sv)
  { 
   var prm="w4crulam.ChangeUlam;"+ulam
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SAVE^W4CRULAM W 1' varName='PRM' varValue='prm' />
  }
 } 

 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&ULAM=")
 hrf=HrefWithoutPrmS(hrf,"&UR=")
 self.location.replace(hrf+"&ULAM="+ulam+"&UR=0&FIRST=1")
}

function ChangeLevel(ur)
{
 ////var ur=GetVl("level")
 var prm="w4crulam.ClickLevel;"+ur
 //alert("ClickLevel.prm="+prm) 
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SAVEBC^W4CRULAM D GETTMP^W4CRULAM(PRM) W 1' varName='PRM' varValue='prm' />
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&UR=")
 self.location.replace(hrf+"&UR="+ur)
}

function OpenArch(del)
{
 if ( typeof del == 'undefined' ) del=""
 var to="w4crular.jsp?JB="+GetJB()
 if (del !== "" ) to=to+"&DEL="+del
 CallIfr(to,"ifr",self,10,"250","300","340","70")
}

function UlamName()
{
 var prm="w4crulam.UlamName;"+ClrRkv(GetVl("ulamnm"))
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D TMPBC^W4CRULAM S $P(@TMPBC,";",6)=PRM W 1' varName='PRM' varValue='prm' />
}

function Save()
{
 var prm="w4crulam.Save;"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SAVE^W4CRULAM W 1' varName='PRM' varValue='prm' />
 MsgA("SAVED")
 Back()
}

function SaveArch()
{
 var arch=prompt(Txt4Msg("SAVEBYNAME"))
 if ( arch == "" ) { MsgA("SAVINGCANCELLED"); return }

 var prm="w4crulam.SaveArch;"+ClrRkv(arch)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SAVEARCH^W4CRULAM(PRM) W 1' varName='PRM' varValue='prm' />
 MsgA("SAVED")
} 

function Delete()
{
 if (!self.confirm(Txt4Msg("AREYOUSUREDELETELEVEL"))) return
 var prm="w4crulam.Delete;"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D DEL^W4CRULAM W 1' varName='PRM' varValue='prm' />
 var to=HrefWithoutFirst(self)
 MsgA("DELETED")
 self.location.replace(to) 

}

function Action(newline,newcol)
{
 var oldcrd=getCookie("OLDCRD"+GetJB())
 if ( typeof oldcrd == 'undefined' ) return

 var act=getCookie("ACT"+GetJB())
 if ( typeof act == 'undefined' ) act='M'

 var prm="w4crulam.Action;"+oldcrd
 var prmold=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("CELLMAIN",PRM) W $$GETPRM^W4CRULAM(PRM)' varName='PRM' varValue='prm' />
 //alert("prmold="+prmold)

 var prm="w4crulam.Action;"+act+";"
 prm=prm+newline+"-"+newcol
 prm=prm+";"+prmold
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SUBMIT^W4CRULPR(PRM)' varName='PRM' varValue='prm' />

 a=Trim(a)
 if ( a !=='1')
 {
   var p=""
   if (a.indexOf(";") > -1 )
   { 
     p=ParseTxt(a,";",2,2)
     a=ParseTxt(a,";",1,1)
   }

   MsgA(a,p)
   return false
 }

  var to=HrefWithoutFirst(self)
  to=HrefWithoutPrmS(to,"&ACT")
  to=HrefWithoutPrmS(to,"&CRD")
  self.location.replace(to)

  return true
} 

function ShowPage()
{
 var hrf=HrefWithoutFirst(self)
 self.location.replace(hrf)
}

function OnLoad()
{
 SetScrollY("UL") 
}
</script>
</head>

<body onLoad="OnLoad()">
 <%@ include file="w1toltip.jsp" %>

 <m:exec expr='D ^W4CRULAM' /> 
 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <div id="divbrd"
  style="position:absolute;border:solid 2px brown;visibility:hidden"
  onmouseup="MouseUp(event)"
  onmousemove="MouseMove(event)"
 >
 </div>
</body>
</m:session>
</html>











































































