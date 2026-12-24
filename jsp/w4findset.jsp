
<html>
<!-- ----------- w4findset.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<style>
body
{
 <m:out expr='$$FONTFM^W4CSS1' />
}

input {
 font-size:<m:out expr='$$^W3FSZ(11)' />;
}  
</style>


<script>
<%@ include file="w1proc.jsp" %>

function BodyLoad()
{
}

function ArgGl()
{
 var gl="<m:out expr='$G(%ARG("GL"))' />"
 if ( gl.substr(0,1) == '^' )
  { gl=gl.substr(1,gl.length-1) }
 if ( gl == "" ) { gl = "PAR" }
 gl=gl.replaceAll("|","%7C")
 return gl
}

function ClickSet(N,Id)
{
 GetId(Id,parent).value="S"+N
 parent.ifrHide('MUST')

 var AdId="AD"+Id.substr(2)
 //alert("AdId="+AdId)
 GetId(AdId,parent).disabled=true
}

function ShowSet(N)
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&SET")
 hrf=hrf+"&SET="+N
 self.location.replace(hrf)
}

function Back()
{
 <m:if expr='$G(%ARG("SET"))=""'>
  var ifrid='<m:out expr='$G(%ARG("MYID"))' />'

  parent.ifrHide('MUST',ifrid)
  var rkv=GetId("rkvid",parent)
  if ( rkv !== null && rkv !== undefined ) rkv.focus()
 </m:if>

 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&SET")
 self.location.replace(hrf)
}

function FindKeyPress()
{
}

function OnLoad()
{
 GetId("TblStr").rows[0].cells[0].focus()
}
</script>

</head>

<body onLoad="OnLoad()" onKeyPress="FindKeyPress()">
<m:exec expr='D ^%W1ARG,^W4FNDSET' />
</m:session>
</body>
</html>


