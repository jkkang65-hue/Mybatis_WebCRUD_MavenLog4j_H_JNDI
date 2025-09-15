<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://tiles.apache.org/tags-tiles" prefix="tiles" %>

<tiles:insertDefinition name="homePage">
	<tiles:putAttribute name="body">
	
		<div class="body">
            <h1>About page !</h1><br>
 
            <p>This is a simple example of Tiles 3 integration with Spring Framework.</p>
            <p>Uses Tiles 3.0.3 and springframework 3.2.7.</P>
		</div>
	</tiles:putAttribute>
</tiles:insertDefinition>