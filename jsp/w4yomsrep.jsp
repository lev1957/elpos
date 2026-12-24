<html>
<!-- -------------------- w4yomsrep.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

var cnt=0
var cnt1=0 
var sec=0 

function Graph(el,d,ind,yy1,mm1,yy2,mm2,meshaa,adshaa)
{

  CurrentBorder(el)

  var to="w4graphdd1.jsp?JB="+GetJB()+"&D="+d+"&IND="+ind+"&YY1="+yy1+"&YY2="+yy2+"&MM1="+mm1+"&MM2="+mm2+"&MESHAA="+meshaa+"&ADSHAA="+adshaa
  //alert("to="+to)
  CallIfr(to,"ifr",self,10,"90%","90%","5%","5%")
  
}

function ClickMam(lmam)
{
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&LMAM")
  hrf=hrf+"&LMAM="+lmam
  self.location.replace(hrf)
}

function OnLoad()
{
 <m:if expr='($G(%ARG("SHOW"))=0)=0'>
  parent.hd.location.replace("w4repback.jsp?JB="+GetJB())
 </m:if>
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center">
  <m:exec expr='D ^W4YOMS' />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































