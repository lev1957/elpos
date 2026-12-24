<html>
<!--  ----------- w4mitems.jsp ------------- -->      
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<head>
<title>Items menu</title>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">

<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W4ITEMS" D ^%W1ARG' /> 
<m:if expr='+$G(%ARG("JB"))=0' >
 <m:setSessionId expr='$$^%W1SsID("W4MITEMS")' />
</m:if>
<m:exec expr='D ^W3CSS' /> 
<m:exec expr='D KILL^%W1PRM("GRADD"),KILL^%W1PRM("EZD") I $G(%ARG("MSD")) D PUT^%W1PRM("MSD",%ARG("MSD"))' /> 
<m:exec expr='D SETTOPSP^W4SPIDK I +$G(MSD)=0 S MSD=$$GET^%W1PRM("MSD")' /> 

<script>

<%@ include file="w1proc.jsp" %>

var noIfrHide

function SaveBackSp()
{
 SaveBackHref("HRFB")
}

function Back(opt)
{
 <m:if expr='$G(%ARG("NET"))'>
 DoJspLink("w3stam.jsp?JB="+GetJB())
 return
 </m:if>

 if ( BackHref("HRFB2M") ) return
 DoJspLink("w4bo.jsp?JB="+GetJB())
}

function ShowPsw(lvl)
{
 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL="+lvl
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="<m:out expr='$$^W4KF(110)' />px"
 fr.style.width="<m:out expr='$$^W4KF(300)' />px"
 fr.style.height="<m:out expr='$$^W4KF(520)' />px"
 fr.style.top="<m:out expr='$$^W4KF(1260)' />px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function PswOk(lvl)
{
 if ( lvl == '3' )
 {
  SaveBackSp()
  DoJspLink("w4parnew.jsp?JB="+GetJB()+"&FIRST=1")
 }
}

function ItemCard()
{
  win=self
  if ( parent !== self ) win=parent
  SaveBackHref("HRFB")
  var to= "w4cardit.jsp?JB="+GetJB()+"&FIRST=1"
  <m:if expr='$$SUPER^W3PRM'> 
   to="w4mlprt.jsp?JB="+GetJB()+"&FIRST=1"
  </m:if>

  win.location.replace(to)
}


function ItemsTable()
{
 SaveBackHref("HRFB2M")
 var nopic='<m:out expr='+$G(@$$^W4PRM@("PICIT"))=0' />'
 var to="w3prted.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&NOPICTURES="+nopic+"&CSR=1"
 DoJspLink(to)
}

function ItemDefinedCommentTable()
{
 SaveBackSp()
 DoJspLink("w4prthrk.jsp?JB="+GetJB()+"&FIRST=1")
}

function ItemsPrintersTable()
{
 SaveBackSp()
 DoJspLink("w3prmdped.jsp?JB="+GetJB()+"&GRMDP=0&FIRST=1")
}

function GroupPrintersTable()
{
 SaveBackSp()
 DoJspLink("w3prmdped.jsp?JB="+GetJB()+"&GRMDP=1&FIRST=1")
}

function GrPosTable()
{
 SaveBackSp()
 DoJspLink("w4grpos.jsp?JB="+GetJB()+"&SORT=1&FIRST=1")
}

function GrSugSTable()
{
 SaveBackSp()
 DoJspLink("w4grpos.jsp?JB="+GetJB()+"&SORT=1&SUGS=1&FIRST=1")
}

function SnifPriceList()
{
 SaveBackHref("HRFBACK")
 DoJspLink("w4prtnet.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&FIRST=1")
}

function ItemsGroupTable()
{
 SaveBackSp()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=PARSUG&FIRST=1&SEARCH=1")
 //DoJspLink("w3kvzed.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />")
}

function GroupSubGroupsTable()
{
 SaveBackSp()
 var to="w4tatsug.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />"
 DoJspLink(to)
}

function Pictures4Groups()
{
 SaveBackSp()
 DoJspLink("w4pic4gr.jsp?JB="+GetJB()+"&FIRST=1")
}

function Group4Pizul()
{
 SaveBackSp()
 DoJspLink("w4grdlm.jsp?JB="+GetJB()+"&PIZUL=1&FIRST=1")
}

function Group4Dlm()
{
 SaveBackSp()
 DoJspLink("w4grdlm.jsp?JB="+GetJB()+"&FIRST=1")
}

function GroupItemsTable()
{
 SaveBackSp()
 DoJspLink("w3kvped.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&FIRST=1")
}

function GrCTable()
{
 SaveBackSp()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=W4GRC&FIRST=1")
}

function Items4GrC()
{
 SaveBackSp()
 DoJspLink("w3kvped.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&KVZRKZ=1&FIRST=1")
}

function DepartmentsTable()
{
 SaveBackSp()
 <m:if expr='$$SUPER^W3PRM!$$MLY^W4PRM' >
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=MLDEP&FIRST=1")
 return
 </m:if>

 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=DEP&FIRST=1")
}

function RestigoDeps()
{
 SaveBackSp()
 DoJspLink("w4spx.jsp?JB="+GetJB()+"&GLOB=W4RSTGO&FIRST=1")
}

function RestigoGroups()
{
 SaveBackSp()
 var to="w4rstgo.jsp?JB="+GetJB()+"&FIRST=1"
 DoJspLink(to)
}

function ItemsGroupOrdering()
{
 SaveBackSp()
 DoJspLink("w3kvsded.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />")
}

function ItemsOrdering()
{
 SaveBackSp()
 DoJspLink("w3prsded.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />")
}

function AddsOrdering()
{
 SaveBackSp()
 var prm="AddsOrdering"
 var a=<m:serverExec expr='D PUT^%W1PRM("ADDORDERING",1) W 1' varName='PRM' varValue='prm' />

 DoJspLink("w3prsded.jsp?JB="+GetJB()+"&ADD=1&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />")
}

function ShowItemGroupsAccordingToTime()
{
 SaveBackSp()
 DoJspLink("w3kvphr.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />")
}

function ShowItemsAccordingToTime()
{
 SaveBackSp()
 DoJspLink("w3prthr.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&FIRST=1")
}

function ItemsPerHouersPriceList()
{
 SaveBackSp()
 DoJspLink("w3mhpsha.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&FIRST=1")
}

function ItemAddsTable()
{
 SaveBackSp()
 DoJspLink("w3ptsed.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&GRADD=0&NEW=1")
}

function ItemsGroupAddsTable()
{
 SaveBackSp()
 DoJspLink("w3ptsed.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&GRADD=1&NEW=1")
}

function ItemCommentsTable()
{
 SaveBackSp()
 DoJspLink("w3phred.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&GRADD=0&NEW=1")
}

function ItemsGroupCommentsTable()
{
 SaveBackSp()
 DoJspLink("w3phred.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&GRADD=1&NEW=1")
}

function SetItemsTable()
{
 SaveBackSp()
 DoJspLink("w3seted.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&SETKIND=1&FIRST=1")
}

function LunchSetTable()
{
 SaveBackSp()
 DoJspLink("w3treeed.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&FIRST=1")
}

function ItemAddGroupTable()
{
 SaveBackSp()
 DoJspLink("w3treeed.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&EZT=1&FIRST=1")
}

function SetReportTable()
{
 SaveBackSp()
 DoJspLink("w3seted.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&SETKIND=2&FIRST=1")
}

function ItemsReportTree()
{
 SaveBackSp()
 DoJspLink("w3ptsed.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&EZD=1&NEW=1")
}

function SetSaleTable()
{
 SaveBackSp()
 DoJspLink("w3seted.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&SETKIND=3&FIRST=1")
}

function SetMeatTable()
{
 SaveBackSp()
 DoJspLink("w4setmt.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&FIRST=1")
}

function ItemsTimeList()
{
 SaveBackSp()
 var to="w4setmt.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&TIME=1&FIRST=1"
 DoJspLink(to)
}

function ItemDiscountNisSale()
{
 SaveBackSp()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=TMPMVC&SCR=W4MVC1&FIRST=1")
}

function ItemDiscountPercentSale()
{
 SaveBackSp()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=TMPMVC&SCR=W4MVCAH&FIRST=1")
}

function OneOneSale()
{
 SaveBackSp()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=TMPMVC&SCR=W4MVC11&FIRST=1")
}

function HappyHouer()
{
 SaveBackHref("HRFMVCHR")
 DoJspLink("w4mvchr.jsp?JB="+GetJB()+"&FIRST=1")
}

function SalePerSum()
{
 SaveBackSp()
 var to="w3mvcs.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")'/>&FIRST=1"
 DoJspLink(to)
}

