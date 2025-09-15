package com.action;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.persistence.Action;

public class LoginFormAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Throwable {

		System.out.println("Debug> username : " + request.getParameter("username"));
		System.out.println("Debug> password : " + request.getParameter("password"));
		
		return "login_form.jsp";
	}
}