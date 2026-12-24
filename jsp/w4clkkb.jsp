<html>
<!-- ----------- w4clkkb.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4CLKKB" D PUT^%W1PRM("VP","CLK") D ^%W1ARG,^W4CSS' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4digit.jsp" %>

function ClickMenu(vl,cdnm)
{
  var prm="w4clkkb.ClickMenu;"+vl+"::"+cdnm
  //alert("prm="+prm)
  var a=<m:serverExec expr='S PRM=$P(PRM,";",2,20) W $$SBM^W4SCASK(PRM)' varName='PRM' varValue='prm' />

  if ( a=='END' )
  {
    var prm=""
    var a1=<m:serverExec expr='W +$$GET^W4TMPANS("CLK","ENTRANCEOREXIT?")' varName='PRM' varValue='prm' />
    //alert("a1="+a1)
    if ( a1 == '1' )
    {
     var a2=<m:serverExec expr='W +$$MAXOVD^W4CLKVW' varName='PRM' varValue='prm' />
     a2=Trim(a2)
     //alert("a2="+a2)
     if (+a2 > 0 )
     {
      AskPsw('MAXOVD');
      return
     }
    }  // -- 1

    ClickMenu1()
    return 
   }// -- END

  ShowPage()
}

function ClickMenu1()
{
     var prm="w4clkkb.ClickMenu1"
     var a1=<m:serverExec expr='W $$SETTIME^W4CLKVW' varName='PRM' varValue='prm' />

     //alert("ClickMenu1.a1="+a1)

     var ok=ParseTxt(a1,";",1,1)
     var msg=ParseTxt(a1,";",2,2) 
     var prm=ParseTxt(a1,";",3,4)

     if (msg=='' && ok =='0' ) { msg='DATAINVALID' }
     //alert("ClickMenu1.msg="+msg+"  ok="+ok+"  prm="+prm)
     if ( ok == '1' )
     {
      setCookie("OKCLK"+GetJB(),'1',1)
      var to="w3stam.jsp?JB="+GetJB()
      self.location.replace(to)
     }

     MsgI(msg,prm);
     setTimeout("Cnc()",2000)
}

function OnKeyPress(e)
{
 var cd=0
 if ( e.keyCode) { cd= e.keyCode }
 if ( e.which ) { cd = e.which }
 //alert("cd="+cd)
 if (!cd) return
 if ( EnterPressed(cd) ) { Sbm(); return; }

 var rkv=GetId("rkvid") ;
 if (rkv == null || rkv == undefined ) return ;

 var rkvv = rkv.value
 var bgc=rkv.style.backgroundColor
 //alert("bgc="+bgc)
 if ( bgc.indexOf("blue")>-1 )
  { rkv.value = ""
    rkv.style.backgroundColor = "white"
    rkv.style.color = "black"
  }
}

function Back(prm)
{
  //alert("w4clkkb.Back")
  if ( BackHref("HRFCLK",parent) ) return
  var to="w4opt.jsp?JB="+GetJB()+"&SOPT=POPSH&FIRST=1"
  parent.location.replace(to)
}

function MsgI(Txt,Prm)
 {
  parent.vw.MsgI(Txt,Prm)
  return
 }

function ShowPage()
{
    //alert("ShowPage : "+vp )

     var to="w4clkkb.jsp?JB="+GetJB()+"&VP="+VP()+"&VZ="+VZ()
     parent.kb.location.replace(to)
     //alert("to="+to)
     var to="w4clkvw.jsp?JB="+GetJB()+"&VP="+VP()+"&VZ="+VZ()
     parent.vw.location.replace(to)
}

function AskPsw(lvl)
{
 if ( typeof lvl == 'undefined' ) lvl=2
 var to="w4chkpsw.jsp?JB="+GetJB()+"&LVL="+lvl

 CallIfr(to,"ifr",self,10,"70%","70%")
}

function PswOk(lvl)
{
  if ( typeof lvl == 'undefined' ) lvl=""
  ifrHide('MUST')

  //alert("PswOk.lvl="+lvl)

  if ( lvl == "MAXOVD")
  {
    ClickMenu1()
    return
  }

  FindWorker(GetVl("rkvid"))
}

function FindWorker(rkvl)
{
  var to="w4find.jsp?JB="+GetJB()+"&FIND="+ClWeb(U2L(rkvl))
  to=to+"&ID=rkvid&GL=NAME&PADDING=6"
 
  CallIfr(to,"ifr",self,10,"90%","90%")
}

