<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://tiles.apache.org/tags-tiles" prefix="tiles"%>

<html>
    <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Default tiles template</title>
    
<style type="text/css">

	* {
		margin: 0;
		padding: 0;
	}
	
	html {
		height: 100%;
	}
	    
	body {
        margin:0px;
        padding:0px;
        height:100%;
        overflow:hidden;
    }
 
    .page {
     	border: 1px solid blue;
        min-height:100%;
        position:relative;
    }
     
    .header {
    	border: 1px solid red;    
/*         padding:10px; */
		text-align:center;
		width:100%;
        height:40px;
    }
    
    .footer {
    	border: 1px solid red;
        text-align:center;
/*         position:relative; */
/*		position:absolute;*/			/* 절대좌표 */
        width:100%;
        height:40px;
         
/* 		width:100%; */
/*         height:40px; */
/* 		margin-top: -40px; */
/*         clear:both; */
/*         position:absolute; */
/* 		bottom:0px; */
/* 		left:0px; */
/* 		clear:both; */
    }    
     
    .content {
     		border:1px solid green;
     		background-color: white;
     		min-height: -moz-calc(100% - 100px);		/* for Chrome, Safari */
     		min-height: -webkit-calc(100% - 100px);	/* for Firefox */
     		min-height: calc(100% - 87px);			/* for IE */
/*     		position: relative; */
/*             width:100%; */
/*             height:400px; */
/*             height:100%; */
/*			overflow: auto;*/
/*			padding-top:10px;*/            
/* 			padding-bottom:40px;*/
/* 			overflow:hidden; */
            /*padding-bottom:20px;*/ /* Height of the footer element */
            /*overflow:hidden;*/
    }
     
    .menu {
    	border:5px solid cyan;			/* solid, dotted, dashed, double */
        /*padding:50px 10px 0px 10px;*/	/* top, right, bottom, left */
        margin:0px 0px 0px 0px;
		padding:0px 0px 0px 0px;	/* top, right, bottom, left */
        width:100px;
        height:100%;
        float:left;
    }
 
    .body {
    	border:5px solid purple;
    	height:100%;
    	width:100%;
    	float:left;
        margin:20px 50px 50px 20px;		/* top, right, bottom, left, 시계방향 */
    }
     
    </style>
</head>

<body>

    <div class="page">
        <tiles:insertAttribute name="header" />
        
        <div class="content">
            <tiles:insertAttribute name="menu" />
            <tiles:insertAttribute name="body" />
        </div>
        
        <tiles:insertAttribute name="footer" />
    </div>

</body>
</html>