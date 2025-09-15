package com.vo;

public class User {

	String id;
	String password;
	boolean valid;
	
	public User(String id, String password) {
		this.id = id;
		this.password = password;
	}	
	
	public String getId() {
		return id;
	}
	
	public void setId(String id) {
		this.id = id;
	}
	
	public String getPassword() {
		return password;
	}
	
	public void setPassword(String password) {
		this.password = password;
	}

	public boolean isLoginValid() {
		return valid;
	}

	public void setValid(boolean valid) {
		this.valid = valid;
	}	

	@Override
	public String toString() {
		return "UserVO [id=" + id + ", password=" + password + ", valid="
				+ valid + "]";
	}
}