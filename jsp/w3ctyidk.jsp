<html>
<head>
<!-- ---------------- W3CTYIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W3CTYIDK" D ^%W1ARG K ^TMPLAST(JB)' />
<m:if expr="$G(MSD)" >
  <m:exec expr='S EEFROM="W3CTYIDK" D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<m:exec expr='S EEFROM="W3CTYIDK" D ^W3CSS' />
<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>

function Vverx(cd)
{
 var a=<m:serverExec expr='D SWAP^W3CTYIDK(CD,-1) W 1' varName='CD' varValue='cd' />
 parent.ShowIr()
}

function Vniz(cd)
{
 var a=<m:serverExec expr='D SWAP^W3CTYIDK(CD,1) W 1' varName='CD' varValue='cd' />
 parent.ShowIr()
}

function OnKeyUp(sh,el,nom)
{
 var prm=sh+";"+nom+";"+el.value
 //alert("prm="+prm)
 var a=<m:serverExec expr='W $$ONKEYUP^W3CTYIDK(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a)
}

function OnChangeRest(sh,el,nom)
{
 var prm=sh+";"+nom+";"+el.value
 //alert("prm="+prm)
 var a=<m:serverExec expr='W $$ONKEYUP^W3CTYIDK(PRM)' varName='PRM' varValue='prm' />
 if ( el.value > 0 )
 {
  GetId("map"+sh).value=0
  GetId("map"+sh).disabled=true
 }
 if ( el.value == 0 )
 {
  GetId("map"+sh).disabled=false
 }
 //alert("a="+a)
}

function OnChangeMap(sh,el,nom)
{
 var prm=sh+";"+nom+";"+el.value
 //alert("prm="+prm)
 var a=<m:serverExec expr='W $$ONKEYUP^W3CTYIDK(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a)
 if ( el.value > 0 )
 {
  GetId("rest"+sh).value=0
  GetId("rest"+sh).disabled=true
 }
 if ( el.value == 0 )
 {
  GetId("rest"+sh).disabled=false
 }
}

function Sort()
{
  var hrf=HrefWithoutFirst(self)
  hrf=HrefWithoutPrmS(hrf,"&ABC")
  var abc=GetVl("abc")
  hrf=hrf+"&ABC="+abc
  //alert("hrf="+hrf)
  self.location.replace(hrf)
}

function Print()
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&PRINT")
 hrf=hrf+"&PRINT=1"
 //alert("Print.hrf="+hrf)
 self.location.replace(hrf)
}

function Search()
{
 var srch=ClrVl("SRCH")
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&SRCH")
 hrf=HrefWithoutPrmS(hrf,"&ABC")
 self.location.replace(hrf+"&SRCH="+srch+"&ABC=-")
}

function OnLoad()
{
 <m:if expr='$G(%ARG("PRINT"))' >
  self.print()
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&PRINT")
  setTimeout('self.location.replace(hrf)',5000)
 </m:if>
}
</script>
</head>

<body onLoad="OnLoad()">

<m:exec expr='D ^W3CTYIDK' />

</m:session>
</body>
</html>




