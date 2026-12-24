
<html>
<head>
<!-- ---------------- W4PRTHRKIDK --------------- -->
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS,^W4CSS" />

<m:if expr="$G(MSD)" >
  <m:exec expr='D PUT^%W1PRM("MSD",MSD)' />
</m:if>

<script>

<m:exec expr='D PARSE^%W1JS' />

<%@ include file="w1procg.jsp" %>
<%@ include file="w1tbl.jsp" %>

function SetCmnt(el)
{
 setCookie("CHNPRN"+GetJB(),"1",1)
 var elv=ClrRkv(el.value)
 var prm="w4prthrkidk.SetCmnt;"+el.id+"~"+elv
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETCMNT^W4PRTHRK(PRM)' varName='PRM' varValue='prm' />
 //alert("a="+a)
 if ( a == '<PUSTO>' ) a=""
 //el.value=a
}

function Find(idto,gl)
{
 var fr=document.getElementById("ifr")

 var to="w4find.jsp?JB="+GetJB()+"&FIND=&ID="+idto+"&GL="+gl
 fr.src=to

 fr.style.left="10px"
 fr.style.width="150px"
 fr.style.height="320px"
 var nom=idto.substr(3)
 fr.style.top=(GetScrollY()+50)+"px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}


function ShowPage()
{
 self.location.replace(self.location.href)
}
</script>
</head>

<body onMouseUp="ifrHide('MUST')" >
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<m:exec expr='D ^W4PRTHRK' />
</m:session>
</body>
</html>




