<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<%-- <%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %> --%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<!--		<spring:url value="home.jsp" var="homeUrl" htmlEscape="true"/> -->

<style>
	.td {
		padding-top: 10px;
		padding-bottom: 10px;
		padding-left: 10px;
	}
	
	a:hover, a:visited, a:link, a:active
	{
    	text-decoration: none;
	}
</style>

<div class="menu">

	<table border="0" width="100%">
		<tr>
			<td class="td" align="center"><b>Menu</b></td>
		</tr>
		<tr>
			<td class="td" align="center">&nbsp;</td>
		</tr>		
		<tr>
			<td class="td">
				<c:url value="menuHome.do" var="homeUrl" />
				<a href="${homeUrl}">Home</a>
			</td>
		</tr>
		<tr>
			<td class="td">
				<c:url value="menuAbout.do" var="aboutUrl" />
	            <a href="${aboutUrl}">About</a>
			</td>
		</tr>
		<tr>
			<td class="td">
				<c:url value="listView.do" var="listViewUrl" />
	            <a href="${listViewUrl}">List</a>
			</td>
		</tr>
		<tr>
			<td class="td">
				<c:url value="insertForm.do" var="insertFormUrl" />
	            <a href="${insertFormUrl}">Insert</a>
			</td>
		</tr>
	</table>
<br>
<br>

<c:choose>
	<c:when test="${sessionScope.id != null}">
		<table border="0" width="100%">
			<tr>
				<td>id</td>
				<td>${id}</td>
			</tr>
			<tr>
				<td>pw</td>
				<td>${password}</td>
			</tr>
			<tr>
				<td>&nbsp;</td>
			</tr>	
			<tr><td align="center" colspan="2"><a href=logoutProcess.do>Logout</a></td></tr>
		</table>
	</c:when>
</c:choose>
<!-- Menu -->
<!-- <br> -->
<!-- <br> -->
<!--     <ul> -->
<!--         <li> -->
<%-- 			<c:url value="home.jsp" var="homeUrl" /> --%>
<%--             <a href="${homeUrl}">Home</a> --%>
<!--         </li> -->
        
<!--         <li> -->
<%-- 			<c:url value="about.jsp" var="aboutUrl" /> --%>
<%--             <a href="${aboutUrl}">About</a> --%>
<!--         </li> -->
        
<!-- 		<li> -->
<%-- 			<c:url value="listView.do" var="listViewUrl" /> --%>
<%--             <a href="${listViewUrl}">List</a> --%>
<!--         </li> -->
        
<!--         <li> -->
<%-- 			<c:url value="insertForm.do" var="insertFormUrl" /> --%>
<%--             <a href="${insertFormUrl}">Insert</a> --%>
<!--         </li> -->
<!--     </ul> -->
</div>


<!-- <ul style="list-style:none;line-height:28px"> -->
<!-- 	<li> -->
<!-- 		Home	 -->
<!-- 	</li> -->
<!-- 	<li> -->
<!-- 		List	 -->
<!-- 	</li>	 -->
<!-- </ul>	 -->