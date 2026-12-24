<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='$G(%ARG("NEW"))!(+$G(%ARG("JB"))=0)'>
 <m:setSessionId expr='$$^%W1SsID("W4MAIN")' />
</m:if>

<m:exec expr='D INIT^W4MAIN' />

<head>
<title>Lev On Line POS</title>
<meta name="GENERATOR" content="Created by BlueVoda">
<style type="text/css">
img { behavior: url("pngfix.htc"); }
</style>

<script src="w1jquery.js" language="javascript"></script>
<script src="https://cdn.jsdelivr.net/npm/mobile-detect@1.4.4/mobile-detect.min.js"></script>

<script>
 var KFWDC=0.36
 var KFWDL=0.1
 var KFWDR=0.62

 var WDSC=screen.availWidth;
 if  ( WDSC >1200 )
 {
  KFWDC=0.41
  KFWDL=0.16
  KFWDR=0.66
 }
<%@ include file="w1procg.jsp" %>

function PosZero()
{
<m:if expr='+$$^W4MYDVN(1)=0&(+$G(@$$^W4PRM@("POS0"))=0)' >
  MsgIfr(self,"ifrmsg","POSNUMBERNOTDEFINED")
  return true
</m:if>

<m:if expr='+$$^W4MYDVN(1)=0&(+$G(@$$^W4PRM@("POS0"))=2)' >
  <m:exec expr='D ^W4CRPOS' />
  return false
</m:if>

  return false
}

function Rest()
{
 <m:if expr='$G(%ARG("MSD"))' >
  return '<m:out expr='$G(%ARG("MSD"))' />'
 </m:if>
 <m:if expr='$$GET^%W1PRM("MSD")' >
  return '<m:out expr='$$GET^%W1PRM("MSD")' />'
 </m:if>

 return ""
}

function SaveHref()
{
 //var href=HrefWithoutFirst(self)
 var href=self.location.href
 PutHrf("HREFMAIN",href)
} 

function Dlv()
{
 if ( PosZero() ) return ; 
 SaveHref()
 var to="w4hzgmlz.jsp?JB="+GetJB()+"&MSD="+Rest()
 to=to+"&DLVCSR=<m:out expr='$S($$TELEPHONE^W4PRM:2,1:1)' />"
 //alert("Dlv.to="+to)
 self.location.replace(to)
}

function Kupa()
{
 if ( PosZero() ) return ; 

 SaveHref()
 var to="w4hzgmlz.jsp?JB="+GetJB()+"&MSD="+Rest()+"&DLVCSR=0"
 self.location.replace(to)
}

function BO()
{
 //if ( PosZero() ) return ; 

 SaveHref()
 var to="w4bo.jsp?JB="+GetJB()+"&MSD="+Rest()+"&LNG=H"

 <m:if expr="$$CALLCENTER^W4PRM=1">
  PutHrf("HRFB-S",HrefWithoutFirst(self))
  to="w4bo1.jsp?JB="+GetJB()
 </m:if>

 <m:if expr="$$TELEPHONE^W4PRM">
  PutHrf("HRFBO",HrefWithoutFirst(self))
  to="w3bor.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$$MSDR^W4MAIN($G(%ARG("MSD")))' />&MSD="+Rest()+"&FIRST=1"
 </m:if>
 //alert("to="+to)

 self.location.replace(to)
}

