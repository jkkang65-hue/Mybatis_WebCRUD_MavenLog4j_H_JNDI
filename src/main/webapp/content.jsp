<%@ page language="java" contentType="text/html; charset=UTF-8"	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://tiles.apache.org/tags-tiles" prefix="tiles" %>

<tiles:insertDefinition name="homePage">
	<tiles:putAttribute name="body">
	
<div class="body">

<!-- <a href=listView.do>[list]</a> -->
<!-- <a href=insertForm.do>[insert]</a> -->
<!-- <br> -->
<!-- --------------------------------- -->
	<b>@ Content</b>
	<br>
	<br>

	<table>
<!-- 		<tr> -->
<!-- 			<td colspan=2><b>@ Content</b></td> -->
<!-- 		</tr> -->
	
		<tr>
			<td align="right">Id :</td>
			<td>${person.id}</td>
		</tr>
	
		<tr>
			<td align="right">Name :</td>
			<td>${person.name}</td>
		</tr>
		<tr>
			<td align="right">Sex :</td>
			<td>${person.sex}</td>
		</tr>
		<tr>
			<td align="right">Age :</td>
			<td>${person.age}</td>
		</tr>
		<tr>
			<td align="right">Count :</td>
			<td>${person.rcount}</td>
		</tr>
		<tr>
			<td align="right">Date :</td>
			<td>${person.date}</td>
		</tr>
		<tr>
			<td align="right">Birth :</td>
			<td>${person.birth}</td>
		</tr>
	
		<tr>
			<td>&nbsp;</td>
			<td>&nbsp;</td>
		</tr>
		<tr>
			<td align="center"><input type="button" value="수정"
				onclick="document.location.href='updateForm.do?id=${person.id}'">
				<input type="button" value="삭제"
				onclick="document.location.href='delete.do?id=${person.id}'">
			</td>
		</tr>
	</table>

</div>

	</tiles:putAttribute>
</tiles:insertDefinition>