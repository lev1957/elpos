<html>
<!-- -------------------- w4slhfkbd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<style>
table { cellpadding: 1px }
</style>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<%@ include file="w3dhtml.jsp" %>

<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3calc.jsp" %>

<m:exec expr='D FORMAT^%W1JS' />

function OnKeyUp(el)
{
  var elid=el.id
  sl=elid.substr(2)
  var tddif="dif"+sl
  var vl=el.value
  if ( vl == "" ) vl=0
  if ( isNaN(vl) ) vl=0
  //alert("id="+elid+" sl="+sl+"  vl="+vl)
  var tdmz="mz"+sl
  GetId(tddif).innerHTML=GetNumHTML(tdmz)-vl
  Sum()

  GetId("print").style.visibility="hidden"
}

function Sum()
{
 var trid,sl,vl

 var sum=0,sdif=0
 var t=GetId("Tbl")

 for ( i=1 ; i< t.rows.length-1 ; i++ )
 {
  trid=t.rows[i].id
  sl=trid.substr(2)
  vl=GetVl("sl"+sl)
  sum=sum+(+vl)
  sdif=sdif+(GetNumHTML("mz"+sl)-vl)
 }

 GetId("Shfk").value=sum 
 GetId("Sdif").innerHTML=Format(sdif ,2)
}

function Submit()
{
 var trid,sl,vl
 var t=GetId("Tbl")
 var prm="w4slhfk.Submit;<m:out expr='$G(%ARG("DAT"))' />;"+ClrVl("RCVR")+";"

 for ( i=1 ; i< t.rows.length-1 ; i++ )
 {
  trid=t.rows[i].id
  sl=trid.substr(2)
  vl=GetVl("sl"+sl)
  prm=prm+sl+"^"+vl+";"
 } 
 //alert("Submit.prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4SLHFK(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 
 if ( a == '1' ) 
 {
  MsgA("SAVED")
  self.location.reload()
  return
 }

 //alert("a="+a)
 MsgA(a)

 GetId("RCVR").focus()
}

function Print()
{
  GetId("divbut").style.visibility="hidden"
  self.print()
}

function OnLoad()
{
}

</script>
</head>

<body onLoad="OnLoad()" >

 <m:exec expr='D ^W4SLHFK($G(%ARG("DAT")))' />

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>

</m:session>
</body>
</html>


















































































































































































