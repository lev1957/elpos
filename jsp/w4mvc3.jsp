
 <m:if expr='$$VLDDT^W4MVC3'>
  var prm="w4itchoice.NewOrdLine0;"
  var a=<m:serverExec expr='W $$MVC3^W4HZORD' varName='PRM' varValue='prm' /> 
  //alert("MVC3.a="+a)
  if ( a == "1" )
  {
    POrd().location.reload()
    return
  }
 </m:if>

