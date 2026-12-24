<%@ include file="w1prcg.jsp" %>

var msgwin
function Browser()
 {
   var b=navigator.appName;
   if (b.indexOf("Explorer")>-1) {return "IE";}
   return "NS";
 }

function DisableTag(win,Tag,dis)
{
  var i
  var arr=win.document.getElementsByTagName(Tag)
  for ( i = 0 ; i< arr.length ; i++ )
  {
    arr[i].disabled=dis
  }
}

function ParentParent()
{
 if ( parent.parent == null || parent.parent == undefined ) return false
 if ( parent.parent.location.href == parent.location.href ) return false 
 return true
}

function ParentParentHide()
{
 var pp=parent.parent
 if ( ParentParent() && typeof pp.ifrHide == 'function' ) return true
 return false
}

function ClickItemCard()
{
  var to="w4cardit.jsp?JB="+GetJB()+"&FIRST=1"
  <m:if expr='$$SUPER^W3PRM'>
   PutHrf("HRFB-S",HrefWithoutFirst())
   to="w4mlprt.jsp?JB="+GetJB()+"&FIRST=1"
  </m:if>

  CallIfr(to,"ifr",self,10,"94%","94%","3%","3%")
}

function BOCustCard()
{
  var to="w4custtb.jsp?JB="+GetJB()+"&FIRST=1"
  CallIfr(to,"ifr",self,10,"94%","94%","3%","3%")
}

function BOMisc()
{
 <m:if expr='+$$NEWMENU^W4PRM=0'>
 var hrf=HrefWithoutFirst(self,"&NEW=1")
 PutHrf("HRFBACK-S",hrf)
</m:if>

 self.location.replace("w4opt.jsp?JB="+GetJB()+"&SOPT=POPBO&FIRST=1")
}

function PhoneBook()
{
 PutHrf("HRFSPV-S",HrefWithoutFirst(self))
 self.location.replace("w4spv.jsp?JB="+GetJB()+"&GLOB=TEL&FIRST=1")
}

function SmallOrd()
{
 var prm="w1procg.SmallOrd"
 var a=<m:serverExec expr='W +$$ORDSMALL^W4MENU' varName='PRM' varValue='prm' />
 a=Trim(a)
 if ( a== '1' ) return true
 return false
}

function ProcDelay()
{
 //Sleep(.1)
}

function Delay()
{
 //Sleep(".2")
}

function InvH(Txt)
{
  var txt=<m:serverExec expr='S A=$$INVH^%L1FRM(TXT) S:A="" A="<PUSTO>" W A' varName="TXT" varValue="Txt" />
  txt=Trim(txt)
  if ( txt == '<PUSTO>' ) txt=""
  return txt
}

function U2R(TXT)
 {
  var prr=0; 
  var M1="A,B,V,G,D,E,J,Z,I,\!I,K,L,M,N,O,P,R,S,T,U,F,H,C,\!04,\!06,\!S,\!T,Y,\!M,\!E,\!U,\!A";
  M1=M1+",a,b,v,g,d,e,j,z,i,\!i,k,l,m,n,o,p,r,s,t,u,f,h,c,\!4,\!6,\!s,\!t,y,\!m,\!e,\!u,\!a";
  var ou="";
  for (var i=0; i< TXT.length ; i++)
    {
      smb=TXT.charCodeAt(i);
      if (smb>1039 && smb<1104)
       {
        smb1="";
        if (prr==-1) smb1="\!%";
        prr=1;
        smb1=smb1+ParseTxt(M1,",",smb-1039,smb-1039);
       }

      else if (smb>64 && smb <123 )
       {
         smb1=""  ;
         if (prr===1)
           {smb1="\!%";}
         smb1=smb1+String.fromCharCode(smb);
         prr=-1;
        }

      else { smb1=String.fromCharCode(smb) }

       ou=ou+smb1;
     }
     return ou;
 }


function ClrVlN(ID,win)
{
 if (typeof win == 'undefined' ) win=self
 if (win == undefined || win == null ) win=self
 if (win == '' ) win=self

 return ClearNum(GetVl(ID,win))
}

function GetMouseXY(e)
{
 var IE = document.all?true:false;

 var tempX = 0;
 var tempY = 0;

 if (IE) { // grab the x-y pos.s if browser is IE
  tempX = event.clientX + document.body.scrollLeft;
  tempY = event.clientY + document.body.scrollTop;
 }
 else {  // grab the x-y pos.s if browser is NS
  tempX = e.pageX;
  tempY = e.pageY;
  }
 return tempX+";"+tempY
} 

