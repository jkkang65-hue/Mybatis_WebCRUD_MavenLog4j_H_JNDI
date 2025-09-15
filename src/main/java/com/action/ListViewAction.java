package com.action;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.PersonDao;
import com.mybatis.MyBatisConnectionFactory;
import com.paging.Paging;
import com.persistence.Action;
import com.vo.Person;
import com.vo.SearchCriteria;

public class ListViewAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Throwable {
		PersonDao personDao = new PersonDao(MyBatisConnectionFactory.getSqlSessionFactory());
		
		// Paging calculation
		int currentPageNo = 1;						// Current Page
		int recordsPerPage = 5;
		String sortItem = "ID";
		String sortMethod = "ASC";
		
		if (request.getParameter("lines") != null) {
			recordsPerPage = Integer.parseInt(request.getParameter("lines"));
			
			System.out.println("Debug> ListViewAction - recordsPerPage = " + recordsPerPage);
		}
		
		System.out.println("Debug> ListViewAction - recordsPerPage = " + recordsPerPage);
		
		if (request.getParameter("pages") != null)
			currentPageNo = Integer.parseInt(request.getParameter("pages"));

		if (request.getParameter("sort_item") != null)
			sortItem = request.getParameter("sort_item");
		
		if (request.getParameter("sort_method") != null)
			sortMethod = request.getParameter("sort_method");
		
		System.out.printf("Debug> pages = %d, recordsPerPage = %d\n", currentPageNo, recordsPerPage); 
		
		Paging paging = new Paging(currentPageNo, recordsPerPage);
//		int offset = (pages-1) * recordsPerPage;
		int offset = (paging.getCurrentPageNo() - 1) * paging.getRecordsPerPage();
		
//		System.out.println("#### : " + request.getParameter("compare"));
		
		SearchCriteria cri;
		
		if (request.getParameter("compare") == null)
			cri = new SearchCriteria(request.getParameter("keyfield"),
									request.getParameter("keyword"),
									"equals");
		else
			cri = new SearchCriteria(request.getParameter("keyfield"),
									request.getParameter("keyword"),
									request.getParameter("compare"));
		

//		System.out.println("Debug> cri = " + cri);		
		
		List<Person> persons;
		
		if (cri.getKeyfield() == null || cri.getKeyfield().equals("")) {
			//System.out.println("Debug> cri.getKeyfield() = " + cri.getKeyfield());
			//persons = personDao.selectAllLimit(offset, recordsPerPage, sortItem, sortMethod);
			persons = personDao.selectAllLimit(offset, paging.getRecordsPerPage(), sortItem, sortMethod);
		}
		else {
			//System.out.println("Debug> cri.getKeyfield() = " + cri.getKeyfield());
			//persons = personDao.selectSearchAllLimit(offset, recordsPerPage, sortItem, sortMethod, cri);
			persons = personDao.selectSearchAllLimit(offset, paging.getRecordsPerPage(), sortItem, sortMethod, cri);
		}
		
		int noOfRecords;
		
		if (cri.getKeyfield() == null || cri.getKeyfield().equals(""))
			noOfRecords = personDao.selectCount();
		else
			noOfRecords = personDao.selectSearchCount(cri);
		
		paging.setNumberOfRecords(noOfRecords);
		paging.makePaging();
		
		request.setAttribute("personList", persons);		
		request.setAttribute("sortItem", sortItem);
		request.setAttribute("sortMethod", sortMethod);
		request.setAttribute("cri", cri);
		request.setAttribute("paging", paging);		
		
		return "list_jstl_paging.jsp";
	}
}