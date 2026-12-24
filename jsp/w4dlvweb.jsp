<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />

<m:if expr='$G(%ARG("NEW"))!(+$G(%ARG("JB"))=0)'>
 <m:setSessionId expr='$$^%W1SsID("W4DLVWEB")' />
</m:if>

<m:exec expr='D INIT^W4DLVWEB' />

<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Lev On Line Delivery POS</title>
<meta name="GENERATOR" content="Created by BlueVoda">
<style type="text/css">
img { behavior: url("pngfix.htc"); }
</style>
<script>
<%@ include file="w1procg.jsp" %>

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

function ArrRest()
{
 <m:if expr='$G(%ARG("MSDR"))' >
  return '<m:out expr='$G(%ARG("MSDR"))' />'
 </m:if>

 <m:if expr='$$GET^%W1PRM("MSDR")' >
  return '<m:out expr='$$GET^%W1PRM("MSDR")' />'
 </m:if>

 var rest=Rest()
 var prm="w4dlvweb.ArrRest;"+rest
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$MSDR^W3MSD(PRM)' varName='PRM' varValue='prm' />
 return a
}

function Dlv()
{
 var href=HrefWithoutFirst(self)
 PutHrf("HREFMAIN",href)

 var to="w4hzgmlz.jsp?JB="+GetJB()+"&MSD="+Rest()+"&DLVCSR=2"
 self.location.replace(to)
}

function BO()
{
 var href=HrefWithoutFirst(self)
 PutHrf("HREFMAIN",href)

 var to="w3bor.jsp?JB="+GetJB()+"&MSDR="+ArrRest()+"&MSD="+Rest()+"&DLVCSR=2&OLD=1"
 self.location.replace(to)
}

function ShowPsw()
{
 var wd,hg
 wd=InnerWidth(self)
 hg=InnerHeight(self)

 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left=0.391*wd
 fr.style.width="400px"
 fr.style.height="450px"
 fr.style.top=0.2*hg
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function PswOk()
{
 BO()
}

function WinResize()
{
 var mainimg=GetId("bgmain")
 var wd,hg
 wd=InnerWidth(self)
 hg=InnerHeight(self)

 if ( mainimg !== null && mainimg !== undefined )
 {
  mainimg.style.width=wd
  mainimg.style.height=hg
 }


 var logo=GetId("logo")
 logo.style.top=(0.08*hg)+"px"
 logo.style.left=(0.38*wd)+"px"
 logo.style.visibility="visible"


 var ver=GetId("version")
 ver.style.top="10px"
 ver.style.left="10px"
 ver.style.zIndex=100
 ver.style.color="yellow"
 ver.style.visibility="visible"

 var bo=GetId("bo")
 bo.style.top=(0.37*hg)+"px"
 bo.style.left=(0.13*wd)+"px"
 bo.style.visibility="visible"

 var dlv=GetId("dlv")
 dlv.style.top=(0.37*hg)+"px"
 dlv.style.left=(0.62*wd)+"px"
 dlv.style.visibility="visible"

}

function OnLoad()
{
 WinResize()
}
</script>
</head>

<body onLoad="OnLoad()" onResize="WinResize()" >

<div id="bground"
 style="overflow:hidden;position:absolute;left:0px;top:0px;z-index:0"
 align="left">

<m:if expr='+$$SFC^W3CSS=0' >
 <img src="w4mainbg.jpg" id="bgmain" alt="" align="top"
  border="0" style="width:800px;height:600px"
 >
</m:if>
</div>


<img src="w4levonline.png" align="top" alt="" border="0"
 id="logo"
 onMouseUp="self.close()"
 style="position:absolute;visibility:hidden;width:280px;height:133px;z-index:2"
>


<div id="version"
 style="position:absolute;visibility:hidden" >
 Version 2.0
</div>

<img src="w4dlv.png" align="top" alt="" border="0"
 id="dlv"
 onMouseUp="Dlv()"
 onMouseOver="this.style.cursor='pointer'"
 style="position:absolute;visibility:hidden;width:280px;height:133px;z-index:3"
>

<img src="w4bo.png" align="top" alt="" border="0"
 id="bo"
 onMouseUp="ShowPsw()"
 onMouseOver="this.style.cursor='pointer'"
 style="position:absolute;visibility:hidden;width:280px;height:133px;z-index:5"
>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</body>

</m:session>
</html>
