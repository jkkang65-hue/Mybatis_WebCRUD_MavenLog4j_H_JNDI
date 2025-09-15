<%@ page language="java" contentType="text/html; charset=UTF-8"	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://tiles.apache.org/tags-tiles" prefix="tiles" %>

<tiles:insertDefinition name="homePage">
	<tiles:putAttribute name="body">

<div class="body">	

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>login_form.jsp</title>

<script type="text/javascript" src="./js/script.js"></script>
<script type="text/javascript" src="./js/search.js"></script>

</head>


<body>

<!-- 	<a href=listView.do>[list]</a> -->
<!-- 	<a href=insertForm.do>[insert]</a> -->
<!-- 	<br> -->
<!-- 	------------------------------------------------------------------ -->
	<form method="post" name="login_form" action="loginProcess.do" onsubmit="return loginValidate();">
		<table width="200" border="0">		
			<tr>
				<td colspan=2><b>@ Login 화면</b></td>
			</tr>		
			<tr>
				<td colspan=2>&nbsp;</td>
			</tr>
			<tr>
				<td align="center">Username</td>
				<td align="center">
					<input type="text" size="8" maxlength="8" style="ime-mode:disabled" name="id" id="id" />
				</td>
			</tr>
			<tr>
				<td align="center">Password</td>
				<td align="center">
					<input type="password" size="9" maxlength="9" name="password" />
				</td>
			</tr>
			<tr>
				<td colspan=2>&nbsp;</td>
			</tr>
			<tr>
				<td colspan=2>&nbsp;</td>
			</tr>			
									
			<tr>
			    <td colspan=2 align="center"> 
	      			<input type="submit" value="Login">
				</td>
			</tr>
		</table>
	</form>

</body>
</html>

</div>

	</tiles:putAttribute>
</tiles:insertDefinition>