function SalePerSumAh()
{
 SaveBackSp()
 var to="w3mvcsah.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")'/>&FIRST=1"
 DoJspLink(to)
}

function SalePerQn()
{
 SaveBackSp()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=TMPMVC&SCR=W4MVC3&FIRST=1")
}

function ClubSale()
{
 SaveBackSp()
 var to="w3mvcs.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")'/>&LKM=1&FIRST=1"
 DoJspLink(to)
}

function CustomerItemsPricesList()
{
 SaveBackSp()
 DoJspLink("w3lkped.jsp?JB="+GetJB()+"&SLK=0&MHONLY=0&FIRST=1")
}

function CustomersGroupItemsPricesList()
{
 SaveBackSp()
 DoJspLink("w3lkped.jsp?JB="+GetJB()+"&SLK=1&MHONLY=0&FIRST=1")
}

function TakeAwayPriceList()
{
 SaveBackSp()
 DoJspLink("w3msped.jsp?JB="+GetJB()+"&FIRST=1&TBL=TAW")
}

function DeliveryItemsPriceList()
{
 SaveBackSp()
 DoJspLink("w3msped.jsp?JB="+GetJB()+"&FIRST=1&TBL=DLV")
}

function ItemsWithoutDiscount()
{
 SaveBackSp()
 DoJspLink("w3prtbh.jsp?JB="+GetJB()+"&FIRST=1")
}

