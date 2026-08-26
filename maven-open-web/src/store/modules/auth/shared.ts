import { clearApiSignConfig } from '@/utils/api-sign';
import { clearApiEncryptConfig } from '@/utils/api-encrypt';
import { localStg } from '@/utils/storage';

/** Get token */
export function getToken() {
  return localStg.get('token') || '';
}

/** Clear auth storage */
export function clearAuthStorage() {
  localStg.remove('token');
  localStg.remove('refreshToken');
  clearApiSignConfig();
  clearApiEncryptConfig();
}
