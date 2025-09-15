function loginValidate() {
	var form = document.login_form;

	if (!form.username.value) {
		alert("Username을 입력하세요.");
		form.username.focus();
		
		return false;
	}
	
//	if (!writeform.age.value) {
//		alert("나이를 입력하세요.");
//		
//		writeform.age.focus();
//		return false;
//	} else	if (writeform.age.value < 1 || writeform.age.value > 100) {
//		alert("나이는 1보다 작거나 100보다 클수 없습니다.");
//		
//		writeform.age.focus();
//		return false;
//	}
	
	if (!form.password.value) {
		alert("Password를 입력하세요.");
		form.password.focus();
		
		return false;
	}
}

/*
function goPage(pages, lines, sortItem, sortMethod, keyfield, keyword, compare) {
	
//	alert("####");
	
//	alert("lines : " + lines);
	
	var url = 'listView.do';
	
	url += '?' + "pages=" + pages + "&lines=" + lines + "&sort_item=" + sortItem + "&sort_method=" + sortMethod + "&keyfield=" + keyfield + "&keyword=" + keyword + "&compare=" + compare;
	
	alert("url = " + url);
	
	location.href = url;	
}
*/

function goPage(pages, lines, sortItem, sortMethod, keyfield, keyword, compare)
{
	// window.location 객체는 window prefix를 생략하고 사용할 수 있다
	// var url = window.location.pathname;
	
	/**
	 * 1. 첫번째 방법
	 */
//	var url = location.pathname;
//	var urlsplit = url.split("/");
//	var length = urlsplit.length;
//	var action = urlsplit[length-1];
	
//	alert("pathname : " + window.location.pathname);
//	alert("url : " + url);
//	alert("urlsplit : " + urlsplit);
//	alert("length : " + length);
//	alert("action : " + action);
	
	/**
	 * 2. 두번째 방법 (한줄에 가능)
	 */	
	// slice(-1) = slice(length + (-1))
	var action = window.location.pathname.split("/").slice(-1);
//	alert("action : " + action);

	var url = action;
		
	url += '?' + "pages=" + pages + "&lines=" + lines + "&sort_item=" + sortItem + "&sort_method=" + sortMethod + "&keyfield=" + keyfield + "&keyword=" + keyword + "&compare=" + compare;
	
	//alert("url = " + url);
	
	location.href = url;	
}

//인터넷에서 구한 소스코드
function PopupCenter(url, title, w, h) {
    // Fixes dual-screen position                         Most browsers      Firefox
    var dualScreenLeft = window.screenLeft != undefined ? window.screenLeft : screen.left;
    var dualScreenTop = window.screenTop != undefined ? window.screenTop : screen.top;

    var width = window.innerWidth ? window.innerWidth : document.documentElement.clientWidth ? document.documentElement.clientWidth : screen.width;
    var height = window.innerHeight ? window.innerHeight : document.documentElement.clientHeight ? document.documentElement.clientHeight : screen.height;

    var left = ((width / 2) - (w / 2)) + dualScreenLeft;
    var top = ((height / 2) - (h / 2)) + dualScreenTop;
    
//    var newWindow = window.open(url, title, 'scrollbars=yes, width=' + w + ', height=' + h + ', top=' + top + ', left=' + left);
    var newWindow = window.open(url, '', 'menubar=no, status=no, toolbar=no, scrollbars=yes, width=' + w + ', height=' + h + ', top=' + top + ', left=' + left);    

    // Puts focus on the newWindow
    if (window.focus) {
        newWindow.focus();
    }
}

function loginFormServlet(url) {

//	alert("url : " + url);
	
	// 팝업창 속도를 빠르기 하기 위해서 2번째 인자를 '' 로 한다.
//	window.open(url, 'insert', 'width=400, height=300, menubar=no, status=no, toolbar=no');
//	window.open(url, '', 'width=400, height=320, menubar=no, status=no, toolbar=no');
	PopupCenter(url, '', 400, 320);
	
	return false;	
}