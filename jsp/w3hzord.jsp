<html>
<!-- -------------- w3hzord.jsp ------------ -->
<head>

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='S EEFROM="W3HZORD" S W3CSS("NOBODY")="" D ^%W1ARG,^W3CSS D KILL^%W1PRM("W5ORDDT")' />

<%@ include file="w3dhtml.jsp" %>

<script type="text/javascript" >
<m:exec expr="D DELROW^%W1JS,PARSE^%W1JS,LEN^%W1JS,CLRNMB^%W1JS,ASC^%W1JS,FORMAT^%W1JS" />

<%@ include file="w1procg.jsp" %>
<%@ include file="w3clrshid.jsp" %>
<%@ include file="w4soadim.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w5proc.jsp" %>

<m:if expr="$$CODE^W3PRM&'$$^W4SMALL" >
function Place(rkv) 
{ 
  if (rkv==='Cd') {return 0;}
  if (rkv==='Mh') {return 2;}
  if (rkv==='Qn') {return 3;}
  return -1;
}
</m:if>

<m:if expr="'$$CODE^W3PRM!$$^W4SMALL" >
function Place(rkv) 
{ 
  if (rkv==='Mh') {return 1;}
  if (rkv==='Qn') {return 2;}
  return -1;
}
</m:if>

function TableHistory() // -- Find table history
{
 PutHrf("HREFLS-S",HrefWithoutFirst(parent))
 SaveTmpOrd()

 <m:if expr='$$^W4POSMSK(+$$GETP^%W1PRM("NMB"))'>
 var to="w4posmskhist.jsp?JB="+GetJB()
 parent.location.replace(to)
 return
 </m:if>

 var to="w4fnd.jsp?JB="+GetJB()+"&VP=FNDORD&VZ=HISTDATE&FIRST=1"
 parent.location.replace(to)
}

function GetTblOrd()
{
 return GetId("TblOrd")
}

function ClearContent()
{
  var yes=confirm(Txt4Msg("AREYOUSURE"))
  if ( yes )
  {
    var prm="w3hzord.ClearContent"
    var a=<m:serverExec expr='W $$CLRCONT^W3HZORD' varName='PRM' varValue='prm' />
    var hrf=parent.location.href
    parent.location.replace(hrf)
  }
}

function Sum() {
   var sum=TotOrd()
   var sumd=TotOrd('D')
   var dms=Dms(sum)
   var dsc=Discount(sumd)
   //alert("Sum: sum="+sum+" sumd="+sumd+" dms="+dms+"  dsc="+dsc)

   sum=+sum+(+dms)-dsc;
   //alert("Sum: sum2="+sum)

   return sum;
 }

function TotOrd(param)
{
  if ( typeof param == 'undefined' ) param=""
  var prm="w4hzord.Tot;"+param
  var tot=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$TOTORD^W4GETSUM(JB,PRM)' varName='PRM' varValue='prm' />
  return tot
}

function Dms(sum)
{
 if ( +sum == 0 ) return 0
 var prm="w3hzord.Dms"
 //var dms=<m:serverExec expr='S SEFROM="W3HZORD" W +$$DMSH^W4GETSUM(JB)' varName="PRM" varValue="prm" />
 var dms=<m:serverExec expr='S SEFROM="W3HZORD" W +$$DMSH^W3HZMST(JB)' varName="PRM" varValue="prm" />
 dms=Trim(dms) 
 return dms
}

function Discount(sum)
{
 var prm="w3hzord.Discount"
 var disc=<m:serverExec expr='W $$HNH^W4GETSUM(JB)' varName='PRM' varValue='prm' />
 return disc

 /*
 if (sum === undefined) return 0;
 var prm="w3hzord.Discount"
 var ahuz=<m:serverExec expr='W +$$AHUZ^W3MENUBT' varName='PRM' varValue='prm' />
 ahuz=Trim(ahuz)
 //alert("ahuz="+ahuz)
 if (isNaN(ahuz)) return 0

 if (ahuz=="")
 {
  var disc=<m:serverExec expr='W +$$HNH^W3HZMST(JB)' varName='PRM' varValue='prm' />
  return disc
 } 

 return (ahuz*sum*.01)
 */
}

