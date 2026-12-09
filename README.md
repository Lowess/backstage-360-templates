# Backstage 360 workshop catalog

Example catalog entities and a test Scaffolder template for the student workshop. All entities are fictional.

## Layout

- `catalog-info.yaml`: root Location that collects the catalog entries.
- `groups/`: owner group.
- `domains/`: commerce and platform domains.
- `systems/`: storefront and observability systems.
- `components/<component>/`: one folder per component, each with its own `catalog-info.yaml`.
- `templates/student-node-service/`: a test template and its generated service files.
- `templates/terragrunt-autoscaling/`: a Terragrunt template for the workshop module.

Backstage imports the root Location from `https://github.com/Lowess/backstage-360-templates/blob/main/catalog-info.yaml`.
The relationships to explore are domain → system → component, plus the dependency from `student-catalog-web` to `student-catalog-api`.

## Test the template

In Backstage, open **Create** and select **Student Node.js service (test)**. Choose a unique component name and a GitHub repository you can create. The template requests your GitHub OAuth token with `public_repo` scope, publishes a public repository, then registers its `catalog-info.yaml`. Run the generated service with `npm start`.

The template's generated component belongs to `student-storefront` and is owned by the fictional `demo-team`. Students can change these relationships to practice catalog modeling.

## Terragrunt workshop template

The **AWS Autoscaling with Terragrunt** template generates a public repository
with `terragrunt.hcl` and registers a Backstage component. If the selected
public repository already exists, the template opens a pull request that adds
the files under `terragrunt/<application-name>/`, leaving existing files in
place. After merging that PR, register the new component using the file URL
shown by Backstage. The component belongs to the `autoscaling-workshop` system,
is named `<application-name>-autoscaling`, and is owned by the `students` group. It consumes
`Lowess/terraform-aws-autoscaling` at `master`; the module is currently a
workshop skeleton, so students need to implement its ALB and ASG resources
before it can deploy an autoscaling application.
