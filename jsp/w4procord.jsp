function Sum() { // -- ORDER SUM
   var sum=TotOrd()
   //var dms=Dms(sum)
   var dsc=Discount(sum)
   if (+dsc == 1) { dsc =Discount(sum) }
   //alert("Sum: sum="+sum+" dms="+dms+"  dsc="+dsc)

   sum=+sum-dsc;
   //alert("Sum: sum2="+sum)

   return sum;
 }

function TotOrd()
{
  var prm="w4procord.Tot"
  var tot=<m:serverExec expr='W $$TOTORD^W4GETSUM(JB)' varName='PRM' varValue='prm' />
  return tot
}

function Discount(sum)
{
 var prm='w4procord.Discount'
 var a=<m:serverExec expr='W $$HNH^W4HZORD' varName='PRM' varValue='prm' />
 //alert("dsc="+a)
 return a
}

function NoEd()
{
 var noed=getCookie("NOEDIT"+GetJB())
 //alert("noed="+noed) 
 //setCookie("NOEDIT"+GetJB(),'',0)
 if ( noed == undefined || noed == null ) return false;
 if ( noed == '1') return true;
 return false;
}


function SetNoEd()
{
 setCookie("NOEDIT"+GetJB(),"1",1)
}


function DelNoEd()
{
 //setCookie("NOEDIT"+GetJB(),"0",1)
 setCookie("NOEDIT"+GetJB(),"",0)
}


function NoEditMod(Ns) // --- CHECK IF POSSIBLE TO EDIT ITEM
{
 //alert("w4procord.NoEditMod: Ns="+Ns)
 var nomod=NoEditModRes(Ns)
 if ( +nomod > 0 ) return true;
 return false;
}

function NoEditModRes(Ns) // --- CHECK IF POSSIBLE TO EDIT ITEM
{ 
 var prm="w4procord.NoEditModRes;"+Ns
 var nomod=<m:serverExec expr='N NS,NST S NS=$$^W4PRMSRV(PRM),NST=+$$FINDSH^W4HZORD(NS) W $$NOEDITMOD^W4HZORD(NST)' varName='PRM' varValue='prm' />
 nomod=Trim(nomod)
 return nomod
}

function SetCur(Ns) // --- sign edit row
{ 
 var prm="w4procord.SetCur;"+Ns
 var cur=<m:serverExec expr='N NS,NST S NS=$$^W4PRMSRV(PRM) D PUT^%W1PRM("CURLN",NS) W 1' varName='PRM' varValue='prm' />
}


function BotSet(Vl,ID) // -- SET VALUE IN BOTTOM FRAME
{
 var pbot=parent.bot
 if ( pbot == null || pbot == undefined ) return

 var frbot=parent.bot.document.getElementById(ID)
 if (frbot===null) return
 if (frbot===undefined) return

 Vl=Vl+""
 frbot.value=Format(Vl,2)
}


function GetSum()
{
  var prm="w4procord.GetSum"
  var a=<m:serverExec expr='W $$^W4GETSUM(JB,1)' varName='PRM' varValue='prm' />
  //alert("GetSum.a="+a)
  a=Trim(a)
  return a
}


