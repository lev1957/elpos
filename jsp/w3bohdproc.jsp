<!-- --------------------- W3BOHPROC.JSP --------------------- -->
function ChangeRest()
{
 //document.getElementById("items").selectedIndex=0
 <m:if expr='+$$TELEPHONE^W4PRM=0'>
 var msd=GetRest()
 var a=<m:serverExec expr='S SEFROM="W3BOHDR" D PUT^%W1PRM("MSD",MSD) D KILL^%W1PRM("OUTCOMP") W 1' varName='MSD' varValue='msd' />
 </m:if>

 <m:if expr='+$$TELEPHONE^W4PRM'>

 var hrf=parent.location.href
 PutHrf("HRFBO-S",hrf)

 var msd=GetRest()
 var a=<m:serverExec expr='D CHNREST^W3BOR(MSD) D KILL^%W1PRM("OUTCOMP") W 1' varName='MSD' varValue='msd' />

  <m:if expr='$$MMCC^W4PRM' >
   if ( msd == "ALL" )
   {
     var msdr='<m:out expr='$$GETP^%W1PRM("MSDR0")' />'
     var msd='<m:out expr='$$GETP^%W1PRM("MSD0")' />'
     var hrf=parent.location.href
     hrf=HrefWithoutPrmS(hrf,"&MSDR")
     hrf=HrefWithoutPrmS(hrf,"&MSD")
     hrf=hrf+"&MSDR="+msdr+"&MSD="+msd+"&MMCC=1"
     parent.location.replace(hrf)
     return
   }

   <m:if expr='$G(%ARG("MSDR"))=$$GETP^%W1PRM("MSDR0")' >
    var msdr=msd
    var hrf=parent.location.href
    hrf=HrefWithoutPrmS(hrf,"&MSDR")
    hrf=HrefWithoutPrmS(hrf,"&MSD")
    hrf=HrefWithoutPrmS(hrf,"&MMCC")
    hrf=hrf+"&MSDR="+msdr+"&MSD="+msd
    parent.location.replace(hrf)
    return
   </m:if> 

    var hrf=parent.location.href
    hrf=HrefWithoutPrmS(hrf,"&MSD")
    hrf=hrf+"&MSD="+msd
    parent.location.replace(hrf)
    return

  </m:if>
 </m:if>

 Stam()
}

function GetStam()
{
 return "w3stam.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()
}

function Stam()
{
 parent.bd.location.replace(GetStam())
}

function TdChangeColor(nomtd)
{
 var t=GetId("menu")
 var i
 if ( t== null || t== undefined) return ;
 for ( i=0 ; i < t.rows[0].cells.length ; i++ )
  {
   if ( i== nomtd)
    {
     t.rows[0].cells[i].style.borderBottom="2px solid <m:out expr='$$MENUBO^W3CSS($$COLOR^W3CSS)' />"
    }
    else
    {
     t.rows[0].cells[i].style.borderBottom="0px"
    }
  }
}

function CheckStatus()
{
 <m:if expr='+$$DLVWEB^W4DLVCSR=0'>
  var rest=GetRest()
  if (isNaN(rest)) { MsgA("CHOICEREST") ; return false; } 

  var a=<m:serverExec expr='W $D(^[$$^W3MAIN]UCI(MSD))' varName='MSD' varValue='rest' />
   if ( a !=='1' )
   { MsgA("DATABASENOTEXIST") ; return false; }

  var prm="<m:out expr='$G(%ARG("MSDR"))' />;"+rest
  a=<m:serverExec expr='S A=$$STAT^W3MSDR(+$P(PRM,";"),+$P(PRM,";",2)) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm'/>
  //alert("a="+a)
  if ( a== '<PUSTO>' ) a=" "
  if (a=='2') { MsgA("NOPERMISSION"); return false; }
 </m:if>

  return true
}

