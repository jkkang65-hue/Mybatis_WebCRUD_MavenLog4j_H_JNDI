package com.action;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.PersonDao;
import com.mybatis.MyBatisConnectionFactory;
import com.persistence.Action;

public class DeleteAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Throwable {

		System.out.print("########");
		
		PersonDao personDao = new PersonDao(MyBatisConnectionFactory.getSqlSessionFactory());
		
		personDao.delete(Integer.parseInt(request.getParameter("id")));

		return "/";
	}
}