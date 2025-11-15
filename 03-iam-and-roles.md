#Using IAM in the AWS CLI#

#Creating user groups


```bash
aws iam create-group \
--group-name your-group-name


##Attach policy to a group-you first want to list the available aws managed policies then you pick the one which satisfies your requirements
```bash

aws iam list-policies --scope AWS


##you can also filter the plicies by a particular aws service
###list policies related to EC2

aws iam list-policies \
--scope AWS \
--query "Policies[?contains(PolicyName, 'EC2')].[PolicyName, Arn]" \
--output table

#OR 
```bash 
aws iam list-policies \
--scope AWS \
--query "Policies[?contains(PolicyName, 'EC2')]"

####Sometimes you might want to modify the AWS managed policy to make it restrictive;this is how you go about it

#First you identify that particular aws policy you want to modify and get its arn and default version id then you download it and modify it:

##get policy arn and version id

```bash
aws iam list-policies \
--scope AWS \
--query "Policies[?contains(PolicyName, 'EC2')]"        

## this will give you the policiesrelated to EC2,pick the one closer to what you need, note its arn and DefaulVersionID

##Now you can go ahead and download the policy document for that particular policy so that you can edit it;

```bash 

aws iam get-policy \
--policy-arn policy-arn \
--version-id DefaultVersionId \
--query "PolicyVersion.Document" \
--output json > filename.json

                                                        
###Now to use your modified policy, you will need to upload it back to AWS as customer managed policy:

```bash

aws iam create-policy \
--policy-name your-prefered-name-for-the-policy \
--policy-document file://ec2_policy.json


###get your policy arn so that you can attach it to a group/role/user

```bash
aws iam get-policy --scope Local
###Since it's customer created, you'll see it listed with the name you set for it, note its arn number


####Now after getting its arn number, go ahead and attach it to a group/role/user as you prefer

```bash 
aws attach-group-policy \
--group-name you-group-name \
--policy-arn your-policy-arn
