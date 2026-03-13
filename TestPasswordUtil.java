import org.jeecg.common.util.PasswordUtil;

public class TestPasswordUtil {
    public static void main(String[] args) {
        String username = "admin";
        String password = "123456";
        String salt = "63293188";
        
        // Test different parameter orders
        System.out.println("Testing PBEWithMD5AndDES encryption:");
        System.out.println("Username: " + username);
        System.out.println("Password: " + password);
        System.out.println("Salt: " + salt);
        System.out.println();
        
        // Test 1: encrypt(username, password, salt)
        String result1 = PasswordUtil.encrypt(username, password, salt);
        System.out.println("Test 1 - encrypt(username, password, salt):");
        System.out.println("  Result: " + result1);
        System.out.println();
        
        // Test 2: encrypt(password, username, salt)
        String result2 = PasswordUtil.encrypt(password, username, salt);
        System.out.println("Test 2 - encrypt(password, username, salt):");
        System.out.println("  Result: " + result2);
        System.out.println();
        
        // Test 3: encrypt(password, password, salt)
        String result3 = PasswordUtil.encrypt(password, password, salt);
        System.out.println("Test 3 - encrypt(password, password, salt):");
        System.out.println("  Result: " + result3);
        System.out.println();
        
        // Test 4: encrypt(username, username, salt)
        String result4 = PasswordUtil.encrypt(username, username, salt);
        System.out.println("Test 4 - encrypt(username, username, salt):");
        System.out.println("  Result: " + result4);
        System.out.println();
        
        System.out.println("Stored hash: 1E059DEED0A631FB");
        System.out.println("Match with Test 1: " + result1.equals("1E059DEED0A631FB"));
        System.out.println("Match with Test 2: " + result2.equals("1E059DEED0A631FB"));
        System.out.println("Match with Test 3: " + result3.equals("1E059DEED0A631FB"));
        System.out.println("Match with Test 4: " + result4.equals("1E059DEED0A631FB"));
    }
}
