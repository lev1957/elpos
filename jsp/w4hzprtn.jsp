<html>
<!--  --------------------- w4hzprtn.jsp ------------ -->
<head>

<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<style>

 <%@ include file="w1scroll.jsp" %>

 span { user-select:none }

 #dhtmltooltip{
   position: absolute;
   width: 240px;
   height: 120px;
   border: 1px solid #B30101;
   padding: 0px;
   background-color: White;
   visibility: hidden;
   z-index: 100;
   font-family: Arial;
   font-size: "_$$^W3FSZ(11)_";
   text-decoration: none;
   color: #000000;
   filter: progid:DXImageTransform.Microsoft.Shadow(color=gray,direction=135);
  }

 #dhtmlpointer{
   position:absolute;
   left: -70px;
   z-index: 101;
   visibility: hidden;
  }

</style>

<m:exec expr='D ^%W1ARG,^W4CSS D SETUR^W4MENU(2) I $G(%ARG("FIRST")) D INIT^W4HZPRTN' /> 

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4soadim.jsp" %>
<%@ include file="w4showend.jsp" %>
<%@ include file="w4itchoice.jsp" %>

<m:exec expr='D PARSE^%W1JS,NEWORD^%W1JS' /> 

function AskSale11(a,txt)
{
 if ( typeof a == 'undefined' ) a='' 
 if ( typeof txt == 'undefined' ) txt ='' 

 //alert("w4hzprtn.AskSale11")
  <m:if expr='$$KUPA^W4PLUK!$G(@$$^W4PRM@("NOASK11"))'>
  //alert("w4hzprtn.AskSale11.a="+a+"  txt="+txt)
  SetSale11(a,txt)
  return
  </m:if>

  txt=escape(txt)
  var fr=document.getElementById("ifr")
  var to="w4yesno.jsp?JB="+GetJB()+"&ASK=SALE11&YES=parent.SetSale11('"+a+"','"+txt+"')&NO=parent.CncSale11('"+a+"','"+txt+"')"

  CallIfr(to,"ifr",self,10,"50%","70%","25%","25%","1")

}

function SetSale11(a,txt)
{
 if ( typeof a == 'undefined' ) a=""
 if ( typeof txt == 'undefined' ) txt=""

 var prm="w4hzprtn.SetSale11;"+txt
 //alert("SetSale11.a="+a+"  txt=+"+txt)
 var res=<m:serverExec expr='W $$SET^W4SET11' varName='PRM' varValue='prm' />
 //alert("SetSale11.res="+res)
 if ( isNaN(res) )
 {
   MsgA(res)
   return
 }
 if ( res < 0 ) return

 //alert("2")
 Sale11Continue(a,txt)
 //alert("3")
}

function CncSale11(a,txt)
{
 if ( typeof a == 'undefined' ) a=""
 if ( typeof txt == 'undefined' ) txt=""

 Sale11Continue(a,txt)
}

function Sale11Continue(a,txt)
{ 
 ifrHide('MUST') 
 if ( a == '1' )
 {
  var pord=POrd()
  if ( pord !== null && pord !== undefined )
  {
   pord.location.reload() 
  }
  return
 }
 
 if ( a =='2' )
 { 
  ShowCmnt(GetJB(),txt)
  return
 }
}

function PswOk()
{
 var jb=GetJB() 
 var txt=getCookie("PROTECT"+jb)
 setCookie("PROTECT"+jb,"",0)
 if ( txt == null || txt == undefined ) return
 if ( txt == '' ) return
 txt=CnWeb(txt)
 //alert("w4hzprtn.PswOk.txt="+txt)
 eval(txt)
}

function StayOrTake()
{
 noIfrHide=0;
 var fr=document.getElementById("ifr")
 var to="w4kb.jsp?JB="+GetJB()+"&HEAD=ASKPRICE&MAXL=8"
 fr.src=to
 //alert("src="+fr.src)
 fr.style.left="210px"
 fr.style.width="280px"
 fr.style.height="420px"
 fr.style.top="60px"
 fr.style.backgroundColor="white"
 fr.style.visibility="visible"
}

var cdold=""

var b=-1

function ShowGr(jb,txt,sh,nmb,cdkv)
{
 ShowGr1(jb,txt,sh,nmb,cdkv)
}

function ShowGr1(jb,txt,sh,nmb,cdkv)
{
  var to="w4menu.jsp?JB="+jb+"&NMB="+Nmb()+"&CDKV="+cdkv+"&SH="+sh+"&ITEMSHOW="
  //alert(to)
  parent.location.replace(to)
}

function MsgClose()
{
 var prot=getCookie("PROTECT"+GetJB())
 if ( prot !== null && prot !== undefined )
 {
  if ( prot !== '' )
  {
    //alert("MsgClose.prot="+prot)
    ifrHide('MUST','ifrmsg')
    return
  }
 }
 //alert("MsgClose")
 PBot().Exit()
}

