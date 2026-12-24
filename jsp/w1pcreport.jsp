<html>
<!-- -------------------- w1pcreport.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<m:exec expr='D ^%W1ARG,^W3CSS' />
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("PCPEND"))=0' >
 <m:exec expr='S EEFROM="W1PCREP" N CURSORT D PUT^%W1PRM("PCLMAM",+$G(%ARG("LMAM"))) I $$GETP^%W1PRM("PCFIRST")!($$GETP^%W1PRM("PCLMAM")?1N) S CURSORT=$$GETP^%W1PRM("CURSORT") J ^%W1PCP(JB,CURSORT) D:(CURSORT="")=0 SORT^%W1PC1(CURSORT) D KILL^%W1PRM("PCFIRST")' />
</m:if>

<%@ include file="w3dhtml.jsp" %>

<style>
#tbrep td {
 font-size:inherit;
}

body, div, p {
  user-select: text;
}

</style>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>
<%@ include file="w3calc.jsp" %>
<%@ include file="w4search.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 
var oldel

function ShowOrder(ord,el)
{
 if (oldel !== null && oldel !== undefined ) oldel.style.border="white solid 0px"
 el.style.border="brown solid 1px"
 oldel=el

 if ( ord.length <9 ) to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&VIEW=1&FIRST=1"
 else to="w3ordvw.jsp?JB="+GetJB()+"&W3ORDLS="+ord+"&RCV=1&VIEW=1&FIRST=1"

 var fr=document.getElementById("ifr")

 fr.src=to+"&WIN=IFR"
 var wd=InnerWidth(self)
 var hg=InnerHeight(self) 

 fr.style.left=0.01*wd
 fr.style.width=0.96*wd
 fr.style.height=0.9*hg
 fr.style.top=0.05*hg+document.body.scrollTop
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function ShowCCOrder(ord,el)
{
 if (oldel !== null && oldel !== undefined ) oldel.style.border="white solid 0px"
 el.style.border="brown solid 1px"
 oldel=el

 var to="w3ordvw.jsp?JB="+GetJB()+"&W3ORDLS="+ord+"&RCV=1&VIEW=1&FIRST=1"
 var fr=document.getElementById("ifr")

 fr.src=to+"&WIN=IFR"
 var wd=InnerWidth(self)
 var hg=InnerHeight(self) 

 fr.style.left=0.01*wd
 fr.style.width=0.96*wd
 fr.style.height=0.9*hg
 fr.style.top=0.05*hg+document.body.scrollTop
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function ShowSnifOrder(ord,url,el)
{
 if (oldel !== null && oldel !== undefined ) oldel.style.border="white solid 0px"
 el.style.border="brown solid 1px"
 oldel=el

 
 var hrf=self.location.href
 var to=url+"w4ordvw.jsp?JB=0&ORD="+ord+"&VIEW=1&FIRST=1&DLVWEB="+hrf

 wincsr=window.open(to,"","toolbar=yes,location=1,scrollbars=1,directories=1,width='90%',height='90%'");

}

function ShowCust(cust,el)
{
 if (oldel !== null && oldel !== undefined ) oldel.style.border="white solid 0px"
 el.style.border="brown solid 1px"
 oldel=el

 var to="w4custtb.jsp?JB="+GetJB()+"&CODE="+cust+"&VIEW=1&FIRST=1"
 var fr=document.getElementById("ifr")

 fr.src=to+"&WIN=IFR"
 var wd=InnerWidth(self)
 var hg=InnerHeight(self) 

 fr.style.left=0.01*wd
 fr.style.width=0.96*wd
 fr.style.height=0.9*hg
 fr.style.top=0.05*hg+document.body.scrollTop
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}


function ShowMlyItemCard(prt,el)
{
 if (oldel !== null && oldel !== undefined ) oldel.style.border="white solid 0px"
 el.style.border="brown solid 1px"
 oldel=el

 var to="w4mlprt.jsp?JB="+GetJB()+"&CODE="+prt+"&FIRST=1&VIEW=0" //-- WAS VIEW=1 24/10/23
 var fr=document.getElementById("ifr")

 fr.src=to+"&WIN=IFR"
 var wd=InnerWidth(self)
 var hg=InnerHeight(self) 

 fr.style.left=0.01*wd
 fr.style.width=0.96*wd
 fr.style.height=0.9*hg
 fr.style.top=0.05*hg+document.body.scrollTop
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function ShowDlvCustReport(cust,el,dt1,dt2)
{
 if (oldel !== null && oldel !== undefined ) oldel.style.border="white solid 0px"
 //alert("cust="+cust+" dt1="+dt1+"  dt2="+dt2)
 el.style.border="brown solid 1px"
 oldel=el

 var to="w4dlvlk1.jsp?JB="+GetJB()+"&CODE="+cust+"&MEDAT="+dt1+"&ADDAT="+dt2
 var fr=document.getElementById("ifr")

 fr.src=to+"&WIN=IFR"
 var wd=InnerWidth(self)
 var hg=InnerHeight(self) 

 fr.style.left=0.2*wd
 fr.style.width=0.6*wd
 fr.style.height=0.9*hg
 fr.style.top=0.05*hg+document.body.scrollTop
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function ClickMam(lmam)
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&LMAM")
  hrf=hrf+"&LMAM="+lmam
  self.location.replace(hrf)
}

function ShowRep()
{
 var j,lmam,hrf
 var hrf=self.location.href
var prm=""

 var arrmam=document.getElementsByName("mam")
 if ( arrmam.length > 1 )
 {
  hrf=HrefWithoutPrmS(hrf,"&LMAM")
  lmam="0" 
  if ( arrmam[1].checked ) lmam="1"

  prm="&LMAM="+lmam
 }

 var arrdays=document.getElementsByName("days")
 if ( arrdays.length > 1 )
 {
  hrf=HrefWithoutPrmS(hrf,"&REPDAYS")
  
  prm=prm+"&REPDAYS="
  for ( j =1 ; j < 8 ; j++ )
  {
   prm=prm+GetVl("day"+j)
  }
  
  hrf=hrf+prm
 }
 //alert("hrf="+hrf)
 self.location.replace(hrf)
}

var t 
function OnLoad()
{
 <m:if expr='+$G(%ARG("PCPEND"))=0'>
  var prm="w1pcreport"
  var a=<m:serverExec expr='W +$$GETP^%W1PRM("PCPEND")' varName='PRM' varValue='prm' />
  //alert("W1PCREPORT.a="+a) 
  if ( a !=="1")
  {
   var a=<m:serverExec expr='N A S A=$$GETP^%W1PRM("PCPDAT") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
   if( a !== "<PUSTO>" )
   { 
     var el=GetId("pcpdat")
     if ( el !== null && el !== undefined ) el.innerHTML=a
   }
   t=setTimeout("OnLoad()",1000) 
   return
  }

  clearTimeout(t)

  parent.hd.location.replace("w1pcback.jsp?JB="+GetJB()+"&SIK=<m:out expr='$G(%ARG("SIK"))'/>")
  /*
  var mrq=GetId("mrq",parent.hd)

  if ( mrq !== null && mrq !== undefined )
  {
    mrq.style.visibility="hidden"
  }
 */
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&PCPEND")+"&PCPEND=1"
  self.location.replace(hrf)
 </m:if> // -- %ARG("PCPEND")

  var mrq=GetId("mrq",parent.hd)

  if ( mrq !== null && mrq !== undefined )
  {
    mrq.style.visibility="hidden"
  }
}

</script>
</head>

<body onLoad='OnLoad()' onMouseDown='ifrHide("MUST")' >
 <m:if expr='+$G(%ARG("PCPEND"))=0'>
  <p id="pcpdat" style="text-align:center" ></p>
 </m:if>

 <m:if expr='+$G(%ARG("PCPEND"))'>
 <div align="center">
  <m:exec expr='D ^%W1PC1 D FIN^%W1PCBEG(JB)' />
 </div>
</m:if>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































