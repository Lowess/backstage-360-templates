# Backstage 360 workshop catalog

Example catalog entities and a test Scaffolder template for the student workshop. All entities are fictional.

## Layout

- `catalog-info.yaml`: root Location that collects the catalog entries.
- `groups/`: owner group.
- `domains/`: commerce and platform domains.
- `systems/`: storefront and observability systems.
- `components/<component>/`: one folder per component, each with its own `catalog-info.yaml`.
- `templates/student-node-service/`: a test template and its generated service files.

Backstage imports the root Location from `https://github.com/Lowess/backstage-360-templates/blob/main/catalog-info.yaml`.
The relationships to explore are domain → system → component, plus the dependency from `student-catalog-web` to `student-catalog-api`.

## Test the template

In Backstage, open **Create** and select **Student Node.js service (test)**. Choose a unique component name and a GitHub repository you can create. The template requests your GitHub OAuth token with `public_repo` scope, publishes a public repository, then registers its `catalog-info.yaml`. Run the generated service with `npm start`.

The template's generated component belongs to `student-storefront` and is owned by the fictional `demo-team`. Students can change these relationships to practice catalog modeling.