function ShowSum(getsum) // --- show sum & discount in bottom frame
{
  if ( typeof getsum == 'undefined' ) getsum=GetSum()

  if ( getsum.indexOf(";") < 0 ) return;
  //alert("ShowSum,getsum="+getsum)
  
  var totord=ParseTxt(getsum,";",1,1)
  var discount=ParseTxt(getsum,";",2,2)
  var dlvpay=ParseTxt(getsum,";",3,3)
  
  //alert("discount="+discount)
  if ( dlvpay.indexOf("!") > -1 ) dlvpay = ParseTxt(dlvpay,"!",1,1)
  //alert("dlvpay="+dlvpay)
  //if ( dlvpay.indexOf("^") > -1 ) dlvpay = ParseTxt(dlvpay,"^",1,1)

  var prm="w4procord.ShowSum;"+dlvpay
  //alert("dlvpay1="+dlvpay) 
  dlvpay=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W +$$^W4DMSH(PRM)' varName='PRM' varValue='prm' />
  //alert("dlvpay2="+dlvpay) 
    
  dlvpay=Trim(dlvpay)

  if ( isNaN(discount) ) discount=0
  if ( isNaN(dlvpay) ) dlvpay=0

  setCookie("ORDDISC"+GetJB(),discount,1)
  setCookie("ORDDLVPAY"+GetJB(),dlvpay,1)

  var qnitems=ParseTxt(getsum,";",4,4)
  var frbot=parent.bot
  
  if (frbot===null) return;
  if (frbot===undefined) return;

  var tosum=frbot.document.getElementById("idsum")
  var lmam=<m:out expr='+$$LMAM^W4PRM' />
  
  if (tosum !== null && tosum !== undefined)
  {
   if ( Nmb().length > 3 && lmam !== 0 )
   {
    var ahmam=+'<m:out expr='$$MAM^W4PRM' />'
    dlvpay=Fmt((dlvpay*100)/(100+ahmam),2)
    discount=Fmt((discount*100)/(100+ahmam),2)
    totord=Fmt((totord*100)/(100+ahmam),2)
    var mam=Fmt((+totord-discount+(+dlvpay))*ahmam*.01,2)
    //alert("ahmam="+ahmam+"  mam="+mam+"  totord="+totord+" discount="+discount+" dlvpay="+dlvpay)
    var sum=Fmt(+totord-discount+(+dlvpay)+(+mam),2)

    BotSet(totord,'idbftax') ;
    BotSet(discount,'iddiscont') ;
    BotSet(dlvpay,'iddlvpay') ;
    BotSet(mam,'idtax') ;
    BotSet(sum,'idsum') ;

    var avmsdel=GetId("idavmsd",parent.bot)
    if (avmsdel !== null && avmsdel !== undefined )
    {
     soad=GetSoad()
     if ( +soad > 0 )
     { 
      var avmsd=(sum-dlvpay)/soad
      BotSet(avmsd,'idavmsd') ;
     }
    }
   }

   if ( Nmb().length < 4 || lmam == 0 )
   {
    BotSet(totord,'idtotal') ;
    BotSet(discount,'iddiscont') ;
    BotSet(dlvpay,'iddlvpay') ;

    var sum=+totord-discount+(+dlvpay)
    if ( AIN() )
    { sum=+sum+(+GetNumHTML("totpar0")) }

    //alert("sum="+sum)
    BotSet(sum,'idsum') ;
    setCookie("ORDSUM"+GetJB(),sum,1)

    soad=GetSoad()
    var avmsdel=GetId("idavmsd",parent.bot)
    var qnitel=GetId("qnitems",parent.bot)

    if (avmsdel !== null && avmsdel !== undefined )
    {
     if ( +soad > 0 )
     { 
      var avmsd=(sum-dlvpay)/soad
      BotSet(avmsd,'idavmsd') ;
     }
    }

    if (qnitel !== null && qnitel !== undefined )
    {
     BotSet(qnitems,'qnitems') ;
    }
   }

     var paidel=frbot.document.getElementById("idpaid")
     //console.log("tosum="+tosum+" paid="+paidel.value)
     if ( paidel && tosum)
     {
      var itra=tosum.value-paidel.value
      itra=Format(itra,2)
      BotSet(itra,'iditra')
     }

     <m:if expr='$$DELIS^W4PRM'>
      var prm="w4proc.ShowSum-mhlmtk"
      var a=<m:serverExec expr='W $$TOTQN^W3HZMST(JB,"","",1)_"~"_$$TOTQN^W3HZMST(JB,"","",2)_"~"_$$SOAD^W3HZMST(JB)' varName='PRM' varValue='prm' />
      //alert("a="+a)
      var soad=ParseTxt(a,"~",3,3) 

      var mlh=ParseTxt(a,"~",1,1) 
      BotSet(mlh,'idmlh') ;

      var mtk=ParseTxt(a,"~",2,2) 
      BotSet(mtk,'idmtk') ;
     
      if ( +soad > 0 )
      {
       BotSet(Format(mlh/soad,2),'idmlh1') ;
       BotSet(Format(mtk/soad,2),'idmtk1') ;
      }
    </m:if>
 }

 ItemCodeFocus(frbot)
}

function MsgI(Txt,Prm,Style,wd,hg,left,top,kind,proc)
{
  if ( typeof Prm == "undefined" ) Prm="" 
  if ( typeof Txt == 'undefined' ) Txt='***'

  MsgA(Txt)
  return

  var id="ifrmsg"
  MsgIfr(self,id,Txt,Prm,Style,wd,hg,left,top,kind,proc)

 //await SleepJS(2)
}

function MsgOrd(Txt,Prm)
{
  if ( typeof Prm == "undefined" ) Prm="" 
  if ( typeof Txt == 'undefined' ) Txt='***'

  MsgA(Txt)
}

