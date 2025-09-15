<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://tiles.apache.org/tags-tiles" prefix="tiles" %>

<tiles:insertDefinition name="homePage">
	<tiles:putAttribute name="body">

<div class="body">

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>insert_form.jsp</title>

<script type="text/javascript" src="./js/script.js"></script>

<link rel="stylesheet" href="//code.jquery.com/ui/1.11.4/themes/smoothness/jquery-ui.css">
<!-- <link rel="stylesheet" href="http://jqueryui.com/resources/demos/style.css"> -->

<script src="//code.jquery.com/jquery-1.10.2.js"></script>
<script src="//code.jquery.com/ui/1.11.4/jquery-ui.js"></script>


<!-- Javascript -->
<script>
	$(function()
	{
		$("#datepicker").datepicker(
		{
			//appendText : "(yy-mm-dd)",
			changeYear: true,
			dateFormat : "yy-mm-dd",	// default : mm/dd/yy
			yearRange: "1950:2020",
			//dayNames : [ '일요일', '월요일', '화요일', '수요일', '목요일', '금요일', '토요일' ]
			dayNamesMin : [ '일', '월', '화', '수', '목', '금', '토' ]
			//altField : "#datepicker",
			//altFormat : "DD, d MM, yy"
		});
	});
	

// 	jQuery(function($) {
// 		$.datepicker.regional['ko'] = {
// 			closeText : '닫기',
// 			prevText : '이전달',
// 			nextText : '다음달',
// 			currentText : '오늘',
// 			monthNames : [ '1월', '2월', '3월', '4월', '5월', '6월',
// 			'7월', '8월', '9월', '10월', '11월', '12월' ],
// 			monthNamesShort : [ '1월', '2월', '3월', '4월', '5월', '6월',
// 			'7월', '8월', '9월', '10월', '11월', '12월' ],
// 			dayNames : [ '일요일', '월요일', '화요일', '수요일', '목요일', '금요일', '토요일' ],
// 			dayNamesShort : [ '일', '월', '화', '수', '목', '금', '토' ],
// 			dayNamesMin : [ '일', '월', '화', '수', '목', '금', '토' ],
// 			weekHeader : 'Wk',
// 			dateFormat : 'yy-mm-dd',
// 			firstDay : 0,
// 			isRTL : false,
// 			showMonthAfterYear : true,
// 			yearSuffix : '년'
// 		};

// 		$.datepicker.setDefaults($.datepicker.regional['ko']);
// 	});
</script>

</head>

<body>



<!-- 	<a href=listView.do>[list]</a> -->
<!-- 	<br> --------------------------------- -->
<!-- 	<br> -->

	<b>@ Insert</b>
	<br>
	<br>

	<form method="post" name="writeform" action="insert.do"	onsubmit="return writeSave()">
		<table>
<!-- 			<tr> -->
<!-- 				<td colspan=2><b>@ Insert</b></td> -->
<!-- 			</tr> -->
			<tr>
				<td align="right">이 름 :</td>
				<td><input type="text" size="10" maxlength="10" name="name">
				</td>
			</tr>
			<tr>
				<td align="right">성 별 :</td>
				<td><select name="sex">
						<option value="남자" selected>남자</option>
						<option value="여자">여자</option>
				</select></td>
			</tr>
			<tr>
				<td align="right">나 이 :</td>
				<td><input type="text" size="3" maxlength="3" name="age">
				</td>
			</tr>
			<tr>
				<td align="right">생 일 :</td>
				<td><input type="text" id="datepicker" size="10" maxlength="10"
					name="birth"></td>
			</tr>
			<tr>
				<td></td>
			</tr>
			<tr>
				<td colspan=2 align="center"><input type="submit" value="확인">
				</td>
			</tr>
		</table>
	</form>

</body>
</html>

</div>

	</tiles:putAttribute>
</tiles:insertDefinition>