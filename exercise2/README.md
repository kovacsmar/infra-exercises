# Exercise 2

## Requirements

We have an application that stores data on a filesystem, and our backup policy requires that it stores backups for 180 days and no more. You have selected S3 as the backup storage in a different account.
Your goal is to ensure these backups are stored according to best practices. Please implement an S3 bucket with the appropriate configuration you think of as best practices for this task. Recommended ways to approach the problem are security, cost considerations.
Actually uploading the files as a cron job or something is not part of this exercise, but you have to ensure that the following IAM role is able to upload files into the bucket `arn:aws:iam::123456789012:role/backup_uploader (its a fake :))`.

## Structure

```text
exercise2/
├── main.tf
├── modules/
│   └── s3/
│       ├── encryption.tf
│       ├── lifecycle.tf
│       ├── outputs.tf
│       ├── ownership.tf
│       ├── policy.tf
│       ├── public_access.tf
│       ├── s3.tf
│       ├── tags.tf
│       └── variables.tf
├── README.md

3 directories, 13 files
```

## Usage

```hcl
module "backup_bucket" {
  source = "./modules/s3"

  region      = "eu-central-1"                                     # default
  env         = "example"                                          # default
  upload_arns = ["arn:aws:iam::123456789012:role/backup_uploader"] # default
}
```

In the `main.tf` file I have provided the default values to the module.
To be able to work the `upload_arns` have to be a list of actually existing arns.

The `s3` bucket is also set not to be destroyable:
`s3.tf`:

```hcl
  lifecycle {
    prevent_destroy = true
  }
```

And also the bucket can not be deleted if there are files in it.

How to deploy:

1. Initialize the module and provider:

   ```bash
   terraform init
   ```

2. Validate the code

   ```bash
   terraform validate
   ```

3. Plan

   ```bash
   terraform plan -out tfplan
   ```

4. If everything looks fine apply the plan

   ```bash
   terraform apply "tfplan"
   ```

## Notes

### Best practices

- no public access is allowed
- enforced bucket owner (here is a must as the uploading account is external)
- prevent_destroy lifecycle
- force_destroy set to false explicitly (even though it is the default)
- versioning to prevent accidental overwrite/deletion
- encryption at rest is set explicitly (even though it is the default)

### Encryption

Encryption is set to `AES256`, the default value. This way AWS is handling the key management.
For sensitive backups I would use `DSSE-KMS` which provide two layer of encryption.
I deemed setting up key management for the encryption out of scope.

### Expiration

Versioning and expiration together could cause the files to stay longer than 180 days,
as `noncurrent_days` start to count if a new version is provided.
In a rare case where we have a file that is provided a new version after 180 days,
then the file takes another 180 as `noncurrent` and is only deleted after 360 days.
