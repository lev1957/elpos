<html>
<!--  ----------- w4hzdep.jsp ------------- -->      
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG D ^W4CSS' /> 

<style>
 <%@ include file="w1scroll.jsp" %>
</style>

<script type="text/javascript" >

<%@ include file="w1prcg.jsp" %>

function ClickDep(dep)
{
 //alert(gr)
 var prm="w4hzgsh.ClickDep;"+dep
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETDEP^W4HZTFR(PRM) W +$$GETP^%W1PRM("CURDEP")' varName='PRM' varValue='prm'/>
 //alert("curdep="+a)
 var hrf=HrefWithoutFirst(self)
 self.location.replace(hrf)

 var hdref=parent.hd.location.href
 parent.hd.location.replace(hdref) 
}

function OnLoad()
{
}
</script>

</head>

<body id="BodyId" class="bodybg" onLoad="OnLoad()" 
>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <div style="position:absolute;top:0;left:0;padding:0px;width:100%;height:100%">

 <m:exec expr='D ^W4HZDEP' />

</div>
</m:session>

</body> 
</html>

