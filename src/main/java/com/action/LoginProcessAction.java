package com.action;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.UserDao;
import com.mybatis.MyBatisConnectionFactory;
import com.persistence.Action;
import com.vo.User;

public class LoginProcessAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Throwable {

//		System.out.println("Debug> username : " + request.getParameter("username"));
//		System.out.println("Debug> password : " + request.getParameter("password"));
		
		System.out.println("^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^");
		System.out.println("^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^");
		System.out.println("^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^");
		
		request.setCharacterEncoding("UTF-8");
		
		System.out.println("Debug> LoginProcess:doPost() is called...");

		System.out.println("Debug> request.getParameter(\"id\") : " + request.getParameter("id"));
		System.out.println("Debug> request.getParameter(\"password\") : " + request.getParameter("password"));
		
		HttpSession session = request.getSession();
		
		User user = new User(request.getParameter("id") == null ? "" : request.getParameter("id"),
				request.getParameter("password") == null ? "" : request.getParameter("password"));

		// loginProcess.do : 정상적인 Form 요청으로 넘어온 거라면
		if (isRequestViaForm(user)) {
			System.out.println("Debug> isRequestViaForm : OK");
			
			if (session.getAttribute("id") != null)
				session.removeAttribute("id");
			
			System.out.println("Debug> session.getAttribute(id) : " + session.getAttribute("id"));

			UserDao userDao = new UserDao(MyBatisConnectionFactory.getSqlSessionFactory());
			
			if (userDao.login(user)) {
				session.setAttribute("id", user.getId());
				session.setAttribute("password", user.getPassword());
				
				System.out.println("Debug> Valid Login try (Password Correct)...");
			}
			else
				System.out.println("Debug> Invalid Login try (Wrong Password or Wrong ID)...");
		}
		else
			System.out.println("Debug> isRequestViaForm : NO");
		
		System.out.println("Debug> Before calling main.do...");
		
//		response.sendRedirect("main.do");
		//response.sendRedirect(request.getContextPath());
		//return request.getContextPath();
		return "/";
		
		//request.getRequestDispatcher("main.do").forward(request, response);
	}
	
	boolean isRequestViaForm(User userVO) {
		
		// Form을 통한 정상적인 요청
		if (userVO.getId().length() == 0 || userVO.getPassword().length() == 0)
				return false;

		return true;
	}
}