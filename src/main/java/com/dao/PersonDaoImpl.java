package com.dao;

import java.util.List;

import com.vo.Person;
import com.vo.SearchCriteria;

public interface PersonDaoImpl {
	List<Person>		selectAll();
	List<Person>		selectAllLimit(int offset, int recordsPerPage, String sortItem, String sortMethod);
	List<Person>		selectSearchAllLimit(int offset, int recordsPerPage, String sortItem, String sortMethod, SearchCriteria cri);
	Person				selectById(int id);
	int					selectSearchCount(SearchCriteria cri);
	int					selectCount();
	
	int insert			(Person person);
	void update			(Person person);
	int	updateRcount	(int id);
	int delete			(int id);
}