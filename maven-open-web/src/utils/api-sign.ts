import { md5 } from '@sa/utils';
import { localStg } from '@/utils/storage';

const SIGN_ENABLED_KEY = 'apiSignEnabled';
const SIGN_SECRET_KEY = 'apiSignSecret';

export interface ApiSignConfig {
  enabled: boolean;
  secret: string;
}

/** 缓存签名配置（开启签名时请求拦截器会自动带上头） */
export function cacheApiSignConfig(config: ApiSignConfig) {
  localStg.set(SIGN_ENABLED_KEY, config.enabled);
  localStg.set(SIGN_SECRET_KEY, config.secret || '');
}

export function clearApiSignConfig() {
  localStg.set(SIGN_ENABLED_KEY, false);
  localStg.set(SIGN_SECRET_KEY, '');
}

export function getApiSignConfig(): ApiSignConfig {
  return {
    enabled: Boolean(localStg.get(SIGN_ENABLED_KEY)),
    secret: localStg.get(SIGN_SECRET_KEY) || ''
  };
}

function randomNonce(len = 16) {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  let result = '';
  for (let i = 0; i < len; i += 1) {
    result += chars.charAt(Math.floor(Math.random() * chars.length));
  }
  return result;
}

/** 解析请求 path（不含 query，与后端 getRequestURI 对齐） */
export function resolveSignUri(url?: string): string {
  if (!url) return '';
  try {
    if (/^https?:\/\//i.test(url)) {
      const u = new URL(url);
      return u.pathname.replace(/^\/proxy-default/, '') || '/';
    }
    const path = url.split('?')[0] || '';
    return path.replace(/^\/proxy-default/, '') || path;
  } catch {
    return url.split('?')[0] || '';
  }
}

function resolveBody(data: unknown): string {
  if (data == null || data === '') return '';
  if (typeof data === 'string') return data;
  if (typeof FormData !== 'undefined' && data instanceof FormData) return '';
  try {
    return JSON.stringify(data);
  } catch {
    return '';
  }
}

/**
 * 生成签名头
 * Sign = MD5(timestamp + nonce + secret + METHOD + uri + body)
 */
export function buildApiSignHeaders(options: {
  method?: string;
  url?: string;
  data?: unknown;
}): Record<string, string> | null {
  const { enabled, secret } = getApiSignConfig();
  if (!enabled || !secret) {
    return null;
  }

  const timestamp = String(Date.now());
  const nonce = randomNonce();
  const method = (options.method || 'GET').toUpperCase();
  const uri = resolveSignUri(options.url);
  const body = method === 'GET' || method === 'HEAD' || method === 'DELETE' ? '' : resolveBody(options.data);
  const payload = `${timestamp}${nonce}${secret}${method}${uri}${body}`;
  const sign = md5(payload);

  return {
    'X-Timestamp': timestamp,
    'X-Nonce': nonce,
    'X-Sign': sign
  };
}
