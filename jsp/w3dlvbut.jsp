<!-- -------------------- w3dlvbut.jsp --------------->

function Misc()
{
  PutHrf("HRFBACK-S",HrefWithoutFirst(self))
  self.location.replace("w4opt.jsp?JB="+GetJB()+"&SOPT=POPSH&FIRST=1")
}

function FindCustAdv()
{
 PutHrf("HRFLK-S",HrefWithoutFirst(self))
 self.location.replace("w3fndlk.jsp?JB="+GetJB())
}

var b=-1; c=null;

function FindOrder()
{
 <m:if expr='$$ZAHI^W4PRM=1'> 
  var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL=FNDO" 
  CallIfr(to,"ifr",self,10,"30%","60%","35%","20%",1)
  return
 </m:if>

 FindOrder1()
}

function FindOrder1()
{
 SaveHeader()
 SaveTmpOrdC()

 var back=HrefWithoutFirst(parent)
 //alert("back="+back)
 PutHrf("HREFLS-S",back)

 <m:if expr='+$$DLVWEB^W4DLVCSR=0' >
 //parent.location.replace("w4fnd.jsp?JB="+GetJB()+"&VP=FNDORD&VZ=ORDNMB&FIRST=1")
 parent.location.replace("w4fnddlv.jsp?JB="+GetJB()+"&FIRST=1")
 </m:if>

 <m:if expr='$$DLVWEB^W4DLVCSR' >
  OrdersList()
 </m:if>
}

function OrdersList()
{
 var hrf=HrefWithoutFirst(self)
 //alert("MSDR-0=<m:out expr='$$MSDR^W4PRM' />")
 <m:if expr='$$DLVWEB^W4DLVCSR'>
  hrf=OrdDetFirst()
 </m:if>
 //alert("MSDR=<m:out expr='$$MSDR^W4PRM' />")
 PutHrf("HREFLS-S",hrf)
 //alert("OK")
 var prm="w3orddet.OrdersList" 
 var a=<m:serverExec expr='D PUT^%W1PRM("PSW",$P($H,",",2)) W 1' varName='PRM' varValue='prm' />
 <m:if expr='$$DLV^W4DLVCSR'>
 var to="w3rcvr.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&MKR=99&DLVFND=1&NOPSW=1"
 </m:if>

 <m:if expr='$$DLVWEB^W4DLVCSR!$$CCWEBR^W4PRM'>
 var to="w3rcvr.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$$MSDR^W4PRM' />&MKR=&DLVFND=1&NOPSW=1"
 </m:if>

 parent.location.replace(to)
}

function SaveHeader()
{
 var code=GetVl("NMB")
 if ( code !== null && code !== undefined )
 {
  if ( !isNaN(code) )
  {
    if ( typeof CallTfr == "function" )
    {
     CallTfr(code)
    }
  }
 }
}

function MyOrders(my)
{
 if ( typeof my == 'undefined' ) my='1'
 var back=HrefWithoutFirst(parent)

 SaveHeader()
 SaveTmpOrdC()

 PutHrf("HREFDLV-S",back)
 var mkbl="<m:out expr='$$GETP^%W1PRM("MLZR")' />"
 if ( my == '0' ) mkbl="" //-- All day orders 

 var to=DlvOrdSite()+"&ORDKIND=ALL"
 to=to+"&MY="+mkbl+"&TODAY=1"
 parent.location.replace(to)
}

function CustLastOrders(cust,csall)
{
 if ( typeof csall == 'undefined' ) csall='0'

 var back=HrefWithoutFirst(self)

 CallTfr(cust,false)

 SaveTmpOrdC()

 PutHrf("HREFDLV-S",back)
 //alert("Saved")
 CustLastOrders1(cust,csall)
}

function CustLastOrders1(cust,csall)
{
 SaveHeader()
 var to=DlvOrdSite()+"&CUSTLASTORDS="+cust+"&HIST=2&CSALL="+csall+"&FIRST=1"

 <m:if expr='$$DLVWEB^W4DLVCSR' >
  var hrf=HrefWithoutFirst(self)
  PutHrf("HREFLS",hrf)
  to="w3rcvord.jsp?JB="+GetJB()+"&LKH="+cust+"&PC=4&MSDR=<m:out expr='$$MSDR^W4PRM' />&MEDAT=<m:out expr='$H-13' />&ADDAT=<m:out expr='+$H' />&MKR=99&SORT=0&REST=ALL&SUGT=ALL&DLVFND=2"
 </m:if>

 parent.location.replace(to)
}

function TomorrowOrders()
{
 var back=HrefWithoutFirst(parent)
 SaveHeader()
 SaveTmpOrdC()

 PutHrf("HREFDLV-S",back)

 var to=DlvOrdSite()+"&TOMORROW=1"
 parent.location.replace(to)
}

function WeekOrders()
{
 var back=self.location.href
 SaveHeader()
 SaveTmpOrdC()

 PutHrf("HREFDLV-S",back)

 var to="w4lkwk.jsp?JB="+GetJB()+"&CREATE=1&FIRST=1"
 self.location.replace(to)
}

function CouriersLocation()
{
 var back=HrefWithoutFirst(parent)
 SaveHeader()
 SaveTmpOrdC()

 PutHrf("HREFDLV-S",back)

 var to=DlvOrdSite()+"&MIKUMSL=1"
 parent.location.replace(to)
}

function SendOrders()
{
 var back=HrefWithoutFirst(parent)
 SaveHeader()
 SaveTmpOrdC()

 //alert("back="+back)
 PutHrf("HREFDLV-S",back)
 var prm="w3orddet.SendOrders"
 var a=<m:serverExec expr='K @$$^W4MAIN("TMPBIGTM") W 1' varName='PRM' varValue='prm' />
 parent.location.replace(DlvOrdSite()+"&DISPATH=1")
}

function TakeAwayOrders()
{
 var back=HrefWithoutFirst(parent)
 SaveHeader()
 SaveTmpOrdC()

 PutHrf("HREFDLV-S",back)

 parent.location.replace(DlvOrdSite()+"&DISPATH=1&TAW=1")
}

function SendOrders2Kitchen()
{
 var back=HrefWithoutFirst(parent)
 SaveHeader()
 SaveTmpOrdC()

 //alert("back="+back)
 PutHrf("HREFDLV-S",back)

 parent.location.replace(DlvOrdSite()+"&SNDKTC=1")
}

function CallTo() 
{
 var back=HrefWithoutFirst(parent)
 SaveHeader()
 SaveTmpOrdC()

 PutHrf("HREFDLV-S",back)

 var to=DlvOrdSite()
 to=HrefWithoutPrmS(to,"&CALLTO")
 to=to+"&CALLTO=1&BUSPRV=-1"
 parent.location.replace(to)
}




