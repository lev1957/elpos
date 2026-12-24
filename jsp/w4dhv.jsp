<html>
<!-- -------------------- w4dhv.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG I $G(%ARG("FIRST")) D KILL^%W1PRM("DLKMCUR")' />
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4DLKM")' />
</m:if>
<m:exec expr='D ^W3CSS,^W4CSS' />

<head>
<script>
<%@ include file="w1proc.jsp" %>
<%@ include file="w4procl.jsp" %>
<%@ include file="w4sort.jsp" %>
<%@ include file="w4mdb.jsp" %>

var oldcolor=null

function Find(idel,glb)
{
 //alert("el="+el)
 noIfrHide=0;
 var elv=GetVl(idel)
 //if (elv == '' ) { return }

 var fr=document.getElementById("ifr")

 var to="w4findtb.jsp?JB="+GetJB()+"&FIND="+U2L(elv)+"&ID="+idel+"&GL=LKH"
 fr.src=to

 fr.style.left="210px"
 fr.style.width="250px"
 fr.style.height="280px"
 fr.style.top="250px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function Submit()
{
   var Tbl=GetId("TblPrm")
   var to="w4dhv.jsp?JB="+GetJB()+"&FIRST=1"

   to=FrmAsk(Tbl,to)

   if (+GetVl("ADKVZ")<+GetVl("MEKVZ") && +GetVl("ADKVZ")>0 )
    {
      MsgA("RANGENOTVALID")
      document.getElementById("MEKVZ").focus()
      return;
     }


   if (+GetVl("ADLKH")<+GetVl("MELKH") && +GetVl("ADLKH") > 0 )
    {
      MsgA("RANGENOTVALID")
      document.getElementById("MELKH").focus()
      document.getElementById("MELKH").select()
      return;
     }

    MsgI("WAIT")

    setTimeout(function(){self.location.replace(to)},300)
}

var oldcell=null

function OnClickTr(lkh) 
{
 var curcell=null
 var prm="w4dhv.OnclickTr-c;"+lkh
 //var c=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("DEBTCUR",PRM) W 1' varName='PRM' varValue='prm' />
 var tbl=GetId("TblHv")
 var curtr=GetId("tr"+lkh)
 if ( curtr !== null && curtr !== undefined )
 { curcell = curtr.cells[0] }
 if ( curcell !== null && curcell !== undefined )
 { 
  if ( oldcell !== null ) oldcell.style.border=""
  curcell.style.border="2px brown solid"
  oldcell=curcell
 }

 PutHrf("HRFDM",HrefWithoutFirst(self))

 SaveScrollY(self,"SCRY")
                                         
 var yy=GetId("fd"+lkh).innerHTML
 yy=ParseTxt(yy,".",3,3)
 yy=ParseTxt(yy," ",1,1)
 //var to="w4dlkp.jsp?JB="+GetJB()+"&MEDAT=<m:out expr='$$MEDAT^W4DHV($G(%ARG("DAT")))' />&ADDAT=<m:out expr='$G(%ARG("DAT"))' />&MELKH="+lkh+"&ADLKH="+lkh+"&ASONLY=1&DEBT=1&SHOW=.5&WIN=IFR"
 var to="w4dlkp.jsp?JB="+GetJB()+"&MEDAT=01.01."+yy+"&ADDAT=<m:out expr='$G(%ARG("DAT"))' />&MELKH="+lkh+"&ADLKH="+lkh+"&ASONLY=2&DEBT=1&SHOW=.5&WIN=IFR"
 //alert("to="+to)
 ShowIfr("ifr",to)
 return;
}

function ChangeColor(el)
{
 oldcolor=el.style.backgroundColor
 el.style.backgroundColor="lightgrey"
}

function RestColor(el)
{
 if ( oldcolor !== null && oldcolor !== undefined )
 {
  el.style.backgroundColor=oldcolor
 }
}

function ShowCorr(nomhb)
{
  var to="w4detnotes.jsp?JB="+GetJB()+"&ORD=H"+nomhb
  CallIfr(to,"ifr",self,10,"90%","98%","5%","1%")
}

function Print()
{
 GetId("divbut1").style.display="none"
 self.print()

 setTimeout(function(){Back()},PRINTDELAY)
}

function Back()
{
 <%@ include file="w4prsmnback.jsp" %>
 if ( BackHref("REFBACK") ) return
 self.location.replace("w4custrep.jsp?JB="+GetJB()+"&FIRST=1")
}

function OnLoad()
{
 SetScrollY("SCRY")
}

</script>
</head>

<body onLoad="OnLoad()" onMouseDown="ifrHide('MUST','ifr')">
 <div align="center">
  <m:exec expr='D ^%W1HD("DEBTREPORT")' />
 </div>

 <m:if expr='+$G(%ARG("DAT"))=0' >
  <m:exec expr='S DAT="31.03.13" D ^%W1FREPA("W4DHV")' />
  <br />
  <div align="center">
   <table width="20%" dir="<m:out expr='$$^%W1DIR' />" >
    <tr>
      <td><m:exec expr='D ROUNDBUT^%W1JS("sbm",$$^%W1DICT("SUBMIT"),"Submit()","color:green","wh,22")' /></td>
      <td><m:exec expr='D ROUNDBUT^%W1JS("backid",$$^%W1DICT("BACK"),"Back()","color:red","wh,22")' /></td>
    </tr> 
   </table>
  </div>
 </m:if>

 <m:if expr='$G(%ARG("DAT"))' >
  <m:exec expr='D ^W4DHV' />
 </m:if>

 <iframe name="cwindow" id="ifr" class="ifr"></iframe>
 <iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</body>
</m:session>
</html>


















































































































































































