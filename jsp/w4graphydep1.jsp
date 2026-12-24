<html>
<!-- -------------------- w4graphydep1.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1prcg.jsp" %>

function OnChangeType()
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&TYPE")
 hrf=hrf+"&TYPE="+GetVl("type")
 self.location.replace(hrf)
}

function PrepPrint(prn)
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&PRINT")
 hrf=hrf+"&PRINT="+prn
 self.location.replace(hrf)
}

function Print()
{
 var div=GetId("divbut")
 if ( div !== null && div !== undefined )
 { 
  div.style.visibility="hidden"
 }
 ChangeFontSize(-1)
 self.print()

 PrepPrint('0')
}

function Close()
{
  parent.ifrHide('MUST')
}

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center" dir="<m:out expr='$$^%W1DIR' />">
 <m:if expr='($G(%ARG("SHOW"))=0)=0' >
  <m:exec expr='D ^W4GRPHYD' />
 </m:if>
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