function ClickSubGr(subgr)
{
 //alert(gr)
 var prm="w4hzgprtn.ClickSubGr;"+subgr
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETSUBGR^W4HZPRTN(PRM) W 1' varName='PRM' varValue='prm'/>
 var hrf=HrefWithoutFirst(self)
 self.location.replace(hrf)
}

function ClickDep(dep)
{
 //alert(gr)
 var prm="w4hzgsh.ClickDep;"+dep
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETDEP^W4HZTFR(PRM) W +$$GETP^%W1PRM("CURDEP")' varName='PRM' varValue='prm'/>
 //alert("curdep="+a)
 /*
 var hrf=HrefWithoutFirst(self)
 self.location.replace(hrf)
 */

 GetId("TblFnc",parent.parent.hd).rows[0].cells[0].click()

 <m:if expr='$$DEP2FAST^W4PRM'>
 var hdref=parent.hd.location.href
 parent.hd.location.replace(hdref) 
 </m:if>

 setTimeout('parent.parent.bot.Exit1()',100)
}

function FirstSubGrShow()
{
 var table = document.getElementById('TblGr');

 if (table) {
  var firstRow = table.rows[0];
  if (firstRow) {
    var firstCell = firstRow.cells[0];
    if (firstCell) {
     var attr = firstCell.getAttribute('onmouseup');
     //alert("MouseAttr="+onMouseUpAttr);
     if (attr)
     {
      //alert("attr="+attr)
      var attr2=attr+""
      if ( attr2.indexOf('ClickSubGr') > -1 )
       {
        //alert("MouseUp");
        const mouseUpEvent = new MouseEvent('mouseup', {
          bubbles: true,
          cancelable: true,
          view: window
         });

         firstCell.dispatchEvent(mouseUpEvent);
       }
     } // -- attr 

      var attr1 = firstCell.getAttribute('onclick');
      //alert("MouseAttr="+onMouseUpAttr);
      if (attr1)
      {
       //alert("attr="+attr1)
       var attr2=attr1+""
       if ( attr2.indexOf('ClickSubGr') > -1 )
       {
        //alert("Click");
        setTimeout(()=>{firstCell.click()},100);
       }
      } // -- attr1
    } // -- firstCell
  } // -- firstRow
 }// -- table
}

function OnLoad()
{
 //alert("OnLoad")
 UpdateTime()

 var prm="w4hzprtn.OnLoad";

 var itcdvl=GetVl("itemcode",PBot())
 //alert("itcdvl="+itcdvl)
 var a=<m:serverExec expr='D KILL^%W1PRM("W4ABC") N A S A=$$GETP^%W1PRM("FNDCODE") S:A="" A="<PUSTO>" W A D KILL^%W1PRM("FNDCODE")' varName='PRM' varValue='prm' />;
 a=Trim(a)
 //alert("a="+a)

 <m:if expr='$$GETP^%W1PRM("SCANER")'>
  <m:exec expr='D PUT^%W1PRM("SCANER",0)' />
  setCookie("SCANER"+GetJB(),"1",1)
  PBot().location.reload()
 </m:if>

 <m:if expr='$G(%ARG("FIRST"))' >
  FirstSubGrShow()
 </m:if>

 var itcd=GetId("itemcode",PBot())
 if ( itcd !== null && itcd !== undefined )
 {
  itcd.value=""
  //PBot().location.reload()
  if ( ElVisible(itcd) ) setTimeout(()=>{itcd.focus()},150);
 }
 
 if ( a !== '0' && a !== '' && a !== '<PUSTO>' )
 {
  var aa=<m:serverExec expr='D KILL^%W1PRM("SRCH") W 1' varName='PRM' varValue='prm' />;

  if ( itcdvl == "" ) return 

  var qn=1
  if ( a.indexOf('*') > -1 )
  {
    qn=ParseTxt(a,"*",2,2)
    a=ParseTxt(a,"*",1,1)
  }
  if ( a == '' ) return
  if ( qn == '' ) return
  if ( isNaN(qn) ) return

  prm=prm+";"+a
  var proc=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) N A S A=$G(@$$^W4MAIN("TMPCLICK")@(+$$GETP^%W1PRM("NMB"),PRM)) S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  proc=Trim(proc) 
  //alert("proc="+proc)
  if ( proc !== '' )
  {
    if ( +qn > 1 )
    { proc=ParseTxt(proc,",",1,3)
      proc=proc.substr(0,proc.length-2)
      proc=proc+"~"+qn+"',this)"
      //alert("proc="+proc)
    }
    eval(proc)
  }
 }
}

</script>
</head>

<body class="noselect" onLoad="OnLoad()" >

<%@ include file="w1toltip.jsp" %>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrcmnt" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifritra" class="ifr"></iframe>
<iframe name="cwindow" id="ifrtsf" class="ifr"></iframe>

<div style="position:absolute;top:0;left:0;padding:0px;width:100%;height:100%" >

<m:exec expr="D ^W4HZPRTN($G(CDKV))" /> 

</div>
</m:session>

</body>
</html>

