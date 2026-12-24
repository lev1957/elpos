<html>
<!-- ------------------ w3fndlk.jsp ------------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<title>Registry</title>

<m:exec expr="D ^%W1ARG,^W3CSS,^W4CSS" />

<style>
td { padding:<m:out expr='$$^W4KF(0.3)'/>cm }
</style>

<%@ include file="w3dhtml.jsp" %>

<script type="text/javascript">
<%@ include file="w1procg.jsp" %>

function Back()
{
 BackHref("HRFLK")
}

function SetCity()
{
} 

function ChangeCity()
{
 GetId("STREET").value=""
} 

function FindStreet(el)
{
 if (el===null) return;
 if (el===undefined) return;
 var city=document.getElementById("CITY")
 if (city===null) return;
 if (city===undefined) return;
 cityv=city.value
 if (cityv.length<2) return;
 noIfrHide=0;
 var elv=el.value
 var fr=document.getElementById("ifr")
 fr.src="w3street.jsp?JB=<m:out expr='+$G(JB)' />&CITY="+U2L(cityv)+"&FIND="+U2L(elv)
 //alert("src="+fr.src)
 fr.style.left="<m:out expr='$$^W4KF(90)' />px"
 fr.style.width="<m:out expr='$$^W4KF(250)' />px"
 fr.style.height="<m:out expr='$$^W4KF(320)' />px"
 fr.style.top="<m:out expr='$$^W4KF(220)' />px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"

}

function Hide()
{
 var fr=document.getElementById("ifr")
 fr.style.visibility="hidden"
}

function FindCust(stam)
{
 if ( typeof stam == 'undefined' ) stam=''

 var name=ClrVl("NAME")
 var comp=ClrVl("COMP")

 <m:if expr='$$COMP^W3PRM'>
 if ( name!=="" && comp !== "" )
 {
   comp=""
 }
 if ( name=="" && comp !== "" )
 {
   name=comp
   comp=""
 }
 </m:if>

 var prm="&LKH1="+name
 prm=prm+"&SUGL="+ClrVl("group")
 prm=prm+"&TEL="+ClrVl("TELB")
 prm=prm+"&PELE="+ClrVl("PELE")
 prm=prm+"&STREET="+ClrVl("STREET")
 prm=prm+"&HOME="+ClrVl("HOME")
 prm=prm+"&FLAT="+ClrVl("FLAT")
 prm=prm+"&CITY="+ClrVl("CITY")
 prm=prm+"&COMP="+comp
 prm=prm+"&FNDLK=1&NOCOL2=1"
 prm=prm+"&ADVSEARCH=<m:out expr='$G(%ARG("ADVSEARCH"))' />"
 var to="w3hzglk.jsp?JB="+GetJB()+prm

 var fr=document.getElementById("ifr")

 fr.style.left="2%"
 fr.style.width="96%"
 fr.style.height="96%"
 fr.style.top="2%"
 fr.style.backgroundColor="fafafa"
 fr.style.zIndex=100
 fr.style.visibility="visible"

 if ( stam == "" )
 {
  var to0="w3stam.jsp?JB="+GetJB()+"&TXT=WAIT"
  fr.src=to0
  setTimeout('FindCust("1")',500)
  return
 }

 fr.src=to
 //alert("to="+to)

}

function Clvl(fld)
{
  fld=fld.replace(/\~/g,"")  ;
  fld=Clear(fld);
  return fld;
}

function OnLoad()
{
 <m:if expr='$$KBVRT^W4PRM'>
  <%@ include file="w4kbabcfoc.jsp" %>
  KbVrtShow()
 </m:if>

 GetId("NAME").focus()
}
</script>
</head>

<body onLoad="OnLoad()" onMouseDown="ifrHide('MUST')" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrc" class="ifr"></iframe>

<m:exec expr='D ^W3FNDLK' />

</m:session>
</body>
</html>






















































































































































































