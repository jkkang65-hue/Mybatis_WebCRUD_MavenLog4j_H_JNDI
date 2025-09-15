package com.dao;

import java.util.HashMap;
import java.util.List;

import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.log4j.Logger;

import com.vo.Person;
import com.vo.SearchCriteria;

public class PersonDao implements PersonDaoImpl {
	SqlSessionFactory sqlSessionFactory = null;
	final static Logger log = Logger.getLogger(PersonDao.class);
	
//	int noOfRecords;

	public PersonDao(SqlSessionFactory sqlSessionFactory) {
		this.sqlSessionFactory = sqlSessionFactory;
	}

	@Override
	public List<Person> selectAll()
	{
		List<Person> list = null;
		SqlSession session = sqlSessionFactory.openSession();
		
		HashMap<String, Object> params = new HashMap<String, Object>();
		
		params.put("column", "id");
		params.put("sort", "ASC");
		
		try {
			list = session.selectList("Person.selectAll", params);
		} finally {
			session.close();
		}
		
		//System.out.println("debug> selectAll() : " + list);
		
		return list;
	}
	
	@Override
	public List<Person> selectAllLimit(int offset, int recordsPerPage, 
			String sortItem, String sortMethod)
	{
		List<Person> list = null;
		SqlSession session = sqlSessionFactory.openSession();
		
		HashMap<String, Object> params = new HashMap<String, Object>();
		
		System.out.println("Debug> sortMethod = " + sortMethod);
		
//		params.put("column", "id");
//		params.put("sort", "ASC");
		
		params.put("offset", offset);
		params.put("recordsPerPage", recordsPerPage);	
		params.put("sortItem", sortItem);
		params.put("sortMethod", sortMethod);
		
		try {
			list = session.selectList("Person.selectAll", params);
		} finally {
			session.close();
		}
		
		//System.out.println("debug> selectAll() : " + list);
		
		return list;
	}
	
	@Override
	public List<Person> selectSearchAllLimit(int offset, int recordsPerPage,
			String sortItem, String sortMethod, SearchCriteria cri)
	{
		List<Person> list = null;
		SqlSession session = sqlSessionFactory.openSession();
		
		HashMap<String, Object> params = new HashMap<String, Object>();
		
		System.out.println("Debug> sortMethod = " + sortMethod);
		
//		params.put("column", "id");
//		params.put("sort", "ASC");
		
		params.put("offset", offset);
		params.put("recordsPerPage", recordsPerPage);	
		params.put("sortItem", sortItem);
		params.put("sortMethod", sortMethod);
		params.put("cri", cri);
		//params.put("keyfield", cri.getKeyfield());
	
		System.out.println("Debug> keyfield : " + cri.getKeyfield());
		System.out.println("Debug> keyword : " + cri.getKeyword());
		
		try {
			list = session.selectList("Person.selectSearchAll", params);
		} finally {
			session.close();
		}
		
		System.out.println("debug> selectSearchAllLimit.size : " + list.size());
		
		return list;
	}	
	
	@Override
	public Person selectById(int id) {
		Person person = null;
		SqlSession session = sqlSessionFactory.openSession();
		
		try {
			person = session.selectOne("Person.selectById", id);
		} finally {
			session.close();
		}
		
		return person;		
	}
	

	@Override
	public int selectCount() {
		SqlSession session = sqlSessionFactory.openSession();
		int			n;
		
		try {
			n = session.selectOne("Person.selectCount");
		} finally {
			session.close();
		}
		
		//System.out.println("debug> PersonDao.java : noOfRecords = " + n);
		
		return n;
	}	

	@Override
	public int selectSearchCount(SearchCriteria cri) {
		SqlSession session = sqlSessionFactory.openSession();
		int			n;
		HashMap<String, Object> params = new HashMap<String, Object>();

		params.put("cri", cri);		
		
		try {
			n = session.selectOne("Person.selectSearchCount", params);
		} finally {
			session.close();
		}
		
		return n;
	}	

	@Override
	public int insert(Person person) {
		int id = -1;
		
		SqlSession session = sqlSessionFactory.openSession();
		 
        try {
            id = session.insert("Person.insert", person);
        } finally {
            session.commit();
            session.close();
        }
        
        //System.out.println("debug> insert(" + person + ") :  " + person.getId());
        
        return id;
	}
	
	@Override
	public void update(Person person) {
		int id;
		SqlSession session = sqlSessionFactory.openSession();
		 
        try {
        	id = session.update("Person.update", person);
        } finally {
            session.commit();
            session.close();
        }
        
        //System.out.println("debug> PersoDao.java : update(" + person.getName() + ") --> updated...");
	}
	
	@Override
	public int updateRcount(int id) {
		int n;
		SqlSession session = sqlSessionFactory.openSession();
		 
        try {
        	n = session.update("Person.updateRcount", id);
        } finally {
            session.commit();
            session.close();
        }
        
		return n;
	}	
	
	@Override
	public int delete(int id) {
		SqlSession session = sqlSessionFactory.openSession();

		try {
			session.delete("Person.delete", id);
		} finally {
			session.commit();
			session.close();
		}

		//System.out.println("debug> delete(id=" + id + ") --> deleted...");

		return 1;
	}
}