function Stam() {}

function Select(ID)
{
 var el=document.getElementById(ID);
 if (el===null || el===undefined) return;
 el.select();
}

function Focus(ID)
{
 var el=document.getElementById(ID);
 if (el===null || el===undefined) return;
 el.focus();
}

function GetSelTxt()
{
    var txt = '';
     if (window.getSelection)
    {
        txt = window.getSelection();
             }
    else if (document.getSelection)
    {
        txt = document.getSelection();
            }
    else if (document.selection)
    {
        txt = document.selection.createRange().text;
            }
    return txt
    //else return;
    //document.aform.selectedtext.value =  txt;
}

function SaveTmpOrd()
{
  var prm="w1procg.SaveTmpOrd"
  var a=<m:serverExec expr='D SAVE^W4TMPORD W 1' varName='PRM' varValue='prm' />
}

function SaveTmpOrd1()
{
  var prm="w1procg.SaveTmpOrd"
  var a=<m:serverExec expr='D SAVE1^W4TMPORD W 1' varName='PRM' varValue='prm' />
}

function RestTmpOrd()
{
  var prm="w1procg.RestTmpOrd"
  var a=<m:serverExec expr='D REST^W4TMPORD W 1' varName='PRM' varValue='prm' />
}

function SaveTmpOrdC()
{
  var prm="w1procg.SaveTmpOrdC"
  var a=<m:serverExec expr='D SAVEC^W4TMPORD W 1' varName='PRM' varValue='prm' />
}

function SetCurMenu(menu,cur) 
{
 var prm="w1procg.SetCurMenu;"+menu+";"+cur
 //console.log("SetCurMenu.prm="+prm)
 var a=<m:serverExec expr='N MENU,CUR S MENU=$P(PRM,";",2),CUR=$P(PRM,";",3) S @$$^W4MAIN("TMPCURMENU")@(MENU)=CUR W 1' varName='PRM' varValue='prm' />
 //console.log("SetCurMenu.a="+a)
 SaveScrollY(self,"MENU"+menu)
}

var oldtrnewmenu=null
var oldtrnewmenubgcolor

function SetCurNewMenu(el,menu,cur) 
{
 if ( oldtrnewmenu ) {
  oldtrnewmenu.style.backgroundColor=oldtrnewmenubgcolor
 }

 var tr=el.parentNode
 oldtrnewmenubgcolor=tr.style.backgroundColor

 tr.style.backgroundColor="lightyellow"
 oldtrnewmenu=tr
 var prm="w1procg.SetCurMenu;"+menu+";"+cur
 //alert("SetCurMenu.prm="+prm)
 var a=<m:serverExec expr='N MENU,CUR S MENU=$P(PRM,";",2),CUR=$P(PRM,";",3) S:$L(MENU) @$$^W4MAIN("TMPCURMENU")@(MENU)=CUR W 1' varName='PRM' varValue='prm' />
 SaveScrollY(self,"MENU"+menu)
}


function OnMouseOverMenu(el) 
{
 el.style.color="<m:out expr='$$OVERMENU^W4GETCLR' />"
 //el.style.textDecoration="underline" 
}

function OnMouseOutMenu(el) 
{
 el.style.color="<m:out expr='$$OUTMENU^W4GETCLR' />" 
 //el.style.textDecoration="none" 
}

function SetBorder(CID,Clr)
{
 if ( typeof Clr == 'undefined' ) Clr=''
 var vl=getCookie(CID+GetJB())
 //alert("vl="+vl)
 if ( vl == null || vl == undefined ) return
 var el=GetId(vl)
 if ( el == null || el == undefined ) return
 if ( Clr == '' ) { el.style.border='' ; return }
 el.style.border=Clr+" solid 2px"
}

function CurrentBorder(el) 
{
 if ( typeof el == 'null' || typeof el == 'undefined' ) return
 if ( el == null || el == undefined ) return

 if ( w1procgoldel !== null && w1procgoldel !== undefined )
  { w1procgoldel.style.border="" }

 el.style.border="solid 2px brown"
 w1procgoldel=el
}

