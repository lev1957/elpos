<html>
<!-- ----------- w4fndkb.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4FNDKB" D PUT^%W1PRM("VP","FNDORD") D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4digit.jsp" %>

function ClickMenu(vl,cdnm)
{
  var prm="w4fndkb.ClickMenu;"+vl+"::"+cdnm
  var a=<m:serverExec expr='S PRM=$P(PRM,";",2,20) W $$SBM^W4SCASK(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a+" vz="+VZ())
  if ( a=='END' )
   {
    <m:if expr='$$FNDDOP^W4PRM!($$GETP^%W1PRM("W4BO"))' >
     if ( VZ() == "DOP") 
     { 
      parent.location.replace("w4ordls.jsp?JB="+GetJB()+"&FIRST=1")
      return
     }
     return
    </m:if>
   }

  ShowPage()
}


function PageDown()
{
 var prm="w4fndkb.PageDown"
 //alert("PD")
 var a=<m:serverExec expr='W $$PGDN^W4MENUBT' varName='PRM' varValue='prm'/>
 //alert("a="+a)
 if (a =="END") 
  {MsgI("LASTPAGE");return }
  parent.fo.location.replace("w4fndord.jsp?JB="+GetJB()+"&VP="+VP()+"&VZ="+VZ())
}

function PageUp()
{
 var prm="w4fndkb.PageUp"
 var a=<m:serverExec expr='W $$PGUP^W4MENUBT' varName='PRM' varValue='prm'/>
 //alert("a="+a)

 if (a =="START") 
  {MsgI("FIRSTPAGE");return }
 parent.fo.location.replace("w4fndord.jsp?JB="+GetJB()+"&VP="+VP()+"&VZ="+VZ())
}

function Back(prm)
{
  if ( typeof prm== 'undefined' )
   {
     prm=''
   }
  var prm1
  if ( !BackHref("HREFLS",parent) )
   {
     hrf='w4hzgsh.jsp?JB='+GetJB()+"&MLZR=<m:out expr='$$GET^%W1PRM("MLZR")' />&NEW=1"
     parent.location.replace(hrf)
     return ;
   }

}

function OnKeyPress(e)
{
 var cd=0
 if ( e.keyCode) { cd= e.keyCode }
 if ( e.which ) { cd = e.which }
 //alert("cd="+cd)
 if (!cd) return
 if ( cd == 13 || cd == 9 )
 { 
  var rkvsbm=GetId("sbm")
  //alert(rkvsbm)

  if ( rkvsbm !== null && rkvsbm !== undefined )
  { Sbm(); Delay(); return; }

  var prm="w4dnford.OnKeyPress"
  var proc=<m:serverExec expr='W $G(@$$^W4MAIN("TMPCLK")@(1))' varName='PRM' varValue='prm' />
  proc=Trim(proc) 
  //alert("proc="+proc)
  if ( proc !== "" ) { eval(proc); Delay(); return }
 } 

 //if ( cd == 27 ) { Cnc(); ProcDelay(); return; }

 var rkv=GetId("rkvid") ;
 if (rkv == null || rkv == undefined ) return ;

 var rkvv = rkv.value
 //alert("bgc="+bgc)

 if ( BgCSelected(rkv) )
  { rkv.value = ""
    rkv.style.backgroundColor = "white"
    rkv.style.color = "black"
  }
}

function MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
 {
  parent.fo.MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
  return
 }

function OrdersList(mgr)
{
 if ( typeof mgr == 'undefined' ) mgr=''
 var to="w4ordls.jsp?JB="+GetJB()+"&MYORDERS=1&MGR="+mgr+"&FIRST=1"
 parent.location.replace(to)
}

