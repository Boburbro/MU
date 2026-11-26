export type JobStatus = 'open' | 'closed' | 'hidden'
export type JobType = 'full_time' | 'part_time' | 'remote' | 'internship'

export interface Stats {
  candidates: number
  employers: number
  jobs: number
  open_jobs: number
  applications: number
}

export interface AdminJob {
  id: number
  company_id: number
  company_name: string
  category_name: string
  title: string
  city: string
  job_type: JobType
  salary_min: number | null
  salary_max: number | null
  status: JobStatus
  created_at: string | null
}

export interface JobPage {
  items: AdminJob[]
  total: number
  offset: number
  limit: number
}

export interface Category {
  id: number
  name: string
}
