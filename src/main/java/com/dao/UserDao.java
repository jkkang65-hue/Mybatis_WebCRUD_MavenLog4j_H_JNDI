package com.dao;

import java.util.HashMap;

import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.log4j.Logger;

import com.vo.User;

public class UserDao implements UserDaoImpl  {
	SqlSessionFactory sqlSessionFactory = null;
	final static Logger log = Logger.getLogger(PersonDao.class);
	
//	int noOfRecords;

	public UserDao(SqlSessionFactory sqlSessionFactory) {
		this.sqlSessionFactory = sqlSessionFactory;
	}
	
	@Override
	public int selectCountById(User user) {
		int count;
		SqlSession session = sqlSessionFactory.openSession();
		HashMap<String, Object> params = new HashMap<String, Object>();

		params.put("user", user);
		
		try {
			count = session.selectOne("User.selectCountById", user);
		} finally {
			session.close();
		}
		
		return count;	
	}

	@Override
	public boolean login(User user) {
		
		System.out.println("Debug> user : " + user);
		
		int count = selectCountById(user);

//		System.out.println("Debug> dbUser.id : " + dbUser.getId());
//		System.out.println("Debug> dbUser.password : " + dbUser.getPassword());
				
		//if (user.getPassword().equals(dbUser.getPassword()))
		if (count > 0)
			user.setValid(true);
		else
			user.setValid(false);
		
		return user.isLoginValid();
	}
}