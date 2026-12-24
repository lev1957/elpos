<html>
<!-- -------------------- w4pticha.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4LKH")' />
</m:if>
<m:exec expr='D ^W3CSS' />

<script>

<%@ include file="w1procg.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS D:$G(%ARG("FIRST")) PUT^%W1PRM("SORT","N") ' />

function Code(i)
{
 return GetHTML("code"+i)
}

function Hova(i)
{
 return ClearNum(GetVl("hova"+i))
}

function Zhut(i)
{
 return ClearNum(GetVl("zhut"+i))
}

function Itra(i)
{
 return GetNumHTML("itra"+i)
}

function ChangeSum(i)
{
  GetId("itra"+i).innerHTML=Format(Hova(i)-Zhut(i),2)
  var prm=Code(i)+";"+Hova(i)+";"+Zhut(i)
  //alert("prm="+prm)
  var a=<m:serverExec expr='D PUT^W4PTICHA(PRM) W 1' varName='PRM' varValue='prm' />
}

function Search()
{
  var hrf=HrefWithoutFirst(self)
  hrf=HrefWithoutPrmS(hrf,"&SEARCH")
  hrf=hrf+"&SEARCH="+ClrVl("search")
  self.location.replace(hrf)
}

function ChangeSort()
{
  var prm
  var sort=document.getElementsByName("prsort")
  if ( sort[1].checked ) { prm="A" }
  else { prm="N" } 

  var a=<m:serverExec expr='D PUT^%W1PRM("SORT",PRM) W 1' varName='PRM' varValue='prm' />

  var hrf=HrefWithoutFirst(self)
  self.location.replace(hrf)
}

function ChangeShow()
{
  var itra=GetVl("itra")
  var hrf=HrefWithoutFirst(self)
  hrf=HrefWithoutPrmS(hrf,"&ITRA")
  hrf=hrf+"&ITRA="+itra
  self.location.replace(hrf)
}

function Back()
{
 /*
  var hrf=self.location.href
  if ( hrf.indexOf("SEARCH=") > -1 )
  {
   hrf=HrefWithoutPrmS(hrf,"&SEARCH")
   self.location.replace(hrf)
   return
  }
 */
  BackHref("HRFB")
} 

function Submit()
{
 var i;
 var prm="w4pticha.Submit;"

 var a=<m:serverExec expr='W $$SUBMIT^W4PTICHA' varName='PRM' varValue='prm' />

 Back()
}

function OnLoad()
{
}

function OnUnload()
{
}

</script>
</head>

<body onLoad='OnLoad()' onUnload='OnUnload()' >

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("SYSTEMOPENING")' /> 

   </td>
  </tr>
  </table>


  <m:exec expr='D ^W4PTICHA' />
  <br />
 </div>

</m:session>
</body>
</html>


















































































































































































