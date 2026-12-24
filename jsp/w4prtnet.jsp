<html>
<!-- -------------------- w4prtnet.jsp ---------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4PRTNET")' />
</m:if>

<m:exec expr='S EEFROM="W4PRTNET" D ^%W1ARG,^W3CSS D:$G(%ARG("FIRST")) INIT^W4PRTNET' /> 

<style>
 input { font-size:<m:out expr='$$FSZ^W4PRTNET' />pt }

#TblPrt th:first-child {
  position: sticky;
  right: 0;
  z-index: 2;
}

#TblPrt td:first-child {
  position: sticky;
  right: 0;
  background: white;
  z-index: 2;
  //box-shadow: -2px 0 5px rgba(0, 0, 0, 0.1);
}

#TblPrt th:nth-child(2) {
  position: sticky;
  right: 30px; 
  z-index: 2;
}

#TblPrt td:nth-child(2) {
  position: sticky;
  right: 30px; 
  background: white;
  z-index: 2;
}


</style>

<script>

<%@ include file="w1procg.jsp" %>

<m:exec expr="D FORMAT^%W1JS" />

function AskSave()
{
  if ( !WasChn() ) return

  var sv=confirm(Txt4Msg("SAVECHANGES"))
  if (sv) {Save()}
}

function AllBranch()
{
 var i
 var arrchk=document.getElementsByName("chkmsd")
 for ( i=0 ; i< arrchk.length ; i++ ) 
 {
   arrchk[i].checked=GetId("allbr").checked
 }
}

function ClickSearch()
{
 AskSave()
 var vl=GetId("srcid").value
 if ( !isNaN(vl) )
 {
  GetId("srcid").value=ClearScanCode(vl)
 }

 if ( isNaN(vl) ) vl=ClrRkv(vl)

 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&SRCH")
 hrf=hrf+"&SRCH="+vl
 if ( vl !== "" )
 {
  hrf=HrefWithoutPrmS(hrf,"&CDKV")
  hrf=hrf+"&CDKV=ALL"
 }

 MsgI("WAIT")
 setTimeout(function(){self.location.replace(hrf)},500)

}

function WaitChange()
{
 GetId("mrq").style.visibility="visible"
}

function ShowPrt()
{
  AskSave()
  setCookie("CHNPRTNET"+GetJB(),"",0)

  var VL=GetVl("arrgrid")
  var to=HrefWithoutPrm(self,"&CDKV")
  to=HrefWithoutPrmS(to,"&ADD")
  to=HrefWithoutPrmS(to,"&CLOSED")

  to=to+"&CDKV="+VL+"&ADD="+GetVl("add")
  to=to+"&CLOSED="+GetVl("closed")
  //alert("to="+to)
  //WaitChange()
  //self.location.replace("w3stam.jsp?JB="+GetJB()+"&TXT=WAIT")
  document.open()
  var tx='<p>&nbsp;<p><p dir="<m:out expr='$$^%W1DIR' />" style="font-size:<m:out expr='$$^W3FSZ(14)' />;text-align:center;font-family:sans-serif"><m:out expr='$$^%W1DICT("WAIT")' /></p>'
  document.write(tx)
  document.close()
  var proc="self.location.replace('"+to+"')"
  //console.log(proc)
  setTimeout(proc,500) 
}

function ChangePrice(el)
{
 var id=el.id
 var vl=el.value
 var cd=id.substr(3)
 var snif=ParseTxt(cd,"-",1,1)
 var prt=ParseTxt(cd,"-",2,2)
 var prm="w4prtnet.ChangePrice;"+snif+";"+prt+";"+vl
 //alert("ChangePrice:"+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SVMH^W4PRTNET(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a !=='1' )
 {
  MsgA(a)
  return
 }
 el.value=Format(vl,2)
 el.style.color="blue"
 SetChn()
}

function ChangePriceAdd(el)
{
 var id=el.id
 var vl=el.value
 var cd=id.substr(3)
 var snif=ParseTxt(cd,"-",1,1)
 var prt=ParseTxt(cd,"-",2,2)
 var add=ParseTxt(cd,"-",3,3)
 var prm="w4prtnet.ChangePriceAdd;"+snif+";"+prt+";"+add+";"+vl
 //alert("ChangePrice:"+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SVMHT^W4PRTNET(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a !=='1' )
 {
  MsgA(a)
  return
 }
 el.value=Format(vl,2)
 el.style.color="blue"
 SetChn()
}

function ChangeAct(el)
{
 var i
 var id=el.id
 var cd=id.substr(3)
 var snif=ParseTxt(cd,"-",1,1)
 var prt=ParseTxt(cd,"-",2,2)
 var prm="w4prtnet.ChangeAct;"+snif+";"+prt+";"+GetVl(el.id)
 //alert("ChangeAct:"+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SVACT^W4PRTNET(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a !=='1' )
 {
  MsgA(a)
  return
 }
 SetChn()
} 

function SetChn()
{
 setCookie("CHNPRTNET"+GetJB(),'1',1)
}

function ClearChn()
{
 setCookie("CHNPRTNET"+GetJB(),"",0)
}

function WasChn()
{
 var chn=getCookie("CHNPRTNET"+GetJB())
 if ( chn==null || chn == undefined ) return false
 if ( chn !== '1' ) return false 
 return true 
}

