package com.action;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.PersonDao;
import com.mybatis.MyBatisConnectionFactory;
import com.persistence.Action;
import com.vo.Person;

public class UpdateFormAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Throwable {

		PersonDao personDao = new PersonDao(MyBatisConnectionFactory.getSqlSessionFactory());

		int id = Integer.parseInt(request.getParameter("id"));

		//out.println("debug> id : " + id + "<br>");
		
		Person person = new Person();
		
		person = personDao.selectById(id);
		
		request.setAttribute("person", person);
		
		return "update_form.jsp";
	}
}