function ShowMsg(a)
{
 //alert("w4procord.ShowMsg: a="+a )
 if (+a==-1 || +a== -2) { MsgOrd("LINENO2DELETE"); return ; }
 if (+a==-3) { MsgOrd("QNDELTOOBIG"); return ; }
 if (+a==-4 || +a == 0) { MsgOrd("NOQN2DEL"); return ; }
 if (+a==-4.1) { MsgOrd("NOQN2MOVE"); return ; }
 if (+a==-4.2) { MsgOrd("NOQN2MOVE"); return ; }
 if (+a==-5) { MsgOrd("ITEMSWASPAID"); return ; }
 if (+a==-6) { MsgOrd("ITEMWASSALE"); return ; }
 MsgOrd("ERROR;"+a)
}


function AddMin(Ns,Vl) // -- delete item
{
   //alert("w4procord.AddMin : Ns="+Ns+" Vl="+Vl) 
   var tsf=TsfNs(Ns)
   var prm=Ns

   if (typeof (Vl) !== 'undefined')
     { prm=prm+";"+Vl }

   prm="w4procord.AddMin;"+prm
   //alert("prm="+prm)

   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D DELROW^W4HZORD(PRM) D:($$^W4AIN=0) KILL3^W4MENU D:$$^W4AIN KILL^%W1PRM("SHID") W +$$GET^%W1PRM("DELROW") D KILL^%W1PRM("DELROW")' varName="PRM" varValue="prm" />;

   var ur = getCookie("BGUR"+GetJB())
   setCookie("BGUR"+GetJB(),"",0)
   //alert("AddMin.a="+a+" ur="+ur)

   if ( ur !== null && ur !== undefined && ur !== "" )
   {
    if ( !isNaN(ur) )
    {
     var prm="w4procord.AddMin;"+ur
     var a1=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETUR^W4MENU(PRM) W 1' varName="PRM" varValue="prm" />;
    }
   }
  //alert("w4procord.AddMin: a-1="+a)                                                                                     
  if ( !isNaN(a) )
  {
   if ( +a < 0 )
    {
      ShowMsg(a)
      //alert("ShowMsg")
    }
  }

 var pbot=parent.bot 
 //alert("pbot="+pbot)
 //alert("tsf="+TsfNs(Ns))

 <m:if expr='$$NOASKDEL^W4PRM&$$NORFRDEL^W4PRM'>
 if ( pbot !== undefined && pbot !== null && !tsf && !NoMod(Ns) ) 
 {
  var hrfbt=pbot.location.href
  hrfbt=HrefWithoutPrmS(hrfbt,"&NOFUNC")
  hrfbt=HrefWithoutPrmS(hrfbt,"&HIDEBTN")
 
  var proc='parent.bot.location.replace("'+hrfbt+'")'
  setTimeout(proc)
  //alert("reload")
  var windowtop=window.top
  windowtop["scrollord"]="NO"
  self.location.reload()
  return
 }
</m:if>

 ShowMenu('',true) // --- *** 02/05/22

 } 


function DelRow(Ns)
{
 AddMin(Ns)
}

function MultyRow(Ns)
{
   var prm=Ns

   prm="w4procord.MultyRow;"+prm
   //alert("w4procord.MultyRow.prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$MULTYROW^W4HZORD(PRM)' varName="PRM" varValue="prm" />;

   //alert("w4procord.MultyRow: a="+a)                                                                                     
   if ( a=='1' ) setCookie("ORDDOWN"+GetJB(),'1',1)

   if ( a !== '1' )
    {
      var er=ParseTxt(a,";",2,2) 
      MsgOrd(er)
      Sleep(2)
    }

    ShowMenu()
    parent.ord.scrollTo(0,10000)
}

function PrepEdit(Ns)
{
   var prm="w4procord.PrepEdit;"+Ns
   var a=<m:serverExec expr='N NS S NS=$$^W4PRMSRV(PRM) D PREPEDIT^W4HZORD(NS) W 1' varName='PRM' varValue='prm' />
   //alert("End PrepEdit")
}

function KillEdit()
{
  var prm="w4procord.KillEdit"
  var a=<m:serverExec expr='D:($$^W4AIN=0) KILL3^W4MENU D:$$^W4AIN KILL^%W1PRM("SHID") D KILL^%W1PRM("DELROW") W 1' varName="PRM" varValue="prm" />;
}

