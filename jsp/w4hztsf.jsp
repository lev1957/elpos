<html>
<!-- ----------------- w4hztsf.jsp --------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>

<m:exec expr='D ^%W1ARG,^W4CSS K @$$^W4MAIN("TMPTF")@(5)' /> 

<style>
 #TblBtn td {
  <m:out expr='$$RAD^W3CSM' />;
 }
</style>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4procbt.jsp" %>
<%@ include file="w4soadim.jsp" %>
<%@ include file="w4showend.jsp" %>
<%@ include file="w4itchoice.jsp" %>
<%@ include file="w4pizza.jsp" %>
<%@ include file="w4ascflag.jsp" %>

<m:exec expr="D PARSE^%W1JS,LEN^%W1JS,READONLY^%W1JS,DISABLE^%W1JS,SETFOCUS^%W1JS" />

function DelNoEd()
{
 //setCookie("NOEDIT"+GetJB(),"0",1)
 setCookie("NOEDIT"+GetJB(),"",0)
}

function PswOk()
{
 var jb=GetJB() 
 var txt=getCookie("PROTECT"+jb)
 setCookie("PROTECT"+jb,"",0)
 if ( txt == null || txt == undefined ) return
 if ( txt == '' ) return
 txt=CnWeb(txt)
 //alert("w4hzptsf.PswOk.txt="+txt)
 eval(txt)
}

function MsgOK()
{
  var from=GetAscFlag()
  if ( from == null || from == undefined ) return
  ClearAscFlag()
  var prm="w4hztsf.MsgOK;"+from

  var qnm=getCookie("TOAIQNM"+GetJB())
  if ( qnm !== null && qnm !== undefined )
  {
   prm=prm+";"+qnm
   setCookie("TOAIQNM"+GetJB(),"",0)
  }

  //alert("MsgOK:prm="+prm)
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$^W4SETASC(PRM)' varName='PRM' varValue='prm' />
  //alert("MsgOK:a="+a)
  POrd().location.reload()
}

function MsgCancel()
{
  var prm="w4hztsf.MsgCancel"
  //alert("MsgOK:prm="+prm)
  var a=<m:serverExec expr='D PUT^%W1PRM("WASTOAI",.5) W 1' varName='PRM' varValue='prm' />
}

function ClickTree(cd) // --- Click on subgroup ( cd=subgroup;parent;qn;price )
{
  //alert("ClickTree. cd="+cd )
  var oldset=ParseTxt(CurGrAI(),";",1,1)
  //alert("oldset="+oldset)
  var oldtd=GetId("tdid"+oldset)

  if ( oldtd !== null && oldtd !== undefined )
  { oldtd.style.border="solid 2px white" }

  var to
  var jb=JB()
  var prm="w4hztsf.ClickTree;"+cd+"^"+oldset
  //alert("w4hztsf.ClickTree.prm="+prm) 
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D INITUR^W4MENU(4) D NEWSET^W4HZTSF(PRM) W 1' varName='PRM' varValue='prm' />
  
  if ( NewAI() )
  {
   var cdset=ParseTxt(cd,";",1,1)
   //alert("cdset="+cdset)
   var tdset=GetId("tdid"+cdset)
   if ( tdset !== null && tdset !== undefined )
   {
    tdset.style.border="solid 2px red"
   }
   to='w4hztsf.jsp?JB='+jb+'&TXT='+escape(cd)+'&AIP=1&FIRST=1'
   
   parent.tfr.location.replace(to)

   var shid0=ShId0()
   if ( shid0.indexOf("LV0") > -1 ) 
   {
    //alert("Clicktree.ur="+Ur())
    ShowBottom(jb)
   }
   return
  }

  to='w4hztsf.jsp?JB='+jb+'&TXT='+escape(cd)

  if (ShId().length)
   { SignGroup(cd) ; }

  parent.tfr.location.replace(to)


  ShowBottom(jb)
}


