<script setup lang="ts">
import { computed, onMounted, ref } from 'vue';
import { ConfigProvider } from 'ant-design-vue';
import type { WatermarkProps } from 'ant-design-vue';
import { useAppStore } from './store/modules/app';
import { useAuthStore } from './store/modules/auth';
import { useThemeStore } from './store/modules/theme';
import { antdLocales } from './locales/antd';
import { fetchGetPublicSysSetting } from './service/api/system-setting';

defineOptions({
  name: 'App'
});

const appStore = useAppStore();
const authStore = useAuthStore();
const themeStore = useThemeStore();

const watermarkContentType = ref('custom');
const watermarkOpacity = ref(5);

const antdLocale = computed(() => {
  return antdLocales[appStore.locale];
});

const watermarkContent = computed(() => {
  if (watermarkContentType.value === 'username') {
    return authStore.userInfo.userName || authStore.userInfo.nickName || themeStore.watermark.text;
  }
  if (watermarkContentType.value === 'nickname') {
    return authStore.userInfo.nickName || authStore.userInfo.userName || themeStore.watermark.text;
  }
  return themeStore.watermark.text;
});

const watermarkProps = computed(() => {
  const alpha = Math.max(0.01, Math.min(0.5, (watermarkOpacity.value || 5) / 100));
  const props: WatermarkProps = {
    content: watermarkContent.value,
    width: 120,
    height: 120,
    font: {
      fontSize: 16,
      color: `rgba(0, 0, 0, ${alpha})`
    },
    offset: [12, 60],
    rotate: -15,
    zIndex: 9999
  };

  return props;
});

onMounted(async () => {
  try {
    const { data, error } = await fetchGetPublicSysSetting();
    if (error || !data) return;
    if (typeof data.siteName === 'string' && data.siteName) {
      document.title = data.siteName;
    }
    if (typeof data.watermarkEnabled === 'boolean') {
      themeStore.watermark.visible = data.watermarkEnabled;
    }
    if (typeof data.watermarkText === 'string' && data.watermarkText) {
      themeStore.watermark.text = data.watermarkText;
    }
    if (typeof data.watermarkContentType === 'string' && data.watermarkContentType) {
      watermarkContentType.value = data.watermarkContentType;
    }
    if (typeof data.watermarkOpacity === 'number') {
      watermarkOpacity.value = data.watermarkOpacity;
    }
  } catch {
    // ignore
  }
});
</script>

<template>
  <ConfigProvider :theme="themeStore.antdTheme" :locale="antdLocale">
    <AppProvider>
      <RouterView class="bg-layout" />
      <AWatermark
        v-if="themeStore.watermark.visible"
        v-bind="watermarkProps"
        class="pointer-events-none absolute-lt! size-full"
      />
    </AppProvider>
  </ConfigProvider>
</template>

<style scoped></style>
