import 'package:job_finder_app/features/applications/domain/entities/application.dart';
import 'package:job_finder_app/features/applications/domain/entities/application_status.dart';
import 'package:job_finder_app/features/jobs/domain/entities/job.dart';
import 'package:job_finder_app/features/jobs/domain/entities/job_enums.dart';

Job job({int id = 1, String title = 'Flutter dev', JobStatus status = JobStatus.open}) => Job(
  id: id,
  companyId: 10,
  companyName: 'Acme',
  title: title,
  description: 'Mobile developer kerak',
  city: 'Tashkent',
  jobType: JobType.remote,
  salaryMin: 800,
  salaryMax: 1500,
  status: status,
);

Application application({int id = 1, int jobId = 1, ApplicationStatus status = ApplicationStatus.applied}) =>
    Application(
      id: id,
      jobId: jobId,
      jobTitle: 'Flutter dev',
      companyName: 'Acme',
      candidateId: 5,
      candidateUsername: 'ali',
      status: status,
    );

const jobJson = {
  'id': 7,
  'company_id': 10,
  'company_name': 'Acme',
  'category_id': 2,
  'category_name': 'IT & Dev',
  'title': 'Python dev',
  'description': 'Backend',
  'requirements': 'FastAPI',
  'city': 'Tashkent',
  'job_type': 'remote',
  'salary_min': 800,
  'salary_max': 1500,
  'status': 'open',
  'created_at': '2026-11-21T14:35:15.855993Z',
};
