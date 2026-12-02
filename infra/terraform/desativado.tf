# O projeto thech-against-bozo, onde esta infraestrutura rodava (Cloud Run Job, Scheduler, Artifact
# Registry, bucket de dados, Secret Manager, contas e WIF), ficou sem billing em 02/12/2026 e foi congelado.
# Os blocos abaixo tiram tudo do state sem apagar nada no Google Cloud. Para recriar em outro projeto,
# recupere main.tf, github.tf e outputs.tf do histórico (commit anterior a este) e ajuste var.project_id.

removed {
  from = google_artifact_registry_repository.imagens

  lifecycle {
    destroy = false
  }
}

removed {
  from = google_artifact_registry_repository_iam_member.deployer_publica

  lifecycle {
    destroy = false
  }
}

removed {
  from = google_cloud_run_v2_job.job

  lifecycle {
    destroy = false
  }
}

removed {
  from = google_cloud_run_v2_job_iam_member.deployer_atualiza_job

  lifecycle {
    destroy = false
  }
}

removed {
  from = google_cloud_run_v2_job_iam_member.scheduler_dispara

  lifecycle {
    destroy = false
  }
}

removed {
  from = google_cloud_scheduler_job.job

  lifecycle {
    destroy = false
  }
}

removed {
  from = google_iam_workload_identity_pool_provider.github

  lifecycle {
    destroy = false
  }
}

removed {
  from = google_project_iam_member.deployer_acompanha_execucoes

  lifecycle {
    destroy = false
  }
}

removed {
  from = google_project_service.apis

  lifecycle {
    destroy = false
  }
}

removed {
  from = google_secret_manager_secret.loki_token

  lifecycle {
    destroy = false
  }
}

removed {
  from = google_secret_manager_secret_iam_member.job_le_loki_token

  lifecycle {
    destroy = false
  }
}

removed {
  from = google_service_account.deployer

  lifecycle {
    destroy = false
  }
}

removed {
  from = google_service_account.job

  lifecycle {
    destroy = false
  }
}

removed {
  from = google_service_account.scheduler

  lifecycle {
    destroy = false
  }
}

removed {
  from = google_service_account_iam_member.deployer_usa_conta_do_job

  lifecycle {
    destroy = false
  }
}

removed {
  from = google_service_account_iam_member.github_usa_deployer

  lifecycle {
    destroy = false
  }
}

removed {
  from = google_storage_bucket.dados

  lifecycle {
    destroy = false
  }
}

removed {
  from = google_storage_bucket_iam_member.job_publica

  lifecycle {
    destroy = false
  }
}

removed {
  from = google_storage_bucket_iam_member.leitura_publica

  lifecycle {
    destroy = false
  }
}