function ShowPage()
{
    //alert("ShowPage : "+vp )

     var to="w4fndkb.jsp?JB="+GetJB()+"&VP="+VP()+"&VZ="+VZ()
     if ( VZ() == "FROMUNTIL" ) to=to+"&MINUS=1"
     parent.kb.location.replace(to)
     //alert("to="+to)
     var to="w4fndord.jsp?JB="+GetJB()+"&VP="+VP()+"&VZ="+VZ()
     parent.fo.location.replace(to)
}

function Sbm()
{
  var rkv=GetId("rkvid")
  if (rkv == null || rkv == undefined ) return ;
  var rkvl=rkv.value
  var hd=self.location.href
  var prm="w4fndkb.Sbm;"+rkvl
  var a=<m:serverExec expr='S PRM=$P(PRM,";",2,20) W $$SBM^W4SCASK(PRM)' varName='PRM' varValue='prm' />
  //alert("a="+a)
  var ok=ParseTxt(a,";",1,1)
  var msg=ParseTxt(a,";",2,2) 
  var prm=ParseTxt(a,";",3,3)
  if (msg=='' && ok =='0' ) { msg='DATAINVALID' }
  //alert("msg="+msg+"  ok="+ok+"  prm="+prm)
  if (+ok == 0 )
   {
    MsgI(msg,prm);rkv.value="";return;
   }

  if (a == '1') 
   {
    ShowPage()
    return
   }
  
  if ( a.indexOf("ORD:")>-1)
    {
     var ord=ParseTxt(a,":",2,2)
     var hrf=HrefWithoutFirst(parent)
     //alert("hrf="+hrf)
     PutHrf("HRF-S",hrf)
     if ( ViewOrder(ord,parent) ) return
     //parent.location.replace("w4ordvw.jsp?JB="+GetJB()+"&ORD="+ord+"&FIRST=1")
     return
   }
  //alert("a="+a+" vz="+VZ())
  if (a == 'END') 
    {
     if ( VZ() == "ORDNMB" )
      {
       var prm="w4fndkb1"
       var s=<m:serverExec expr='D KILL^%W1PRM("NMB") D ^W4KORD(JB) D ADDSTAGE^W4SCASK("ORDNMB"),CREATE^W4ASK("FNDORD","FROMUNTIL") W 1' varName='PRM' varValue='prm' />
       parent.fo.location.replace("w4fndord.jsp?JB="+GetJB()+"&VP="+VP()+"&VZ=FROMUNTIL")
       self.location.replace("w4fndkb.jsp?JB="+GetJB()+"&VP=<m:out expr='$G(%ARG("VP"))' />&VZ=FROMUNTIL")
       return
      }

     if ( VZ() == "FROMUNTIL" )
      { 
       <m:if expr='$$FNDDOP^W4PRM!$$GETP^%W1PRM("W4BO")' >
       var prm="w4fndkb2"
       var s=<m:serverExec expr='D ADDSTAGE^W4SCASK("FROMUNTIL"),CREATE^W4ASK("FNDORD","DOP") W 1' varName='PRM' varValue='prm' />
       parent.fo.location.replace("w4fndord.jsp?JB="+GetJB()+"&VP=<m:out expr='$G(%ARG("VP"))' />&VZ=DOP")
       self.location.replace("w4fndkb.jsp?JB="+GetJB()+"&VP=<m:out expr='$G(%ARG("VP"))' />&VZ=DOP")
       return
      </m:if>

       parent.location.replace("w4ordls.jsp?JB="+GetJB())
       return
      }

    if ( VZ() == "DOP" )
      { 
       parent.location.replace("w4ordls.jsp?JB="+GetJB())
       return
      }

    if ( VZ() == "HISTDATE" )
      { 
       <m:if expr='+$$^W4DLVCSR=0'>
       var to="w4ordls.jsp?JB="+GetJB()+"&TABLEHIST=<m:out expr='$$GET^%W1PRM("NMB")' />&FIRST=1"
       parent.location.replace(to)
       return
       </m:if>

       <m:if expr='+$$^W4DLVCSR'>
        var hrf=HrefWithoutFirst(parent)
        PutHrf("HREFDLV-S",hrf)

        var cust='<m:out expr='$$NMB^W3HZMST(JB)' />'
        var to=DlvOrdSite()
        to=to+"&HIST=2" 
        to=to+"&LKH="+cust
        to=to+"&MEDAT="+rkvl
        to=to+"&ADDAT=<m:out expr='$ZD($H+30,"DD.MM.YY")' />"
        to=to+"&MESUM=-9999999"
        to=to+"&ADSUM=9999999"
        to=to+"&DELETEDORDS=0"
        to=to+"&BIDS=1"
        to=to+"&PAIDORDS=1" 
        to=to+"&NOPAIDORDS=1" 
        to=to+"&SENDEDORDS=1" 
        to=to+"&NOSENDEDORDS=1" 
        to=to+"&FUTUREORDS=1" 
        //to=to+"&SHOWTAW=0" 
        //alert("to="+to)
        parent.location.replace(to)
       </m:if>
      }
    }   // ------ 'END'
    
}

