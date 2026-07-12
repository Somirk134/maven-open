import { cacheApiSignConfig } from '@/utils/api-sign';
import { cacheApiEncryptConfig } from '@/utils/api-encrypt';
import { applyDisableDevtoolGuard, cacheDisableDevtoolConfig } from '@/utils/disable-devtool-guard';
import { request } from '../request';

/** 系统配置分组 */
export type SysSettingGroup =
  | 'site'
  | 'watermark'
  | 'security'
  | 'register'
  | 'login'
  | 'password'
  | 'email'
  | 'sms'
  | 'push'
  | 'oauth'
  | 'pay'
  | 'mini'
  | 'mp';

/** 系统配置 */
export interface SysSetting {
  // 站点
  siteName?: string;
  siteDescription?: string;
  siteLogo?: string;
  copyright?: string;
  siteIcp?: string;
  // 水印
  watermarkEnabled?: boolean;
  watermarkContentType?: string;
  watermarkText?: string;
  watermarkOpacity?: number;
  // 注册
  registerEnabled?: boolean;
  registerNeedCaptcha?: boolean;
  registerNeedEmail?: boolean;
  registerDefaultRole?: string;
  registerAgreement?: string;
  // 登录
  loginCaptchaEnabled?: boolean;
  loginCaptchaType?: string;
  loginMaxRetry?: number;
  loginLockMinutes?: number;
  loginSingleDevice?: boolean;
  loginRememberMe?: boolean;
  // 密码
  passwordMinLength?: number;
  passwordMaxLength?: number;
  passwordRequireUpper?: boolean;
  passwordRequireLower?: boolean;
  passwordRequireDigit?: boolean;
  passwordRequireSpecial?: boolean;
  passwordExpireDays?: number;
  passwordInitPassword?: string;
  passwordForceChange?: boolean;
  // 邮件
  emailEnabled?: boolean;
  emailHost?: string;
  emailPort?: number;
  emailSsl?: boolean;
  emailUsername?: string;
  emailPassword?: string;
  emailFrom?: string;
  emailFromName?: string;
  emailTemplateRegister?: string;
  emailTemplateResetPwd?: string;
  emailTemplateCaptcha?: string;
  // 短信
  smsEnabled?: boolean;
  smsProvider?: string;
  smsAccessKey?: string;
  smsSecretKey?: string;
  smsSignName?: string;
  smsTemplateCode?: string;
  smsRegion?: string;
  // 推送
  pushEnabled?: boolean;
  pushProvider?: string;
  pushAppKey?: string;
  pushAppSecret?: string;
  // 第三方
  oauthWechatEnabled?: boolean;
  oauthWechatAppId?: string;
  oauthWechatAppSecret?: string;
  oauthQqEnabled?: boolean;
  oauthQqAppId?: string;
  oauthQqAppSecret?: string;
  oauthGithubEnabled?: boolean;
  oauthGithubClientId?: string;
  oauthGithubClientSecret?: string;
  // 支付
  payWechatEnabled?: boolean;
  payWechatMchId?: string;
  payWechatApiKey?: string;
  payWechatNotifyUrl?: string;
  payAlipayEnabled?: boolean;
  payAlipayAppId?: string;
  payAlipayPrivateKey?: string;
  payAlipayPublicKey?: string;
  payAlipayNotifyUrl?: string;
  // 安全
  signEnabled?: boolean;
  signSecret?: string;
  signExpireSeconds?: number;
  encryptEnabled?: boolean;
  sm4Key?: string;
  disableDevtoolEnabled?: boolean;
  // 小程序
  miniEnabled?: boolean;
  miniAppId?: string;
  miniAppSecret?: string;
  // 公众号
  mpEnabled?: boolean;
  mpAppId?: string;
  mpAppSecret?: string;
  mpToken?: string;
  mpAesKey?: string;
}

/** 从服务端同步签名/加密配置到本地缓存 */
export async function syncApiSignConfigFromServer() {
  try {
    const { data, error } = await fetchGetSysSetting();
    if (error || !data) return;
    cacheApiSignConfig({
      enabled: !!data.signEnabled,
      secret: data.signSecret || ''
    });
    cacheApiEncryptConfig({
      enabled: !!data.encryptEnabled,
      sm4Key: data.sm4Key || ''
    });
    cacheDisableDevtoolConfig(!!data.disableDevtoolEnabled);
    applyDisableDevtoolGuard(!!data.disableDevtoolEnabled);
  } catch {
    // ignore
  }
}

export function fetchGetSysSetting() {
  return request<SysSetting>({
    url: '/system/setting',
    method: 'get'
  });
}

export function fetchGetPublicSysSetting() {
  return request<Record<string, unknown>>({
    url: '/system/setting/public',
    method: 'get'
  });
}

/** 登录页动态配置 */
export function fetchLoginConfig() {
  return request<{
    captchaEnabled?: boolean;
    captchaType?: string;
    rememberMeEnabled?: boolean;
    registerEnabled?: boolean;
  }>({
    url: '/auth/login-config',
    method: 'get'
  });
}

export function fetchSaveSysSetting(data: SysSetting) {
  return request({
    url: '/system/setting',
    method: 'put',
    data
  });
}

export function fetchSaveSysSettingGroup(group: SysSettingGroup, data: Record<string, string>) {
  return request({
    url: `/system/setting/${group}`,
    method: 'put',
    data
  });
}

/** bool -> '1'/'0' */
export function boolStr(v?: boolean) {
  return v ? '1' : '0';
}
