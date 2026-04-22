# API Examples

These are example payloads for interview exercises. They describe current API shape and shared error format.

## GET /api/projects

Response `200 OK`:

```json
[
  {
    "id": 1,
    "name": "Maple Grove Apartments Due Diligence",
    "client_name": "Acme Capital Partners",
    "status": "active",
    "created_at": "2026-04-07T00:00:00.000Z",
    "updated_at": "2026-04-07T00:00:00.000Z"
  }
]
```

## GET /api/projects/:id

Response `200 OK`:

```json
{
  "id": 1,
  "name": "Maple Grove Apartments Due Diligence",
  "client_name": "Acme Capital Partners",
  "status": "active",
  "created_at": "2026-04-07T00:00:00.000Z",
  "updated_at": "2026-04-07T00:00:00.000Z",
  "project_services": [
    {
      "id": 2,
      "status": "active",
      "position": 2,
      "started_at": "2026-04-04T00:00:00.000Z",
      "completed_at": null,
      "created_at": "2026-04-07T00:00:00.000Z",
      "updated_at": "2026-04-07T00:00:00.000Z",
      "service_type": {
        "id": 2,
        "name": "Debt PCA",
        "code": "DEBT_PCA",
        "active": true
      }
    }
  ]
}
```

## POST /api/projects/:project_id/project_services

Request body:

```json
{
  "project_service": {
    "service_type_id": 3
  }
}
```

Response `201 Created`:

```json
{
  "id": 5,
  "project_id": 1,
  "service_type_id": 3,
  "status": "draft",
  "position": 4,
  "started_at": null,
  "completed_at": null,
  "created_at": "2026-04-07T00:00:00.000Z",
  "updated_at": "2026-04-07T00:00:00.000Z",
  "service_type": {
    "id": 3,
    "name": "Radon Screening",
    "code": "RADON_SCREENING",
    "description": "Baseline radon testing and reporting.",
    "active": true
  }
}
```

## PATCH /api/project_services/:id

Request body:

```json
{
  "project_service": {
    "status": "completed",
    "started_at": "2026-01-10T08:00:00Z",
    "completed_at": "2026-01-11T09:30:00Z"
  }
}
```

Response `200 OK`:

```json
{
  "id": 5,
  "project_id": 1,
  "service_type_id": 3,
  "status": "completed",
  "position": 4,
  "started_at": "2026-01-10T08:00:00.000Z",
  "completed_at": "2026-01-11T09:30:00.000Z",
  "created_at": "2026-04-07T00:00:00.000Z",
  "updated_at": "2026-04-07T00:00:00.000Z",
  "service_type": {
    "id": 3,
    "name": "Radon Screening",
    "code": "RADON_SCREENING",
    "description": "Baseline radon testing and reporting.",
    "active": true
  }
}
```

## Shared Error Shape

Errors return a common envelope:

```json
{
  "error": "Validation failed",
  "code": "validation_error",
  "errors": [
    "'not_a_real_status' is not a valid status"
  ],
  "details": {
    "status": [
      "'not_a_real_status' is not a valid status"
    ]
  }
}
```

Other common `code` values:
- `bad_request`
- `not_found`
