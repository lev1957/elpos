function ItemTreeTable()
{
 SaveBack()
 var prm="ItemTreeTable"
 var a=<m:serverExec expr='K @$$TMP^W4EZM D KILL^%W1PRM("MAIN") W 1' varName='PRM' varValue='prm' />
 var to="w4ezmed.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&PRKUP=1&NEW=1"
 self.location.replace(to)
}

function StockItemTreeTable()
{
 SaveBack()
 var prm="StockItemTreeTable"
 var a=<m:serverExec expr='K @$$TMP^W4EZM D KILL^%W1PRM("MAIN") W 1' varName='PRM' varValue='prm' />
 var to="w4ezmed.jsp?JB="+GetJB()+"&MSD=<m:out expr='$$GETP^%W1PRM("MSD")' />&PRKUP=0&NEW=1"
 self.location.replace(to)
}
















































































