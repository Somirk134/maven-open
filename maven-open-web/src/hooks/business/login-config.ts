import { ref } from 'vue';
import { fetchGetPublicSysSetting, fetchLoginConfig } from '@/service/api/system-setting';
import { fetchCaptcha } from '@/service/api/auth';

export interface LoginPageConfig {
  captchaEnabled: boolean;
  captchaType: 'image';
  rememberMeEnabled: boolean;
  registerEnabled: boolean;
}

const defaultConfig: LoginPageConfig = {
  captchaEnabled: true,
  captchaType: 'image',
  rememberMeEnabled: true,
  registerEnabled: false
};

export function useLoginConfig() {
  const config = ref<LoginPageConfig>({ ...defaultConfig });
  const loading = ref(false);

  async function loadConfig() {
    loading.value = true;
    try {
      const { data: loginData } = await fetchLoginConfig();
      if (loginData) {
        config.value = {
          captchaEnabled: loginData.captchaEnabled !== false,
          captchaType: 'image',
          rememberMeEnabled: loginData.rememberMeEnabled !== false,
          registerEnabled: Boolean(loginData.registerEnabled)
        };
        return;
      }
      const { data: publicData } = await fetchGetPublicSysSetting();
      if (publicData) {
        config.value = {
          captchaEnabled: publicData.loginCaptchaEnabled !== false,
          captchaType: 'image',
          rememberMeEnabled: publicData.loginRememberMe !== false,
          registerEnabled: Boolean(publicData.registerEnabled)
        };
      }
    } finally {
      loading.value = false;
    }
  }

  return {
    config,
    loading,
    loadConfig
  };
}

export function useImageCaptcha() {
  const captchaUuid = ref('');
  const captchaImg = ref('');
  const captchaLoading = ref(false);
  const captchaError = ref(false);

  async function refreshCaptcha() {
    captchaLoading.value = true;
    captchaError.value = false;
    try {
      const { data, error } = await fetchCaptcha();
      if (!error && data) {
        captchaUuid.value = data.uuid;
        captchaImg.value = data.img;
        return;
      }
      captchaError.value = true;
    } catch {
      captchaError.value = true;
    } finally {
      captchaLoading.value = false;
    }
  }

  return {
    captchaUuid,
    captchaImg,
    captchaLoading,
    captchaError,
    refreshCaptcha
  };
}
