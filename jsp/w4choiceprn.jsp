<html>
<!-- -------------------- w4choiceprn.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W3CSS' />

<style>
 <m:exec expr='D PUT^%W1PRM("SIMUL",1) D ^W3CSM' />
</style>

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w5proc.jsp" %>

function ClickPrn(chkid,lbid)
{
  var one=false

  <m:if expr='$G(%ARG("HSB"))'>
   one=true
  </m:if> 

  var chkel=GetId(chkid)
  var lbel=GetId(lbid)

  if ( chkel == null || chkel == undefined ) return
  if ( lbel == null || lbel == undefined ) return

  var arrprn=document.getElementsByName("lb")
  var arrchk=document.getElementsByName("chk")

  //alert("lbid="+lbid+" chkel.checked="+chkel.checked)

  if ( one )
  {
   var i
   for ( i=0 ; i < arrprn.length ; i++ )
   {
     //alert("i.id="+arrprn[i].id)
     if ( arrprn[i].id !== lbid ) 
     {
       arrprn[i].innerHTML='<img src="w4bonrnd.png">'
       arrchk[i].checked=false
     }
   }
  }

  if (chkel.checked)
  {
     lbel.innerHTML='<img src="w4bonrndfull.png">'
     return
  }

  lbel.innerHTML='<img src="w4bonrnd.png">'
  return
}


function Submit(flag)
{
   var tb=GetId("tbmenu")
   var trid,nom,chid
   var prn=""
   var i
   var tbln=tb.rows.length
   //alert("tbln="+tbln)
   if ( flag == '0' ) prn=""
   if ( flag == '1' )
   {
    for ( i=0 ; i< tbln ; i++ )
    {
      trid=tb.rows[i].id 
      nom=trid.substr(2)
      //alert("nom="+nom+" trid="+trid)
      chid="chk"+nom
      if ( GetVl(chid) == '1' )
      {
       prn=prn+nom+"&" 
      }
    }
    prn=prn.substr(0,prn.length-1)
   }


   //alert("prn="+prn )
   var prm="w4choiceprn.Submit;"+prn
   //alert("prm="+prm)

   <m:if expr='+$G(%ARG("HSB"))' >
    var prm="w4choiceprn.Submit;"+prn
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("HSBPOS",PRM) W 1' varName='PRM' varValue='prm' />

    var func='<m:out expr='$G(%ARG("FUNC"))' />'
    //alert("func="+func)
    if ( func !== "" )
    {
      eval(func)
      parent.ifrHide('MUST')
    }
    return
   </m:if>

   <m:if expr='+$G(%ARG("FIRE"))' >

    <m:if expr='+$G(%ARG("ORDVW"))' >
     var a=<m:serverExec expr='S PRM=$$AND^W4PRMSRV(PRM) D SENDFIREVWL^W4OPT(PRM) W 1' varName='PRM' varValue='prm' />
     POrd().location.reload()
     parent.ifrHide('MUST')
     return
    </m:if>

    <m:if expr='+$G(%ARG("HZGSH"))' >
     var a=<m:serverExec expr='S PRM=$$AND^W4PRMSRV(PRM) D SENDFIREVWL^W4OPT(PRM) W 1' varName='PRM' varValue='prm' />
     //alert("w4choiceprn.a="+a)
     var hrf=parent.location.href
     hrf=HrefWithoutPrmS(hrf,"&MZVFIRE")
     hrf=HrefWithoutPrmS(hrf,"&MZVHSB")
     parent.location.replace(hrf)
     return
    </m:if>

    var a=<m:serverExec expr='S PRM=$$AND^W4PRMSRV(PRM) D PRINTFIRE^W4OPT(PRM) W 1' varName='PRM' varValue='prm' />
    //parent.ifrHide("MUST")
    OrdReview()
    parent.parent.bot.Back2Menu("POP")
    return

   </m:if> // --- FIRE

   <m:if expr='+$G(%ARG("FIRE"))=0&(+$G(%ARG("DELCHKPRN"))=0)' >
    var a=<m:serverExec expr='S PRM=$$AND^W4PRMSRV(PRM) D PUTZERO^W4HZPRTN(PRM) W 1' varName='PRM' varValue='prm' />
    OrdReview()
    parent.bot.Back2Menu("POP")
   </m:if>

   <m:if expr='+$G(%ARG("FIRE"))=0&$G(%ARG("DELCHKPRN"))' >
    var a=<m:serverExec expr='S PRM=$$AND^W4PRMSRV(PRM) D DELCHK^W4CHPRN(PRM) W 1' varName='PRM' varValue='prm' />
    parent.location.reload()
   </m:if>
   
}

function OrdReview()
{
   var pord=POrd()
   pord.location.replace(OrdJsp())
}

function Back()
{
   <m:if expr='+$G(%ARG("HSB"))' >
    var prm="w4choiceprn.Back"
    <m:serverExec expr='D PUT^%W1PRM("HSBPOS",-1) W 1' varName='PRM' varValue='prm' />

    var func='<m:out expr='$G(%ARG("CNC"))' />'
    if ( func !== "" )
    {
      eval(func)
      parent.ifrHide('MUST')
      return
    }
   </m:if>

   <m:if expr='+$G(%ARG("ORDVW"))!$G(%ARG("DELCHKPRN"))' >
   parent.ifrHide('MUST')
   return
   </m:if>

   var prm="w4kb.Cnc;HRFPRC0"
   var hrf=<m:serverExec expr='S HRF=$$^W4PRMSRV(PRM) W $$GETP^%W1PRM(HRF) D KILL^%W1PRM(HRF)' varName='PRM' varValue='prm' />
   hrf=Trim(hrf)
   hrf=unescape(hrf)
   if ( hrf == "" ) 
   {
    parent.ifrHide('MUST')
    return
   }

   self.location.href=HrefWithoutPrmS(hrf,"&VL")+"&VL=<m:out expr='$$GET^%W1PRM("ZEROPRICE")' />"

  return

}

</script>

</head>

<body>

 <m:exec expr='D ^W4CHPRN' />

</body>
</m:session>
</html>


















































































































































































