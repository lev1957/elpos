
<html>
<!--  ----------- w4crulprm.jsp ------------- -->      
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

function ChangeType(cont)
{
 if ( typeof cont == 'undefined' ) cont=''

 var type=GetVl("type")
 if ( type == 'I' ) 
 {
   var prm="w4crulprm.ChangeType;"+cont
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$PICSHOW^W4CRULPR(PRM)' varName='PRM' varValue='prm' />
   GetId("tdcont").innerHTML=a
 }

 if ( type == 'S' )
 { 
   var prm="w4crulprm.ChangeType;"+cont
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SELTBL^W4CRULPR(PRM)' varName='PRM' varValue='prm' />
   GetId("tdcont").innerHTML=a
 } 

 if ( type == 'T' ) 
 {
   var prm="w4crulprm.ChangeType;"+cont
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$INPUT^W4CRULPR(PRM)' varName='PRM' varValue='prm' />
   GetId("tdcont").innerHTML=a
   GetId("trfonts").style.visibility="visible"
   GetId("trfontsize").style.visibility="visible"
   GetId("tralign").style.visibility="visible"
   GetId("trcolor").style.visibility="visible"
 }

 if ( type !== 'T' ) 
 {
   GetId("trfonts").style.visibility="collapse"
   GetId("trfontsize").style.visibility="collapse"
   GetId("tralign").style.visibility="collapse"
   GetId("trcolor").style.visibility="collapse"
 
   if ( type == "S" )
   {
     GetId("trborder").style.visibility="collapse"
     //GetId("color").innerHTML=Txt4Msg("TODEFINECOLORPRESSONDEFTBLBUTTON")
   }
 }

 if ( type !== "S" ) { GetId("trborder").style.visibility = "visible" }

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

function OnFontChange()
{
 var el=GetId("color")
 var fontnm=GetVl("fonts")
 var fontsz=GetVl("fontsize")
 var algn=GetVl("align")
 var fst= document.getElementsByName("fontstyle")
 //alert("fst="+fst)
 el.style.fontFamily=fontnm
 el.style.fontSize=fontsz+"pt"
 el.style.textAlign=algn

 if ( GetId("fontbold").checked ) {el.style.fontWeight="bold"}
 else {el.style.fontWeight="normal"}
 if ( GetId("fontitalic").checked ) {el.style.fontStyle="italic"}
 else {el.style.fontStyle="normal"}
 if ( GetId("fontunderline").checked ) {el.style.textDecoration="underline"}
 else {el.style.textDecoration="none"}
}

function CloseColor()
{
 GetId("ifrcolor").style.visibility="hidden"
}

function OnClickColor()
{
 var type=GetVl("type") 
 //alert("type="+type)
 if ( type =="S" ) 
 { 
   MsgA("TOCHANGETBLCOLORPRESSKEY")
   return
 }

 if ( type !=="T" ) return
 
 var ifrc=GetId("ifrcolor")

 var idto="color"
 var bg=GetId(idto).style.backgroundColor
 var fg=GetId(idto).style.color

 var to="w3itclr.jsp?JB="+GetJB()+"&BG="+bg+"&FG="+fg+"&IDTO="+idto
 //alert("to="+to)
 ifrc.src=to

 ifrc.style.top=35
 ifrc.style.left="18%"
 ifrc.style.width="348px"
 ifrc.style.height="280px"
 ifrc.style.zIndex=100
 ifrc.style.visibility="visible"
}

function ClickBorderColor()
{
 var to="w4clrpck.jsp?JB="+GetJB()+"&IDEXAMPLE=bordercolor&KIND=BG"
 CallIfr(to,"ifrcolor")
}

function HideButtons()
{
 GetId("Submit").style.visibility="hidden"

 var cp=GetId("Copy")
 if (cp !== null && cp !== undefined )  cp.style.visibility="hidden"
 var mv=GetId("Move")
 if (mv !== null && mv !== undefined )  mv.style.visibility="hidden"
 var del=GetId("Delete")
 if (del !== null && del !== undefined )  del.style.visibility="hidden"
}

function Copy()
{
 setCookie("ACT"+GetJB(),"C",1)
 HideButtons()
 GetId("newmain").style.visibility="visible"
}

function Move()
{
 setCookie("ACT"+GetJB(),"M",1)
 HideButtons()
 GetId("newmain").style.visibility="visible"
}

function DoIt()
{
 var act=getCookie("ACT"+GetJB())
 if ( act == null || act == undefined ) return
 var newline=GetVl("newline") 
 var newcol=GetVl("newcol") 
 ;
 Submit(newline+"-"+newcol,act)
 return

 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&CRD=") 
 hrf=HrefWithoutPrmS(hrf,"&ACT=") 
 hrf=hrf+"&CRD="+newline+"-"+newcol
 setCookie("ACT"+GetJB(),"",0)
 hrf=hrf+"&ACT="+act 
 //alert("hrf="+hrf) 
 self.location.replace(hrf) 
}

function Submit(crd,act)
{
 if ( typeof act == 'undefined' ) act='0'

 var lines=GetVl("lines")
 var cols=GetVl("cols")
 var type=GetVl("type")
 var cont=ClrVl("content")

 var prm="w4crulprm.Submit;"+act+";"
 prm=prm+crd
 prm=prm+";"+lines+";"+cols+";"+type+";"+cont
 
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
 //alert("place="+place)

 var fontstyle=0
 if ( GetId("fontbold").checked ) fontstyle=fontstyle+1
 if ( GetId("fontitalic").checked ) fontstyle=fontstyle+2
 if ( GetId("fontunderline").checked ) fontstyle=fontstyle+4

 if ( type == "S" )
 {prm=prm+";;;;" }
 else
 { 
  prm=prm+";"+GetVl("borderkind")+";"+GetVl("borderwidth")
  prm=prm+";"+place+";"+GetId("bordercolor").style.backgroundColor
 }

 if ( type == "T" )
 { 
  prm=prm+";"+GetVl("fonts")+";"+GetVl("fontsize")+";"+GetVl("align")
  prm=prm+";"+GetId("color").style.backgroundColor
  prm=prm+";"+GetId("color").style.color
  prm=prm+";"+fontstyle
 }
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SUBMIT^W4CRULPR(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a) 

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

  var to=HrefWithoutFirst(parent)
  parent.location.replace(to)

  return true
}

function Delete(MainCell)
{
 if (!self.confirm(Txt4Msg("AREYOUSHURE"))) return

 var prm="w4crulprm.Delete;"+MainCell

 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D DEL^W4CRULPR(PRM) W 1' varName='PRM' varValue='prm' />
 var to=HrefWithoutFirst(parent)
 parent.location.replace(to)
}
 
function KillUplFile()
{
  var prm="KillUplFile"
  var a=<m:serverExec expr='D KILL^%W1PRM("UPLPICFILE") W 1' varName='PRM' varValue='prm' />
}

function Back()
{
  parent.KillUplFile()
  parent.WinPrmHide()
}

function UnLoad()
{
  //alert("unload")
}

function OnLoad()
{
 GetId("divbut").style.visibility="visible"
 var type=GetVl("type")
 setCookie("BW"+GetJB(),GetVl("borderwidth"),1)
 if ( type == 'I' ) 
 {
  var prm='w4crulprm.OnLoad'
  var cont=<m:serverExec expr='W $$GETP^%W1PRM("UPLPICFILE")' varName='PRM' varValue='prm' />
  if ( cont !== '' ) 
  {
   ChangeType(cont)
  }
 } 
}

</script>
</head>

<body onLoad="OnLoad()" onUnload="UnLoad()" >
 <%@ include file="w1toltip.jsp" %>

 <m:exec expr='D ^W4CRULPR($G(%ARG("CRD")))' /> 

 <iframe name="cwindow" id="ifrcolor" class="ifr"></iframe>
</body>

</m:session>
</html>











































































