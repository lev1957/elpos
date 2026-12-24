<html>
<!-- ----------- w4mdbpgt.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4MDBPGT")' />
</m:if>
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS' />

<style>
 td { text-align:center }
</style>

<script>
<%@ include file="w1procg.jsp" %>

function OnChange(id,k)
{
 var Id=id+"_"+k
 var vl=GetVl(Id)
 var prm="w4mdbpgt.OnChange;"+id+"~"+k+"~"+ClrRkv(vl)
 console.log("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SET^W4MDBPGT(PRM)' varName='PRM' varValue='prm'/>
}

function Submit()
{
  var prm="w4mdbpgt.Submit"
  var a=<m:serverExec expr='W $$SAVE^W4MDBPGT' varName='PRM' varValue='prm' />
  MsgA("DONE")
  Back()
}

function Click(ind,i)
{
 <m:if expr='$G(@$$^W4PRM@("WEB","MSD"))=10200' >
  var dev='<m:out expr='+$$^W4MYDVN' />'
  console.log("dev="+dev)
  if ( +dev > 1 ) { alert("Wrong device !") ; return}
 </m:if>

  var ov=GetVl("oved")
  if ( ov.length< 2 )
  {
    MsgI("FILLNAME")
    setTimeout('GetId("oved").focus()',2000)
    return
  }

 var dat=""
 if ( i == 5 )
 {
   do
   {
    dat=prompt(Txt4Msg("FREEZDATE"))
    dat=dat.replace(/[./]/g,"")
    if ( dat == "" ) return
   } while (!/^\d{6}$/.test(dat))
 }

  var prm="w4mdbpgt.Click;"+ind+"~"+i+"~"+ClrRkv(ov)+"~"+dat
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D MDBPGT^W4MDBPGT(PRM) W 1' varName='PRM' varValue='prm' />
}

function PrintSet(colNum, delay = 500) {
  var ov=GetVl("oved")
  if ( ov.length< 2 )
  {
    MsgI("FILLNAME")
    setTimeout('GetId("oved").focus()',2000)
    return
  }

    var buttons = document.querySelectorAll(
        `#Tbl button[id^="btn${colNum}_"]`
    );
var nom=0
    buttons.forEach((btn, index) => {
        nom=nom+1
        if ( nom>80 ) return
        setTimeout(() => {
            btn.click();
        }, index * delay);
    });

    setTimeout('MsgI("DONE")',2000)
}

function Back()
{
  BackHref("HRFB")
  return
}

function OnLoad()
{
 w1prcgClearInput()
}

function OnUnload()
{
}

</script>

</head>
<body onUnload='OnUnload()' onLoad='OnLoad()' >
<m:exec expr='D ^W4MDBPGT' />

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</body>
</html>






