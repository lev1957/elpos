<html>
<!--  --------------------- w4zichlk.jsp ------------ -->
<head>

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4PAYVW" D ^%W1ARG,^W3CSS,^W4CSS' /> 

<style>
 #TblZic td {
   padding:5px
 }
</style> 

<script>
<%@ include file="w1prcg.jsp" %>
<%@ include file="w4digit.jsp" %>

function SetFocus(el)
{
 if ( typeof el == 'undefined' ) return
 if ( el == null || el == undefined ) return
 var Id=el.id
 if ( Id == null || Id == undefined ) return
 if ( Id == "" ) return
 el.style.backgroundColor="lightblue"
 curid=Id
 setCookie("RKVID"+GetJB(),Id,1)
 
 Focus(Id)
}

function ChkZic(el)
{
 var i
 var zicid=el.id
 var dop=ParseTxt(zicid,"_",2,3)
 var itra2zicId="itra2zic_"+dop
 var itra2zic=GetId(itra2zicId).innerText

 var zic=el.value 
 //console.log("zic="+zic+"  zicid="+zicid+"  dop="+dop+"  itra2zicId="+itra2zicId+" itra2zic="+itra2zic)

 if ( +zic > +itra2zic )
 {
   MsgI("SUMTOOBIG")
   Focus(zicid)
   return false
 }

return true
}

function Submit()
{
 MsgI("WAIT")
 setTimeout('Submit1()',500)
}

function Submit1()
{
 var i,inp,idinp,cell
 var t=GetId("TblZic")
 //console.log("t="+t)
 var prm="w4zichlk.Submit;"

 for ( i=1 ; i < t.rows.length ; i++ )
 {
   cell=t.rows[i].cells[4]
   //console.log("i="+i+"  cell="+cell+" tlength="+t.rows.length)
   inp=cell.querySelector("input")
   //console.log("inp.id="+inp.id) 
   if ( !ChkZic (inp) ) return
   prm=prm+inp.id+"~"+inp.value+"^"
 }

 
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W4ZICHLK(PRM)' varName='PRM' varValue='prm' />
 //console.log("a="+a) 
 if ( +ParseTxt(a,"^",1,1) == 1 )
 {
  MsgI("DONE")
  setTimeout("Back()",1000)
 }
 else
 {
  var len=a.split("^").length
  //console.log("len="+len) 
  var msger,Id 

  for ( i=2; i < len+1 ; i++ )
  {
    msger=ParseTxt(a,"^",i,i)
    //console.log("msger0="+msger) 
    msger=ParseTxt(msger,"~",3,3)
    //console.log("msger="+msger) 
    cell=t.rows[i-1].cells[4]
    inp=cell.querySelector("input")
    inpid=inp.id
    Id="msger_"+ParseTxt(inpid,"_",2,3)
    //console.log("Id="+Id) 
    GetId(Id).value=Txt4Inp(msger)
    GetId(Id).style.backgroundColor="red"
    GetId(Id).style.color="yellow"
    GetId(Id).style.fontWeight="bold"
  }
  setTimeout("ZicError()",500)
 }
}

function ZicError()
{
 MsgA("WASREFUNDSERRORS")
 Back()
} 

function Back()
{
  if ( BackHref("HRFVW") ) return
  var to="w4ordvw.jsp?JB="+GetJB()+"&ORD=<m:out expr='$G(%ARG("ORD"))'/>"
  self.location.replace(to)
}

function OnLoad()
{
 var fid=GetId("zic_MZ_1")
 if (!fid) fid=GetId("zic_V_1") 
 if (!fid) return
 fid.focus()
}
</script>
</head>

<body onLoad="OnLoad()" style="height:<m:out expr='$S($$^W6:100,1:96)' />%">

<m:exec expr='D ^W4ZICHLK($G(%ARG("ORD")))' /> 
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>

</body>
</html>




























































































































































































































































