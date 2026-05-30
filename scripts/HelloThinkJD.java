package scripts;

import com.alibaba.fastjson.JSON;
import com.llqqww.thinkjdbc.D;
import com.llqqww.thinkjdbc.M;
import com.llqqww.thinkjdbc.demo.User;

/** Cloud-agent smoke test: query, insert, read, delete via ThinkJDBC. */
public class HelloThinkJD {
	public static void main(String[] args) throws Exception {
		D.setDbConfig(
				"jdbc:mysql://127.0.0.1:3306/thinkjdbc?useUnicode=true&characterEncoding=UTF-8",
				"root", "root");
		D.setTablePrefix("jd_");

		User bob = D.M(User.class).fetchSql(false).find("name", "Bob");
		System.out.println("Query Bob: " + JSON.toJSONString(bob));

		User demo = new User();
		demo.setName("DemoUser");
		demo.setWeight(55.5f);
		demo.setAge(20);
		long id = new M(demo).fetchSql(false).add();
		System.out.println("Inserted user id=" + id);

		User created = D.M(User.class).fetchSql(false).find(id);
		System.out.println("Read back: " + JSON.toJSONString(created));

		long deleted = D.M("user").fetchSql(false).delete(id);
		System.out.println("Deleted rows: " + deleted);
		System.out.println("ThinkJD environment OK");
	}
}
