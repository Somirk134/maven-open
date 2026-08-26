import { request } from '../request';

/** 分页查询定时任务 */
export function fetchGetJobList(params?: Api.SystemManage.JobSearchParams) {
  return request<Api.SystemManage.JobList>({
    url: '/system/job/pageList',
    method: 'get',
    params
  });
}

/** 根据ID获取任务详情 */
export function fetchGetJobById(id: number) {
  return request<Api.SystemManage.Job>({
    url: `/system/job/${id}`,
    method: 'get'
  });
}

/** 新增定时任务 */
export function fetchAddJob(data: Partial<Api.SystemManage.Job>) {
  return request({
    url: '/system/job',
    method: 'post',
    data
  });
}

/** 更新定时任务 */
export function fetchUpdateJob(data: Partial<Api.SystemManage.Job>) {
  return request({
    url: '/system/job',
    method: 'put',
    data
  });
}

/** 删除定时任务 */
export function fetchDeleteJob(id: number) {
  return request({
    url: `/system/job/${id}`,
    method: 'delete'
  });
}

/** 批量删除定时任务 */
export function fetchDeleteJobs(ids: number[]) {
  return request({
    url: '/system/job/batch',
    method: 'delete',
    data: ids
  });
}

/** 修改任务状态 */
export function fetchChangeJobStatus(data: { id: number; status: string }) {
  return request({
    url: '/system/job/changeStatus',
    method: 'put',
    data
  });
}

/** 立即执行一次 */
export function fetchRunJob(data: { id: number; jobGroup?: string }) {
  return request({
    url: '/system/job/run',
    method: 'put',
    data
  });
}

/** 校验Cron表达式 */
export function fetchCheckCron(cronExpression: string) {
  return request<boolean>({
    url: '/system/job/checkCron',
    method: 'get',
    params: { cronExpression }
  });
}

/** 分页查询任务日志 */
export function fetchGetJobLogList(params?: Api.SystemManage.JobLogSearchParams) {
  return request<Api.SystemManage.JobLogList>({
    url: '/system/jobLog/pageList',
    method: 'get',
    params
  });
}

/** 删除任务日志 */
export function fetchDeleteJobLog(id: number) {
  return request({
    url: `/system/jobLog/${id}`,
    method: 'delete'
  });
}

/** 批量删除任务日志 */
export function fetchDeleteJobLogs(ids: number[]) {
  return request({
    url: '/system/jobLog/batch',
    method: 'delete',
    data: ids
  });
}

/** 清空任务日志 */
export function fetchCleanJobLog() {
  return request({
    url: '/system/jobLog/clean',
    method: 'delete'
  });
}
