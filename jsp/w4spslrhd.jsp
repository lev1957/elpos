<html>
<!-- ----------------------- W4SPSLRHD.JSP ------------ -->
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='S EEFROM="W4SPSLRHD" D ^%W1ARG,^W3CSS K @$$^W4MAIN("TMPLAST") '/>

<script>

<%@ include file="w1proc.jsp" %>
<%@ include file="w3procbo.jsp" %>

function Back()
{
 AskSave()
 if (!BackHref("HRFB",parent))
 {
  parent.location.replace("w4tables.jsp?JB="+GetJB())
 }
}

function Print()
{
  var href=HrefWithoutPrm(self,"&FIRST=1")
  href=ParseTxt(href,"?",2,2)
  href=href+"&SHORT=1"
  parent.location.replace("w4spvrep.jsp?"+href)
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
   if (code < 0 ) continue;
   rowcng=bdId("chn"+code);
   if (rowcng===null || rowcng === undefined) continue;
   if (rowcng.checked) { chn=1; break;}
  }
  if (chn == 0 ) return;
  var sv=confirm(Txt4Msg("SAVECHANGES"))
  if (sv) {Save(ShowGr)}
}

function bdId(ID)
{  return parent.bd.document.getElementById(ID) }

function Save(ShowGr)
{
 //--- 915
 SaveScrollY(parent.bd)

 var tb=Tbl()
 var rowcng;
 var code,nm,chn;
 var el,el1; 
 var nme,showe,gre,chne;
 var vl,ID;
 var bgj
 bgj=3

 for ( var i=1; i<tb.rows.length ; i++)
  {
   code=parent.bd.GetCdI(i)
   if (code<0) continue; 
   rowcng=bdId("chn"+code); //-- 951
   if (rowcng !== null && rowcng !== undefined )
    {
     if (rowcng.checked)
     { 
       nme=bdId("name"+code)
       if (nme==null || nme == undefined ) continue;
       
       nm=nme.value
       if (nm.length==0 ) continue;

       prm="w4sphd.Save;"+code+";"+ClWeb(nm)

       for (j=bgj; j < parent.bd.ColJ()-1; j++ )
       {
         ID="name"+code+"dop"+(j-2)
         el=bdId(ID)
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
         else { vl= el.value }  
         prm=prm+";"+vl
        }
       //alert("prm="+prm);
       a=<m:serverExec expr='S PRM=$$^W4PRMSRV(PRM) W $$SAVE^W4SPSLR(PRM)' varName='PRM' varValue='prm' /> 
     } //--  checked
    } // -- !== null
  } //-- for

if (ShowGr)
 {
  parent.bd.location.replace("w4spidk.jsp?JB=<m:out expr='$G(%ARG("JB"))' />") 
 }
 var aa="w4sphd.Save2"
 a=<m:serverExec expr='S SEFROM="W4SPHD" D SAVEND^W4SPSLR W 1' varName='AA' varValue='aa' /> 
}

function OnLoad()
{
}
</script>
</head>

<body style="<m:out expr='$$BGHDORD^W3CSS($$COLOR^W3CSS)' />" onLoad="OnLoad()" >

<table dir="<m:out expr='$$^%W1DIR' />" border="0" width="98%" style="background-color:<m:out expr='$$BGHD^W3CSS($$COLOR^W3CSS)' />;color:<m:out expr='$$FRHD^W3CSS($$COLOR^W3CSS)' />;position:absolute;top:2pt">
<tr>
<td width="25%">&nbsp;</td>
<td width="50%" style="font-size:<m:out expr='$$^W3FSZ(16)' />;text-align:center" >
<m:if expr='$$GET^%W1PRM("MSD")'>
 <m:exec expr='S EEFROM="W4SPHD" N MSD S MSD=$$GET^%W1PRM("MSD") W $$H2U^%L1FRM($$^W3MSDG(+MSD))_" : "_$$H2U^%L1FRM($$TBLNAME^W4SPSLR)' />
</m:if> 
</td>
<td width="12%"></td>
<td><img src="w3save.jpg" name="save" id="saveid" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("SAVE")' />" onClick="Save(true)" /></td>
<td><img src="w3print.jpg" name="print" id="printd" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("PRINT")' />" onClick="Print()" /></td>
<td><img src="w3close.jpg" name="back" id="back" style="cursor:pointer" alt="<m:out expr='$$^%W1DICT("BACK")' />" onClick="Back()" /></td>
</tr></table>
</m:session>
</body>
</html>




