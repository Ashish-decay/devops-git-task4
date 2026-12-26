# DevOps Git Task 4

A web page served by Nginx in Docker, deployed with Terraform
and managed with a Git branching workflow.

## Tools
Git, GitHub, Docker, Terraform, VS Code

## Structure
- `app/` - web page and Dockerfile
- `terraform/` - infrastructure code
- `docs/` - task notes and interview answers
- `screenshots/` - proof of work

## Run it
```bash
cd terraform
terraform init
terraform apply
```
Open http://localhost:8080. Remove with `terraform destroy`.
The provider host in `main.tf` is set for Windows.

## Branching strategy
- `main`: stable releases
- `dev`: integration
- `feature/*`: one branch per change, merged by pull request

## Screenshots

### Web page
![Web page](screenshots/webpage.png)

### Pull request
![Pull request](screenshots/pull-request.png)

### Merging
![Merge](screenshots/merge.png)

### Merge conflict
![Merge conflict](screenshots/merge-conflict.png)