function ProtectionItems()
{
 SaveBackSp()
 DoJspLink("w3prtbh.jsp?JB="+GetJB()+"&GLOB=PRTMB&FIRST=1")
}

function ItemsWithVariablePrice()
{
 SaveBackSp()
 DoJspLink("w3prtbh.jsp?JB="+GetJB()+"&GLOB=P1BLRD&FIRST=1")
}

function KioskItemsList() // -- not in use now
{
 SaveBackSp()
 DoJspLink("w3prtbh.jsp?JB="+GetJB()+"&GLOB=W6PAR&FIRST=1")
}

function ItemsWithoutTaxes()
{
 SaveBackSp()
 DoJspLink("w3prtbh.jsp?JB="+GetJB()+"&GLOB=W4NOMAM&FIRST=1")
}

function AccessoriesTable()
{
 SaveBackSp()
 DoJspLink("w3prtbh.jsp?JB="+GetJB()+"&GLOB=W4ITACS&FIRST=1")
}

function OneUseTable()
{
 SaveBackSp()
 DoJspLink("w3prtbh.jsp?JB="+GetJB()+"&GLOB=W4IT1USE&FIRST=1")
}

function ItemsToBeEndedTable()
{
 SaveBackSp()
 DoJspLink("w4prtend.jsp?JB="+GetJB()+"&FIRST=1")
}

function UnitsQnTable1()
{
 SaveBackSp()
 DoJspLink("w4kfm.jsp?JB="+GetJB()+"&FIRST=1")
}