function Sbm()
{
  var rkv=GetId("rkvid")
  if (rkv == null || rkv == undefined ) return ;
  var rkvl=rkv.value
  var hd=self.location.href
  var prm="w4clkkb.Sbm;"+rkvl
  //alert("Sbm.prm="+prm)
  var a=<m:serverExec expr='S PRM=$P(PRM,";",2,20) W $$SBM^W4SCASK(PRM)' varName='PRM' varValue='prm' />
  //alert("Sbm.a="+a)

  if (a == 'END') 
  {
     if ( VZ() == "WORKERNUMBER" )
      {
       var prm="w4clk.sbm1"
       var s=<m:serverExec expr='D ADDSTAGE^W4SCASK("WORKERNUMBER"),CREATE^W4ASK("CLK","INOUT") W 1' varName='PRM' varValue='prm' />
       parent.vw.location.replace("w4clkvw.jsp?JB="+GetJB()+"&VP="+VP()+"&VZ=INOUT")
       self.location.replace("w4clkkb.jsp?JB="+GetJB()+"&VP=<m:out expr='$G(%ARG("VP"))' />&VZ=INOUT")
       return
      }
    
     if ( VZ() == "ADDWORKERS2BIO" )
      {
       MsgI("PUTYOURFINGER2DEV")
       var prm="w4clk.Add;"+GetVl("rkvid")
       var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$ADDWORK^W4BIO(PRM)' varName='PRM' varValue='prm' />
       parent.vw.location.replace("w4clkvw.jsp?JB="+GetJB()+"&VP="+VP()+"&VZ=ADDWORKERS2BIO&MSG="+a)
       return
      }

      return
  }   // ------ 'END'

  var ok=ParseTxt(a,";",1,1)
  var msg=ParseTxt(a,";",2,2) 
  var prm=ParseTxt(a,";",3,3)
  if (msg=='' && ok =='0' ) { msg='DATAINVALID' }
  //alert("msg="+msg+"  ok="+ok+"  prm="+prm)
  if (+ok == 0 )
   {
    if ( msg == 'NUMBERONLY' )
    {
      //FindWorker(rkvl)
      AskPsw()
      return
    }

    MsgI(msg,prm);
    rkv.value="";
    return;
   }
 
  if (+a == 1) 
   {
    ShowPage()
    return
   }
  
}

function Cnc()
{
  //alert("Cnc")
  var prm="w4clkkb.Cnc; "
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CNC^W4SCASK(PRM)' varName='PRM' varValue='prm' />
  //alert("Cnc: a="+a)
  a="BEG" // -- 22.08.24
  if (a == '1') // WAS NOT FIRST IN THIS LEVEL
   {
     ShowPage() 
   }

  if (a == 'BEG') // WAS FIRST IN THIS LEVEL
   {
    prm="w4clkkb.CncBEG"
    var laststage=<m:serverExec expr='N A S A=$$LASTSTAGE^W4SCASK S:A?.P A="BEG" W A' varName='PRM' varValue='prm' />
    //alert("laststage="+laststage)
    laststage=laststage.replace(/ /g,"")
    if ( laststage !== 'BEG' ) // -- NOT FIRST LEVEL
    {
      prm=prm+";"+laststage+";"+VZ()
      
      var s=<m:serverExec expr='N STG,VZ S PRM=$$^W4PRMSRV(PRM) S STG=$P(PRM,";"),VZ=$P(PRM,";",2) D KILLVAR^W4SCASK("CLK",VZ) D KILLSTAGE^W4SCASK D PUT^%W1PRM("NP",1) D PUT^%W1PRM("ER","") W 1' varName='PRM' varValue='prm' />
      var to="w4clkkb.jsp?JB="+GetJB()+"&VP="+VP()+"&VZ="+laststage
      parent.kb.location.replace(to)
      //alert("to="+to)
      var to="w4clkvw.jsp?JB="+GetJB()+"&VP="+VP()+"&VZ="+laststage
      parent.vw.location.replace(to)
      return 
    }

    Back()
    return 
   }
  Back()
}

function VP()
{
 return '<m:out expr='$G(%ARG("VP"))' />'
}

function VZ()
{
 return '<m:out expr='$G(%ARG("VZ"))' />'
}

function Ready()
{
  GetId("resmsg").innerHTML="WAITING ..."
  var prm="w4bio.Ready;<m:out expr='$G(%ARG("VZ"))' />"
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D PUT^%W1PRM("VZ",PRM) N A S A=$$GET^W4BIO S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
  a=Trim(a)
  if ( a== "<PUSTO>" ) a=""
  //alert("a="+a) 
  if ( isNaN(a) )
  {
    MsgI(a)
    return
  }

  GetId("rkvid").value=a
  Sbm()
  return
}

function OnLoad()
{
 <m:if expr='$$USBIO^W4BIO' >
  return
 </m:if>

 var rkv=GetId("rkvid")
 if (rkv == null || rkv == undefined ) return ;
 rkv.focus()
} 

function OnUnload()
{
}

</script>

</head>
<body onLoad='OnLoad()' onUnload="OnUnload()" onKeyPress="OnKeyPress(event)" >
<m:if expr='$G(%ARG("VZ"))="ORDNMB"' >
 <div align="center">
  <m:exec expr='W "<span dir="""_$$^%W1DIR_""" style=""color:green;"_$$FONTFM^W3CSS_";font-size:"_$$^W3FSZ(10)_";font-weight:bold"" >"_$$^%W1DICT("DONTNOWPRESSENTER")_"</span><br />"' />
 </div> 
</m:if>

<m:if expr='+$$USBIO^W4BIO=0'>
 <m:exec expr='D ^W4SCASK' />
</m:if>

<m:if expr='$$USBIO^W4BIO'>
 <m:exec expr='D ^W4BIO' />
</m:if>

<iframe name="cwindow" id="ifr" class="ifr"></iframe>
<iframe name="cwindow" id="ifrmsg" class="ifr"></iframe>

</m:session>
</body>
</html>



