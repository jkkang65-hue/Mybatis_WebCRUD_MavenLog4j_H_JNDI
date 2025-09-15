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
/*         margin:0px; */
/*         padding:0px; */
/*         height:100%; */
/* 		overflow: auto; */
/*         overflow:hidden; */
    }
 
    .page {
/*      	border: 0px solid blue; */
/*      	height: 100%; */
			min-height:100%;
/*         position:relative; */
    }
     
    .header {
    	border: 0px solid red;    
/*         padding:10px; */
		text-align:center;
		width:100%;
/*         height:40px; */
		min-height: 40px;
		overflow: auto;
        
    }
    
    .footer {
    	border: 0px solid red;
        text-align:center;
/*         position:relative; */
/*		position:absolute;*/			/* 절대좌표 */
        width:100%;
        height:40px;
        overflow: auto;
         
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
     		border:0px solid green;
     		background-color: white;
     		min-height: -moz-calc(100% - 87px);		/* for Chrome, Safari */
     		min-height: -webkit-calc(100% - 88px);	/* for Firefox */
     		min-height: calc(100% - 86px);			/* for IE */
/*      		overflow: auto; */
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
    	border:1px solid cyan;			/* solid, dotted, dashed, double */
/*     	position: relative; */
        padding:0px 0px 0px 0px;		/* top, right, bottom, left */
/*         margin:0px 0px 0px 0px; */
		/*padding:0px 0px 0px 0px;*/	/* top, right, bottom, left */
        width:150px;
/*         height:100%; */
		min-height: -moz-calc(100% - 95px);
		min-height: -webkit-calc(100% - 95px);
        min-height: calc(100% - 95px);
        
/* 		min-height: -moz-calc(100% - 95px); */
/* 		min-height: -webkit-calc(100% - 95px); */
/*         min-height: calc(100% - 95px); */
        float:left;
/*         overflow: auto; */
    }
 
    .body {
    	border: 1px solid purple;
    	position: relative;
    	width: calc(100% - 174px);
		min-height: -moz-calc(100% - 95px);
		min-height: -webkit-calc(100% - 95px);
        min-height: calc(100% - 95px);
/*     	height:100%; */
/*     	width:100%; */
    	float: left;
		/*overflow: auto;*/			/* visible; */
        /*margin:20px 50px 50px 20px;*/		/* top, right, bottom, left, 시계방향 */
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