function UnitsQnTable2()
{
 SaveBackSp()
 DoJspLink("w4kfm.jsp?JB="+GetJB()+"&GLOB=W4KFM2&FIRST=1")
}

function ItFastTable()
{
 SaveBackSp()
 DoJspLink("w4itfast.jsp?JB="+GetJB()+"&GLNM=W4ITFAST&FIRST=1")
}

function FastGroupsList()
{
 SaveBackSp()
 DoJspLink("w4fastgr.jsp?JB="+GetJB()+"&FIRST=1")
}

function ItDgshTable()
{
 SaveBackSp()
 DoJspLink("w4itfast.jsp?JB="+GetJB()+"&GLNM=W4ITDGSH&FIRST=1")
}

function SpecDlvItemsTable()
{
 SaveBackSp()
 DoJspLink("w4itfast.jsp?JB="+GetJB()+"&GLNM=W4SPECIT&FIRST=1")
}

function RestOrDlvItems()
{
 SaveBackHref("HRFIT")
 DoJspLink("w4thum.jsp?JB="+GetJB()+"&FIRST=1")
}

function EndOrdItemsList()
{
 SaveBackSp()
 DoJspLink("w3prtbh.jsp?JB="+GetJB()+"&GLOB=W4ORDEND&FIRST=1")
}

function EndOrdItemsListRest()
{
 SaveBackSp()
 DoJspLink("w3prtbh.jsp?JB="+GetJB()+"&GLOB=W4ORDENR&FIRST=1")
}

function CommentsTable()
{
 SaveBackSp()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=P1CODH&FIRST=1")
}

function AscItemsToOtherDeps()
{
 SaveBackSp()
 DoJspLink("w3msped.jsp?JB="+GetJB()+"&TBL=DEP&FIRST=1")
}

function AscItemsToAddDep()
{
 SaveBackSp()
 DoJspLink("w3msped.jsp?JB="+GetJB()+"&TBL=THN&FIRST=1")
}

function BCodeTable()
{
 SaveBackSp()
 DoJspLink("w4itfast.jsp?JB="+GetJB()+"&GLNM=W4BCODE&FIRST=1")
}

function MovingItemNumbers()
{
 ShowPsw(3)
}

function AscItems2Web()
{
 SaveBackHref("HRFIT")
 var to="w4prtsnd.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&FIRST=1"
 DoJspLink(to)
}

function AscGroups2Web()
{
 SaveBackHref("HRFIT")
 var to="w4kvzsnd.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&FIRST=1"
 DoJspLink(to)
}

function SendItems2Web()
{
 var prm="SendItems2Web"
 var a=<m:serverExec expr='S A=+$G(^[$$^W3MAIN]flag("TRM")) S:A=0 A=$J W (A=$J)' varName='PRM' varValue='prm' />
 if ( a=='0') 
 { 
   MsgA("SENDINGINPROGRESS")
   return
 }

 var yes=confirm(Txt4Msg("AREYOUSURESENDITEMS2WEB"))
 if ( !yes ) return

 var prm="w4mitems.SendItems2Web"
 var a=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) J SEND^W3TRM(JB) W 1' varName='PRM' varValue='prm' /> 
 a=Trim(a)
 MsgA("SENDINGSTARTED")
}

function SendItems2Cibus()
{
 var prm="SendItems2Cibus"
 var yes=confirm(Txt4Msg("AREYOUSURESENDITEMS2WEB"))
 if ( !yes ) return

 var a=<m:serverExec expr='N A S PRM=$$^W4PRMSRV(PRM) D ^W4CIBPRT W 1' varName='PRM' varValue='prm' /> 
 a=Trim(a)
 MsgA("DONE")
}

function SendingProtocol()
{
  var to="w3trmpr.jsp?JB="+GetJB()
  CallIfr(to,"ifr",self,10,"90%","90%","5%","5%")
}

