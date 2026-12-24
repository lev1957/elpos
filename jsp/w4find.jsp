
<html>
<!-- ----------- w4find.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<style>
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

function ClickItem(par)
{
 var gl=ArgGl()

 <m:if expr='+$G(%ARG("SHOWPAGE"))=0' >
   var ID="<m:out expr='$G(%ARG("ID"))' />"
   var parel=parent.document.getElementById(ID)
   //alert("parel="+parel+" ID="+ID) 

   if ( parel !== undefined && parel !== null )
    {

     parel.value=par

     <m:if expr='$L($G(%ARG("PROC")))' >
      var proc="parent.<m:out expr='$G(%ARG("PROC"))' />"
      //alert("ClickItem.proc="+proc)
      eval(proc)
      parent.ifrHide('MUST')
      return
     </m:if>

     if ( gl == 'W4MDP' )
     {
      parent.SetMdp(parel)
     }

     if ( gl == 'PAR' || gl == 'MLPAR' )
     {
      parent.Par2Tbl(ID,par)
     }
    }
     var idifr="<m:out expr='$G(%ARG("MYID"))' />"
     if ( idifr =="" ) idifr="ifr"
     //alert("idifr="+idifr) 
     parent.ifrHide('MUST',idifr)
     return
 </m:if>

 <m:if expr='$L($G(%ARG("PROC")))' >
  var proc="parent.<m:out expr='$G(%ARG("PROC"))' />"
  //alert("ClickItem.proc="+proc)
  eval(proc)
  parent.ifrHide('MUST')
  return
 </m:if>

 parent.ShowPage(par)
}

function Close()
{
 var ifrid='<m:out expr='$G(%ARG("MYID"))' />'

 <m:if expr='$$^WBPARAM("ORD")'>
  parent.Back()
  return
 </m:if>

 <m:if expr='$$^WBPARAM("ORD")="PAY"'>
  parent.WbClose()
  return
 </m:if>

 <m:if expr='$G(%ARG("GL"))="B1CLUB"'>
  parent.parent.ifrHide('MUST',"ifr")
  return
 </m:if>

 parent.ifrHide('MUST',ifrid)
 var rkv=GetId("rkvid",parent)
 if ( rkv !== null && rkv !== undefined ) rkv.focus()
}

function Sort(sort)
{
 if ( sort == '2' )
 {
  var hrf=self.location.href 
  hrf=HrefWithoutPrmS(hrf,"&SORT")
  hrf=hrf+"&SORT="+sort
  self.location.replace(hrf)
 }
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
<m:exec expr='D ^%W1ARG,^W4FIND($G(%ARG("FIND")),$G(%ARG("GL")),$G(%ARG("SUPER")))' />
</m:session>
</body>
</html>


