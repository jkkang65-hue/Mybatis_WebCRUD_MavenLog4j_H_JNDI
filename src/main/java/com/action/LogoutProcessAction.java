package com.action;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.persistence.Action;

public class LogoutProcessAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Throwable {

		HttpSession session = request.getSession();
		
		if (session.getAttribute("id") != null) {
			session.removeAttribute("id");
			
			System.out.println("Debug> $$$$$$$$$$$$$$$$$$$$$$$$$$$");
			System.out.println("Debug> $$$$$$$$$$$$$$$$$$$$$$$$$$$");
			System.out.println("Debug> $id$ is cleared...");
			System.out.println("Debug> $$$$$$$$$$$$$$$$$$$$$$$$$$$");
			System.out.println("Debug> $$$$$$$$$$$$$$$$$$$$$$$$$$$");
		}
		
		//response.sendRedirect("login_form.jsp");
		// 아래를 사용하면 URL에는 /logoutProcess.do 가 그대로 표기됨
		//request.getRequestDispatcher("login_form.jsp").forward(request, response);
		//request.getRequestDispatcher("main.do").forward(request, response);
		System.out.println("Debug> Context Path : " + request.getContextPath());
		
		//response.sendRedirect(request.getContextPath());
		return "/";
	}
}