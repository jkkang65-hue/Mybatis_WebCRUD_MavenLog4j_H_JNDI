<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
    
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Insert title here</title>

<style type="text/css">
	#bcode_check {
		color: red;
		font-size: 10pt;
	}
</style>

<script src="https://code.jquery.com/jquery-1.12.4.min.js"></script>

<script>
$(document).ready(function() {
	
// 		$("#btnCheck").click(function() {

// 			alert("btnCheck is clicked...");
			
// 			var param = "mcode=" + $("#mcode").val();
			
// 			$.ajax({

// 				type: "POST",
// 				url: "CheckIsMemberCodeAjaxPro",
// 				data: param,
// 				success: function(data) {
					
// 					$("#result").html(data);
// 				}
				
// 			});		


	$("#bcode").keyup(function() {

//		alert("key is clicked...");
			
		var param = "bcode=" + $("#bcode").val();
			
		$.ajax({

			type: "POST",
			url: "CheckIsBookCodeProAjaxServlet",
			data: param,
			success: function(data) {
				
//				alert("data : " + data);
					
				$("#result").html(data);
			}				
		});			
	});
});

</script>

<script type="text/javascript" src="./js/script.js"></script>
<script type="text/javascript" src="./js/bookmanage.js"></script>
<link rel="stylesheet" href="./css/table.css" type="text/css">
</head>
<body>

<br>
<center>
	<form method="post" name="login_form" action="loginProcess.do" onsubmit="return loginValidate();">
		<table width='380' border='0'>		
			<tr>
				<td colspan=2><b>@ Login 화면</b></td>
			</tr>		
			<tr>
				<td colspan=2>&nbsp;</td>
			</tr>
			<tr>
				<td align="center">Username</td>
				<td align="center">
					<input type="text" size="8" maxlength="8" style="ime-mode:disabled" name="username" id="username" />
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
				<td colspan=2>&nbsp;</td>
			</tr>												
			<tr>
			    <td colspan=2 align="center"> 
	      			<input type="submit" value="Login">
				</td>
			</tr>
		</table>
	</form>
</center>

</body>
</html>