function ShowPsw(lv)
{
 if ( typeof lv == 'undefined' ) lv=''
 var wd,hg
 wd=InnerWidth(self)
 hg=InnerHeight(self)

 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()
 to=to+"&LVL=<m:out expr='$G(@$$^W4GL("W4OPT")@("BO",0,"PSWLVL"),2)' />"
 if ( lv=='PSWREMOTE' )
 { 
  //alert("lv="+lv)
  to=ParseTxt(to,"&LVL=",1,1)+"&LVL=PSWREMOTE"
 }
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left=KFWDC*wd+"px"
 fr.style.width=Kf(330)+"px"
 fr.style.height=Kf(480)+"px"
 fr.style.top=Kf(0.15*hg)+"px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function PswOk(lvl)
{
 //alert("PswOk:lvl="+lvl)
 if ( typeof lvl == 'undefined' ) lvl=''
 if ( lvl == 'PSWREMOTE' )
 {
  <m:if expr='$$PSWREMOTE^W4MAIN' >
  var prm="w4main"
  var a=<m:serverExec expr='S @$$^W4GL("W4PSWREM")@($$^W4DZ,$$^W4MYDVN_($P($H,",",2)\60))=$H W 1' varName='PRM' varValue='prm' />
  self.location.reload()
  </m:if>

  return
 }

 BO()
}

function Kf(nmb)
{
 <m:if expr='$$^W4TABLET=2!($G(%ARG("TABLET"))=2)'>
  return (2.2*nmb)
 </m:if> 

 return nmb
}

function WinResize()
{
 var mainimg=GetId("bgmain")
 var wd,hg
 wd=InnerWidth(self)
 hg=InnerHeight(self)

 mainimg.style.width=wd
 mainimg.style.height=hg

 var logorest=GetId("logorest")

 logorest.style.top="0px"
 logorest.style.left="0px"
 logorest.style.width="100%"
 logorest.style.height=Kf(25)+"px"
 logorest.style.padding="3px"

 <m:if expr='$$DELIS^W4PRM' >
 logorest.style.height="0px"
 logorest.style.padding="0px"
 </m:if>

 logorest.style.backgroundColor="#990000"
 logorest.style.color="yellow" //"white"
 logorest.style.borderBottom="ridge 3px white"
 logorest.style.fontSize=Kf(16)+"pt"
 logorest.style.visibility="visible"

 var logo=GetId("logo")
 logo.style.top=(0.14*hg)+"px"
 logo.style.left=(KFWDC*wd)+"px"
 logo.style.visibility="visible"

 var ver=GetId("version")
 ver.style.top="10px"
 ver.style.left="10px"
 ver.style.zIndex=100
 ver.style.color="yellow"
 ver.style.visibility="visible"

 var logobot=GetId("logobot")
 logobot.style.top=(0.96*hg )
 logobot.style.height=Kf(0.04*hg)
 logobot.style.left="0px"
 logobot.style.width="100%"
 logobot.style.backgroundColor="#990000"
 logobot.style.borderTop="ridge 3px lightgrey"
 logobot.style.visibility="visible"
 
<m:if expr='($$^W4DLVCSR=0)=0' >
 //alert('1')
 var dlv=GetId("dlv")
 dlv.style.top=(0.39*hg)+"px"
 dlv.style.left=(KFWDL*wd)+"px"
 <m:if expr='+$$MSDT^W4PRM=0' >
 dlv.style.left=(KFWDR*wd)+"px"

</m:if>

 dlv.style.visibility="visible"


 <m:if expr='$$MSDT^W4PRM' >
 //alert('2')
 var kupa=GetId("kupa")
 kupa.style.top=(0.39*hg)+"px"
 kupa.style.left=(KFWDR*wd)+"px"
 kupa.style.visibility="visible"
 </m:if>

 var bo=GetId("bo")

 <m:if expr='$$MSDT^W4PRM' >
 //alert('3')
 bo.style.top=(0.625*hg)+"px"
 bo.style.left=(KFWDC*wd)+"px"
 </m:if>

 <m:if expr='+$$MSDT^W4PRM=0' >
 //alert('4')
 bo.style.top=(0.39*hg)+"px"
 bo.style.left=(KFWDL*wd)+"px"
 </m:if>

 bo.style.visibility="visible"
 return
</m:if>

<m:if expr='$$^W4DLVCSR=0' >
 //alert('5')
 var bo=GetId("bo")
 bo.style.top=(0.39*hg)+"px"
 bo.style.left=(KFWDL*wd)+"px"
 bo.style.visibility="visible"

 var kupa=GetId("kupa")
 kupa.style.top=(0.39*hg)+"px"
 kupa.style.left=(KFWDR*wd)+"px"
 kupa.style.visibility="visible"
</m:if>
}


function OnLoad()
{
 var hrf=self.location.href
 //alert("hrf="+hrf+"  height="+window.screen.availHeight+"  width="+window.screen.availWidth)
 if ( hrf.indexOf("&TABLET") < 0 )
 {
  var detect=new MobileDetect(window.navigator.userAgent)
  if ( detect.tablet() !== null )
  {
   hrf=hrf+"&TABLET=1"
   self.location.replace(hrf) 
   return
  }

  if ( detect.mobile() !== null || detect.phone() !== null )
  {
   hrf=hrf+"&TABLET=2"
   self.location.replace(hrf) 
   return
  }
 }

 setCookie("FOCID"+GetJB(),"",0)
 setCookie("MAP<m:out expr='$$^W4MYDVN'/>","",0)

 //alert("Kind="+KindOfDevice())
 var wd=screen.availWidth
 var prm="w4main.OnLoad;"+wd
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("WDSCR",PRM) W 1' varName='PRM' varValue='prm' />
 
 WinResize()
}

</script>
</head>

<m:if expr='$$PSWREMOTE^W4MAIN'>
 <body onLoad="ShowPsw('PSWREMOTE')">
</m:if>

<m:if expr='+$$PSWREMOTE^W4MAIN=0'>

<body onLoad="OnLoad()" onResize="WinResize()" style="font-size=<m:out expr='$$^W3FSZ(12)' />;overflow:hidden">

<div id="bground"
 style="overflow:hidden;position:absolute;left:0px;top:0px;z-index:0"
 align="left">

 <m:if expr='$$EXIST^%L1ZOS($$WEBL^W3MAIN_"mainpic.jpg")' >
  <img src="mainpic.jpg" id="bgmain" alt="" align="top"
   border="0" style="width:100%;height:100%"
  >
 </m:if>

 <m:if expr='+$$EXIST^%L1ZOS($$WEBL^W3MAIN_"mainpic.jpg")=0' >
  <img src="<m:out expr='$$PIC^W4MAIN' />" id="bgmain" alt="" align="top"
   border="0" style="width:100%;height:100%"
  >
 </m:if>
</div>


<div dir="<m:out expr='$$^%W1DIR' />" border="0"
 id="logorest" valign="center"
 style="padding:8px;text-align:center;<m:out expr='$$FONTFM^W3CSS' />;position:absolute;visibility:hidden;z-index:2"
>
 <m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GETP^%W1PRM("MSD")))' />
