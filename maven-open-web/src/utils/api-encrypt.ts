import { sm4 } from 'sm-crypto';
import { localStg } from '@/utils/storage';

const ENCRYPT_ENABLED_KEY = 'apiEncryptEnabled';
const SM4_KEY = 'apiSm4Key';

export interface ApiEncryptConfig {
  enabled: boolean;
  sm4Key: string;
}

/** 缓存响应加密配置 */
export function cacheApiEncryptConfig(config: ApiEncryptConfig) {
  localStg.set(ENCRYPT_ENABLED_KEY, config.enabled);
  localStg.set(SM4_KEY, config.sm4Key || '');
}

export function clearApiEncryptConfig() {
  localStg.set(ENCRYPT_ENABLED_KEY, false);
  localStg.set(SM4_KEY, '');
}

export function getApiEncryptConfig(): ApiEncryptConfig {
  return {
    enabled: Boolean(localStg.get(ENCRYPT_ENABLED_KEY)),
    sm4Key: localStg.get(SM4_KEY) || ''
  };
}

/**
 * 与后端 Sm4Utils.normalizeKey 对齐：
 * - 32 位 hex → 直接作为密钥
 * - 否则取 UTF-8 前 16 字节（不足补 0）
 */
export function normalizeSm4KeyHex(key: string): string {
  const trimmed = (key || '').trim();
  if (/^[0-9a-fA-F]{32}$/.test(trimmed)) {
    return trimmed.toLowerCase();
  }
  const bytes = new TextEncoder().encode(trimmed);
  const keyBytes = new Uint8Array(16);
  keyBytes.set(bytes.subarray(0, Math.min(bytes.length, 16)));
  return Array.from(keyBytes)
    .map(b => b.toString(16).padStart(2, '0'))
    .join('');
}

/** SM4 ECB 解密（hex 密文 → 明文） */
export function sm4DecryptHex(cipherHex: string, key?: string): string {
  const secret = key || getApiEncryptConfig().sm4Key;
  if (!cipherHex || !secret) {
    return cipherHex;
  }
  return sm4.decrypt(cipherHex, normalizeSm4KeyHex(secret));
}

/**
 * 若响应已加密，解密 data 并写回 response.data
 */
export function decryptResponseData<T extends { encrypted?: boolean; data?: unknown }>(payload: T): T {
  if (!payload || payload.encrypted !== true || typeof payload.data !== 'string') {
    return payload;
  }
  try {
    const plain = sm4DecryptHex(payload.data);
    let data: unknown = plain;
    try {
      data = JSON.parse(plain);
    } catch {
      // 原 data 就是字符串
    }
    return {
      ...payload,
      data,
      encrypted: false
    };
  } catch (e) {
    console.error('SM4 响应解密失败:', e);
    throw e;
  }
}
