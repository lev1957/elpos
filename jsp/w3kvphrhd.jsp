<html>
<!-- ----------------------- W3KVPHRHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr="D ^%W1ARG,^W3CSS" /> 
<script>

<%@ include file="w1procg.jsp" %>
<%@ include file="w3procbo.jsp" %>

function ShowKvp(VL)
{
  //AskSave(false)
  GetId("days").selectedIndex=0
  GetId("hr1").selectedIndex=0
  GetId("hr2").selectedIndex=23
  GetId("mn2").selectedIndex=2
  GetId("timeitems").selectedIndex=0

  parent.kvp.location.replace("w3kvphridk.jsp?JB="+GetJB()) 
}

function ChangeTime()
{
 if (GetVl("days") == '0' ) InitTime()
 
 DayTime()

 GetId("timeitems").selectedIndex=0
 parent.kvp.SetChn()

 if (GetVl("days") == '0' )
 { 
  ShowDay()
 }
} 

function ShowDay()
{
  if ( WasChanged() ) AskSave(false)

  var hrf=HrefWithoutFirst(parent.kvp)
  hrf=HrefWithoutPrmS(hrf,"DAY")
  hrf=HrefWithoutPrmS(hrf,"SHAA")
  hrf=HrefWithoutPrmS(hrf,"TIMEITEMS")
  for ( j=hrf.length-1 ; hrf.substr(j,1)=="\&" ; j-- )
  hrf=hrf.substr(0,j)
  //alert("hrf1="+hrf)
  hrf=hrf+"&DAY="+GetVl("days")
  hrf=hrf+"&SHAA="+GetVl("hr1")+":"+GetVl("mn1")+"-"+GetVl("hr2")+":"+GetVl("mn2")
  hrf=hrf+"&TIMEITEMS="+GetVl("timeitems")
  //alert("hrf="+hrf)
  parent.kvp.location.replace(hrf) 
}

function ChangeGroup(el)
{
 GetId('srcid').value=""
 AskSave(false)
 ShowKvp(el.value)
}

function Back()
{
 BackBO(true)
}

function SaveKvp()
{
  SaveScrollY(parent.kvp);
  Save(true)
  BackBO(false)
}

function AskSave(ShowGr)
{
 var tb=parent.kvp.GetTblPrt()
 var rowcng;
 var code,nm,mh,desc,show,gr;
 var chn=getCookie("w3kvphr"+GetJB())
 
 if ( chn !== null && chn !== undefined )
 {
  if ( chn == '1' ) 
  {
   var sv=confirm(Txt4Msg("SAVECHANGES"))
   if (sv) {Save(ShowGr)}
  } 
  setCookie("w3kvphr"+GetJB(),0,0)
 }
}
 
function WasChanged()
{
 var tb=parent.kvp.document.getElementById("TblPrt")
 var ok=false
 for ( var i=1; i<tb.rows.length ; i++)
  {
   code=parent.kvp.GetCdI(i)
   if (code<0) continue; 
   rowcng=parent.kvp.document.getElementById("chn"+code); //-- 951
   if (rowcng !== null && rowcng !== undefined )
    {
     if (rowcng.checked) { ok=true ; break }
    }
  }
 return ok 
}

