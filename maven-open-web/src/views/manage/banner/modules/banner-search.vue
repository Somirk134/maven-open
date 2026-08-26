<script setup lang="ts">
import { computed, ref } from 'vue';
import { $t } from '@/locales';
import { useAntdForm } from '@/hooks/common/form';
import { enableStatusOptions } from '@/constants/business';
import { translateOptions } from '@/utils/common';

defineOptions({
  name: 'BannerSearch'
});

interface Emits {
  (e: 'reset'): void;
  (e: 'search'): void;
}

const emit = defineEmits<Emits>();

const { formRef, validate, resetFields } = useAntdForm();

const model = defineModel<Api.BannerManage.BannerSearchParams>('model', { required: true });

// 折叠状态
const collapsed = ref(false);

// 轮播图类型选项
const bannerTypeOptions = [
  { label: '活动', value: 'activity' },
  { label: '话题', value: 'topic' },
  { label: '商品', value: 'goods' },
  { label: '其他', value: 'other' }
];

// 展示位置选项
const positionOptions = [
  { label: '首页', value: 'home' },
  { label: 'APP首页', value: 'app' },
  { label: 'Web首页', value: 'web' },
  { label: '活动页', value: 'activity' },
  { label: '商城页', value: 'mall' }
];

async function reset() {
  await resetFields();
  emit('reset');
}

async function search() {
  await validate();
  emit('search');
}

function toggleCollapsed() {
  collapsed.value = !collapsed.value;
}
</script>

<template>
  <ACard
    :title="$t('common.search')"
    :bordered="false"
    class="card-wrapper"
    :body-style="collapsed ? { padding: '0', display: 'none' } : {}"
    :data-collapsed="collapsed"
  >
    <template #extra>
      <AButton type="text" @click="toggleCollapsed">
        <template #icon>
          <icon-mdi:chevron-down v-if="collapsed" class="text-icon" />
          <icon-mdi:chevron-up v-else class="text-icon" />
        </template>
        {{ collapsed ? '展开' : '收起' }}
      </AButton>
    </template>

    <div v-show="!collapsed">
      <AForm ref="formRef" class="search-form" layout="inline" :model="model">
        <AFormItem label="轮播图标题" name="title">
          <AInput
            v-model:value="model.title"
            class="search-control"
            placeholder="请输入轮播图标题"
            @pressEnter="search"
          />
        </AFormItem>
        <AFormItem label="轮播图类型" name="type">
          <ASelect
            v-model:value="model.type"
            class="search-control"
            placeholder="请选择轮播图类型"
            :options="bannerTypeOptions"
            clearable
          />
        </AFormItem>
        <AFormItem label="展示位置" name="position">
          <ASelect
            v-model:value="model.position"
            class="search-control"
            placeholder="请选择展示位置"
            :options="positionOptions"
            clearable
          />
        </AFormItem>
        <AFormItem label="状态" name="status">
          <ASelect
            v-model:value="model.status"
            class="search-control"
            placeholder="请选择状态"
            :options="translateOptions(enableStatusOptions)"
            clearable
          />
        </AFormItem>
        <AFormItem class="search-actions">
          <AButton @click="reset">
            <template #icon>
              <icon-ic-round-refresh class="align-sub text-icon" />
            </template>
            <span class="ml-8px">{{ $t('common.reset') }}</span>
          </AButton>
          <AButton type="primary" ghost @click="search">
            <template #icon>
              <icon-ic-round-search class="align-sub text-icon" />
            </template>
            <span class="ml-8px">{{ $t('common.search') }}</span>
          </AButton>
        </AFormItem>
      </AForm>
    </div>
  </ACard>
</template>

<style scoped>
.text-icon {
  font-size: 16px;
}

.card-wrapper {
  transition: all 0.3s ease;
}

.card-wrapper :deep(.ant-card-body) {
  transition: all 0.3s ease;
}

.card-wrapper[data-collapsed="true"] :deep(.ant-card-body) {
  display: none !important;
  height: 0 !important;
  padding: 0 !important;
  margin: 0 !important;
}

.card-wrapper[data-collapsed="true"] :deep(.ant-card-head) {
  margin-bottom: 0 !important;
  border-bottom: none !important;
}
</style>