</div>

<img src="w4mainlogo.png" align="top" alt="" border="0"
 id="logo"
 onMouseUp="self.close()"
 style="position:absolute;visibility:hidden;width:<m:out expr='$$^W4KF(280)'/>px;height:<m:out expr='$$^W4KF(133)'/>px;z-index:2"
>

<div id="version"
 style="position:absolute;visibility:hidden;font-weight:bold" >
 Version 2.0
</div>

<img src="w4dlv.png" align="top" alt="" border="0"
 id="dlv"
 onMouseUp="Dlv()"
 onMouseOver="this.style.cursor='pointer'"
 style="position:absolute;visibility:hidden;width:<m:out expr='$$^W4KF(280)'/>px;height:<m:out expr='$$^W4KF(133)' />px;z-index:3"
>

<img src="w4kupa.png" align="top" alt="" border="0"
 id="kupa"
 onMouseUp="Kupa()"
 onMouseOver="this.style.cursor='pointer'"
 style="position:absolute;visibility:hidden;width:<m:out expr='$$^W4KF(280)' />px;height:<m:out expr='$$^W4KF(133)'/>px;z-index:4"
>

<img src="w4bo.png" align="top" alt="" border="0"
 id="bo"
 <m:if expr='+$$TELEPHONE^W4PRM=0'>
  onMouseUp="ShowPsw()"
 </m:if>
 <m:if expr='+$$TELEPHONE^W4PRM'>
  onMouseUp="BO()"
 </m:if>
 onMouseOver="this.style.cursor='pointer'"
 style="position:absolute;visibility:hidden;width:<m:out expr='$$^W4KF(280)'/>px;height:<m:out expr='$$^W4KF(133)' />px;z-index:5"
>

<div dir="<m:out expr='$$^%W1DIR' />" border="0"
 id="logobot" 
 style="font-size:<m:out expr='$$^W3FSZ(12)' />;<m:out expr='$$FONTFM^W3CSS' />;position:absolute;visibility:hidden;width:600px;height:30px;z-index:2"
>
<m:exec expr='D BODY^W4STAMP("yellow","white")' />
</div>
</m:if>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</body>

</m:session>
</html>