function SignGroup(cd)  // -- sign group in yellow color
{                      // cd=subgroup;parent;qn;price 
 var pord=POrd()
 if (pord == null || pord == undefined ) return

 if (cd.substr(0,1) !== "A") return false ;
 var gr=ParseTxt(cd,";",1,1)
 var shid=ShId()

 var t=GetId("TblOrd",pord)
 if ( t== null || t == undefined ) return false;

 var prm=shid+gr
 //alert("prm="+prm)
 var ElSet=GetId(prm,pord)
 if ( ElSet == null || ElSet == undefined ) return

 var NstTb=ElSet.parentNode.rowIndex

 //alert("NstTb="+NstTb+" tlen="+t.rows.length) 

 var i,ok,cellId
 ok=1
 //alert("shid="+shid)
 for ( i=+NstTb+1 ; i< t.rows.length ; i++ )
  {
    for ( j=0 ; j < t.rows[i].cells.length ; j++ ) 
    { 
     cellId=t.rows[i].cells[j].id
     if ( cellId.indexOf(shid) > -1 ) { ok=0 }
    } 
    if ( ok == 0 ) break

    t.rows[i].style.backgroundColor='yellow'
  }
  return true
}


function ClickAdd(cd,sign,max)
{
 if (typeof max == 'undefined' ) max=0+"" ;
 var maxn=<m:serverExec expr='W $$QNMAXNA^W3SET(MAX)_","_$$EQA^W3SET(MAX)' varName='MAX' varValue='max' />
 var eq=ParseTxt(maxn,",",2,2)
 maxn=ParseTxt(maxn,",",1,1)
 //alert("maxn="+maxn+" eq="+eq)
 var prcmnt=0
 var el=GetId("tdid"+cd)
 if (el == undefined || el== null ) return; 
 var qn=GetId("qnid"+cd) ;
 if (qn == undefined || qn== null ) return; 
 var vl

 if (isNaN(qn.value)) qn.value=0 ;

 if (sign == "+")
  {vl=(+qn.value+1)
  }

 if (sign == "-" && qn.value < 1) return;
 if (sign == "-" )
  {vl=(+qn.value-1)}

 qn.value=vl
 var prm="w4hztsf.ClickAdd;"+cd+";"+vl // -- vl --> ^TMPTF( ..,UR,"QN")
 var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETVL^W4HZTSF(PRM)' varName='PRM' varValue='prm' />
 a=Trim(a)
 //alert("w4hztsf.ClickAdd.a="+a + "maxn="+maxn+ " eq="+eq) 

 if (+maxn>0 && +a > +maxn && eq < 2 ) 
  { MsgI("QNTOOMUCH",maxn);
    vl = vl-1 ;
    qn.value=vl
    prm="w4hztsf.ClickAdd;"+cd+";"+vl // --- levatel meutar
    a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SETVL^W4HZTSF(PRM)' varName='PRM' varValue='prm' />
    prcmnt=-1
  }

 if (vl== 1 && sign == "+" && prcmnt !== -1) { prcmnt=1 }

 var cmntcd,mhidcd
 if (vl>0)
  { 
    <m:if expr='+$G(@$$^W4PRM@("ADDCOLOR"))=0'>
     el.style.backgroundColor="#eaeaea"
    </m:if>
    cmntcd=GetId("cmnt"+cd)
    if (cmntcd !== null && cmntcd !== undefined ) 
     {
      cmntcd.style.visibility="visible"
     }

    mhidcd=GetId("mhid"+cd)
    if (mhidcd !== null && mhidcd !== undefined ) 
     {
      mhidcd.style.cursor="pointer"
     }
  }
 else
  { el.style.backgroundColor="white"
    cmntcd=GetId("cmnt"+cd)
    if (cmntcd !== null && cmntcd !== undefined ) 
     {
      cmntcd.style.visibility="hidden"
     }

    mhidcd=GetId("mhid"+cd)
    if (mhidcd !== null && mhidcd !== undefined ) 
     {
      mhidcd.style.cursor="default"
     }
  }
  
  var prezh=Ezh(cd)
   
  if ( prcmnt == 1 && prezh ) 
   {  ShowCmn(JB(),"1~"+cd); return }
   
 var cdfree='<m:out expr='$$ADDFREE^W4PRM'/>'
 if ( cdfree !=="" && cdfree !=='0' && !isNaN(cdfree) )
 {
  if ( cd == cdfree )
  {
   ShowCmn(JB(),"1~"+cd)
  }
 }
}


