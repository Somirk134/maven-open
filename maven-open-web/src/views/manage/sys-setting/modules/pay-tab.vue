<script setup lang="ts">
import { onMounted, reactive, ref } from 'vue';
import { boolStr, fetchGetSysSetting, fetchSaveSysSettingGroup } from '@/service/api/system-setting';

defineOptions({ name: 'PaySettingTab' });

const loading = ref(false);
const saving = ref(false);
const form = reactive({
  payWechatEnabled: false,
  payWechatMchId: '',
  payWechatApiKey: '',
  payWechatNotifyUrl: '',
  payAlipayEnabled: false,
  payAlipayAppId: '',
  payAlipayPrivateKey: '',
  payAlipayPublicKey: '',
  payAlipayNotifyUrl: ''
});

async function loadData() {
  loading.value = true;
  try {
    const { data, error } = await fetchGetSysSetting();
    if (!error && data) {
      Object.assign(form, {
        payWechatEnabled: !!data.payWechatEnabled,
        payWechatMchId: data.payWechatMchId || '',
        payWechatApiKey: data.payWechatApiKey || '',
        payWechatNotifyUrl: data.payWechatNotifyUrl || '',
        payAlipayEnabled: !!data.payAlipayEnabled,
        payAlipayAppId: data.payAlipayAppId || '',
        payAlipayPrivateKey: data.payAlipayPrivateKey || '',
        payAlipayPublicKey: data.payAlipayPublicKey || '',
        payAlipayNotifyUrl: data.payAlipayNotifyUrl || ''
      });
    }
  } finally {
    loading.value = false;
  }
}

async function handleSave() {
  saving.value = true;
  try {
    const { error } = await fetchSaveSysSettingGroup('pay', {
      wechatEnabled: boolStr(form.payWechatEnabled),
      wechatMchId: form.payWechatMchId || '',
      wechatApiKey: form.payWechatApiKey || '',
      wechatNotifyUrl: form.payWechatNotifyUrl || '',
      alipayEnabled: boolStr(form.payAlipayEnabled),
      alipayAppId: form.payAlipayAppId || '',
      alipayPrivateKey: form.payAlipayPrivateKey || '',
      alipayPublicKey: form.payAlipayPublicKey || '',
      alipayNotifyUrl: form.payAlipayNotifyUrl || ''
    });
    if (!error) window.$message?.success('支付配置已保存');
  } finally {
    saving.value = false;
  }
}

onMounted(loadData);
</script>

<template>
  <ASpin :spinning="loading">
    <AForm class="max-w-780px" :label-col="{ style: { width: '150px' } }">
      <ADivider orientation="left">微信支付</ADivider>
      <AFormItem label="启用微信支付">
        <ASwitch v-model:checked="form.payWechatEnabled" />
      </AFormItem>
      <AFormItem label="商户号">
        <AInput v-model:value="form.payWechatMchId" class="w-360px!" :disabled="!form.payWechatEnabled" />
      </AFormItem>
      <AFormItem label="API密钥">
        <AInput v-model:value="form.payWechatApiKey" class="w-360px!" type="password" :disabled="!form.payWechatEnabled" />
      </AFormItem>
      <AFormItem label="回调地址">
        <AInput v-model:value="form.payWechatNotifyUrl" class="w-480px!" :disabled="!form.payWechatEnabled" />
      </AFormItem>

      <ADivider orientation="left">支付宝</ADivider>
      <AFormItem label="启用支付宝">
        <ASwitch v-model:checked="form.payAlipayEnabled" />
      </AFormItem>
      <AFormItem label="AppId">
        <AInput v-model:value="form.payAlipayAppId" class="w-360px!" :disabled="!form.payAlipayEnabled" />
      </AFormItem>
      <AFormItem label="应用私钥">
        <ATextarea v-model:value="form.payAlipayPrivateKey" class="w-520px!" :rows="3" :disabled="!form.payAlipayEnabled" />
      </AFormItem>
      <AFormItem label="支付宝公钥">
        <ATextarea v-model:value="form.payAlipayPublicKey" class="w-520px!" :rows="3" :disabled="!form.payAlipayEnabled" />
      </AFormItem>
      <AFormItem label="回调地址">
        <AInput v-model:value="form.payAlipayNotifyUrl" class="w-480px!" :disabled="!form.payAlipayEnabled" />
      </AFormItem>

      <AFormItem :wrapper-col="{ style: { marginLeft: '150px' } }">
        <AButton type="primary" :loading="saving" @click="handleSave">保存</AButton>
      </AFormItem>
    </AForm>
  </ASpin>
</template>
