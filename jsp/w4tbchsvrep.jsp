<html>
<!-- -------------------- w4tbchsv.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<script>
<m:exec expr="D FORMAT^%W1JS" />
<%@ include file="w1procg.jsp" %>

function CmpSum(ind)
{
 var tb=GetId("tbcmp")
 var sum=0 
 for ( i=1; i<tb.rows.length-1 ; i++) 
 {
  var Id=tb.rows[i].id
  var dt=Id.substr(2)
  sum=sum+(+GetVl(ind+dt))
 }
 return sum
}

function OnChangeCib(dt)
{
 var vl=GetVl("cib"+dt)
 var prm="w4tbchsv.OnChangeCib;"+dt+";"+vl+";CIB"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SET^W4TBCHSV(PRM)' varName='PRM' varValue='prm' />
 var sum=CmpSum("cib")
 GetId("cmpcib").innerHTML=sum
 GetId("difcib").innerHTML=Format(GetNumHTML("ordcib")-sum,2)
 GetId("difcib"+dt).innerHTML=Format(GetNumHTML("ordcib"+dt)-vl,2)
}

function OnChangeCibOrd(dt,ord)
{
 var vl=GetVl("cib"+dt+"_"+ord)
 var prm="w4tbchsv.OnChangeCibOrd;"+dt+";"+ord+";"+vl+";CIB"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETORD^W4TBCHSV(PRM)' varName='PRM' varValue='prm' />
 GetId("difcib"+dt+"_"+ord).innerHTML=Format(GetNumHTML("ordcib"+dt+"_"+ord)-vl,2)
}

function OnChangeTnb(dt)
{
 var vl=GetVl("tnb"+dt)
 var prm="w4tbchsv.OnChangeCib;"+dt+";"+vl+";TNB"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SET^W4TBCHSV(PRM)' varName='PRM' varValue='prm' />

 var sum=CmpSum("tnb")
 GetId("cmptnb").innerHTML=sum
 GetId("diftnb").innerHTML=Format(GetNumHTML("ordtnb")-sum,2)
 GetId("diftnb"+dt).innerHTML=Format(GetNumHTML("ordtnb"+dt)-sum,2)
}

function OnChangeTnbOrd(dt,ord)
{
 var vl=GetVl("tnb"+dt+"_"+ord)
 var prm="w4tbchsv.OnChangeTnbOrd;"+dt+";"+ord+";"+vl+";TNB"
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETORD^W4TBCHSV(PRM)' varName='PRM' varValue='prm' />
 GetId("diftnb"+dt+"_"+ord).innerHTML=Format(GetNumHTML("ordtnb"+dt+"_"+ord)-vl,2)
}

function ShowOrds()
{
 var hrf=self.location.href
 hrf=HrefWithoutPrmS(hrf,"&DET")
 hrf=hrf+"&DET="+GetVl("showords")
 self.location.replace(hrf)
}

function Submit()
{
 var prm="w4tbchsv.Submit"
 var a=<m:serverExec expr='D SAVE^W4TBCHSV W 1' varName='PRM' varValue='prm' />
 Back()
}

function Print()
{
 GetId("but").style.display="none"
 self.print()
 setTimeout("self.location.reload()",5000)
}

function Back()
{
  BackHref("HRFW",parent)
}

</script>

</head>

<body >

 <m:exec expr='D ^W4TBCHSV' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</body>
</m:session>
</html>


















































































































































































