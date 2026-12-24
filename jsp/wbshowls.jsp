<html>
<!-- -------------------- wbshowls.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="wbproc.jsp" %>

function Click(n)
{
  //alert("n="+n)
  var prm="wbshowls.Click;"+n
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CLICK^WBSHOWLS(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a)
  a=Trim(a)
  var act=ParseTxt(a,"\\",1,1)
  //alert("act="+act)
  var hrf=HrefWithoutFirst(self)
  PutHrf("WBSHOWLS",hrf)

  if ( act == "BELONG" )
  { 
    var to="wbbelong.jsp?JB="+GetJB()+"&INDEX="+n+"&FIRST=1"
    self.location.replace(to)
    return 
  } 

  if ( act == "QCKID" )
  {
    WbQckId()
    return
  }
} 

</script>

</head>

<body>

 <m:exec expr='D ^WBSHOWLS' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</body>
</m:session>
</html>


















































































































































