function Click(Id)
{
 document.getElementById(Id).select();
}

function OnClickPrMam()
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&LMAM")
 var prmam=document.getElementsByName("prmam")
 var prm="OnClickPrMam"

 if ( prmam[0].checked )
 { 
   hrf=hrf+"&LMAM=0"
   var a=<m:serverExec expr='D PUT^%W1PRM("LMAM",0) W 1' varName='PRM' varValue='prm' />
   self.location.replace(hrf)
   parent.mnp.location.reload()
   return
 }

 if ( prmam[1].checked )
 { 
   var prm="OnClickPrMam"
   var a=<m:serverExec expr='D PUT^%W1PRM("LMAM",1) W 1' varName='PRM' varValue='prm' />
   self.location.replace(hrf)
   parent.mnp.location.reload()
   return
 }
}

function BotSet(Vl,ID)
{
 var frbot=parent.bot
 if (frbot===null) return
 if (frbot===undefined) return

 var frbotid=frbot.document.getElementById(ID)
 if (frbotid===null) return
 if (frbotid===undefined) return
 Vl=Vl+""
 frbotid.value=Fmt(Vl,2)
 
 if ( ID == "idsum" )
 {
  var prm="w3hzord.BotSet;"+Vl
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^W3HZMST(JB,"TSHL",PRM) W 1' varName='PRM' varValue='prm' />
 }
}

function DmsVis(frbot,totord,dms)
{
  var tddmsh=GetId("tddmsh",frbot)

  if (tddmsh !== null && tddmsh !== undefined )
  {
   if ( +totord  == 0 || +dms == 0 )
   {
    tddmsh.style.visibility="hidden"
   }
   else
   {
    tddmsh.style.visibility="visible"
    tddmsh.value=Format(dms,2)
   }
  }
}

