<html>
<!--
 -------------------- w4prmdef.jsp ----------------
 INPUT: %ARG("SCRN")
        %ARG("HD")
 -->
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS,^W4CSS D:$G(%ARG("MSD")) PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

</style>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="wbproc.jsp" %>
<%@ include file="w4prmfind.jsp" %>

function ChoiceColor(ID)
{
 var to="w4clrpck.jsp?JB="+GetJB()+"&IDEXAMPLE="+ID+"&KIND=BG&NUM=1"
 CallIfr(to,"ifrcolor","","",'250','250')
}

function CloseColor()
{
 GetId("ifrcolor").style.visibility="hidden"
}

function Submit()
{
   var Tbl=GetId("TblPrm")
   var Scrn='<m:out expr='$G(%ARG("SCRN"))' />'
   var prm="w4prmdef.Submit;"+Scrn+";"
   var i,inner,idinner,vl,iddat,idtm,sof

   for ( i=0 ; i<Tbl.rows.length; i++)
    {
      inner=Tbl.rows[i].cells[1].innerHTML
      idinner=ParseTxt(inner,"id=",2,2)
      idinner=ParseTxt(idinner,'\"',2,2)
      sof=idinner.substr(idinner.length-2)
      //alert("sof="+sof)
      if (sof=="dd" && inner.indexOf("mm")>-1 && inner.indexOf("yy")>-1)
      {
      idinner=idinner.substr(0,idinner.length-4)+":D"
      }
      if (sof=="hr" )
      {
      idinner=idinner.substr(0,idinner.length-2)+":T"
      }
      vl=GetVl(idinner)
      //alert("idinner="+idinner+"  vl="+vl)
      prm=prm+ParseTxt(idinner,":",1,1)+"="+vl+";"
     }

   //alert("prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N SCRN S SCRN=$P(PRM,";"),PRM=$P(PRM,";",2,200) X "W $$SAVE^"_SCRN_"(PRM)"' varName='PRM' varValue='prm' />  
   a=Trim(a)
   //alert("a="+a)

   if ( a !== '1' )
   {
     if ( Scrn.substr(0,2) == "WB" )
     {
      WbMsg(a)
      return
     }

     var msg=ParseTxt(a,";",1,1)
     var to=ParseTxt(a,";",2,2)
     MsgFoc(to,msg)
     return
     //alert("to="+to)
     /*
     if ( to !== "" ) 
     {
      GetId(to).focus()
      return
     }
     */
   }

   <m:if expr='$G(%ARG("SCRN"))="W4PRMZSM"'>
   if ( a== '1' )
   {
    RegMzSm()
    Back()
    return
   } 
   </m:if>

   if ( a== '1' )
   {
    var proc='<m:out expr='$G(%ARG("OUTPROC"))' />'
    //alert("proc="+proc)
    if ( proc !== "" )
    {
     <m:if expr='$G(%ARG("WIN"))="IFR"'>
     if ( proc.indexOf("self." ) == -1 )
     {
       eval("parent."+proc)
       return 
     }
     </m:if>

     eval(proc)
     return 
    }
   }

   Back()
} 

function RegMzSm()
{
     var sid='<m:out expr='$G(@$$^W4PRM@("MZSM","SID"))' />'
     var to='<m:out expr='$G(@$$^W4PRM@("MZSM","URLREG"))' />'
     if ( to=="" ) to="https://posapi.damkasys.co.il/api/v1/coc/add-webhook"

     to=to+"?showPanel=hide"
     to=to+"&secretKey="+sid
     //alert("w4opt.SmartCash1.to="+to)

     //CallIfr(to,"ifr",self,10,"1%","1%","1%","1%",'1')
     FetchIfr(to)
     
     MsgA("DONE")
}

function Back()
{
   <m:if expr='$G(%ARG("WIN"))="IFR"'>
    var idifr="<m:out expr='$G(%ARG("MYID"))' />"
    if ( idifr == "" ) idifr =""
    parent.ifrHide("MUST",idifr)
    return
   </m:if> 

   if ( BackHref("HRFPRMDEF") ) return
   self.location.replace("w4sysprm.jsp?JB="+GetJB())
} 

function OnLoad()
{
<m:if expr='+$G(%ARG("SEARCH"))=0'>
 FirstIdFocus("<m:out expr='$G(%ARG("SCRN"))' />")
</m:if> 
}

</script>
</head>

<body onLoad='OnLoad()' >

 <div align="center" >
 <m:if expr='+$G(%ARG("NOHD"))=0'>
  <m:exec expr='D ^%W1HD($G(%ARG("HD")))' />
 </m:if>
  <m:exec expr='D ^%W1FREPA($G(%ARG("SCRN")),1)' />
  <br />
  <table width="30%" align="center" dir="<m:out expr='$$^%W1DIR' />" border="0">
   <tr>
    <td>
     <m:exec expr='D ^W4BTN("SUBMIT","Submit()","green","",14,4)' />
    </td>
    <td>
     <m:exec expr='D ^W4BTN("BACK","Back()","red","",14,4)' />
    </td>
   </tr> 
  </table>
 </div>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrcolor" class="ifr"></iframe>
</m:session>
</body>
</html>

