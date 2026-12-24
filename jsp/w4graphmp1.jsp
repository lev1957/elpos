<html>
<!-- -------------------- w4graphmp1.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1prcg.jsp" %>

function OnChangeNG()
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&NG")
 hrf=hrf+"&NG="+GetVl("NG")
 self.location.replace(hrf)
}

function OnChangeType()
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&TYPE")
 hrf=hrf+"&TYPE="+GetVl("type")
 self.location.replace(hrf)
}

function OnChangeOrdersType()
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&DOP")
 hrf=hrf+"&DOP="+GetVl("dop")
 self.location.replace(hrf)
}

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center" dir="<m:out expr='$$^%W1DIR' />">
 <m:if expr='($G(%ARG("SHOW"))=0)=0' >
  <m:exec expr='D ^W4GRPHMP' />
 </m:if>
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































