import { Badge } from '@/core/ui/Badge'
import { jobStatusLabel } from '@/core/utils/format'
import type { JobStatus } from '../types'

const tone = { open: 'green', closed: 'gray', hidden: 'brand' } as const

export function JobStatusBadge({ status }: { status: JobStatus }) {
  return <Badge tone={tone[status]}>{jobStatusLabel[status]}</Badge>
}
