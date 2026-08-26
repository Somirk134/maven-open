import cn.hutool.crypto.SmUtil;
import cn.hutool.crypto.symmetric.SM4;
import java.nio.charset.StandardCharsets;
public class Sm4Test {
  public static void main(String[] args) {
    String key = "0123456789abcdeF";
    byte[] bytes = key.getBytes(StandardCharsets.UTF_8);
    byte[] keyBytes = new byte[16];
    System.arraycopy(bytes, 0, keyBytes, 0, Math.min(bytes.length, 16));
    SM4 sm4 = SmUtil.sm4(keyBytes);
    String plain = "{\"a\":1}";
    String cipher = sm4.encryptHex(plain);
    System.out.println("cipher=" + cipher);
    System.out.println("plain=" + sm4.decryptStr(cipher));
  }
}
