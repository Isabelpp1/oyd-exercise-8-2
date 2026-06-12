# Exercise 8.2 — OIDC Federation + Secrets Manager

Este repositorio implementa autenticación sin claves (OIDC) entre GitHub Actions y AWS, además de un secreto gestionado en AWS Secrets Manager.

## Contenido

- `main.tf`: proveedor OIDC de GitHub, rol IAM `ci_runner` con política de confianza OIDC, y el secreto en Secrets Manager.
- `outputs.tf`: expone los ARNs del proveedor OIDC, el rol IAM y el secreto.
- `.github/workflows/ci.yml`: workflow de CI que usa `role-to-assume` (sin claves de acceso almacenadas).
- `evidence/ci-run.png`: captura del run exitoso de Actions (pendiente).

## Recursos desplegados (ya aplicados con Terraform)

- `aws_iam_openid_connect_provider.github` → `arn:aws:iam::061361823770:oidc-provider/token.actions.githubusercontent.com`
- `aws_iam_role.ci_runner` → `arn:aws:iam::061361823770:role/oyd-exercise-8-2-ci-runner`
- `aws_secretsmanager_secret.db_password` → `arn:aws:secretsmanager:us-east-1:061361823770:secret:oyd-exercise-8-2-db-password-hJikzz`

El `ci.yml` ya está actualizado con el `role-to-assume` real. Variables usadas:
- `github_org = "Isabelpp1"`
- `github_repo = "oyd-exercise-8-2"`
- `project_name = "oyd-exercise-8-2"`

## Pasos pendientes

### 4. Crear el repositorio en GitHub y subir el código

```bash
git init   # si aún no es un repo
git add .
git commit -m "Add OIDC federation and Secrets Manager"
git branch -M main
git remote add origin https://github.com/Isabelpp1/oyd-exercise-8-2.git
git push -u origin main
```

> Nota: este paso es el único que requiere acción manual de tu parte (crear el repo en GitHub primero, si no existe, y hacer el push). No se realiza automáticamente.

### 5. Verificar el run de CI

1. Ve a la pestaña **Actions** del repositorio en GitHub.
2. Abre el run más reciente del workflow `CI`.
3. Haz clic en el paso **Configure AWS credentials** y confirma que se ve el intercambio de token OIDC (no hay inputs de access key).
4. Toma una captura de pantalla del run en verde (exitoso).

### 6. Guardar la evidencia

Guarda la captura como `evidence/ci-run.png`, luego:

```bash
git add evidence/ci-run.png
git commit -m "Add CI run evidence"
git push
```

## Notas de seguridad

- La política de confianza usa `StringEquals` (no `StringLike`) sobre el claim `sub`, restringiendo el acceso exclusivamente a `repo:<org>/<repo>:ref:refs/heads/main`.
- La condición `aud` está fijada a `sts.amazonaws.com`.
- El secreto en Secrets Manager tiene `lifecycle { ignore_changes = [secret_string] }` en su `secret_version` para evitar drift cuando se roten las credenciales manualmente.