function CopyPutHrf(HRF1,HRF2)
{
  var prm="w1procg.CopyPutHrf;"+HRF1+";"+HRF2
  //alert("CopyPutHrf:"+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N HRF1,HRF2 S HRF1=$P(PRM,";"),HRF2=$P(PRM,";",2) D PUT^%W1PRM(HRF2,$$GET^%W1PRM(HRF1)) W 1' varName='PRM' varValue='prm' />
}

function PutVar(NAME,VAR)
{ 
  var prm="w1procg.PutVar;"+NAME+";"+VAR
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N NAME,VAR S NAME=$P(PRM,";""),VAR=$P(PRM,";",2) D PUT^%W1PRM(NAME,VAR) W 1' varName='PRM' varValue='prm' />
}

function PayPage()
{
 var hrf=self.location.href
 var mainpage=MainPage()
 if ( hrf.indexOf(":8") > -1 )
  {
   if ( !Small() ) { return "w3ordvw.jsp" }
   return  "w5ordvw.jsp" 
  }

 if ( !Small() )
 {
  return "https://"+MainPage()+"w3ordvw.jsp"
 }
 if ( Small() )
 {
  return "https://"+MainPage()+"w5ordvw.jsp"
 }
}

function CrTblPrm(Tbl,nomcell,pr)
{
   if ( typeof nomcell == 'undefined' ) nomcell = 1
   if ( typeof pr == 'undefined' ) pr = '0'
   var i,inner,idinner,vl,prm
   prm="";
   for ( i=0 ; i<Tbl.rows.length; i++)
    {
      inner=Tbl.rows[i].cells[nomcell].innerHTML
      //alert("i="+i+"  nomcell="+nomcell)
      var idinner=IdInner(inner)
      if ( idinner.indexOf("IDdd" )>-1 )
       { idinner= ParseTxt(idinner,"IDdd",1,1)
          vl = Dat( idinner )
       }
      else if ( idinner.indexOf("hr" )>-1 )
       { idinner= ParseTxt(idinner,"hr",1,1) 
         vl = Time( idinner )
       }
      else
        { vl=GetVl(idinner) }

      if ( idinner !== "")
      {
        //alert("inner="+inner+"  idinner="+idinner+"  vl="+vl)
        if ( pr == "0" )
        {
         prm=prm+idinner+"="+ClWeb(U2L(vl))+";"
        } 
        else
        {
         prm=prm+idinner+"="+vl+";"
        } 
      }
     }
   return prm
 }

function IdInner(inner)
{
 var idinner=ParseTxt(inner,"id=",2,2)
 if (idinner.substr(0,1) =='\"')
  {
   idinner=ParseTxt(idinner,'\"',2,2)
  }
 idinner=ParseTxt(idinner,' ',1,1)
 return idinner
}

function SetNmb(Nmb)
{
 var prm='w1procg.SetNmb;'+Nmb
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("NMB",PRM) W 1' varName='PRM' varValue='prm' />
}

function OnClickDirMenu(sh)
{
 hrf=HrefWithoutFirst(self)
 hrf=ParseTxt(hrf,"&OPENMENU=",1,1)+"&OPENMENU="+sh
 //if ( hrf.indexOf("http://") < 0 ) hrf="http://"+hrf
 //alert("hrf="+hrf)
 self.location.replace(hrf)
}

function FrmAsk(Tbl,to)
{ 
   var i,inner,idinner,iddat,vl
   for ( i=0 ; i<Tbl.rows.length; i++)
    {
      inner=Tbl.rows[i].cells[1].innerHTML
      if (inner.indexOf("IDdd")>-1 )
       {
         iddat=ParseTxt(inner," id=",2,2)
         iddat=ParseTxt(iddat,"IDdd",1,1)
         idinner=IdInner("id="+iddat)
         vl=Dat(idinner)
       }
      else
       {
        idinner=IdInner(inner)
        //alert("idinner2="+idinner)
        vl=GetVl(idinner)
       }
      //alert("inner="+inner+"  idinner="+idinner+"  vl="+vl)
      to=to+"\&"+idinner+"="+vl
    }
    return to
 }

function ItemEnd(cd)
{
  var prm="w4proc.ItemEnd;"+cd
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4ITEND(PRM)' varName='PRM' varValue='prm'/>
  a=Trim(a)
  return a
}

function PrmIfr(fr,top,hg)
{
 if ( typeof top == 'undefined' ) top="100"
 if ( typeof hg == 'undefined' ) hg="550"
 fr.style.width="50%"
 fr.style.height=hg+"px"
 fr.style.top=top+"px"
 fr.style.left="25%"

 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

function DopZero(vl,len)
{
 vl=vl+""
 var vll=vl.length 
 //alert("len="+len+"  vll="+vll)
 var rzn=+len-vll

 if ( rzn == 0 ||  rzn < 0 ) return vl

 var j
 //alert("rzn="+rzn)

 for (j=0 ; j <rzn ; j++ )
 { vl="0"+vl }

 return vl
}

function CdSuper(cd)
{
  if ( !isNaN(cd) )
  {
   cd=+cd+""
  } 
  <m:if expr='$$SUPER^W3PRM!$$CD8^W4PRM'>
   cd=<m:serverExec expr='W $$^W4CDSUPR(CD)' varName='CD' varValue='cd' />
   cd=Trim(cd)
  </m:if>
  //alert("CdSuper.cd="+cd)
  return cd
}

function ClearScanCode(cd)
{ 
 if ( cd == "" ) return cd

 if (cd.substr(0,1) == '&' )
 {
   prscan=true
   cd=cd.substr(1)

   <m:if expr='+$G(@$$^W4PRM@("BC2"))=0'>
   if ( cd.substr(0,1) == '2' && cd.length > 11 )
   {
     var qnmsk=cd.substr(7,5)
     setCookie("QNMSK"+GetJB(),qnmsk,1)
     cd= +cd.substr(1,6)+""
     cd=CdSuper(cd)
     return ( cd )
   }
</m:if>

   if ( cd.length > 8 )
   {
    cd=cd.substr(cd.length-8,8)
   }
 
  cd=CdSuper(cd)

  if ( isNaN(cd) ) return cd
  return (cd+"")
 }

 //alert("cd0="+cd)
 cd=CdSuper(cd)
 //alert("cd="+cd)
 <m:if expr='$$GETP^%W1PRM("ELPOS")' > 
  if ( isNaN(cd) ) return cd
  return cd+""
 </m:if>

 return cd
}

function InpCd(el)
{
 el.value=ClearScanCode(el.value)
} 

function textSelect(inp, s, e) {
  e = e || s;
  if (inp.createTextRange) {
    var r = inp.createTextRange();
    r.collapse(true);
    r.moveEnd('character', e);
    r.moveStart('character', s);
    r.select();
  }
  else if(inp.setSelectionRange) {
            inp.focus();
            inp.setSelectionRange(s, e);
       }
}


function KeyLetter(e,rkvid)
{
  if ( typeof rkvid == 'undefined' ) rkvid='rkvid' 
  if (e===null) return;
  if (e===undefined) return;
  if (e.keyCode) cd=e.keyCode
  else if (e.which) cd=e.which

  if ( EnterPressed(cd) ) 
  {
   Sbm()
   Delay()
   return
  }
  //alert("cd="+cd)
  if (cd <64 || cd >90 ) return false
  var vl=GetVl(rkvid)
  var last=vl.charCodeAt(vl.length-1)
  if ( last >96 && last <123 )
  {
   last=last-32
   vl=vl.substr(0,vl.length-1)
   GetId(rkvid).value=vl+String.fromCharCode(last)
  }
}

function OpenAll()
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&OPENMENU")
 self.location.replace(hrf+"&OPENMENU=ALL")
}

function CloseAll()
{
 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&OPENMENU")
 self.location.replace(hrf+"&OPENMENU=1")
}

function HideElement(id)
{
  var el=GetId(id)
  if ( el == undefined || el == null ) return
  //el.style.visibility="hidden"
  el.style.display="none"
}

function ShowElement(id)
{
  var el=GetId(id)
  if ( el == undefined || el == null ) return
  el.style.visibility="visible"
  el.style.display=""
}

var newwin=null
var tmout 

function OpenNewWindow(to,LEFT,TOP,WD,HG,nour,scroll)
{
  if ( typeof nour == 'undefined' ) nour=false
  if ( typeof LEFT == 'undefined' ) LEFT=0
  if ( typeof TOP == 'undefined' ) TOP=0
  if ( typeof WD == 'undefined' ) WD=0.8*InnerWidth(self)
  if ( typeof HG == 'undefined' ) HG=0.8*InnerHeight(self)
  if ( typeof scroll == 'undefined' ) scroll="yes"

  var prm="w1prcg.OpenNewWindow"
  var prm1="toolbar=no,status=no,fullscreen=no,location=0,titlebar=0,scrollbars="+scroll+",dependent=yes,directories=0,left="+LEFT+",top="+TOP+",width="+WD+",height="+HG
  //alert("prm="+prm)

  if ( newwin == null ) newwin=window.open(to,"",prm1)
  if ( newwin.closed ) newwin=window.open(to,"",prm1)

  if ( to.indexOf("&OPNWND") < 0 ) to=to+"&OPNWND=1"

  if ( newwin !== null && newwin !== undefined )
  { 
   var proc= "OpenNewWindow('"+to+"',"+LEFT+","+TOP+","+WD+","+HG+","+nour+")"
   CheckWindowClosed(newwin,proc)
   if ( !nour )
   {
    var a=<m:serverExec expr='D PUT^%W1PRM("OPNWND",1) D INITUR^W4MENU(3) W 1' varName='PRM' varValue='prm' />
   }
  }  
  return newwin
}

function WindowOpener(win)
{
  if ( typeof win == 'undefined' ) win=self

  var prm="w1procg.WindowOpener"
  var a=<m:serverExec expr='W +$$GETP^%W1PRM("OPNWND")' varName='PRM' varValue='prm' />
  if ( +a == 0 ) return null

  return MainOpenWindow(win)

}

function WindowWasOpened(win)
{
 if ( typeof win == 'undefined' ) win=self ;
 var prm="WindowWasOpened"
 var wasop=<m:serverExec expr='W +$$GETP^%W1PRM("OPNWND")' varName='PRM' varValue='prm' />
 //alert("WindowWasOpened.wasop="+wasop)
 if ( wasop == '1' ) return true

 var opnr=WindowOpener(win)
 //alert("WindowWasOpened.opnr="+opnr)
 if ( opnr !== null ) return true ;
 return false

}

function CloseWindow(win,noclear)
{
 if ( typeof noclear == "undefined" ) noclear=""
 //alert("CloseWindow")
 if ( typeof win == 'undefined' ) win=self
 var prm="w1prcg.CloseWindow;"+noclear
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D KILL^%W1PRM("OPNWND") D:+PRM=0 INITUR^W4MENU(2) W 1' varName='PRM' varValue='prm' />
 win.close()
 //alert("CloseWindow1")
}

function CloseIfrWindow(id,noclear)
{

 if ( typeof id == 'undefined' ) id="ifrtsf"
 if ( typeof noclear == "undefined" ) noclear=""

 var prm="w1prcg.CloseIfrWindow;"+noclear
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D KILL^%W1PRM("OPNWND") D:+PRM=0 INITUR^W4MENU(2) W 1' varName='PRM' varValue='prm' />
 var hrf=parent.location.href

 //alert("CloseIfrWindow.hrf="+hrf)
 
 if ( hrf.indexOf("w4menu.jsp") > -1 )
 {
   var to="w4grit.jsp?JB="+GetJB()+"&FIRST=1"
   var cdkv=Cdkv()
   if ( +cdkv > 0 ) to=to+"&CDKV="+cdkv+"&UR=2"
   //alert("to=CloseIfrWindow."+to)
   parent.tfr.location.replace(to)
   return
 }


 if ( typeof parent.ifrHide == 'function' )
 { 
  //alert("CloseIfrW.hide")
  parent.ifrHide("MUST",id) 
 }
 
 RestTblGrIt() 
}

function PossibleOpenWindow()
{
 <m:if expr='+$$GRITVW^W4PRM=0'>
  return false
 </m:if>

 if ( WindowWasOpened() ) return false
 if ( Small() ) return false
 //if ( Tablet() ) return false
 return true
}

function MainOpenWindow(win)
{
 if ( typeof win == 'undefined' ) win=self
 var hrf
 var winm=null

 while ( win !== win.top )
 {
   hrf = win.location.href
   if ( hrf.indexOf("w4grit.jsp?") > -1 ) { winm=win; return winm }
   win=win.parent
 } 
 return null
}

function ClearOpnWnd()
{
  //alert("ClearOpnWnd")
  var prm="ClearOpnWnd"
  var a=<m:serverExec expr='D KILL^%W1PRM("OPNWND") W 1' varName='PRM' varValue='prm' />
  //alert("Cleared")
}

function CheckWindowClosed(wnd,proc)
{
  //alert("CheckWindowClosed")
  if ( wnd == null || wnd == undefined )
  {
    if ( tmout !== null && tmout !== undefined ) clearTimeout(tmout)
    ClearOpnWnd()
    return  
  }
  var foc=wnd.document.hasFocus()
  var wcls=wnd.closed
  
  if  ( !wcls && !foc)
  {
    //wnd.opener.blur()
    wnd.focus()
  }
  
  if ( wnd.closed )
  { 
    if ( tmout !== null && tmout !== undefined ) clearTimeout(tmout)
    var prm="CheckWindowClosed"
    var a=<m:serverExec expr='W +$$GETP^%W1PRM("OPNWND")' varName='PRM' varValue='prm' />
    //alert("a="+a+"  proc="+proc )
    a=Trim(a)
    if ( a == '1' ) eval(proc)
    return  
  }
  
  tmout=setTimeout(function() { CheckWindowClosed(wnd,proc) } ,300 ) 
}

function UpdateScreen()
{
 var hrf=HrefWithoutFirst(self)
 self.location.replace(hrf)
}

function SortChange(win,prm,Id)
{
  if ( typeof prm == 'undefined' ) prm="SORT"
  if ( typeof Id == 'undefined' ) Id="sort"

  var winhd=parent.hd
  if ( winhd !== null && winhd !== undefined )
  {
    if ( typeof winhd.AskSave == 'function' )
    {
      winhd.AskSave(false)
    }
  }
  if ( typeof win == 'undefined' ) win=self
  if ( win == "" ) win=self
  var sort=GetVl(Id)
  if ( sort !== "" )
  {
    var hrf=self.location.href
    hrf=HrefWithoutPrmS(hrf,"&"+prm)
    if ( hrf.indexOf("?") > -1 )
    {
     hrf=hrf+"&"+prm+"="+sort
    }
    else
    {
     hrf=hrf+"?JB="+GetJB()+"&"+prm+"="+sort
    }
    win.location.replace(hrf)
  }
}

function GroupSort(el)
{
 var vl
 if ( el.checked ) vl='1'
 else vl='0'
  
 //ChangeSort()
 AskSave(false)

 var hrf=HrefWithoutFirst(self)
 hrf=HrefWithoutPrmS(hrf,"&ABCKV")
 hrf=hrf+"&ABCKV="+vl
 //alert("hrf="+hrf)

 self.location.replace(hrf)

}

function TblColHide(Tb, col_no, do_show) {
    if ( typeof do_show == 'undefined' ) do_show=false 

    var rows = Tb.rows;

    for (var row = 0; row < rows.length; row++) {
        var cols = rows[row].cells;
        if (col_no >= 0 && col_no < cols.length) {
            cols[col_no].style.display = do_show ? '' : 'none';
        }
    }
}

function DlvOrdSite()
{
 var to 
 <m:if expr='+$$MM^W4PRM=0' >
  to="w4dlvord.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />"
 </m:if>

 <m:if expr='$$MM^W4PRM' >
  to="w4mmdlv.jsp?JB="+GetJB()+"&MSDR=<m:out expr='$$MSDR^W4PRM'/>"
 </m:if>

 return to
}

function PersonalMenuSet(Id,nm,proc)
{
 var act=GetVl(Id)
 //alert("Id="+Id+"  act="+act+" checked="+GetId(Id).checked )

 var hrf=self.location.href
 var last=LenDlm(hrf,"/")
 var fl=ParseTxt(hrf,"/",last,last)
 fl=ParseTxt(fl,"?",1,1)
 var prm="w1procg.PersonalMenuSet;"+fl+";"+nm+";"+proc+";"+act
 //alert("prm="+prm)
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETPERS^%W1WEBMN(PRM) W 1' varName='PRM' varValue='prm'/>
 //alert("a="+a)
}

function PersonalArea()
{
 var prm="PersonalArea"
 var a=<m:serverExec expr='N MNL D KILL^%W1PRM("PRSNLBO") S MNL=$$GETP^%W1PRM("MNL") D:$L(MNL) PUT^%W1PRM("CURMENU",MNL) W 1' varName='PRM' varValue='prm' />
 //alert("a="+a)
 var hrf=self.location.href
 PutHrf("HRFPRS",hrf)
 var to="w4prsmnu.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />"
 self.location.replace(to)
}

function hex2rgb(c,o) {
    if (c.substr(0,1) !== "#" ) c="#"+c
    if ( typeof o == 'undefined' ) o='1'
    var bigint = parseInt(c.split('#')[1], 16);
    var r = (bigint >> 16) & 255;
    var g = (bigint >> 8) & 255;
    var b = bigint & 255;

    return 'rgba(' + r + ',' + g + ',' + b + ',' + o +' )';
}

function w1procgViewOrd(Id)
{
 var ord=GetVl(Id)
 if ( ord== "" || isNaN(ord) ) return

 w1procgShowOrd(ord)
} 

function w1procgShowOrd(ord)
{
 var to="w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&VIEW=1&FIRST=1"
 var fr=document.getElementById("ifr")

 fr.src=to+"&WIN=IFR"
 var wd=InnerWidth(self)
 var hg=InnerHeight(self) 

 fr.style.left=0.01*wd
 fr.style.width=0.98*wd
 fr.style.height=0.9*hg
 fr.style.top=0.05*hg+document.body.scrollTop
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}


function SideItemsTable()
{
 PutHrf("HRFB2M-S",HrefWithoutFirst(self))
 var nopic='<m:out expr='+$G(@$$^W4PRM@("PICIT"))=0' />'
 var to="w3prted.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GET^%W1PRM("MSD")' />&NOPICTURES="+nopic+"&CSR=1"
 self.location.replace(to)
}

function SideManyReport()
{
 PutHrf("HRFB-S",HrefWithoutFirst(self))
 self.location.replace("w4manyrep.jsp?JB="+GetJB()+"&FIRST=1")
}

function SideZReport()
{
 PutHrf("HRFB-S",HrefWithoutFirst(self))
 self.location.replace("w4zrep.jsp?JB="+GetJB()+"&FIRST=1")
}

function SideGapZReport()
{
 PutHrf("HRFB-S",HrefWithoutFirst(self))
 self.location.replace("w4gapz.jsp?JB="+GetJB()+"&FIRST=1")
}

function SidePayReport()
{
 PutHrf("REPBACK-S",HrefWithoutFirst(self))
 var to="w4rep.jsp?JB="+GetJB()+"&REPN=W4DPAY&PROG=W4DPAY&FIRST=1"

 <m:if expr='$$SUPER^W3PRM'>
 to="w4rep.jsp?JB="+GetJB()+"&REPN=W4DPAYK&PROG=W4DPAYK&FIRST=1"
 </m:if>

 self.location.replace(to)
}

function SideItemsSaleReport()
{
 var hrfm=self.location.href
 PutHrf("REFBACK-S",hrfm)
 var to="w4repscr.jsp?JB=445&REPN=W4DITEMS&FIRST=1"
 self.location.replace(to)
}

function MlTnQReport()
{
 //PutHrf("HRFB-S",HrefWithoutFirst(self))
 sessionStorage.setItem("NOQRHRF","1")
 var hrf=self.location.href
 setCookie("QRHRF"+GetJB(),escape(hrf),1)
 to="w4mltnq.jsp?JB="+GetJB()+"&FIRST=1"
 self.location.replace(to)
}

function SideSystemParameters()
{
 PutHrf("HRFSRV-S",HrefWithoutFirst(self))
 parent.location.replace("w4sysprm.jsp?JB="+GetJB()+"&FIRST=1")
}

function Hebrew2English(text) {
    var map = {
        'w':'e','x':'r','`':'t','h':'y','e':'u','o':'i','m':'o','t':'p',
        'y':'a','c':'s','b':'d','k':'f','r':'g','i':'h','g':'j','l':'k','j':'l','s':';',
        'f':'z','q':'x','a':'c','d':'v','p':'b','n':'n','v':'m','z':'v','u':'.',
        '/':'q', "'":"w",".":"w"
    };

    return text.split('').map(ch => map[ch] || ch).join('');
}


function Kf(num)
{
 var nums=num+""
 if ( nums.indexOf("%") > -1 )  return num 
 if ( num == "" || isNaN(num) ) return 0
 if ( TabletValue() == '2' ) return num*2.4
 if ( TabletValue() == '1') return num*1.1
 if ( Small() ) return num*1.6
 <m:if expr='$$1024^W4WDSCR'>
  return num*.85
 </m:if>
 return num
}