function ToTables()
{
  //alert("ToTables")
  Stam()
  if (!CheckStatus()) return

  self.location.replace("w3tables.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
} 

function ToService()
{
  //alert("ToTables")
  Stam()
  if (!CheckStatus()) return

  parent.bd.location.replace("w4sysprmc.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest())
} 

function ToRestRegistry()
{
 parent.bd.location.replace("w3msdrg.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&CODE="+GetRest())
 TdChangeColor(2)
}

function ToRestList()
{
 var to="w3msd.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&BO=1"
 //alert("to="+to) 
 parent.bd.location.replace(to)
 TdChangeColor(4)
}

function ToReceivedOrders()
{
 var a=<m:serverExec expr='D PUT^%W1PRM("PSW",1) W 1' />
 var color='<m:out expr='$$GET^%W1PRM("COLOR")' />'
 if ( color.indexOf("UNDEF") >-1 ) color=""

 var to="w3rcvr.jsp?JB=<m:out expr='$G(JB)' />&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&MKR=<m:out expr='$G(%ARG("MKR"))'/>&SHOW=0&COLOR="+color
 <m:if expr='$$DLVWEB^W4DLVCSR'>
  to=to+"&NOPSW=1"
 </m:if>

 TdChangeColor(4)
 parent.bd.location.replace(to)
}

function ToOtherReports()
{
  if (!CheckStatus()) return ;
  var rep=document.getElementById("reports")

  <m:if expr='$$MAINCC^W3BOR'>
   if (rep.selectedIndex==0)
   {
     parent.bd.location.replace(GetStam())
     return
   }

   if (rep.selectedIndex==1)
   {
     var phrf=parent.bd.location.href
     //alert("phrf="+phrf)
     PutHrf("HRFW",phrf)
     PutHrf("HRFB",phrf)
     parent.bd.location.replace("w4workrep.jsp?JB="+GetJB()+"&WORKCLOCK=1&FIRST=1")
     return
   }

   if (rep.selectedIndex==2)
   {
     parent.bd.location.replace("w4rep.jsp?JB="+GetJB()+"&REPN=HZHMM&PROG=W4HZMMCC&FIRST=1")
     return
   }
  </m:if>

 <m:if expr='+$$MAINCC^W3BOR=0'> 
  if (rep.selectedIndex==1)
   {
    parent.location.replace("w3dpar.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()+"&FIRST=1")
   }
  else if (rep.selectedIndex==2)
   {
     var phrf=parent.bd.location.href
     //alert("phrf="+phrf)
     PutHrf("HRFW",phrf)
     PutHrf("HRFB",phrf)
     parent.bd.location.replace("w4workrep.jsp?JB="+GetJB()+"&WORKCLOCK=1&FIRST=1")
   }

  else if (rep.selectedIndex==3)
   {
     var phrf=parent.bd.location.href
     //alert("phrf="+phrf)
     PutHrf("REPBACK",GetStam())

     parent.bd.location.replace("w4reppzm.jsp?JB="+GetJB()+"&FIRST=1")
   }
</m:if>
 TdChangeColor(6)
}

function ToFeedBack()
{
 var to="w3fdb.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MSD="+GetRest()
 parent.bd.location.replace(to)
 TdChangeColor(8)
}

var cnt=0
var sec=0 

function AddCnt()
{
 cnt=cnt+1
 return cnt
}

function ShowHead()
{
 if ( CheckPassword() === 0) return ;

 if ( CheckPassword() <1 )
   { MsgA("PSWINVALID") ; PswFocus(); return ;}

 <m:if expr='$$TELEPHONE^W4PRM'>
  var to="w3bocchd1.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&OLD=1"
  self.location.replace(to)
  return
 </m:if>

 var to="w3bor.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />&MKR=<m:out expr='$G(%ARG("MKR"))' />&OLD=1"
 parent.location.replace(to)
}

function Password()
{
 var p=document.getElementById("pswid")
 if (p===null) return null;
 if (p===undefined) return null;
 return Clear(p.value)
}


function CheckPassword()
{
   var psw=Password()
   if ( psw === null || psw === undefined) { return 0;}
   if ( psw === '') return 0.1
   var pswsis='<m:out expr='$$PSW^W3MSDR($G(%ARG("MSDR")))' />'
   //alert("pswsis="+pswsis)
   <m:if expr='$G(%ARG("MKR"))=2'>
    pswsis='2050'
   </m:if>
   <m:if expr='$G(%ARG("MKR"))=3'>
    pswsis='3060'
   </m:if>
    
   //alert("psw="+psw+"  pswsis="+pswsis)
   if ( psw !== pswsis ) return 0.2
   //alert("ok")
   var a=<m:serverExec expr='D PUT^%W1PRM("PSW",1) W 1' varName='PSW' varValue='psw' />
   return 1
}

function PswFocus()
{
 var p=document.getElementById("pswid")
 if (p===null) return ;
 if (p===undefined) return ;
 p.select(); p.focus();
}

function GetRest()
{ 
 return GetVl("nmid")
}

/*
function Exit()
{
 BackHref("HREFMAIN",parent)
}
*/