function ChoiceRest()
{
  var msd=GetVl("rest")
  var hrf=self.location.href
  hrf=HrefWithoutPrmS(hrf,"&MSD")
  hrf=hrf+"&MSD="+msd
  DoJspLink(hrf)
}

<%@ include file="w4it4web.jsp" %>

function SendItems2Net()
{
 var prm="SendItems2Net"
 var yes=confirm(Txt4Msg("AREYOUSURESENDITEMS2NET"))
 if ( !yes ) return

 var prm="w4mitems.SendItems2Net"
 var a=<m:serverExec expr='W $$SEND^W3ANSIT' varName='PRM' varValue='prm' /> 
 a=Trim(a)

 if ( a !== "1" )
 {
   MsgA(a)
   return
 }

 MsgA("DONE")
}

function NoItCountList()
{
 SaveBackSp()
 DoJspLink("w3prtbh.jsp?JB="+GetJB()+"&GLOB=W4NOITCN&FIRST=1")
}

function NoShowDepItList()
{
 SaveBackSp()
 DoJspLink("w3prtbh.jsp?JB="+GetJB()+"&GLOB=W4NODPIT&FIRST=1")
}

function BonCvg()
{
 SaveBackSp()
 var to="w4boncvg.jsp?JB="+GetJB()+"&FIRST=1" 
 DoJspLink(to)
}

function MgrTable()
{
 SaveBackHref("HRFSPV")
 var to="w4tbmnlnet.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$G(%ARG("MSDR"))' />"
 DoJspLink(to)
}

function RestrictItemListForOrder()
{
 SaveBackSp()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=W4MVC4&SCR=W4MVC4&FIRST=1")
}

function FirstItemsSale()
{
 SaveBackSp()
 DoJspLink("w4sp.jsp?JB="+GetJB()+"&GLOB=W4MVC5&SCR=W4MVC5&FIRST=1")
}

function ChangePriceProtocol()
{
 var prm="w4mitems.ChangePriceProtocol"
 var a=<m:serverExec expr='W $D(@$$GL^W4PARMH)' varName='PRM' varValue='prm' />
 if ( +a < 10 )
 {
  var yes=confirm(Txt4Msg("CRITPROT"))
  if ( !yes ) return

  var a=<m:serverExec expr='D PUT^%W1PRM("CHITPROT",0) J ^W4CRITMH(JB) W 1' varName='PRM' varValue='prm' />
  GetId("divwork",parent).style.top="10px"
  GetId("divwork",parent).style.width="90%"
  GetId("divwork",parent).style.left="5%"
  GetId("divwork",parent).style.visibility="visible"
  CompReport("CHITPROT","0",parent)
  return
 }

 var win=self
 <m:if expr='$$NEWMENU^W4PRM'>
  win=parent
 </m:if> 

 PutHrf("HRFB-S",HrefWithoutFirst(win))
 PutHrf("REPBACK-S",HrefWithoutFirst(win))
 var to="w4rep.jsp?JB="+GetJB()+"&REPN=W4PARMH&PROG=W4PARMH&FIRST=1"
 SubMenu3(to)
}

function OnLoad()
{
 <%@ include file="w4prsmndo.jsp" %>
 SetScrollY("MENUMITEMS")
}

</script>

</head>

<body class="bodybg" onLoad="OnLoad()" >

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

 <m:if expr='+$$NEWMENU^W4PRM=0'>
  <m:exec expr='D ^%W1HD("ITEMSMENU")' />
  <m:if expr='$$MM^W4PRM'>
   <m:exec expr='D ^W4MMMN("MITEMS")' />
  </m:if>

  <m:if expr='+$$MM^W4PRM=0'>
   <m:exec expr='D ^%W1WEBMN("MITEMS")' />
  </m:if>
 </m:if>
 
 <m:if expr='+$$NEWMENU^W4PRM'>
   <m:exec expr='D ^%W1WEBMN("MITEMS^ITEMSMENU")' />
 </m:if>
</m:session>

</body> 
</html>


















































































