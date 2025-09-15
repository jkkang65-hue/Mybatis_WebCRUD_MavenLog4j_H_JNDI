package com.action;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.PersonDao;
import com.mybatis.MyBatisConnectionFactory;
import com.persistence.Action;
import com.vo.Person;

public class UpdateAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Throwable {

		PersonDao personDao = new PersonDao(MyBatisConnectionFactory.getSqlSessionFactory());

		Person person = new Person();
		
		person.setId(Integer.parseInt(request.getParameter("id")));
		person.setName(request.getParameter("name"));
		person.setSex(request.getParameter("sex"));
		person.setAge(Integer.parseInt(request.getParameter("age")));
		person.setBirth(request.getParameter("birth"));
		
		personDao.update(person);
		
		return "/";
	}
}