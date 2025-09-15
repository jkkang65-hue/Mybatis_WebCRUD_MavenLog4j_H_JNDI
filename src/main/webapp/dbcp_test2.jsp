<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="UTF-8"%>

<%@ page import="javax.naming.*" %>
<%@ page import="javax.sql.*" %>
<%@ page import="org.apache.tomcat.dbcp.dbcp2.*" %>

여기까지 성공<br>

<% 
// 	Context initContext = new InitialContext();
//   	Context envContext  = (Context)initContext.lookup("java:/comp/env");
  	
	Context context = new InitialContext();
	DataSource ds = (DataSource)context.lookup("java:comp/env/jdbc/BasicJspDB");
	
  
//  	DataSource ds = (DataSource)envContext.lookup("jdbc/BasicJspDB");
 	
	BasicDataSource bds = (BasicDataSource)ds;
//  	String dbname  = "";

	out.println("여기까지 성공!!!<br>");
	
	out.println("bds.getNumActive() = " + bds.getNumActive() + "<br>");
	out.println("bds.getMaxTotal() = " + bds.getMaxTotal() + "<br>");
	out.println("bds.getMaxIdle() = " + bds.getMaxIdle() + "<br>");
	out.println("bds.getMaxWaitMillis() = " + bds.getMaxWaitMillis() + "<br>");
	
// 	int bdsMaxActive = bds.getMaxActive();
// 	int bdsNumIdle = bds.getNumIdle();
// 	long bdsMaxWait = bds.getMaxWait(); 
	
%>



<%-- <% 
 	Context initContext = new InitialContext();
 	Context envContext  = (Context)initContext.lookup("java:/comp/env");
 	DataSource ds = (DataSource)envContext.lookup("jdbc/BasicJspDB");
 	
 	BasicDataSource bds = (BasicDataSource)ds;
 	String dbname  = "";

 	out.println("여기까지 성공);

	try {
		int bdsNumActive = bds.getNumActive();
		int bdsMaxActive = bds.getMaxActive();
		int bdsNumIdle = bds.getNumIdle();
		long bdsMaxWait = bds.getMaxWait();      
		
		String fontcolor  = "";      
	
		if (bdsNumActive <= 400) {     
			fontcolor = "<font color='green'>";
		} 
		else if (bdsNumActive > 400 && bdsNumActive <= 500)
		{
			fontcolor = "<font color='orange'>";
		}
		else {
			fontcolor = "<font color='red'>";
		}

%>
  

<table cellpadding='3' cellspacing='0' border='1'>
	   
	<tr>
		    
		<td colspan='4' align='center'><b><%=dbname%></b> DataSource</td>   
	</tr>
	   
	<tr>
		    
		<td height='24' align='center' alt='connections that are processing'>#Active Connections</td>    
		<td height='24' align='center' alt='total size of pool'>Maximum	Active Connections</td>    
		<td height='24' align='center' alt='connections that are idle in the pool'># of Idle
			Connections</td>    
		<td height='24' align='center'>Maxium Wait period before timeout</td>   
	</tr>
	   
	<tr>
		    
		<td align='right'><%=fontcolor%><%=bdsNumActive%></font></td>    
		<td align='right'><%=bdsMaxActive%></td>    
		<td align='right'><%=bdsNumIdle%></td>    
		<td align='right'><%=bdsMaxWait%></td>   
	</tr>
	  
</table>

<%
	} catch(Exception e) {
			out.println(e.toString());
	}
	
%>
 --%>