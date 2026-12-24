<html>
<head>
<%@ taglib uri="http://cav.co.il/taglibs/mumps" prefix="m" %>
<m:session namespace="USER">
<%@ include file="w1jbarg.jsp" %>
<m:exec expr='D ^%W1ARG,^W3CSS' />

<script>

<%@ include file="w1proc.jsp" %>
function GetParent()
{
 return parent.document.getElementById("parent").value
}

function Save()
{ parent.Save();
}

function Back()
{
 /*
  var hdtbl=GetId("hdtbl",parent.parent.parent.hd)
  if ( hdtbl !== null && hdtbl !== undefined ) hdtbl.style.display=""
*/
  BackBO()
}

function BackBO()
{
  parent.BackBO()
}

function Move2Tree()
{
 parent.SetChn()
 var ifrset=parent.set
 var ifrtree=parent.tree
 var tbset=ifrset.document.getElementById("TblSet")
 if (tbset == null || tbset == undefined) return ;
 var trid,cd,chid,cdmv;
 cdmv=""
 var i;
 for ( i=1; i<tbset.rows.length; i++)
 {
   trid=tbset.rows[i].id
   cd=trid.substr(5)
   chid="chset"+cd
   chset=ifrset.document.getElementById(chid)
   if (chset !== null && chset !== undefined )
    {
     if (chset.checked)
      { cdmv=cdmv+cd+";" }
    }
 }

 if (cdmv==="")
 { MsgA("CHOICEITEM");return ;}

 //alert("cdmv="+cdmv)

 var a=<m:serverExec expr='W $$MV2TREE^W3TREIDK(CDMV)' varName="CDMV" varValue="cdmv" />
 a=Trim(a)
 //alert("w3treemv.a="+a)
 if ( a.indexOf(";")>-1 )
  {
    MsgA("ITEMEXISTINSET",a)
  }
 
 //alert("a="+a)
 if (+a===1 && ifrset !== null && ifrset !== undefined && ifrtree !== null && ifrtree !== undefined ) 
  {
    parent.ShowTree()
    parent.ShowSet()
  }

}

function Move2Set()
{
 parent.SetChn()
 var ifrset=parent.set
 var ifrtree=parent.tree

 var tbtree=ifrtree.document.getElementById("TblTree")
 var trid,cd,chid,cdmv;
 cdmv=""

 for ( i=1; i<tbtree.rows.length; i++)
 {
   trid=tbtree.rows[i].id
   cd=trid.substr(5)
   chid="chtre"+cd
   chtree=ifrtree.document.getElementById(chid)
   if (chtree !== null && chtree !== undefined )
    {
     if (chtree.checked)
      { cdmv=cdmv+cd+";" }
    }
 }

 if (cdmv==="")
 { MsgA("CHOICEITEM");return ;}

 //alert("cdmv="+cdmv)

 var a=<m:serverExec expr='W $$MV2SET^W3TREIDK(CDMV)' varName="CDMV" varValue="cdmv" />

 //alert("a="+a)
 if (+a===1 && ifrset !== null && ifrset !== undefined && ifrtree !== null && ifrtree !== undefined ) 
  {
    //alert("MSD=<m:out expr='$G(%ARG("MSD"))' />")
    //parent.ClearSrc()
    parent.ShowSet(1)
    parent.ShowTree(0)
  }

}

</script>
</head>


<body>
<div align="center" dir="<m:out expr='$$^%W1DIR' />" >
<table class="tblmv">
 <tr><td>&nbsp;</td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" value="<m:out expr='" < --- "' />" onClick="Move2Tree()" /></td></tr>
 <tr><td></td></tr>
 <tr> <td align="center"><input type="button" value="<m:out expr='" --- > "' />" onClick="Move2Set()" /></td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w3save.jpg" name="save" id="saveid" alt="<m:out expr='$$^%W1DICT("SAVE")' />" style="cursor:pointer" onClick="parent.Save()" /></td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w4del.jpg" id="delid" alt="<m:out expr='$$^%W1DICT("DELETE")' />" style="cursor:pointer" onClick="parent.DelTree()" /></td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w3print.jpg" id="printid" alt="<m:out expr='$$^%W1DICT("PRINT")' />" style="cursor:pointer" onClick="parent.PrintTree()" /></td></tr>
 <tr><td>&nbsp;</td></tr>
 <tr><td align="center"><img src="w3close.jpg" id="backid" alt="<m:out expr='$$^%W1DICT("BACK")' />" style="cursor:pointer" onClick="Back()" /></td></tr>
</table>
</div>
</m:session>
</body>
</html>





