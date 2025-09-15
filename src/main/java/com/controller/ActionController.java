package com.controller;

import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.Map;
import java.util.Properties;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletConfig;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.persistence.Action;

public class ActionController extends HttpServlet {

	Map<String, Object> commandMap = new HashMap<String, Object>();
	
	@Override
	public void init(ServletConfig config) throws ServletException {

		String configFile = config.getInitParameter("configFile");
		
		System.out.println("Debug> configFile : " + configFile);
		
		/*
		 * @ web.xml
		 * 
		 *  <init-param>
		 *		<param-name>configFile</param-name>
		 *		<param-value>/com/properties/commandMap.properties</param-value>
		 *	</init-param>
		 * this.getClass().getClassLoader() = ..\Mybatis_WebCRUD_MavenLog4j_F\WEB-INF\classes
		 * configFile = /com/properties/commandMap.properties
		*/
		System.out.println("Debug : " + this.getClass().getClassLoader().getResource(configFile));
		
		Properties props = new Properties();
		
		try {
//			String configFilePath = config.getServletContext().getRealPath(configFile);
			String configFilePath = this.getClass().getClassLoader().getResource(configFile).getPath();
			
			System.out.println("Debug> configFilePath : " + configFilePath);
			
			props.load(new FileInputStream(configFilePath));
		} catch (FileNotFoundException e) {
			e.printStackTrace();
		} catch (IOException e) {
			e.printStackTrace();
		}
		
		Enumeration<?> e = props.propertyNames();
		
		while (e.hasMoreElements()) {
			String commandDo = (String)e.nextElement();
			String handlerClassName = props.getProperty(commandDo);
			
			System.out.println("Debug> commandDo : " + commandDo);
			System.out.println("Debug> handlerClassName : " + handlerClassName);
			
			try {
				// ? is called the wildcard, represents an unknown type.
				Class<?> handlerClass;
				handlerClass = Class.forName(handlerClassName);
				
				System.out.println("Debug> handlerClass : " + handlerClass);
				
				Object handlerInstance = handlerClass.newInstance();
			
				commandMap.put(commandDo, handlerInstance);
				
			} catch (ClassNotFoundException e1) {
				e1.printStackTrace();
			} catch (InstantiationException e1) {
				e1.printStackTrace();
			} catch (IllegalAccessException e1) {
				e1.printStackTrace();
			}
			
			System.out.printf("Debug> %s : %s\n", commandDo, props.getProperty(commandDo));
		}
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {

		requestPro(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp)
			throws ServletException, IOException {

		requestPro(req, resp);
	}

	public void requestPro(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String cmd = req.getRequestURI().substring(req.getContextPath().length());
		//String cmd = req.getRequestURI();
		
		//System.out.println("URI : " + req.getRequestURI());
		//System.out.println("contextPath : " + req.getContextPath());
		
		// cmd : /Mybatis_WebCRUD_MavenLog4j_F/personServlet.do
		
		//System.out.println("indexof: " + cmd.indexOf(req.getContextPath()));
		System.out.println("Debug> cmd : " + cmd);
		
		//System.out.println("contextPath : " + req.getContextPath());
		
		//System.out.println("substring(5) : " + "1234567890".substring(5));
		
		Action action = null;
		String view = null;
		
		try {
			action = (Action)commandMap.get(cmd);
			view = action.execute(req, resp);
		} catch (Throwable e) {
			e.printStackTrace();
		}
		
		RequestDispatcher rd = req.getRequestDispatcher(view);
		rd.forward(req, resp);
	}	
}