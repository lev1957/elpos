<html>
<!-- -------------------- w4sgovd.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>

<m:exec expr='D FORMAT^%W1JS,PARSE^%W1JS' />

function SetChLb(i)
{
 //alert("SetChLb")
 GetId("lbov"+i).innerHTML="<img src='w4chkboxc.png' />"
}

function ClrChLb(i)
{
 //alert("ClrChLb")
 GetId("lbov"+i).innerHTML="<img src='w4chkboxn.png' />"
}

function CheckBox(i,el)
{
  //alert("el.checked="+el.checked)
  var prm
  if ( el.checked )
  {
    SetChLb(i)
  }
  else
  {
    ClrChLb(i)
  }
}

function Submit()
{
 var tbl=GetId("TblOvd")
 var chk,i,ov,stov=""

 for ( i=1 ; i<tbl.rows.length ; i++ )
 {
  chk=GetVl("chk"+i)
  if ( chk == '1' )
  {
   ov=tbl.rows[i].cells[0].innerHTML
   ov=ClrNmb(ov)
   stov=stov+ov
   <m:if expr='$$ZCLKOUT^W4PRM'>
    stov=stov+"^"+GetVl("shaa"+ov)+":"+GetVl("min"+ov)
   </m:if>
   stov=stov+";"
  }
 }

 var prm="w4sgovd.Submit;"+stov
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W4SGOVD(PRM)' varName='PRM' varValue='prm' />
 //alert("w4sgovd.Submit.a="+a)
 ;

 var ok=ParseTxt(a,";",1,1)
 var msger=ParseTxt(a,";",2,2)
 var ov1=ParseTxt(a,";",3,300)
 
 if ( ok == '0' ) 
 {
  if ( msger !== 'WORKEROWESMANY' ) { MsgA(msger) }
  else
  {
   var yes=confirm(Txt4Msg("WORKEROWESMANYCONTINUE",ov1))
   if ( !yes ) return
   if ( yes )
   {
     var prm="w4sgovd.Submit1;"+stov
     var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("SETTM",1) W 1' varName='PRM' varValue='prm' />
     self.location.reload()
     return
   }
  }
 } 

 parent.SgZ()

 parent.ifrHide('MUST','ifrmenu')
}

function Back()
{
   <m:if expr='$G(%ARG("WIN"))="IFR"' >
    parent.ifrHide("MUST","ifrmenu")
    return
   </m:if>

  BackHref("HRFHB",self)
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center"
  <m:if expr='$G(%ARG("WIN"))="IFR"' >
   style="background-color:white"
  </m:if>
 >

  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))_" : "_$$^%W1DICT("WORKERSCLOSING")' /> </span>

   </td>
  </tr>
  </table>

  <m:exec expr='D ^W4SGOVD' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