function Cnc()
{
  //alert("Cnc")
  var prm="w4fndkb.Cnc; "
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CNC^W4SCASK(PRM)' varName='PRM' varValue='prm' />
  //alert("Cnc: a="+a)
  if (a == '1') 
   {
     ShowPage() 
   }
  if (a == 'BEG') 
   {
    prm="w4fndkb.CncBEG"
    var laststage=<m:serverExec expr='N A S A=$$LASTSTAGE^W4SCASK S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
    if ( laststage == '<PUSTO>' ) laststage = ''
    laststage=laststage.replace(/ /gi,"")
    //alert("laststage="+laststage)
    if ( laststage !== '' )
    {
      prm=prm+";"+laststage
      var s=<m:serverExec expr='S STG=$$^W4PRMSRV(STG) D KILLSTAGE^W4SCASK D PUT^%W1PRM("NP",1) D PUT^%W1PRM("ER","") W 1' varName='STG' varValue='prm' />
      var to="w4fndkb.jsp?JB="+GetJB()+"&VP="+VP()+"&VZ="+laststage
      parent.kb.location.replace(to)
      //alert("to="+to)
      var to="w4fndord.jsp?JB="+GetJB()+"&VP="+VP()+"&VZ="+laststage
      parent.fo.location.replace(to)
      return 
    }

    if (!BackHref("HREFND",parent) )
    {
      Back("HREF")
    }
   }
 
}

function VP()
{
 return '<m:out expr='$G(%ARG("VP"))' />'
}

function VZ()
{
 return '<m:out expr='$G(%ARG("VZ"))' />'
}

function TableHistory()
{
 SetNmb('<m:out expr='$G(%ARG("TABLE"))' />')
 //var to="w4ordls.jsp?JB="+GetJB()+"&TABLEHIST=<m:out expr='$G(%ARG("TABLE"))' />&FIRST=1"
 var to="w4fnd.jsp?JB="+GetJB()+"&VP=FNDORD&VZ=HISTDATE&FIRST=1"
 parent.location.replace(to)
}

function OnLoad()
{
  //alert("parent.name="+parent.name)
 var rkv=GetId("rkvid")
 if (rkv == null || rkv == undefined ) return ;

 rkv.style.backgroundColor='rgb(0,0,139)'
 rkv.style.color="white"
 rkv.focus()
} 

function OnUnload()
{
}

</script>

</head>
<body onLoad='OnLoad()' onKeyPress="OnKeyPress(event)" >
<m:if expr='$G(%ARG("VZ"))="ORDNMB"' >
 <div align="center">
  <m:exec expr='W "<span dir="""_$$^%W1DIR_""" style=""color:green;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(10)_";font-weight:bold"" >"_$$^%W1DICT("DONTNOWPRESSENTER")_"</span><br />"' />
 </div> 
</m:if>
<m:exec expr='D ^W4SCASK' />

</m:session>
</body>
</html>



