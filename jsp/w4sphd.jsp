<html>
<!-- ----------------------- W4SPHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4SPHD" D ^%W1ARG,^W3CSS K @$$^W4MAIN("TMPLAST") D KILL^%W1PRM("ACTWORKERS")'/>

<style>
img {
 width:<m:out expr='$$^W4KF(25)'/>px;
 height:<m:out expr='$$^W4KF(25)'/>px;
}
</style>


<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3procbo.jsp" %>

function ChangeTblSlr()
{
  var vl=GetVl("sugms")
  var prm="w4sphs.ChangeTblSlr;"+vl
  //alert("prm="+prm) 
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SETSUGMS^W4TBSLR(PRM) W 1' varName='PRM' varValue='prm' />
  parent.bd.location.replace(parent.bd.location.href)
}

function ArgWin()
{
 return '<m:out expr='$G(%ARG("WIN"))' />'
}

function Back(ask)
{
 if ( typeof ask == 'undefined' ) ask=true
 if ( ask ) 
  if ( !AskSave() ) return

 var mywin=ArgWin()
 //alert("mywin="+mywin) 
 if ( mywin !== "" )
 {
  var func=parent.parent.HideMe
  //alert(typeof func)
  if ( typeof func == 'function' )
  {
   parent.parent.HideMe()
   return
  }
  parent.parent.ifrHide("MUST",mywin)
  return
 }

 var win=parent
 <%@ include file="w4prsmnback.jsp" %>

 //if (BackHref("HRFBACK",parent)) return

 if (!BackHref("HRFB",parent))
 {
  parent.location.replace("w4tables.jsp?JB="+GetJB())
 }
}

function Print()
{
 /*
  var href=HrefWithoutPrm(self,"&FIRST=1")
  href=ParseTxt(href,"?",2,2)
  //href=href+"&SHORT=1"
  parent.location.replace("w4spvrep.jsp?"+href)
 */
 
  var href=HrefWithoutFirst(parent.bd)
  href=HrefWithoutPrmS(href,"&PRINT=")
  href=HrefWithoutPrmS(href,"&SHORT=")
  href=href+"&PRINT=1&SHORT=1"
  parent.bd.location.replace(href)
}

function Tbl()
{
 var tb=parent.bd.Tbl()
 return tb
} 

function AskSave(ShowGr)
{
 var tb=Tbl()
 var rowcng;
 var code,nm,mh,desc,show,gr;
 var chn=0
 for ( var i=1; i<tb.rows.length ; i++)
 {
   code=parent.bd.GetCdI(i)
   //alert("code="+code)
   if (code < 0 ) continue;
   rowcng=bdId("chn"+code);
   if (rowcng===null || rowcng === undefined) continue;
   if (rowcng.checked) { chn=1; break;}
 }
 //alert("chn="+chn)
 if (chn == 0 ) return true
 var sv=confirm(Txt4Msg("SAVECHANGES"))
 if (sv)
 {
  if ( !Save(ShowGr) )
  {
   MsgA("SAVEERROR")
   return false
  }
 }
 return true 
}

function bdId(ID)
{  return parent.bd.document.getElementById(ID) }

function Vl(rkv,code)
{
 var a=GetVl(rkv+code,parent.bd)
 a=a.replace(/\;/g,",")
 a=a.replace(/\\/g,"/")
 return a
}

function PrmVld(Prm,code)
{
 var cdc=bdId("cd"+code)
 if ( cdc == null || cdc == undefined ) return false
 if ( Prm == 'V' && cdc.style.backgroundColor !== "red" ) return true
 return false

}

