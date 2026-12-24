<html>
<head>
<title>Context </title>
<body>


<%@ page import="java.net.URLDecoder"%>
<%@ page import="java.io.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.text.*" %>
<%
String urlpr=request.getQueryString();
//out.println("orig url"+urlpr);
urlpr = URLDecoder.decode(urlpr,"UTF-8");
//out.println("decoded"+urlpr);
DateFormat df = new SimpleDateFormat("yyyyMMdd");
String nameOfTextFile="/tmp/kp"+ df.format(new Date());

StringBuffer sbuf = new StringBuffer(urlpr.length());

for ( int i =0;i< urlpr.length();i++){
    int c = urlpr.charAt(i);
    if (c > 96 && c < 123 ){
        c-=32;
	//out.println("true uni");
    }
    if (c > 1487 && c < 1521){
        c-=1392;
	//out.println("true uni");
    }
    if (c > 223 && c < 256) {
        c-=128;
//	out.println("true win");
    }
    sbuf.append((char)c);
}
try {
	PrintWriter pw =new PrintWriter(new FileOutputStream(nameOfTextFile,true));
	pw.println(sbuf.toString());
	pw.close();
} catch(IOException e) {
 out.println(e.getMessage());
 }


//out.println(sbuf.toString());
//response.sendRedirect("w3ordrcv.jsp?"+ sbuf.toString()); 

%>

</body
</html>




