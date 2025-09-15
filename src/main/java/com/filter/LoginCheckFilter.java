package com.filter;

import java.io.IOException;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class LoginCheckFilter implements Filter {

	@Override
	public void init(FilterConfig arg0) throws ServletException {
		
	}
	
	@Override
	public void doFilter(ServletRequest request, ServletResponse response,
			FilterChain chain) throws IOException, ServletException {

//		request.setCharacterEncoding("UTF-8");
		
		HttpServletRequest req = (HttpServletRequest)request;
		HttpServletResponse res = (HttpServletResponse)response;
		
		System.out.println("Debug> @@@@@@@@@@@ Start of LoginFilter  @@@@@@@@@@@ ");
		
		HttpSession session = req.getSession();
		System.out.println("Debug> session : " + session);
		
		String uri = req.getRequestURI();
		
		System.out.println("Debug> Request URI : " + uri);
		System.out.println("Debug> uri.indexOf(\"loginProcess.do\") : " + uri.indexOf("loginProcess.do")); 
		
		// loginProcess.do 가 아니면 아래 호출
		if (uri.indexOf("loginProcess.do") < 0) {
			String id = (String)session.getAttribute("id");
			
			System.out.println("Debug> id : " + id);
			//System.out.println("Debug> password : " + password);
			
			// id가 세션에 없다면, Login 화면으로...
			if (id == null || id.trim().length() == 0) {
				System.out.println("Debug> forward : login_form.jsp");
				
				//res.sendRedirect("login_form.jsp");
				//res.sendRedirect("loginFormProcess.do");
				//req.getRequestDispatcher("login_form.jsp").forward(req, res);
				System.out.println("Debug> req.getContextPath() : " + req.getContextPath());
				
				req.getRequestDispatcher("login_form.jsp").forward(req, res);
				//res.sendRedirect(req.getContextPath());

				System.out.println("Debug> @@@@@@@@@@@  End of LoginFilter  @@@@@@@@@@@ ");				
				
				return;
			}
			else {// loginProcess.do 면 아래 호출
				System.out.println("Debug> " + id + " 님의 요청입니다. 패스합니다.");
			}
		}
//		else { // loginProcess.do 요청이 오면, 로그인을 시도했으므로 패스한다.
//			System.out.println("Debug> 로그인 요청이 들어왔습니다. 패스합니다.");
//		}

		System.out.println("Debug> @@@@@@@@@@@  End of LoginFilter  @@@@@@@@@@@ ");
		
		// 가던길로 가세요
		chain.doFilter(request, response);
	}
	
	@Override
	public void destroy() {

	}
}