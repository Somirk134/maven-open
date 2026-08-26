package com.mavenopen.admin.framework.util;

import cn.hutool.core.util.HexUtil;
import cn.hutool.core.util.StrUtil;
import cn.hutool.crypto.SmUtil;
import cn.hutool.crypto.symmetric.SM4;

import java.nio.charset.StandardCharsets;

/**
 * SM4 加解密工具（ECB / PKCS5）
 */
public final class Sm4Utils {

    private Sm4Utils() {
    }

    /**
     * 规范化密钥为 16 字节
     */
    public static byte[] normalizeKey(String key) {
        if (StrUtil.isBlank(key)) {
            throw new IllegalArgumentException("SM4密钥不能为空");
        }
        String trimmed = key.trim();
        if (trimmed.length() == 32 && trimmed.matches("(?i)^[0-9a-f]+$")) {
            return HexUtil.decodeHex(trimmed);
        }
        byte[] bytes = trimmed.getBytes(StandardCharsets.UTF_8);
        byte[] keyBytes = new byte[16];
        System.arraycopy(bytes, 0, keyBytes, 0, Math.min(bytes.length, 16));
        return keyBytes;
    }

    public static String encryptHex(String plainText, String key) {
        if (plainText == null) {
            return null;
        }
        SM4 sm4 = SmUtil.sm4(normalizeKey(key));
        return sm4.encryptHex(plainText);
    }

    public static String decryptStr(String cipherHex, String key) {
        if (StrUtil.isBlank(cipherHex)) {
            return cipherHex;
        }
        SM4 sm4 = SmUtil.sm4(normalizeKey(key));
        return sm4.decryptStr(cipherHex);
    }
}
