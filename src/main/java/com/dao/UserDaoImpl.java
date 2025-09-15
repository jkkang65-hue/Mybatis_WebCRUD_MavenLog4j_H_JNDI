package com.dao;

import com.vo.User;

public interface UserDaoImpl {
	int			selectCountById	(User user);
	boolean 	login			(User user);	
}