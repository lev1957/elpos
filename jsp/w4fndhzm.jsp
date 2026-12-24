<html>
<!-- ------------------ w4fndhzm.jsp ------------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<title>Registry</title>

<m:exec expr="D ^%W1ARG,^W3CSS,^W4CSS" />

<style>
tr{
 height:<m:out expr='$$^W4KF(60)' />px
}


table {
 <m:out expr='$$RAD^W3CSM' />
}

</style>

<%@ include file="w3dhtml.jsp" %>

<script type="text/javascript">

<%@ include file="w1proc.jsp" %>
<%@ include file="w4proc.jsp" %>

function OnKeyPress(ev,el)
{
 var cd=ev.keyCode
 if ( !cd ) cd=ev.which
 if ( EnterPressed(cd) ) FindOrd() 
}

function FindDlvOrder()
{
 var back=HrefWithoutFirst(self)
 PutHrf("HREFLS-S",back)
 parent.location.replace("w4fnddlv.jsp?JB="+GetJB()+"&FIRST=1")
}

function Back()
{
 <%@ include file="w4prsmnback.jsp" %>

 BackHref("HREFLS")
}

function Clvl(fld)
{
  fld=fld.replace(/\~/g,"")  ;
  fld=Clear(fld);
  return fld;
}

function FindCust()
{
 var fnd=ClWeb(GetVl("NMB"))
 var to="w4findtb.jsp?JB="+GetJB()+"&FIND="+fnd+"&GL=LKH&ID=NMB"
 CallIfr(to,'ifr')
}

function FindOrd()
{
 var ord=GetVl("order")
 var hrf=HrefWithoutFirst(self)

 PutHrf("HRF-S",hrf)
 PutHrf("HREFDLV-S",hrf)

 if ( ViewOrder(ord) ) return

 var prm="w4fndhzm.FindOrd;"+GetVl("NMB")+";"
 prm=prm+GetVl("MEDAT:D")+";"+GetVl("ADDAT:D")+";"
 prm=prm+GetVl("MESUM")+";"+GetVl("ADSUM")+";"
 prm=prm+GetVl("NCA")
 
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETPRM^W4FNDHZM(PRM)' varName='PRM' varValue='prm' />

 var to="w4ordls.jsp?JB="+GetJB()+"&FIRST=1"
 self.location.replace(to)
}

function OnLoad()
{
 GetId("order").focus()
}
</script>
</head>

<body class="noselect" onLoad="OnLoad()" onMouseDown="ifrHide('MUST')" onKeyPress="OnKeyPress(event,this)" >
<iframe name="cwindow" id="ifr" class="ifr"></iframe>

<m:exec expr='D ^W4FNDHZM' />

</m:session>
</body>
</html>






















































































































































































