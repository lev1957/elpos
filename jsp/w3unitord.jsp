<html>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />
<head>
<script>
<%@ include file="w1procg.jsp" %>

function Submit()
{
 <m:if expr='+$$GET^%W1PRM("CHECKER")=0'>
  var ccc=GetVl("checkercode")
  var prm="w3unitord.Submit;"+ccc
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CHECKCHECKER^W3MENUHD(PRM)' varName='PRM' varValue='prm' />
  
  if ( a !== '1' )
  {
    MsgA(a)
    GetId("checkercode").select()
    return
  }

  setCookie("checker",ccc,10)
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"EDIT")
  //alert("hrf="+hrf)
  self.location.replace(hrf)
 </m:if>

 <m:if expr='+$$GET^%W1PRM("CHECKER")'>
  var prm="w3unitord.Submit"
  var b=<m:serverExec expr='D SCAN^W3MENUHD W 1' varName='PRM' varValue='prm' />
  parent.parent.ord.location.reload()
  //parent.MsgClose()
  parent.location.reload()
 </m:if>
}

function Back()
{
  var prm="w3unitord.jsp"
  var a=<m:serverExec expr='D KILL^%W1PRM("CHECKER") W 1' varName='PRM' varValue='prm' />
  //parent.MsgClose()
  parent.location.reload()
}

function OnLoad()
{
 <m:if expr='+$$GET^%W1PRM("CHECKER")=0'>
 ccv=getCookie("checker")
 GetId("checkercode").value=ccv

 var ccc=GetId("checkercode")
 if (ccc !== null && ccc !== undefined )
  {
   ccc.focus() 
  }
 </m:if>
}
</script>
</head>

<body dir="rtl" onLoad="OnLoad()">

     <table align="center" border="0" cellpadding="3" cellspacing="0" style="position:absolute;top:0;height:95%;width:95%" dir="<m:out expr='$$^%W1DIR'/>" >

     <m:if expr='+$$GET^%W1PRM("CHECKER")=0!($G(%ARG("EDIT")))' >
      <tr>
         <td width="14%"><m:out expr='$$^%W1DICT("CHECKERCODE")' /></td>
         <td width="25%"><input type="text" name="checkercode" id="checkercode" value="" ></td>
         <td>&nbsp;</td> 
         <td rowspan="2" valign="top"><m:out expr='$$^%W1DICT("UNITHELP1")' /></td>
      </tr>
     </m:if> 

     <m:if expr='+$$GET^%W1PRM("CHECKER")' >
      <tr>
         <td width="22%"><m:out expr='$$^%W1DICT("CHECKERNAME")' /></td>
         <td width="25%"><b><m:out expr='$$H2U^%L1FRM($$CHECKERNAME^W3MENUHD)' /></b></td>
         <td rowspan="2"><m:out expr='$$^%W1DICT("UNITHELP1")' /></td>
      </tr>
     </m:if> 

      <tr>
         <td>&nbsp;
         </td>
         <td>
          <input type="button" style="<m:out expr='$$FONTFM^W3CSS' />;color:green" value="<m:out expr='$$^%W1DICT("SUBMIT")'/>" onClick="Submit()" >
          <input type="button" style="<m:out expr='$$FONTFM^W3CSS'/>;color:red" value="<m:out expr='$$^%W1DICT("BACK")'/>" onClick="Back()" >
         </td>
         <td></td>
      </tr>
     </table>

</m:session>

</body>
</html>

























































