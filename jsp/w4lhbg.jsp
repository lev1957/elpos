
<html>
<!-- -------------------- w4lhbg.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4LHB")' />
</m:if>
<m:exec expr='D ^W3CSS D CLEARPRM^W4LHBG' />
<m:exec expr='I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 
<m:exec expr='I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4proc.jsp" %>

function ShowPage(elv,prm)
 {
  if (typeof prm == 'undefined' ) { prm='' }

  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&ER")
  self.location.replace(hrf)
  return
 }

function Submit()
{
 if ( DatVld("DAT")===false )
  {
   MsgA("INVALIDDATE")
   document.getElementById("DATIDdd").focus()
   return
  }

  var prm='w4lhbg.Submit;'+GetVl("DAT:D")
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$VLDDAT^W4LHBG(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a)
  if ( a !== "1" )
  {
   MsgA(a)
   return
  }

  if ( parseInt(GetVl("mesugl")) > parseInt(GetVl("adsugl")) )
  {
    MsgA("INVALIDRANGE")
    return
  }

  if ( parseInt(GetVl("melkh")) > parseInt(GetVl("adlkh")) )
  {
    MsgA("INVALIDRANGE")
    GetId("melkh").focus()
    return
  }

  var prm="w4lhbg.Submit;"+GetVl("mesugl")+";"+GetVl("adsugl")+";"+GetVl("melkh")+";"+GetVl("adlkh")
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SVPRM^W4LHBG(PRM)' varName='PRM' varValue='prm' />

  InvoicesIssue()
} 

function InvoicesIssue()
{
   var dat=Dat("DAT")

   if ( GetId("selopt").selectedIndex == 0 ) // -- new invoices
    {
      var prm='w4lhbg.jsp.Submit;'+dat
      var a=<m:serverExec expr='N DAT S DAT=$$^W4PRMSRV(PRM) W $$CRTMP^W4LHBG(DAT)' varName='PRM' varValue='prm' />
      a=Trim(a)
      a=a.replace(/ /g,"") 
      //alert("a="+a)
      if ( a.indexOf(";") > -1 ) { a=ParseTxt(a,";",1,1) }

      if ( a !=='' && a !== ' ')
       {
        var to="w4lhbnew.jsp?JB="+GetJB()+"&LKH="+a+"&DAT="+dat+"&GROUP=1&PRINT="+GetVl("selprn")
        //alert("w4lhbg.Submit.to="+to)
        self.location.replace(to)
        return
       }
      MsgA("NODATA!")
    }

   if ( GetId("selopt").selectedIndex == 1 ) // -- print copies
    {
      var prm='w4lhbg.jsp.Submit;'+dat
      var a=<m:serverExec expr='N DAT S DAT=$$^W4PRMSRV(PRM) W $$CRTMPC^W4LHBG(DAT)' varName='PRM' varValue='prm' />
      a=a.replace(/ /g,"") 
      //alert("a="+a)
      if ( a !=='' && a !== ' ')
       {
        var nom=ParseTxt(a,";",1,1)
        var cust=ParseTxt(a,";",2,2)
        var to="w4lhbvw.jsp?JB="+GetJB()+"&NOM="+nom+"&LKH="+cust+"&GROUP=2&PRINT="+GetVl("selprn")
        //alert("w4lhbg.Submit.to="+to)
        self.location.replace(to)
        return
       }
      MsgA("NODATA!")
    }
}

function ShowInvoice(Nom,Cust)
{
 var to="w4lhbvw.jsp?JB="+GetJB()+"&NOM="+Nom+"&LKH="+Cust
 self.location.replace(to)
}

function Back()
{
   <%@ include file="w4prsmnback.jsp" %>
   if ( BackHref("HRFB") ) return
   parent.location.replace("w4cust.jsp?JB="+GetJB())
} 

function OnLoad()
{
}

</script>
</head>

<body onLoad='OnLoad()' onMouseDown="ifrHide()">

 <div align="center">
  <table class="hdvw" style="font-size:<m:out expr='$$^W3FSZ(16)' />" width="100%" border="1">
  <tr>
   <td dir="<m:out expr="$$^%W1DIR" />">

     <span style="color:white"><m:out expr='$$H2U^%L1FRM($$^W3MSDG($$GET^%W1PRM("MSD")))' /> : </span>
     <m:out expr='$$^%W1DICT("INVOICESFORGROUPCUSTOMERS")' />

   </td>
  </tr>
  </table>

  <m:exec expr='D ^W4LHBG' />
  <br />
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
</m:session>
</body>
</html>


















































































































































































