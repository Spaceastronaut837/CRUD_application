package bean;

public class studentBean {
	String name,course,email;
	int age;
	int id;
	
	public studentBean(int id,String name,String course,String email,int age) {
		// TODO Auto-generated constructor stub\
		this.id=id;
		this.name=name;
		this.age=age;
		this.course=course;
		this.email=email;
		this.age=age;
	}

	public studentBean() {
		// TODO Auto-generated constructor stub
	}
	
	public studentBean(int id, String name, int age, String course, String email) {
		// TODO Auto-generated constructor stub
		this.age=age;
		this.course=course;
		this.email=email;
		this.id=id;
		this.name=name;
	}
	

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

	public String getCourse() {
		return course;
	}

	public void setCourse(String course) {
		this.course = course;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public int getAge() {
		return age;
	}

	public void setAge(int age) {
		this.age = age;
	}
	
}
