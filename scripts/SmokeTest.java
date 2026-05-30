package com.llqqww.thinkjdbc.demo;

import com.alibaba.fastjson.JSON;
import com.llqqww.thinkjdbc.D;

/**
 * Minimal end-to-end smoke test for the ThinkJD demo (CRUD against MySQL).
 */
public class SmokeTest {
    public static void main(String[] args) throws Exception {
        D.setDbConfig(
            "jdbc:mysql://127.0.0.1:3306/thinkjdbc?useUnicode=true&characterEncoding=UTF-8",
            "root",
            "root",
            "com.mysql.cj.jdbc.Driver");
        D.setTablePrefix("jd_");

        User bob = D.M(User.class).fetchSql(false).find("name", "Bob");
        System.out.println("find Bob: " + JSON.toJSONString(bob));

        User user = new User();
        user.setId(5L);
        user.setAge(10);
        user.setName("Hello");
        long rows = D.M(user).fetchSql(false).save();
        System.out.println("upsert rows: " + rows);

        user = D.M(User.class).fetchSql(false).find(5L);
        System.out.println("find id=5: " + JSON.toJSONString(user));

        user.setSex(false);
        long updated = D.M(user).fetchSql(false).field("sex").save();
        System.out.println("update rows: " + updated);

        user = D.M(User.class).fetchSql(false).find(5L);
        System.out.println("after update: " + JSON.toJSONString(user));

        long deleted = D.M(user).fetchSql(false).delete();
        System.out.println("delete rows: " + deleted);
        System.out.println("SMOKE_OK");
    }
}
