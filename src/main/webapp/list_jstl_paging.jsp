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
<title>list_jstl_paging.jsp</title>

<script type="text/javascript" src="./js/script.js"></script>
<script type="text/javascript" src="./js/search.js"></script>

</head>


	
<%-- <body onload="initSelectOptionRadio(<%=request.getParameter("lines")%>, '<%=request.getParameter("sort_item")%>');"> --%>
<body onload="initSelectOptionRadio(${paging.recordsPerPage }, '${sortItem}', '${sortMethod}');">

<!-- 	<a href=listView.do>[list]</a> -->
<!-- 	<a href=insertForm.do>[insert]</a> -->
<!-- 	<br> -->
<!-- 	------------------------------------------------------------------ -->
	<b>@ List</b>
	<br>
	<br>

	<%-- noOfRecords = ${noOfRecords}<br> --%>
	<%-- noOfPages = ${noOfPages}<br> --%>
	<%-- recordsPerPage = ${recordsPerPage}<br> --%>
	<%-- currentPage = ${currentPage}<br> --%>

<%-- 	recordsPerPage(게시글 수) = ${paging.recordsPerPage} --%>
<%-- 	<br> firstPageNo(첫번째 페이지 번호) = ${paging.firstPageNo} --%>
<%-- 	<br> prevPageNo(이전 페이지 번호) = ${paging.prevPageNo} --%>
<%-- 	<br> startPageNo(시작 페이지) = ${paging.startPageNo} --%>
<%-- 	<br> currentPageNo(현재 페이지 번호) = ${paging.currentPageNo} --%>
<%-- 	<br> endPageNo(끝 페이지) = ${paging.endPageNo} --%>
<%-- 	<br> nextPageNo(다음 페이지 번호) = ${paging.nextPageNo} --%>
<%-- 	<br> finalPageNo(마지막 페이지 번호) = ${paging.finalPageNo} --%>
<%-- 	<br> numberOfRecords(총 레코드갯수) = ${paging.numberOfRecords} --%>
	<br>

	<br>
	<br>

	<!--  Total records -->
	<table border=0 width=650>
		<tr>
			<!-- 갯수보기 -->
			<td align=left><select
				onChange="changeSelectOptionListCount(this.options.selectedIndex);"
				id="select_list_count">
					<option value=3>3개 보기</option>
					<option value=5 selected>5개 보기</option>
					<option value=10>10개 보기</option>
					<option value=20>20개 보기</option>
			</select></td>

			<!-- 정렬컬럼 -->
			<td align=right><select
				onChange="changeSelectOptionSortItem(this.options.selectedIndex);"
				id="select_sort_item">
					<option value='ID'>ID</option>
					<option value='NAME'>NAME</option>
					<option value='AGE'>AGE</option>
			</select> <!-- 		</td> --> <!-- 정렬방식 (UP, DN) --> <!-- 		<td align=right> -->
				<input type='radio' name='sort_method' id='DESC' value='DESC'
				onClick="changeRadioSortMethod(this.value)">DN <input
				type='radio' name='sort_method' id='ASC' value='ASC'
				onClick="changeRadioSortMethod(this.value)">UP <!-- 		</td> -->

				<!-- 		<td align=right> --> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;총
				${paging.numberOfRecords} 개</td>
		</tr>
	</table>

	<table border=1 width=650
		style="border-collapse: collapse; border: 1px gray solid;">
		<tr>
			<th width='50'>Index</th>
			<th width='50'>Id</th>
			<th width='200'>Name</th>
			<th width='50'>Sex</th>
			<th width='50'>Age</th>
			<th width='50'>Count</th>
			<th width='100'>Date</th>
			<th width='100'>Birth</th>
		</tr>

		<c:forEach var="person" items="${personList}" varStatus="status">
			<tr>
				<td align=middle>${(paging.currentPageNo - 1) * paging.recordsPerPage + status.count}</td>
				<td align=middle>${person.id}</td>
				<td align=middle><a href=content.do?id=${person.id}>${person.name}</a></td>
				<td align=middle>${person.sex}</td>
				<td align=middle>${person.age}</td>
				<td align=middle>${person.rcount}</td>
				<td align=middle>${person.date}</td>
				<td align=middle>${person.birth}</td>
			</tr>
		</c:forEach>
	</table>

	<!-- Paging -->
	<!-- <table border='0' width='650'> -->
	<!-- 	<tr> -->
	<!-- 		<td colspan=6 align=right> -->
	<%-- 			<c:if test="${currentPage != 1}"> --%>
	<%-- 				<a href='personServlet.do?pages=${currentPage-1}&lines=${recordsPerPage}&sort_item=${sortItem}&sort_method=${sortMethod}&keyfield=${cri.keyfield}&keyword=${cri.keyword}&compare=${cri.compare}'>[Prev]</a> --%>
	<%-- 			</c:if> --%>
	<%-- 			<c:if test="${currentPage < noOfPages}"> --%>
	<%-- 				<a href='personServlet.do?pages=${currentPage+1}&lines=${recordsPerPage}&sort_item=${sortItem}&sort_method=${sortMethod}&keyfield=${cri.keyfield}&keyword=${cri.keyword}&compare=${cri.compare}'>[Next]</a> --%>
	<%-- 			</c:if> --%>
	<!-- 		</td> -->
	<!-- 	</tr> -->
	<!-- </table> -->

	<!-- Paging -->
	<table border='0' width='650'>
		<tr>
			<td align='right'><jsp:include page="paging.jsp" flush="true">
					<jsp:param name="recordsPerPage" value="${paging.recordsPerPage}" />
					<jsp:param name="sortItem" value="${sortItem}" />
					<jsp:param name="sortMethod" value="${sortMethod}" />
					<jsp:param name="cri" value="${cri}" />

					<jsp:param name="firstPageNo" value="${paging.firstPageNo}" />
					<jsp:param name="prevPageNo" value="${paging.prevPageNo}" />
					<jsp:param name="startPageNo" value="${paging.startPageNo}" />
					<jsp:param name="currentPageNo" value="${paging.currentPageNo}" />
					<jsp:param name="endPageNo" value="${paging.endPageNo}" />
					<jsp:param name="nextPageNo" value="${paging.nextPageNo}" />
					<jsp:param name="finalPageNo" value="${paging.finalPageNo}" />
				</jsp:include></td>
		</tr>
	</table>


	<!-- Search -->
	<table border='0' width='650'>
		<tr>
			<td colspan=6 align=middle>
				<form name="search" method="post">
					<select name="keyfield">
						<option value="name"
							<c:out value="${cri.keyfield eq 'name' ? 'selected' : ''}" />>
							Name</option>
						<option value="sex"
							<c:out value="${cri.keyfield eq 'sex' ? 'selected' : ''}" />>
							Sex</option>
						<option value="age"
							<c:out value="${cri.keyfield eq 'age' ? 'selected' : ''}" />>
							Age</option>
					</select> <input type="radio" name="compare" value="equals"
						<c:out value="${(cri.compare eq null) || (cri.compare eq 'equals') ? 'checked' : ''}" />>같음
					<input type="radio" name="compare" value="contains"
						<c:out value="${cri.compare eq 'contains' ? 'checked' : ''}" />>포함
					<input type="text" name="keyword" value="${cri.keyword}"
						onkeydown="if (event.keyCode == 13)
										document.getElementById('btnSearch').click()" />
					<input type="button" id="btnSearch" value="검색"
						onclick="searchCheck(form)" />
				</form>
			</td>
		</tr>
	</table>
	

</body>
</html>

</div>

	</tiles:putAttribute>
</tiles:insertDefinition>