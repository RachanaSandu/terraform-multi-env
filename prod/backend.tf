bucket       = "84s-remote-state-prod" #here give s3 bucket name what we created name in s3 bucket from AWS Console
key          = "tfvars-demo"
region       = "us-east-1"
encrypt      = true
use_lockfile = true #enable s3 native locking   #we can use locking also in s3 without using DynamoDB
#dynamodb_table = "84s-remote-state"    #here give table name of DynamoDB we created name in dynamodb from AWS Console