function Vld(Prm)
{
 SaveScrollY(parent.bd)

 var tb=Tbl()
 var rowcng;
 var code,nm,chn;
 var el,el1; 
 var nme,nmid,nmidv,nmid1,showe,gre,chne;
 var vl,ID;
 var bgj
 bgj=3

 for ( var i=1; i<tb.rows.length ; i++)
  {
   code=parent.bd.GetCdI(i)
   if (code<0) continue; 
   rowcng=bdId("chn"+code); //-- 951
   //alert("rowcng="+rowcng)
   if (rowcng !== null && rowcng !== undefined )
    {
     //if (true)

     if (rowcng.checked)
     { 
       nmid="name"+code 
       nmidv=nmid
       nmid1=nmid

       <m:if expr='$$TYP^W4TABL($$ARG^W4SPIDK)="D"' >
        nmidv=nmidv+":D"
        nmid1=nmid+"dd"
       </m:if>

       <m:if expr='$$TYP^W4TABL($$ARG^W4SPIDK)="T"' >
        nmidv=nmidv+":T"
        nmid1=nmid+"mn"
       </m:if>
       //nme=bdId(nmid)
       //if (nme==null || nme == undefined ) {nm=""}

       nm=GetVl(nmidv,parent.bd)
       //alert("nmidv="+nmidv+" nm="+nm)

      <m:if expr='($$SCR^W4SPIDK="SHULHAN")=0' >
       if ( PrmVld(Prm,code) )
       {
         var nmel=GetId(nmid1,parent.bd)
         if ( nmel !== null & nmel !== undefined )
         {
          if (nm.length == 0 ) 
          { 
           nmel.focus()
           return false
          }
         }
       }
       </m:if>

      <m:if expr='$$SCR^W4SPIDK="W4PSWDRG"' >
       var vl1=GetVl(nmid+"dop3",parent.bd)
       var vl2=GetVl(nmid+"dop4",parent.bd)

       if ( +vl1>0 && +vl2 == "" )
        {
         GetId(nmid+"dop4",parent.bd).focus()
         return false
        }
      </m:if>

       prm="w4sphd.Save;"+code+";"+ClWeb(nm)

       for (j=bgj; j < parent.bd.ColJ()-1; j++ )
       {
        ID="name"+code+"dop"+(j-2)
        el=bdId(ID)
        //alert("ID="+ID+" el="+el)
        vl=""

        if ( el == undefined || el == null )
         { 
          el1=bdId(ID+"IDdd")
          if ( el1 !== undefined && el1 !== null )
           { vl= Dat(ID,parent.bd) }
          else 
           {
             el1=bdId(ID+"hr")
             if ( el1 !== undefined && el1 !== null )
              { vl = Time(ID,parent.bd) }
           }
         }  
        else if (el.type == 'checkbox' ) 
         { if ( el.checked ) { vl=1 }
           else { vl=0 }
         }

        else { vl= escape(U2L(el.value)) }
        //else { vl= escape(el.value) } // - 18/07/23 - VOZVRAT  

        prm=prm+";"+vl
       }  // ----------------- END FOR

       <m:if expr='$$SCR^W4SPIDK="W4ORDPLC"' >
        prm=prm+";"+Vl("TABLES",code)
        prm=prm+";"+Vl("COMMENT",code)
        prm=prm+";"+Vl("RCVR",code)
       </m:if>

       if ( PrmVld( Prm,code) )
       {
        a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$VLD^W4SPIDK(PRM)' varName='PRM' varValue='prm' /> 
        if ( a !=='1' )
        { 
          var txt=ParseTxt(a,";",1,1) 
          var rkvid=ParseTxt(a,";",2,2) 
          var prmtxt=ParseTxt(a,";",3,3) 
          if ( txt !=="" ) MsgA(txt,prmtxt)
          if ( rkvid !=="" )
          {
           GetId(rkvid,parent.bd).focus()
           GetId(rkvid,parent.bd).select()
          }
          return false
        }
       }

       if ( Prm == 'S' )
       {
        //console.log("prm="+prm)
        a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4SPIDK(PRM)' varName='PRM' varValue='prm' /> 
       }
     } //--  checked
    } // -- !== null
  } //-- for
  
  return true
}

function SaveAndBack()
{
 if ( !Save(true) ) return
 Back(false)
}

function Save(ShowGr)
{
 //--- 915
 SaveScrollY(parent.bd)

 if ( !Vld('V') ) { MsgA("FILLDATA") ; return false }

 <m:if expr='$$SCR^W4SPIDK="W4PSWDRG"' >
  var prefix=GetVl("prefix",parent.bd)

  if ( isNaN(prefix) )
  {
    MsgA("WRONGVALUE")
    GetId("prefix",parent.bd).select()
    GetId("prefix",parent.bd).focus()
    return
  }
 </m:if>

 Vld('S')

 <m:if expr='$$SCR^W4SPIDK="W4PSWDRG"' >
  var prm="w4sphd.Save;"+prefix
  //alert("prm="+prm) 
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) S @$$^W4PRM@("BGPSW")=PRM W 1' varName='PRM' varValue='prm' /> 
 </m:if>

 <m:if expr='$$SCR^W4SPIDK="W4MVC11"' >
  var prm="w4sphd.Save;"+GetVl("itemcode",parent.bd)+";"+GetVl("ask11",parent.bd)
  //alert("prm="+prm) 
  var a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) D SET^W4MVC11(PRM) W 1' varName='PRM' varValue='prm' /> 
 </m:if>

 //alert("SET")
 var aa="w4sphd.Save2"
 a=<m:serverExec expr='S SEFROM="W4SPHD" W $$SAVEND^W4SPIDK' varName='AA' varValue='aa' /> 
 a=Trim(a)
 //alert("a2="+a)
 if ( a !== '1' )
 {
   MsgA(a)
   return
 }

 MsgA("SAVED")

if (ShowGr)
 {
  //alert("reload")
  parent.bd.location.replace(parent.bd.location.href)
 }
 return true
}

function OnLoad()
{
}
</script>
</head>

<body style="<m:out expr='$$BGHDORD^W3CSS($$COLOR^W3CSS)' />" onLoad="OnLoad()" >

<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="99%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;position:absolute;top:2pt">
<tr>
<td width="25%">
 <m:exec expr='D HEADFUNC^W4SPIDK' />
</td>
<td width="55%" style="font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:center" >
 <m:if expr='$$GETP^%W1PRM("MSD")'>
  <m:exec expr='D NAME^%W1HD($$TBLNAME^W4SPIDK)' />
 </m:if> 
</td>
<td width="5%"></td>
<m:if expr='+$$VIEW^W4SPIDK=0'> 
<td><img src="w3save.jpg" title="Save" name="save" id="saveid" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("SAVE")' />" onClick="SaveAndBack()" /></td>
 <m:if expr='$$^W4TABLET=2'>
  <td width="3%">&nbsp;</td>
 </m:if>
</m:if>
<td><img src="w3print.jpg" title="Print" name="print" id="printd" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("PRINT")' />" onClick="Print()" /></td>

<m:if expr='$$^W4TABLET=2'>
 <td width="3%">&nbsp;</td>
</m:if>

<td><img src="w3close.jpg" title="Back" name="back" id="backid" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("BACK")' />" onClick="Back()" /></td>
</tr></table>
</m:session>
</body>
</html>




