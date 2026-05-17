# Environments

> Populate during `/init-project` and update when the topology changes.

## TODO: dev
- **URL:** TODO
- **Who can deploy:** TODO
- **Data:** TODO (synthetic / scrubbed prod copy / etc.)
- **Reset cadence:** TODO

## TODO: staging
- **URL:** TODO
- **Who can deploy:** TODO
- **Data:** TODO
- **Promotion from:** dev

## TODO: production
- **URL:** TODO
- **Who can deploy:** TODO
- **Data:** real
- **Promotion from:** staging
- **Approval required:** TODO (who must sign off)
- **Deploy windows:** TODO (any frozen periods, peak-hour rules)

## Promotion flow

```
TODO: e.g., dev → staging → production
```

## Secrets & config

- **Where secrets live:** TODO (e.g., AWS Secrets Manager / Doppler / .env per env)
- **Who can read prod secrets:** TODO
- **Rotation cadence:** TODO

## On-call

- **Who is on-call:** TODO
- **Paging system:** TODO
- **Escalation:** TODO