function RestView()
{
 DelNoEd() 
 KillEdit()
 ShowMenu()
}

function RestMenu()
{
  DelNoEd // *** LEV 13/01/17

  var ur = UrMenu()
  //alert("RestMenu: ur="+ur)
  var a
  var prm
  if ( parseInt(ur) == 1 )
   {
    prm="w4procord.RestMenu1"
    a=<m:serverExec expr='D VOZVR2^W4MENU W 1' varName='PRM' varValue='prm' />
    //alert("ur1-a="+a)
   } 
  if ( parseInt(ur) >1 )
   {
    prm="w4procord.RestMenu2"
    a=<m:serverExec expr='D VOZVR3^W4MENUBT W 1' varName='PRM' varValue='prm' />
    //alert("ur2-a="+a)
   } 

  var Ns=ShId()
  if ( Ns !== "" )
  {
   CloseAddSrv(Ns)
  }

  ShowMenu()
}

function DelItems()
{
 var prm="DelOrd"
 var a=<m:serverExec expr='S A=$$TV^W4HZDEL D ^W4CLEAR W 1' varName='PRM' varValue='prm' />
 var to="w4menu.jsp?JB="+GetJB()+"&NMB="+Nmb()+"&FIRST=1"
 parent.location.replace(to)
}

function MultyYesNo(Ns)
{
   if ( parent.ord == null || parent.ord == undefined ) return
   if ( parent.tfr == null || parent.tfr == undefined ) return
   var to
   var prm="w4procord.MultyYesNo;"+Ns
   var cmn=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$HASCMNT^W4HZORD(PRM)' varName='PRM' varValue='prm' />
   cmn=Trim(cmn)
   //alert("cmn="+cmn)
   if ( cmn == '1' )
   {
    to="w4multy.jsp?JB="+GetJB()+"&VP=MULTY&VZ=ASK&NS="+Ns+"&FIRST=1"
   } 
   else
   {
    to="w4yesno.jsp?JB="+GetJB()+"&HEAD=MULTYROW&YES=MultyRow(\'"+Ns+"\')&NO=RestView()"
   }
   parent.tfr.location.replace(to)

   BotReload(GetJB(),"&NOFUNC=1")
}

function DelYesNo(Ns,proc)
{
   if ( parent.ord == null || parent.ord == undefined ) return
   if ( parent.tfr == null || parent.tfr == undefined ) return

   if ( typeof proc == "undefined" ) proc="DelRow(\'"+Ns+"\')"

   <m:if expr='$$NOASKDEL^W4PRM'>
    DelRow(Ns)
    BotReload(GetJB(),"&NOFUNC=1")
    return
   </m:if>

   DelYesNo1(proc)
}

function DelYesNo1(proc)
{
   parent.tfr.location.replace("w4yesno.jsp?JB="+GetJB()+"&YES="+proc+"&NO=RestView()")
   BotReload(GetJB(),"&NOFUNC=1")
}

function DelMain()
{
 var prm='w4procord.DelRowMain'
 //alert("w4procord.DelMain; prm="+prm)
 var a=<m:serverExec expr='W $$DELMAIN^W4MENUBT' varName='PRM' varValue='prm' />
 //alert("w4procord.DelMain; a="+a)
 RestMenu()
}

function DelYesNoMain()
{
   var prm='w4procord.DelYesNoMain'
   var a=<m:serverExec expr='W $$NOLASTMOD^W4HZORD' varName='PRM' varValue='prm' />
   a=Trim(a)
   
   if ( a=='1' )
   { 
    MsgA("DELETELUNCHINVIEWORDER")
    return
   }

   if ( parent.tfr == null || parent.tfr == undefined ) return

   <m:if expr='$$NOASKDEL^W4PRM'>
    DelMain()
    return
   </m:if>

   parent.tfr.location.replace("w4yesno.jsp?JB="+GetJB()+"&YES=DelMain()&NO=RestView()")
}

function CancelYesNo()
{
   if ( parent.tfr == null || parent.tfr == undefined ) return

   parent.tfr.location.replace("w4yesno.jsp?JB="+GetJB()+"&YES=CancelMain()&NO=RestView()")
}

function CancelMain()
{
 var prm='w4procord.CancelMain'
 var a=<m:serverExec expr='W $$CANCELAI^W4MENUBT' varName='PRM' varValue='prm' />

 RestMenu()
}