function ShowCmn(jb,txt,shid)
{
 var cd=CD(txt)
 if ( +GetVl("qnid"+cd) >0 )
  {
    //alert("ShowCmn")
    ShowCmnt(jb,txt,shid)
  }
}

var int=null

function PageDown()
{
 var prm="w4hztsf.PageDown"
 var a=<m:serverExec expr='W $$PGDN^W4MENUBT' varName='PRM' varValue='prm'/>
 if (a =="END") 
  {MsgI("LASTPAGE");return }

 var hrf=HrefWithoutFirst(self)
 self.location.replace(hrf)
}

function PageUp()
{
 var prm="w4hztsf.PageUp"
 var a=<m:serverExec expr='W $$PGUP^W4MENUBT' varName='PRM' varValue='prm'/>
 if (a =="START") 
  {MsgI("FIRSTPAGE");return }

 var hrf=HrefWithoutFirst(self)
 self.location.replace(hrf)

}

function OnLoad()
{
 UpdateTime()

 var prm="w4hztsf.OnLoad";
 var a=<m:serverExec expr='D KILL^%W1PRM("W4ABC") W 1' varName='PRM' varValue='prm' />;

 if ( Small() )
 {
  HdReload()
 }

 //alert("href="+self.location.href)

 ShowBottom()
 <!--
 <m:if expr='$G(%ARG("AIP"))' >
  ShowBottom()
 </m:if>
 -->

 <m:if expr='$G(%ARG("AIG"))' >
  //alert("AIGLoad.UR="+Ur())
  ClickTree(CurGrAI())
 </m:if>
}

function GetQnAI()
{
 var qn=StPar0("QN")
 //alert("qn="+qn)
 if ( qn == "" || isNaN(qn) )
 {
  qn= GetSoad() 
  if ( +qn == 0 ) qn=1
 } 

 if ( +qn == 0 ) qn=GetSoad()
 if ( +qn == 0 ) qn=1
 return qn
}

function QnEzat(param) // --- kama aruhot lehazmin
{ 
 if ( typeof param == "undefined" ) param=""

 noIfrHide=0;
 var fr=document.getElementById("ifr")

 var hd="QNAT"
 if ( param == "EDQN" ) hd="QNATED"

 //alert("hd="+hd)

 <m:if expr='+$$QAI1^W4PRM'> 
 if ( hd == "QNAT" )
 {
   w4procQnAt(1,parent.parent.bot,POrd(),parent.tfr)
   return
 }
 </m:if>

 var to="w4kb.jsp?JB="+GetJB()+"&HEAD="+hd+"&MAXL=3&VL="+GetQnAI()+"&PLUSMIN=1:99"

 //alert("QnEzat: to="+to+" fr="+fr)

 fr.src=to
 var newai=NewAI()
 //alert("newai="+newai)

 if ( true )
 {
  fr.style.left="1%"
  var wd=98
  if ( Small() ) wd=80
  fr.style.width=wd+"%"

  fr.style.height="96%"
  fr.style.top="2%"
 }

 fr.style.visibility="visible"

}


function OnBodyClick()
{
 if (int !== null && int !== undefined)
  {
    clearInterval(int)
  }
}

</script>
</head>

<body class="noselect" class="bodybg" onLoad="OnLoad()" onClick="OnBodyClick()" >

<%@ include file="w1toltip.jsp" %>
<iframe name="cwindow" id="ifrcmnt" class="ifr"></iframe>
<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>
<iframe name="cwindow" id="ifritra" class="ifr"></iframe>

<m:if expr='$D(TXT)' >
  <m:exec expr='D ^W4HZTSF(TXT)' />
  <m:if expr='+$$GETP^%W1PRM("WASTOAI")=0&$G(%ARG("AIP"))&$G(%ARG("FIRST"))' >
   <script>  
    MsgToAI(self)
   </script>
  </m:if>
</m:if>

</m:session>

</body>
</html>

