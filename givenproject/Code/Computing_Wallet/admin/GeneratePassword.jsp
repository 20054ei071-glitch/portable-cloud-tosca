<%@page import="java.util.Random" %>
<%
  final char[] symbols = new char[36];


  for (int idx = 0; idx < 10; ++idx)
    symbols[idx] = (char) ('0' + idx);
  for (int idx = 10; idx < 36; ++idx)
    symbols[idx] = (char) ('a' + idx - 10);

 final Random random = new Random();

 final char[] buf;
  buf = new char[6];
  for (int idx = 0; idx < buf.length; ++idx) 
    buf[idx] = symbols[random.nextInt(symbols.length)];

	String s=String.valueOf(buf);
	
	System.out.println("The Val is:******************"+ s);
	out.println(s);
%>