
<html>
<!--  ----------- w4crulsh.jsp ------------- -->      
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">


<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^W3CSS' />

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w4fonts.jsp" %>

function Msd()
{
 return '<m:out expr='$$GETP^%W1PRM("MSD")' />'
}

function ChangeType()
{
 if ( WasChange() )
 {
  var sv=confirm(Txt4Msg("SAVECHANGES")) 
  if (sv) {
   var a=Save()
   if ( a !=='1') { MsgEr(a) }
  }
 }

 ClearChange()

 KillUplFile()
 var to="w4crulsh.jsp?JB="+GetJB()+"&TYPE="+GetVl("tbltype")
 //alert("to="+to)
 self.location.replace(to)
}


function OnFontChange()
{
 var pic=GetPic()
 var el=GetId("tablebgcolor")
 var fontnm=GetVl("fonts")
 var fontsz=GetVl("fontsize")

 el.style.fontFamily=fontnm
 el.style.fontSize=fontsz+"pt"
 if ( pic !== "" )
 { 
   el.style.backgroundImage="url('"+pic+"')"
 }
 
 var el=GetId("tablebgcolorbusy")

 el.style.fontFamily=fontnm
 el.style.fontSize=fontsz+"pt"

 if ( pic !== "" )
 { 
   el.style.backgroundImage="url('"+pic+"')"
 }

}

function SetChange()
{
 setCookie("CRULSHCN"+GetJB(),'1',1)
}

function ClearChange()
{
 setCookie("CRULSHCN"+GetJB(),'',0)
}

function WasChange()
{
 var chn=getCookie("CRULSHCN"+GetJB())
 //alert("chn="+chn)
 if ( chn == undefined || chn == null ) return false
 if ( chn == '1' ) return true

 var prm="w4crulsh.WasChange"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$GETP^%W1PRM("CRULSHCN")' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a == '1' ) return true
 return false
}

function OnClickBgColor()
{
 SetChange()
 var to="w4clrpck.jsp?JB="+GetJB()+"&IDEXAMPLE=tablebgcolor&KIND=BG&IDPREVIEW=tablebgcolorbusy"
 //alert("to="+to)
 HideButtons()
 CallIfr(to,"ifrcolor","","",'250','250')
}

function ClickTableNumberColor(stat)
{
 SetChange()
 HideButtons()
 var toid 
 if ( stat == '0' ) { toid="tablenumbercolorfree"; idfg="tablebgcolor" }
 else { toid="tablenumbercolorbusy"; idfg="tablebgcolorbusy" }
 var to="w4clrpck.jsp?JB="+GetJB()+"&IDEXAMPLE="+toid+"&KIND=BG&IDFG="+idfg
 CallIfr(to,"ifrcolor","","",'250','250')
}

function HideButtons()
{
 GetId("divbut").style.visibility="hidden"
}

function ClickBorderColor(stat)
{
 SetChange()
 HideButtons()
 var toid 
 if ( stat == '0' ) toid="bordercolorfree"
 else toid="bordercolorbusy"
 var to="w4clrpck.jsp?JB="+GetJB()+"&IDEXAMPLE="+toid+"&KIND=BG"
 CallIfr(to,"ifrcolor","","",'250','250')
}

function CloseColor()
{
 //GetId("ifrcolor").style.visibility="hidden"
 ifrHide('MUST','ifrcolor')
 GetId("divbut").style.visibility="visible"
}


function MsgEr(a) 
{
   var p=""
   if (a.indexOf(";") > -1 )
   { 
     p=ParseTxt(a,";",2,2)
     a=ParseTxt(a,";",1,1)
   }

   MsgA(a,p)
}

function DelPic(T)
{
 SetChange()
 var prm="w4crulsh.DelPic;"+T
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DELPIC^W4CRULSH(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a!=='1' ) { MsgEr(a) ; return }
 self.location.reload()
}

function BordPlace()
{
 var place=0
 var j
 var mpl=document.getElementsByName("borderplace")
 for ( j = 0 ; j<4 ; j++ )
 {
  if ( mpl[j] !== null && mpl[j] !== undefined )
   {
    if ( mpl[j].checked ) place=place+Math.pow(2,j)
   }
 }
 return place 
}

function Save()
{
 var prm="w4crulsh.Submit"
 var type=<m:serverExec expr='W +$$GETP^%W1PRM("TBLTYPE")' varName='PRM' varValue='prm' />
 type=Trim(type)
 if ( type == '0' ) type=GetVl("tbltype")

 var prm="w4crulsh.Submit"
 prm=prm+";"+GetVl("fonts")+";"+GetVl("fontsize")
 prm=prm+";;"+GetVl("borderkind")+";"+GetVl("borderwidth")+";"+BordPlace()
 prm=prm+";"+type
 prm=prm+";"+GetVl("tblpic")
 prm=prm+";"+GetId("tablebgcolor").style.backgroundColor
 prm=prm+";"+GetId("tablenumbercolorfree").style.backgroundColor
 prm=prm+";"+GetId("bordercolorfree").style.backgroundColor
 prm=prm+";"+GetId("tablenumbercolorbusy").style.backgroundColor
 prm=prm+";"+GetId("bordercolorbusy").style.backgroundColor
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SUBMIT^W4CRULSH(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a) 
 a=Trim(a)
 ClearChange()
 return a
}

function Submit()
{
 a=Save()
 if ( a !=='1') { MsgEr(a); return }

 var to=HrefWithoutFirst(parent)
 parent.location.replace(to)
}

function Delete(MainCell)
{
 if (!self.confirm(Txt4Msg("AREYOUSHURE"))) return

 var prm="w4crush.Delete;"+MainCell

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$DEL^W4CRULSH(PRM)' varName='PRM' varValue='prm' />
 var to=HrefWithoutFirst(parent)
 parent.location.replace(to)
}
 
function KillUplFile()
{
  var prm="KillUplFile"
  var a=<m:serverExec expr='D KILL^%W1PRM("UPLPICFILE"),KILL^%W1PRM("CRULSHCN") W 1' varName='PRM' varValue='prm' />
}

function GetPic()
{
  var prm="w4crulsh.GetPic;"
  var a=<m:serverExec expr='W $$GETPICWEB^W4CRULSH' varName='PRM' varValue='prm' />
  a=Trim(a)
  a=unescape(a)
  return a
}

function Back()
{
  KillUplFile()
  ClearChange()
  parent.ifrHide('MUST')
}

function BorderWidth()
{
 var i
 var oldbw=getCookie("BW"+GetJB())
 if (oldbw == '0'  &&  GetVl("borderwidth") > 0 )
 {
   for ( i=0; i<4 ;i++ )
   {
     document.getElementsByName("borderplace")[i].checked=true
   } 
 } 
 setCookie("BW"+GetJB(),GetVl("borderwidth"),1)
}

function OnLoad()
{
 setCookie("BW"+GetJB(),GetVl("borderwidth"),1)
 OnFontChange()
}

</script>
</head>

<body onLoad="OnLoad()">
 <%@ include file="w1toltip.jsp" %>

 <m:exec expr='D ^W4CRULSH' /> 

 <iframe name="cwindow" id="ifrcolor" class="ifr"></iframe>
</body>

</m:session>
</html>











































