function ShowSum()
{
  console.log("w3hzord.ShowSum")

  var t=GetTblOrd()
  if (t === null) {return ;}
  if (t === undefined) {return ;}
  //if (t.rows.length<2) {return;}

  var ahmam=+'<m:out expr='+$$GETP^%W1PRM("AHMAM")' />'

  var totord=TotOrd();
  var sumd=TotOrd('D');
  //alert("ShowSum: totord="+totord)

  var dms=Dms(totord);

  var discount=Discount(sumd);

  //alert("ShowSum: Small="+Small()+"  dms="+dms+"  discount="+discount+" totord="+totord)
  if ( Small() )
  {
    SetSum("idtotord",totord)
    SetSum("iddlvpay",dms)
    SetSum("idsum",+totord+(+dms))
    return
  }

  var frbot=parent.bot
  if (frbot===null) return;
  if (frbot===undefined) return;

  var toel=frbot.document.getElementById("idtotord")
  if (toel == null || toel == undefined)
  {
   toel=frbot.document.getElementById("idtotal")
  }

  var tosum=frbot.document.getElementById("idsum")

  //alert("totord="+totord)
  var bftax=Format(totord*100/(100+(+ahmam)),2)
  var lmam=<m:out expr='+$$LMAM^W4PRM' />

  if ( lmam !== 0 )
  {
   dms=Format(dms*100/(100+(+ahmam)),2)
   discount=Format(discount*100/(100+(+ahmam)),2)
   //var mam=Fmt(bftax*ahmam*.01,2)
   var mam=Fmt((bftax-discount+(+dms))*ahmam*.01,2)
   var sum=Fmt((bftax-discount+(+dms))*(100+ahmam)*.01,2)

   console.log("bftax="+bftax+" discont="+discount+" dms="+dms+" sum="+sum)
   BotSet(bftax,'idbftax') ;
   BotSet(mam,'idtax') ;
   BotSet(dms,'iddlvpay') ;
   BotSet(discount,'iddiscont') ;
   BotSet(sum,'idsum') ;
  }
  
  if ( lmam == 0 )
  {
   BotSet(totord,'idtotord') ;
   BotSet(totord,'idtotal') ;
   BotSet(dms,'iddmsh') ;
   BotSet(dms,'iddlvpay') ;
   //alert("discount="+discount)
   BotSet(discount,'iddiscont') ;
   //alert("sum="+Sum())
   var sum=+totord+(+dms)-discount
   //alert("sum="+sum)
   BotSet(sum,'idsum') ;
   DmsVis(frbot,totord,dms)
  }
  
  if (tosum !==null && tosum !==undefined)
   {
    /*
     BotSet(dms,'iddmsh') ;
     BotSet(discount,'iddiscont') ;
     //BotSet(Sum(),'idsum')
     var sum=+totord+(+dms)-discount
     //alert("sum="+sum)
     BotSet(sum,'idsum') ;
     DmsVis(frbot,totord,dms)
   */
     var avmsdel=GetId("idavmsd",parent.bot)
     if (avmsdel !== null && avmsdel !== undefined )
     {
      soad=GetSoad()
      if ( +soad > 0 )
      { 
       //var avmsd=(sum-dms)/soad
       var avmsd=sum/soad
       avmsd=Format(avmsd,2)
       BotSet(avmsd,'idavmsd') ;
      }
     }

     <m:if expr='$$DELIS^W4PRM'>
      var prm="w3hzord.ShowSum-mhlmtk"
      var a=<m:serverExec expr='W $$TOTQN^W3HZMST(JB,"","",1)_"~"_$$TOTQN^W3HZMST(JB,"","",2)_"~"_$$SOAD^W3HZMST(JB)' varName='PRM' varValue='prm' />
      console.log("w3hzord.ShowSum.a="+a)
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
}

function SetSum(Id,sum)
{ 
  var el=GetId(Id)
  if ( el == null || el == undefined ) return
  el.innerHTML=Fmt(+sum,2)
} 

function Lv(ns)
{
  var t=GetTblOrd()
  if (t == null || t == undefined ) return -1
  if (isNaN(ns)) return -1
  if ( ns+1 >t.rows.length) return -1
  var st=t.rows[ns].id;
  var lv=st.substring(2,3)
  return lv
}

function NsSt(ns)
{
  var t=GetTblOrd()
  if (t == null || t == undefined ) return -1
  if (isNaN(ns)) return -1
  if ( ns+1 >t.rows.length) return -1
  var st=t.rows[ns].id;
  var nsst=st.substring(3)
  return nsst
}

function AskDel(Tbl,Ns)
{
  var del=true
  <m:if expr='+$G(@$$^W4PRM@("NOASKDEL"))=0'>
  del=confirm(Txt4Msg("DELETEITEMFROMORDER"))
  </m:if>

  if (del)
  {
    var prm="w3hzord.AskDel;"+Ns
    //alert("prm="+prm)
    var nomod=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$NOMOD^W3HZORD(PRM)' varName='PRM' varValue='prm' />
    //alert("nomod="+nomod)
    nomod=Trim(nomod)
    if ( nomod == '1' )
    {
     CopyItem(Tbl,Ns,'1')
     return
    }

    DelRowOrd(Tbl,Ns)
  }          
}

function OnKeyUp(ev,el)
{
 var cd=ev.keyCode
 if ( !cd ) cd=ev.which
 var inp=GetId("itemcode",parent.bot)
 if ( cd == 13 && inp !== null && inp !== undefined ) inp.focus()
}

function Change(Tbl,Ns,Vl,ev,el)
 {
  var t,i,sh ;
  var sh=Ns.substr(3)
  t=document.getElementById(Tbl);

  var Nst=document.getElementById(Ns).rowIndex;

  var cm=Vl
  //alert(Asc(cm)) 
 
  if (cm == 0)
  {
   AskDel(Tbl,Ns)
   return
  }

  if (+cm == 0 || isNaN(cm))
   { alert("Wrong !");
     var ta=document.getElementById("QNID"+Nst);
     ta.select();
     return;
   } 

  var plc=Place('Qn')
  //alert("plc="+plc)
  t.rows[Nst].cells[plc].value=cm;

  var sumel=GetId("sum"+sh) 
  //alert("sumel="+sumel)
  var disc=0

  if ( sumel !== null && sumel !== undefined )
  {
    var mh=GetNumHTML("mh"+sh)
    disc=GetVl("disc"+sh)
    //alert("cm="+cm+" mh="+mh+"  disc="+disc)  
    sumel.innerHTML=Format(cm*mh*(100-disc)*.01,2)
  }

  if (Nst<(t.rows.length-1)) 
   {
    i=Nst+1;
    var cd,iht,rest,cm1,mht,cmt

    while (Lv(i)>0) 
     {
      iht=t.rows[i].cells[plc].innerHTML;
      //alert("iht="+iht)
      if (iht!=="" && iht!=="&nbsp;" && iht!=="&NBSP;")
        {
         rest="";
         if (iht.indexOf("*")>-1)
           {rest=Parse(iht,"*",2,2); }

         cm1=cm;
         if (+cm1 >1 || +cm1 < 0 )
          {
            if (rest.length>0) {cm1=cm1+"*"+rest;}
            else {cm1=cm1+"*"+iht;}
          } 
          else if (rest.length>0) {cm1=rest}
          else  { cm1=iht;}

         t.rows[i].cells[plc].innerHTML=cm1;

         nsst=NsSt(i)
         if ( !isNaN(nsst) )
         {
          if ( nsst > 0 )
          {
           sumel=GetId("sum"+nsst)
           if ( sumel !==null && sumel !== undefined )
           { 
            mht=GetNumHTML("mh"+nsst)+""
            mht1=GetHTML("mh"+nsst)+""
            disc1=disc
            if ( mht.indexOf("*") > -1 ) disc1=0 
            cmt=cm1
            if ( cmt.indexOf("*")>-1 ) cmt=ParseTxt(cm1,"*",1,1)*ParseTxt(cm1,"*",2,2)
            sumel.innerHTML=Format(+cmt*+mht*(100-disc1)*.01,2)
           } 
          }
         }
        } 

       if ( i === (t.rows.length - 1) ) { break; }
       i++;
     } // - while
   } // if (Nst
    

  var Nst1=Ns+"~"+cm;
  //alert ("Change: Nst1="+Nst1)
  var a=<m:serverExec expr='S SEFROM="W3HZORD" D CHANGE^W3HZORD(NST) W 1' varName="NST" varValue="Nst1" /> ;
 
  ShowSum()

  if ( el !== null && el !== undefined )
  {
   var inp=GetId("itemcode",parent.bot)
   if ( inp !== null && inp !== undefined )
   {
    var cd=ev.keyCode
    if ( !cd ) cd=ev.which
    if ( cd == 13 && inp !== null && inp !== undefined ) inp.focus()
   }
  } 
 }

function ChangeDisc(Tbl,Ns,disc)
{
  var t,i,sh,cmt,disc1,mht

  var sh=Ns.substr(3)
  t=document.getElementById(Tbl);

  var Nst=document.getElementById(Ns).rowIndex;

  var cm=GetVl("QNID"+sh)

  var sumel=GetId("sum"+sh) 
  //alert("sumel="+sumel)

  if ( sumel !== null && sumel !== undefined )
  {
    var mh=GetNumHTML("mh"+sh)
    //alert("cm="+cm+" mh="+mh+"  disc="+disc)  
    sumel.innerHTML=Format(cm*mh*(100-disc)*.01,2)
  }

  if (Nst<(t.rows.length-1)) 
   {
    i=Nst+1;
    var cd,iht,rest,cm1,mht,cmt

    while (Lv(i)>0) 
    {
      iht=t.rows[i].cells[Place('Qn')].innerHTML;
      nsst=NsSt(i)
      if ( !isNaN(nsst) )
      {
       if ( nsst > 0 )
       {
        sumel=GetId("sum"+nsst)
        if ( sumel !==null && sumel !== undefined )
        { 
         mht=GetNumHTML("mh"+nsst)+""
         mht1=GetHTML("mh"+nsst)+""
         cmt=iht 
         disc1=disc
         if ( mht1.indexOf("*") > -1 ) disc1=0 
         if ( iht.indexOf("*")>-1 ) cmt=ParseTxt(iht,"*",1,1)*ParseTxt(iht,"*",2,2)
         sumel.innerHTML=Format(+cmt*+mht*(100-disc1)*.01,2)
        } 
       }
      } // -- isNaN
     if ( i === (t.rows.length - 1) ) { break; }
     i++;
    } // - while
   } // if (Nst
    
  var Nst1=sh+"~"+disc;
  var a=<m:serverExec expr='S SEFROM="W3HZORD" D CHANGEDISC^W3HZORD(NST) W 1' varName="NST" varValue="Nst1" /> ;

  ShowSum()
 }


function CopyItem(Tbl,Ns,del)
{
 if ( typeof del =='undefined' ) del='0'

 var multy=true
 if ( del == '0' )
 { 
  multy=confirm(Txt4Msg("COPYITEMFROMORDER"))
 } 

 if (multy)
 {
   prm="w3hzord.CopyItem;"+Ns+";1;"+del

   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$MULTYROW^W4HZORD(PRM)' varName="PRM" varValue="prm" />
a=Trim(a)
   //alert("w3hzord.CopyItem: a="+a)                                                                                     
   if ( a=='1' ) setCookie("ORDDOWN"+GetJB(),'1',1)

   if ( a !== '1' )
   {
    var er=ParseTxt(a,";",2,2) 
    MsgA(er)
    return
   }

   self.location.reload()
 }
}

function GetScrY()
{
   var scrY=getCookie("SYIS<m:out expr='$G(JB)' />")
   setCookie("SYIS<m:out expr='$G(JB)' />",'',0)
   if (scrY==null) scrY=0;
   if (scrY==undefined) scrY=0;
   if (scrY=="") scrY=0;
   return scrY;
}

function ShowOrd(prm)
{
 if ( typeof prm == 'undefined' ) prm=""
 var hrf="w3hzord.jsp?JB=<m:out expr='+$G(JB)' />&W6=<m:out expr='$$^W6ARG' />"
 var to=hrf+prm
 //alert("w3hzord: ShowOrd:to="+to)
 self.location.replace(to)
}


function DelRowOrd(Tbl,Ns)
{
   ClearSHID()

   //alert("Tbl="+Tbl+"  Ns="+Ns)
   var t=GetTblOrd()
   Nst=document.getElementById(Ns).rowIndex;
   if (Nst >= t.rows.length)
     { Nst=t.rows.length-1; }
   Nst=Nst+"";
   var lastln=0
   if ( Nst===t.rows.length-1) { lastln=1;}
   //alert("Nst="+Nst)
   var a=<m:serverExec expr='S SEFROM="W3HZORD" D DELROW^W3HZORD(NS) W 1' varName='NS' varValue='Ns' />;

   var scrY=GetScrY()

   var to="w3mnp.jsp?JB=<m:out expr="$G(JB)" />&MSD=<m:out expr='$$GET^%W1PRM("MSD")'/>"
   to=to+"&CODE=<m:out expr='$$GET^%W1PRM("CODE")' />&CDKV=<m:out expr='$$GET^%W1PRM("CDKV")' />&SHID=&SCRY="+scrY+"&PR800=<m:out expr='$$GET^%W1PRM("PR800")' />&ITEMSHOW="

   var frmnp=parent.mnp
   if ( frmnp !== null && frmnp !== undefined )
   {
    frmnp.location.replace(to)
   }

   ShowOrd()
} 

function SignEditColor(t,Nst)
{
 var i,j;
 for (j=0 ; j< t.rows[Nst].cells.length ; j++)
 {
  t.rows[Nst].cells[j].style.backgroundColor="yellow"
 }
 //alert("Nst="+Nst+"  t="+t)
 for ( i= Nst+1 ; i< t.rows.length ; i++ ) 
 {
  if (Lv(i) < 1 ) break;
  for (j=0 ; j< t.rows[Nst].cells.length ; j++)
  {
   t.rows[i].cells[j].style.backgroundColor="yellow"
  }

 }
}

function EditRowOrd(Ns,sh,nmb)
{
 var prm="w3hzord.EditRowOrd;"+sh
 var stpar=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4CLWTXT($P($G(@$$^W4TMPORD@(+PRM)),"~",2,25))' varName='PRM' varValue='prm' />
 stpar=Trim(stpar)
 //alert("stpar="+stpar)

 <m:if expr='$L($G(%ARG("SHID")))' >
   return;
 </m:if>

 if ( W6() )
 {
  setCookie("CURED"+GetJB(),sh,1)
  var cd=ParseTxt(stpar,"~",1,1)
  cd=ParseTxt(cd,"%",1,1)
  //alert("cd="+cd)
  if ( Tsf(cd) )
  {
   var to="w6edit.jsp?JB="+GetJB()+"&STPAR=0~"+stpar+"&SHID="+Ns
   //alert("to="+to)
   parent.location.replace(to)
   return 
  }

   var to="w6hzprt.jsp?JB="+GetJB()+"&W6=1&ITEMSHOW="+stpar+"&SHID="+Ns
   //alert("to="+to)
   var hg=90 
   if ( screen.availHeight > screen.availWidth ) hg=50
   CallIfr(to,"ifr",self,10,"50%",hg+"%","25%","5%",1)
   return
 }

 if ( Small() )
 {
  setCookie("CURED"+GetJB(),sh,1)
  var to="w3hztsf.jsp?JB="+GetJB()
  to=to+"&TXT=0~"+stpar+"&SHID="+Ns+"&FIRST=1"
  self.location.replace(to)
  return 
 }

 var t=GetTblOrd() ;
 var Nst=document.getElementById(Ns).rowIndex;
 //alert("t="+t+"  Ns="+Ns+" Nst="+Nst+" ln="+t.rows.length+" lv="+Lv(Nst))
 
 var to="w3mnp.jsp?JB=<m:out expr='$G(JB)' />"
 to=to+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />"
 to=to+"&CODE=<m:out expr='$$GET^%W1PRM("CODE")' />"
 to=to+"&CDKV=<m:out expr='$$GET^%W1PRM("CDKV")' />"
 to=to+"&PR800=<m:out expr='+$$GET^%W1PRM("PR800")' />"
 to=to+"&ITEMSHOW="+stpar
 to=to+"&SHID="+Ns
 
 //alert("w3hzord: EditRowOrd: to="+to)
 var frmnp = parent.mnp
 if ( frmnp !== null && frmnp !== undefined )
 {
  parent.mnp.location.replace(to)
 }

 var prm=GetScrollY(self)+""

 a=<m:serverExec expr='S ^[$$^W3MAIN]TMPORD(JB,"SCRY")=+PRM W +PRM' varName='PRM' varValue='prm' />;
 ShowOrd('&SHID='+Ns)
}

function MvLn()
{
  var prm="w3hzord.MvLn"
  var a=<m:serverExec expr='N A S A=$$GETP^%W1PRM("MVLN") S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  a=Trim(a)
  if ( a == "<PUSTO>" ) a=""
  return a
}

function MoveLine(Ns)
{
  var sh=document.getElementById(Ns).rowIndex;
  if ( isNaN(sh) ) return
  if ( sh<1) return

  var mvln=MvLn()
  if ( mvln == "" ) pr="0"
  else ( pr = "1" )

  var t=GetTblOrd()
  if ( sh > t.rows.length - 1 ) return

  var i,j
  if ( pr == '0' )
  { 
   for ( i = sh ; i < t.rows.length ; i++ ) 
   {
     if ( i>sh && Lv(i) == 0 ) break  ;
     for ( j=0 ; j < t.rows[i].cells.length ; j++ )
     {
      t.rows[i].cells[j].style.backgroundColor="lightgreen"
     }
   }

   var prm="w3hzord.MoveLine;"+Ns
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("MVLN",PRM) W 1' varName='PRM' varValue='prm' />

   var to="w4mvline.jsp?JB="+GetJB()+"&FIRST=1"
   //alert("to="+to)

   var hrf=HrefWithoutFirst(parent.mnp)
   PutHrf("HRFORD",hrf)

   parent.mnp.location.replace(to)
   return
  } // --------------------  end pr='0'

  if ( pr == '1' )
  { 
   var prm="w3hzord.MoveLine-1;"+Ns+";"+mvln
   //alert("prm="+prm)
   var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SWAP^W4MVLINE(PRM)' varName='PRM' varValue='prm' />
   //alert("a="+a)

   BackHref("HRFORD",parent.mnp)

   var hrf=HrefWithoutFirst(self)
   hrf=hrf+"&AFTMV=1"

   self.location.replace(hrf)
  } 
}

function TerminateOrd(rl,jb)
{
 if ( !Small() )
 {
  var wn=parent.location.replace(PayPage()+'?JB='+jb);
 }
}

function TermOrd()
{
  var to="w5user.jsp?JB="+GetJB()
  self.location.replace(to)
}

function ShowPizuim(ord)
{
  var hrf=self.location.href
  PutHrf("HREF-S",hrf)
  var to0="w4pizuim"
  <m:if expr='$$DLVWEB^W4DLVCSR'>
  to0="w3pizuim"
  </m:if>

  var to=to0+".jsp?JB="+GetJB()+"&ORD="+ord+"&MIMUSH=1"

  self.location.replace(to)
} 

function OnLoad()
{
 var down=getCookie("ORDDOWN"+GetJB()) 
 if ( down !== null && down !== undefined )
 {
  if ( down == '1' ) 
  {
    var dv=GetId("divord")
    if ( dv !== null && dv !== undefined ) dv.scrollTo(1,10000)
  }
 }

 var cur=getCookie("CURED"+GetJB()) 
 if ( cur !== null && cur !== undefined )
 {
  var el=GetId("tdnm"+cur)
  if ( el !== null && el !== undefined )
  { 
   el.style.border="2px brown solid"
  }
  setCookie("CURED"+GetJB(),"",0) 
 }

 var t=GetTblOrd() 

 <m:if expr='$G(%ARG("AFTMV"))'>
 var i,Ns,qnid

 for ( i=1 ; i < t.rows.length ; i++ )
 {
  Ns=NsSt(i)
  qnel=GetId("QNID"+Ns)
  if ( qnel !== null && qnel !== undefined )
  {
   qnel.style.visibility="visible"
  }

 }
 </m:if>

 setCookie("ORDDOWN"+GetJB(),"",0)

 setCookie("MVC"+GetJB(),0,0)

 ShowSum()

 var frbot=parent.bot
 if ( frbot == null || frbot == undefined ) return

 var it=GetId("itemcode",frbot)
 if ( it !== null && it !== undefined)
 {
   it.select()
   it.focus()
 }

 var misc=GetId("misc",frbot)
 if ( misc !== null && misc !== undefined )
 {
  if ( t.rows.length > 1 ) misc.style.visibility="visible"
  else { misc.style.visibility="hidden" }
 }

 <m:if expr='$$DLVMOUSE^W4PRM'>
 if ( t.rows.length == 2 )
 {
  frbot.location.reload()
 }

 <m:if expr='$$^W4MSD($$GETP^%W1PRM("NMB"))&($$DEFSD^W4HZTFR="")&($$SOAD^W3HZMST(JB)="")&(+$$^W6=0)&(+$$^W4ZAG=0)'>
  Soadim()
 </m:if>

 </m:if>

 var fvw=getCookie("BIGORDTIME"+GetJB())
 if ( fvw == '1' )
 {
   setCookie("BIGORDTIME"+GetJB(),"",0)
   <m:if expr='$$SHOWTIME^W4PRM' >
   var ordtime='<m:out expr='$$DAT^W3HZMST(JB)_" "_$$SHAA^W3HZMST(JB)' />'
   MsgI("BIGORDTIME",ordtime,"font-size:32pt;background-color:<m:out expr='$TR($$FNFG^W4CSS,"#","")' />;color:<m:out expr='$TR($$FNBG^W4CSS,"#","")' />;line-height:50px",500,300,"",150,0)
   </m:if>
 }
}


</script>
</head>

<body class="bodybgord noselect" onLoad="OnLoad()"
 <m:if expr='+$$ONLINE^W4DLVCSR=0&(+$$^W6=0)'>
  style="width:96%;height:96%;<m:out expr='$$GRAD^W3CSM("#E0CFB5","#FFFFFF")' />"
 </m:if>

 <m:if expr='+$$ONLINE^W4DLVCSR=0&(+$$^W6)'>
  style="width:96%;height:100%;<m:out expr='$$BG^W4BGBODY' />;overflow:hidden"
 </m:if>
>

<m:exec expr='S EEFROM="W3HZORD" D ^W3HZORD($G(TXT)) K TXT' />

<iframe name="cwindow" id="ifr" name="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" name="ifr" class="ifr"></iframe>

</m:session>
</body>
</html>

































































































































































































































































































































































































