<script setup lang="ts">
import { onMounted, reactive, ref } from 'vue';
import { boolStr, fetchGetSysSetting, fetchSaveSysSettingGroup } from '@/service/api/system-setting';

defineOptions({ name: 'MpSettingTab' });

const loading = ref(false);
const saving = ref(false);
const form = reactive({
  mpEnabled: false,
  mpAppId: '',
  mpAppSecret: '',
  mpToken: '',
  mpAesKey: ''
});

async function loadData() {
  loading.value = true;
  try {
    const { data, error } = await fetchGetSysSetting();
    if (!error && data) {
      Object.assign(form, {
        mpEnabled: !!data.mpEnabled,
        mpAppId: data.mpAppId || '',
        mpAppSecret: data.mpAppSecret || '',
        mpToken: data.mpToken || '',
        mpAesKey: data.mpAesKey || ''
      });
    }
  } finally {
    loading.value = false;
  }
}

async function handleSave() {
  if (form.mpEnabled && !form.mpAppId) {
    window.$message?.warning('请填写公众号 AppId');
    return;
  }
  saving.value = true;
  try {
    const { error } = await fetchSaveSysSettingGroup('mp', {
      enabled: boolStr(form.mpEnabled),
      appId: form.mpAppId || '',
      appSecret: form.mpAppSecret || '',
      token: form.mpToken || '',
      aesKey: form.mpAesKey || ''
    });
    if (!error) window.$message?.success('公众号配置已保存');
  } finally {
    saving.value = false;
  }
}

onMounted(loadData);
</script>

<template>
  <ASpin :spinning="loading">
    <AForm class="max-w-720px" :label-col="{ style: { width: '140px' } }">
      <AFormItem label="启用公众号">
        <ASwitch v-model:checked="form.mpEnabled" checked-children="开" un-checked-children="关" />
      </AFormItem>
      <AFormItem label="AppId">
        <AInput v-model:value="form.mpAppId" class="w-360px!" :disabled="!form.mpEnabled" />
      </AFormItem>
      <AFormItem label="AppSecret">
        <AInput v-model:value="form.mpAppSecret" class="w-360px!" type="password" :disabled="!form.mpEnabled" />
      </AFormItem>
      <AFormItem label="Token">
        <AInput v-model:value="form.mpToken" class="w-360px!" :disabled="!form.mpEnabled" />
      </AFormItem>
      <AFormItem label="EncodingAESKey">
        <AInput v-model:value="form.mpAesKey" class="w-360px!" :disabled="!form.mpEnabled" />
      </AFormItem>
      <AFormItem :wrapper-col="{ style: { marginLeft: '140px' } }">
        <AButton type="primary" :loading="saving" @click="handleSave">保存</AButton>
      </AFormItem>
    </AForm>
  </ASpin>
</template>
