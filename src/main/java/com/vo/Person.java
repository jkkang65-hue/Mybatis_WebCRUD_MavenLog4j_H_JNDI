package com.vo;

public class Person {
	int id;
	String name;
	String sex;
	int age;
	int	rcount;
	String date;
	String birth;
	
	public int getId() {
		return id;
	}
	
	public void setId(int id) {
		this.id = id;
	}
	
	public String getName() {
		return name;
	}
	
	public void setName(String name) {
		this.name = name;
	}

	public String getSex() {
		return sex;
	}

	public void setSex(String sex) {
		this.sex = sex;
	}

	public int getAge() {
		return age;
	}

	public void setAge(int age) {
		this.age = age;
	}

	public String getDate() {
		return date;
	}

	public void setDate(String date) {
		this.date = date;
	}

	public int getRcount() {
		return rcount;
	}

	public void setRcount(int rcount) {
		this.rcount = rcount;
	}

	public String getBirth() {
		return birth;
	}

	public void setBirth(String birth) {
		this.birth = birth;
	}

	@Override
	public String toString() {
		//return "Person [id=" + id + ", name=" + name + "]";
		return "Id: " + id + ",  Name: " + name + ", Sex: " + sex + ", Age: " + age + ", Date: " + date
					+ ", rcount: " + rcount + ", birth: " + birth;
	}	
}