function ShowBot()
{
   var hrfbt=parent.bot.location.href
   hrfbt=HrefWithoutPrmS(hrfbt,"&NOFUNC")
   hrfbt=HrefWithoutPrmS(hrfbt,"&HIDEBTN")
   //alert("hrfbt="+hrfbt)
   parent.bot.location.replace(hrfbt)
}

function ShowMenu(Ns,notfr)
{
 RestUr()

 var to

 if ( Small() )
 {
  parent.location.replace("w4mnsmall.jsp?JB="+GetJB())
  return
 }

 if ( typeof Ns == 'undefined' ) { Ns="" }
 if ( typeof notfr == 'undefined' ) { notfr=false }

 var stpar
 if ( Ns.length > 0 )
  { stpar = ClWeb(ParseTxt(TxtSt(Ns),"~",2,25)) }
 else
  { stpar = "" }

 //alert("stpar="+stpar)

 //alert ("AIN="+AIN() )

 //alert ("parent.tfr="+parent.tfr.location.href )
 //alert("ur="+Ur())

 if ( AIN() )
 {
  var pptfr=parent.tfr.tfr
  //alert("ShowMenu.pptfr="+pptfr)

  if ( pptfr !== null && pptfr !== undefined )
  {
   if ( pptfr.location.href.indexOf("w4hztsf.jsp")>-1 ) 
   {
    if ( parseInt(Ur()) < 5 )
    {
     pptfr.location.reload()
     self.location.reload()
     return
    }
   
    var txt=TxtSt(Ns)
    to="w4hztsf.jsp?JB="+GetJB()+"&TXT="+escape(txt)+"&FIRST=1"
    //alert("w4procord.ShowMenu.to="+to)
    var cd=ParseTxt(txt,"~",2,2)
    if ( +IsPizza(cd) > 0 )
    {
      to="w4menu.jsp?JB="+JB()
      to=to+"&NMB=<m:out expr='$$GET^%W1PRM("NMB")' />"
      to=to+"&CDKV="+Cdkv()
      to=to+"&UR="+UrMenu()
      to=to+"&ITEMSHOW="+stpar
      to=to+"&SHID="+Ns
      //alert("to="+to)
      parent.location.replace(to)
    }
    else
    {
     parent.tfr.location.replace(to)
     parent.ord.location.reload()
     BotReload()
    }
    return
   }
  }  // -- pptfr !== null

  to="w4hzai.jsp?JB="+GetJB()+"&TXT1=STPAR0&TXT2="+CurGrAI()

  //alert("parent.href="+parent.location.href+" to="+to)

  if ( !Small() )
  {
   //alert("!Small")
   if ( parent.ord ) parent.ord.location.reload()
   if (parent.bot) parent.bot.location.replace("w4menubt.jsp?JB="+GetJB()+"&W6=<m:out expr='$$^W6ARG' />")
  }

  if (parent.tfr) parent.tfr.location.replace(to)
  return
 }  // -- AIN

 <m:if expr='$$DLVWEB^W4DLVCSR'>
  parent.location.reload()
  return
 </m:if>
 /*
 if ( notfr )
 {
   self.location.reload()
   setTimeout("ShowBot()",100)
   return
 }
*/

 to="w4menu.jsp?JB="+JB()
 to=to+"&NMB=<m:out expr='$$GET^%W1PRM("NMB")' />"
 to=to+"&CDKV="+Cdkv()
 to=to+"&UR="+UrMenu()
 to=to+"&ITEMSHOW="+stpar
 to=to+"&SHID="+Ns
 //alert("w4procord.ShowMenu.to="+to)

 parent.location.replace(to)
}

function CloseAddSrv(Ns)
{
 var prm="w4hzord.CloseAdd;"+Ns
 var a=<m:serverExec expr='N NS S NS=$$^W4PRMSRV(PRM) S SH=$$FINDSH^W4HZORD(NS) S:SH @$$^W4MAIN("TMPOP")@(SH)=0 W +SH' varName='PRM' varValue='prm' />
 //alert("w4hzord.CloseAdd: Ns="+Ns+" a="+a)
}


function SetScrY()
{
 if ( AIN() ) return

 var scry=GetScrollY(self)
 scry="w4hzord.SetScrY;"+scry
 //alert("SetScrY.scry="+scry)
 var a=<m:serverExec expr='S SCRY=$$^W4PRMSRV(SCRY) D TMPORD^W4HZORD S @TMPORD@("SCRY")=SCRY W 1' varName='SCRY' varValue='scry' />
}

