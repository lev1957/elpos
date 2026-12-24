<html>
<!-- ----------- w4cardkb.jsp ------------- -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4CARDKB" D ^%W1ARG,^W4CSS D KILL^%W1PRM("CARDANS")' />

<script>
<%@ include file="w1procg.jsp" %>
<%@ include file="w4proc.jsp" %>
<%@ include file="w4digit.jsp" %>

function ShowMsg(msg)
{
 //alert("msg="+msg)

 var fr=parent.vw.document.getElementById("ifrmsg")
 var to="w4msg.jsp?JB="+GetJB()+"&TXT="+msg+"&KIND=1"
 fr.src=to

 fr.style.left="240px"
 fr.style.width="350px"
 fr.style.height="250px"
 fr.style.top="220px"
 fr.style.backgroundColor="yellow"
 fr.style.visibility="visible"
} 

function Back(prm)
{
 //alert("Back. VP=<m:out expr='$G(%ARG("VP"))' />")
 <m:if expr='$G(%ARG("VP"))="VCARD"' >
  if (BackHref("HRFWVPOP",parent) ) return

  var to="w4opt.jsp?JB="+GetJB()+"&SOPT=WVPOP&FIRST=1"
  parent.location.replace(to)
 </m:if>

 <m:if expr='$G(%ARG("VP"))="BSL"' >
  if (BackHref("HRFBLPAY",parent) ) return
  return
 </m:if>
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

function MsgI(Txt,Prm,Style,wd,hg,left,top,kind)
 {
  var win=parent.parent.vw
  var id="ifrmsg"
  MsgIfr(win,id,Txt,Prm,Style,wd,hg,left,top,kind)
 }

function ShowPage()
{
    if ( VP() == "VCARD" && ( VZ() == "PAY" || VZ() == "BONUS" ))
     {
       var prm="w4cardkb.ShowPage"
       var a=<m:serverExec expr='D GETDET^W4CARDVW W 1' varName='PRM' varValue='prm' />
     }

     var to="w4cardkb.jsp?JB="+GetJB()+"&VP="+VP()+"&VZ="+VZ()+"&HD=<m:out expr='$G(%ARG("HD"))'/>"
     parent.fn.location.replace(to)
     //alert("to="+to)
     to="w4cardvw.jsp?JB="+GetJB()+"&VP="+VP()+"&VZ="+VZ()+"&HD=<m:out expr='$G(%ARG("HD"))' />"
     //alert("to="+to)
     parent.vw.location.replace(to)
}


function Sbm()
{
  var rkv=GetId("rkvid")
  if (rkv == null || rkv == undefined ) return ;
  var rkvl=rkv.value
  var hd=self.location.href

  var prm="w4cardkb.Sbm;"+rkvl
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SBM^W4CARDKB(PRM)' varName='PRM' varValue='prm' />
  //alert("Sbm. a1="+a)
  a=Trim(a)
  //alert("Sbm. a2="+a)

  var ok=ParseTxt(a,";",1,1)
  var msg=ParseTxt(a,";",2,2) 
  var prm=ParseTxt(a,";",3,3)
  if (msg=='' && ok =='0' ) { msg='DATAINVALID' }

  //alert("w4cardkb.Sbm.msg="+msg+"  ok="+ok+"  prm="+prm)

  if (ok == '0' )
   {
    MsgIfr(parent.vw,"ifrmsg",msg,prm,"","","","",270)
    rkv.value="";
    Sleep(3)
    return;
   }

   SbmOk(a)
 }


function SbmOk(a)
{
  //alert("a="+a)
  if (a == '1') 
   {
    ShowPage(1)
    return
   }

  if (a == 'END') 
   {
    var prm="w4cardkb.SbmOk;"
    <m:if expr='$G(%ARG("VP"))="VCARD"!($G(%ARG("VP"))="BSL")' >
     //alert("w4cardkb.SbmOk.VP=<m:out expr='$$GETP^%W1PRM("VP")' />  VZ=<m:out expr='$$GETP^%W1PRM("VZ")' />")
     
     if ( GetVl("rkvid") !== "" )
     {
      CallIfr("w4cardmsg.jsp?JB="+GetJB(),"ifrmsg",parent.vw) // -- wait for card processing
     }
     var res=<m:serverExec expr='S A=$$VVCARD^W4CARDKB S:A="" A="<PUSTO>" W A' varName='PRM' varValue='prm' />
     res=Trim(res)
     res=res+""

     <m:if expr='$G(%ARG("VP"))="BSL"' >
      var msg="ERROR" 
      if ( res.indexOf("ERRCD") >-1 ) 
      { 
       res="ER;"+ParseTxt(res,"\\",2,2)
      }
      else if ( res.indexOf("ERR") >-1 ) 
      {
       res="ERR;"+ParseTxt(res,"\\",3,3)
      }
     </m:if>  // -- BSL


     var er=ParseTxt(res,";",1,1)
     var txter=ParseTxt(res,";",2,2)

     //alert("er="+er)
     if ( er == "ERR" ) 
     {
       ShowMsg(txter)
       return
     }

     msg="DONEOK"

     if ( er == "ER" ) 
      {
       msg=txter
      }

     if ( res == "DELSUPER" ) 
      {
       msg="DELSUPER"
      }

     if ( VP() == "VCARD" && VZ() == "LOADC" )
      {
       parent.vw.location.replace("w4cardvw.jsp?JB="+GetJB()+"&VP="+VP()+"&VZ="+VZ()+"&HD=<m:out expr='$G(%ARG("HD"))' />" )
       self.location.replace("w4cardkb.jsp?JB="+GetJB()+"&VP="+VP()+"&VZ="+VZ()+"&HD=<m:out expr='$G(%ARG("HD"))' />&BACK=1" )
       return
      }

     var to="w4cardvw.jsp?JB="+GetJB()+"&VP="+VP()+"&VZ="+VZ()+"&MSG="+msg+"&HD=<m:out expr='$G(%ARG("HD"))' />"
     //alert("to="+to)
     parent.location.replace(to)
     return

    </m:if> // ------- END VALIOCARD OR BSL CARD ----
   }
}


function Cnc()
{
  //alert("Cnc")
  var prm="w4cardkb.Cnc; "
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$CNC^W4CARDKB(PRM)' varName='PRM' varValue='prm' />
  //alert("Cnc: a="+a+" VP=<m:out expr='$G(%ARG("VP"))' />")
  if (a == '1') 
   {
     ShowPage() 
   }

  if (a == 'BEG') 
   {
    var prm="w4cardkb.Cnc2"
    var laststage=<m:serverExec expr='N A S A=$$LASTSTAGE^W4CARDKB S:A?.P A="NOK" W A' varName='PRM' varValue='prm' />
    //alert("w4cardkb.Cnc.laststage="+laststage)

    if ( laststage !== 'NOK' )
    {
      prm="w4cardkb.Cnc3;"+laststage
      var s=<m:serverExec expr='N STG S STG=$$^W4PRMSRV(PRM) D KILLSTAGE^W4CARDKB D PUT^%W1PRM("NP",1) D PUT^%W1PRM("ER","") W 1' varName='PRM' varValue='prm' />
      var to="w4cardkb.jsp?JB="+GetJB()+"&VP="+VP()+"&VZ="+laststage+"&HD=<m:out expr='$G(%ARG("HD"))' />"
      //alert("to="+to)
      parent.fn.location.replace(to)
      var to="w4cardvw.jsp?JB="+GetJB()+"&VP="+VP()+"&VZ="+laststage+"&HD=<m:out expr='$G(%ARG("HD"))' />"
      parent.vw.location.replace(to)
      return 
    }

    <m:if expr='$G(%ARG("VP"))="VCARD"!($G(%ARG("VP"))="BSL")' >
     Back()
     return
    </m:if>

    var hrfp=parent.location.href

    ShowPage(0)
   }
 
}

function VP()
{
 var vp='<m:out expr='$G(%ARG("VP"))' />'
 return vp
}

function VZ()
{
 var vz='<m:out expr='$G(%ARG("VZ"))' />'
 return vz
}

function OnLoad()
{
 <m:if expr='$G(%ARG("VZ"))="CANCELBONUS"' >
  SbmOk('END')
  return
 </m:if>

 var rkv=GetId("rkvid")
 if (rkv == null || rkv == undefined ) return ;
 rkv.focus()
} 

</script>

</head>

<body onLoad='OnLoad()' onKeyPress="OnKeyPress(event)" >
<m:exec expr='D ^W4CARDKB' />

</m:session>
</body>
</html>



