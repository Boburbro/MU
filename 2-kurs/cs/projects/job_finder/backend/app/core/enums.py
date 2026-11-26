from enum import StrEnum


class Role(StrEnum):
    CANDIDATE = "candidate"
    EMPLOYER = "employer"
    ADMIN = "admin"


class JobType(StrEnum):
    FULL_TIME = "full_time"
    PART_TIME = "part_time"
    REMOTE = "remote"
    INTERNSHIP = "internship"


class JobStatus(StrEnum):
    OPEN = "open"
    CLOSED = "closed"
    HIDDEN = "hidden"  # admin moderatsiyasi


class ApplicationStatus(StrEnum):
    APPLIED = "applied"
    IN_REVIEW = "in_review"
    INTERVIEW = "interview"
    REJECTED = "rejected"