function ClearAll(prt)
{
 var el=GetId("tr"+prt)
 if ( el == null || el == undefined ) return

 var vl=GetVl("pail"+prt)
 var snif 

 var cols=el.cells.length
 //alert("prt="+prt+"  cols="+cols)
 var el1,ind,actid,chk

 for ( var i=2 ; i<cols ; i++ )
 {
   el1id=el.cells[i].id
   //alert("i="+i+"  el1id="+el1id)

   actid="act"+ParseTxt(el1id,"td",2,2)

   //alert("actid="+actid+" vl="+vl)

   act=GetId(actid)
   if ( act !== null && act !== undefined )
   {
     if ( vl == "1" ) act.checked=true
     else ( act.checked=false )
     ChangeAct(act)  
   }
 }
}

function SetAllPrices(prt)
{
 var el=GetId("tr"+prt)
 if ( el == null || el == undefined ) return

 var cols=el.cells.length
 //alert("prt="+prt+"  cols="+cols)
 var el1,ind,actid,chk

 var el1id=el.cells[2].id
 //alert("el1id="+el1id)

 prcid="prc"+ParseTxt(el1id,"td",2,2)

 prc=GetId(prcid)
 if ( prc !== null && prc !== undefined )
 {
   vl=prc.value
   //alert("prcid="+prcid+"  vl="+vl)
 }

 for ( var i=3 ; i<cols ; i++ )
 {
   el1id=el.cells[i].id
   //alert("i="+i+"  el1id="+el1id)

   prcid="prc"+ParseTxt(el1id,"td",2,2)

   prc=GetId(prcid)
   if ( prc !== null && prc !== undefined )
   {
     prc.value=vl
     ChangePrice(prc)
   }
 }
}

function Send()
{
 var yes=confirm("Are You sure ?")
 if ( !yes ) return

 Save()
 
 var i,msd
 var arrmsd=document.getElementsByName("chkmsd")
 
 for ( i=0 ; i < arrmsd.length ; i++ ) 
 {
  if ( arrmsd[i].checked )
  { 
    msd=arrmsd[i].id.substr(3)
    var prm="w4prtnet.Send;<m:out expr='$G(%ARG("MSDR"))'/>;"+msd
    //alert("prm="+prm)
    var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SENDS^W4PRTNET(PRM)' varName='PRM' varValue='prm' />
    //alert("a="+a)
    a=Trim(a) 
    msg=msd+" - DONE"
    if ( a !=='1') msg=a  
    MsgA(msg)
  }
 }

}

function Save()
{
 ClearChn()
 var prm="w4prtnet.Save;<m:out expr='$G(%ARG("MSDR"))' />"
 //alert("ChangePrice:"+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SAVE^W4PRTNET(PRM) W 1' varName='PRM' varValue='prm' />
 MsgA("SAVED")
}

function Print()
{
 var hrf=HrefWithoutFirst()
 hrf=HrefWithoutPrmS(hrf,"&PRINT")
 self.location.replace(hrf+"&PRINT=1")
}

function ToGroups()
{
 var to="w4kvznet.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&FIRST=1"
 self.location.replace(to)
}

function Back()
{
 AskSave()
 ClearChn()
 BackHref("HRFBACK",self)
}

function SubmitPsw()
{
 var psw=GetVl("pswid")
 //alert("psw="+psw+" JB="+GetJB())
 var prm="w4prtnet.SubmitPsw;"+psw
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("PSW",PRM) W 1' varName='PRM' varValue='prm' /> 
 var hrf=self.location.href
 if ( hrf.indexOf("&JB=") < 0 && hrf.indexOf("?JB=")<0 )
 {
   hrf=hrf+"&JB="+GetJB()
 }
 self.location.replace(hrf)
}

function OnLoad()
{
 var prm="w4prtnet.OnLoad;<m:out expr='$G(%ARG("MSDR"))' />"
 var colmrk=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$COLMRK^W4MRKG(PRM)' varName='PRM' varValue='prm' />

 var elpsw=GetId("pswid")
 if ( elpsw !== null && elpsw !== undefined )
 {
   elpsw.focus()
   elpsw.select()
   return
 }

 <m:if expr='$G(%ARG("PRINT"))' >
  self.print()
 </m:if> 
}

</script>
</head>

<body style="background-color:white;color:black" onLoad="OnLoad()" >

 <m:if expr='$G(%ARG("JB"))&$G(%ARG("MSDR"))'>
  <m:if expr='$$GETP^%W1PRM("PSW")=$$PSW^W3MSDR(%ARG("MSDR"))!(+$$PSW^W3MSDR(%ARG("MSDR"))=0)'>
    <m:exec expr='D ^W4PRTNET' />
  </m:if>
 </m:if>

 <m:if expr='$G(%ARG("JB"))&$G(%ARG("MSDR"))'>
  <m:if expr='$$PSW^W3MSDR(%ARG("MSDR"))&((+$$GETP^%W1PRM("PSW")=$$PSW^W3MSDR(%ARG("MSDR")))=0)' >
   <table border="0" dir="RTL" width="100%">
    <tr> 
     <td>
      <m:out expr='$$^%W1DICT("PASSWORD")' />
       &nbsp;<input type="password" id="pswid" name="psw" size="12" onKeyPress="OnKeyPress(event)" >
      </td>
      <td width="15%">
       <m:exec expr='D ROUNDBUT^%W1JS("pswsbm",$$^%W1DICT("SUBMIT"),"SubmitPsw()","color:green","wh,22")' />
      </td>
      <td width="70%">&nbsp;</td>
    </tr> 
   </table>
  </m:if>
 </m:if>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
</body>
</m:session>
</html>


