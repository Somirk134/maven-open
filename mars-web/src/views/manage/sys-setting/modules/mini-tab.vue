<script setup lang="ts">
import { onMounted, reactive, ref } from 'vue';
import { boolStr, fetchGetSysSetting, fetchSaveSysSettingGroup } from '@/service/api/system-setting';

defineOptions({ name: 'MiniSettingTab' });

const loading = ref(false);
const saving = ref(false);
const form = reactive({
  miniEnabled: false,
  miniAppId: '',
  miniAppSecret: ''
});

async function loadData() {
  loading.value = true;
  try {
    const { data, error } = await fetchGetSysSetting();
    if (!error && data) {
      Object.assign(form, {
        miniEnabled: !!data.miniEnabled,
        miniAppId: data.miniAppId || '',
        miniAppSecret: data.miniAppSecret || ''
      });
    }
  } finally {
    loading.value = false;
  }
}

async function handleSave() {
  if (form.miniEnabled && !form.miniAppId) {
    window.$message?.warning('请填写小程序 AppId');
    return;
  }
  saving.value = true;
  try {
    const { error } = await fetchSaveSysSettingGroup('mini', {
      enabled: boolStr(form.miniEnabled),
      appId: form.miniAppId || '',
      appSecret: form.miniAppSecret || ''
    });
    if (!error) window.$message?.success('小程序配置已保存');
  } finally {
    saving.value = false;
  }
}

onMounted(loadData);
</script>

<template>
  <ASpin :spinning="loading">
    <AForm class="max-w-720px" :label-col="{ style: { width: '140px' } }">
      <AFormItem label="启用小程序">
        <ASwitch v-model:checked="form.miniEnabled" checked-children="开" un-checked-children="关" />
        <div class="mt-4px text-12px text-gray-400">用于微信小程序登录等能力</div>
      </AFormItem>
      <AFormItem label="AppId">
        <AInput v-model:value="form.miniAppId" class="w-360px!" :disabled="!form.miniEnabled" />
      </AFormItem>
      <AFormItem label="AppSecret">
        <AInput v-model:value="form.miniAppSecret" class="w-360px!" type="password" :disabled="!form.miniEnabled" />
      </AFormItem>
      <AFormItem :wrapper-col="{ style: { marginLeft: '140px' } }">
        <AButton type="primary" :loading="saving" @click="handleSave">保存</AButton>
      </AFormItem>
    </AForm>
  </ASpin>
</template>