function Save(ShowGr)
{
 //--- 915
 
 var tb=parent.kvp.document.getElementById("TblPrt")
 var rowcng;
 var code,show;
 var showe
 //alert("tb="+tb)
 var day
 var VL,days,meshaa,adshaa,day6,day7

 for ( var i=1; i<tb.rows.length ; i++)
  {
   code=parent.kvp.GetCdI(i)
   if (code<0) continue; 
   rowcng=parent.kvp.document.getElementById("chn"+code); //-- 951
   if (rowcng !== null && rowcng !== undefined )
    {
     if (rowcng.checked)
     { 
       prm=code

       days=""
       for ( j=1 ; j<6 ; j++ )
       {
        idd="day"+j+"i"+code
        day=GetVl(idd,parent.kvp)
        //alert("idd="+idd+" day="+day)
        if ( day == "" ) day=" " 
        days=days+day
       } 

       prm=prm+"~"+days+"~"+GetVl("d12345p1i"+code+"hr",parent.kvp)
       prm=prm+":"+GetVl("d12345p1i"+code+"mn",parent.kvp)
       prm=prm+"-"+GetVl("d12345p2i"+code+"hr",parent.kvp)
       prm=prm+":"+GetVl("d12345p2i"+code+"mn",parent.kvp)

       day6=GetVl("day6i"+code,parent.kvp)
       prm=prm+"~"+day6+"~"+GetVl("d6p1i"+code+"hr",parent.kvp)
       prm=prm+":"+GetVl("d6p1i"+code+"mn",parent.kvp)
       prm=prm+"-"+GetVl("d6p2i"+code+"hr",parent.kvp)
       prm=prm+":"+GetVl("d6p2i"+code+"mn",parent.kvp)

       day7=GetVl("day7i"+code,parent.kvp)
       prm=prm+"~"+day7+"~"+GetVl("d7p1i"+code+"hr",parent.kvp)
       prm=prm+":"+GetVl("d7p1i"+code+"mn",parent.kvp)
       prm=prm+"-"+GetVl("d7p2i"+code+"hr",parent.kvp)
       prm=prm+":"+GetVl("d7p2i"+code+"mn",parent.kvp)

       //alert("prm="+prm);
       a=<m:serverExec expr='W $$SAVE^W3KVPHR(PRM)' varName='PRM' varValue='prm' /> 
     } //--  checked
    } // -- !== null
  } //-- for

 if (ShowGr)
  { 
    ShowKvp()
  }
 var aa=""
 a=<m:serverExec expr='D SAVEND^W3KVPHR W 1' varName='AA' varValue='aa' /> 
 MsgA("SAVED")
}

function OnLoad()
{
 DayTime()
}

function InitTime()
{
 GetId("hr1").value=0
 GetId("mn1").value=0
 GetId("hr2").value=23
 GetId("mn2").value=59
}

function DayTime()
{
 var days=GetVl("days")

 if ( +days == 0 )
 {
  GetId("hr1").disabled=true
  GetId("mn1").disabled=true
  GetId("hr2").disabled=true
  GetId("mn2").disabled=true
 } 
 else
 {
  GetId("hr1").disabled=false
  GetId("mn1").disabled=false
  GetId("hr2").disabled=false
  GetId("mn2").disabled=false
 } 
}
</script>
</head>

<body onLoad="OnLoad()" >

<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="<m:out expr='$S($$1024^W4WDSCR:99,1:100)'/>%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />">
<tr>
<td width="10%"><m:exec expr='D SORTSUG^W4SPIDK("parent.kvp")' /></td>
<td width="70%" style="font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:center" >
 <m:exec expr='W $$H2U^%L1FRM($$^W3MSDG(+$$GET^%W1PRM("MSD")))_" - "_$$^%W1DICT("SHOWITEMGROUPSACCORDINGTOTIME")' />
</td>
<td width="10%">&nbsp;</td>
<td><img src="w3save.jpg" name="save" id="saveid" alt="<m:out expr='$$^%W1DICT("SAVE")' />" style="cursor:pointer" onClick="SaveKvp()" /></td>

<m:if expr='$$^W4TABLET=2'>
 <td width="3%">&nbsp;</td>
</m:if>

<td><img src="w3close.jpg" name="back" id="backid" alt="<m:out expr='$$^%W1DICT("BACK")' />" style="cursor:pointer" onClick="Back()" /></td>
</tr>

</table>

<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="<m:out expr='$S($$1024^W4WDSCR:99,1:100)'/>%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />">
 <tr>
  <td>
   <m:exec expr='D SELDAY^W3KVPHR' />
  </td>
  <td>
   &nbsp;
  </td>
  <td dir="LTR">
   <m:exec expr='D SHAA^W3KVPHR("","",1)' />
  </td>
  <td dir="LTR">
   <m:exec expr='D SHAA^W3KVPHR("","",2)' />
  </td>
  <td width="5%">
  </td>
  <td>
   <m:exec expr='D SELTIMEITEMS^W3KVPHR' />
  </td>
 </tr>
</table>
</m:session>
</body>
</html>




