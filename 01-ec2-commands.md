--AWS EC2 OPERATIONS COMMANDS FOR THE AWS CLI

#KEY PAIRS
 
#Creating Amazon Ec2 Key Pairs In The AWS CLI

```bash
aws ec2 create-key-pair \
--key-name name-of-the-key-pair \
--query "KeyMaterial" \                                       #show only the value of the KeyMaterial field
--output text > name-of-the-key-pair.pem                       #  #converts the result into plain text

                                   
              

-----then run this immediately to protect the key
sudo chmod 400 name-of-the-key-pair.pem



-----After creating you key pair you might want to view it, this is how;
##Describe key pair
--
```bash 

aws ec2 describe-key-pairs --key-name name-of-the-key-pair

------You might want to delete your key pair, this is how;

###Deleting your key pairs
--
```bash
aws ec2 delete-key-pair --key-name name-of-the-key-pair




##SECURITY GROUPS
----Creating, configuring, and deleting Amazon EC2 security groups in the AWS CLI

#Creating security groups


```bash
aws ec2 create-security-group \
--group-name GroupName \
--description 'Group-description' \
--vpc-id vpc-id



----To view the initial information for a security group, run ;
--
aws ec2 describe-security-group
--group-id group-id


##when you want to filter security groups by a particular vpc;

```bash
aws ec2 describe-security-groups \
--filters 'Name=vpc-id, Values=vpc-02742d2ce9c253ff1'


###Add rules to your security group

```bash
aws ec2 authorize-security-group-ingress \
--group-id group-id \
--protocol i.e tcp \
--port i.e 22 \
--cidr i.e  x.x.x.x/x
   
####deleting security groups 
--
aws ec2 delete-security-group --group-id your-security-groud-id







###EC2

--Launching, listing, and deleting Amazon EC2 instances in the AWS CLI 
   the first thing you wanna do before launching an instance is the availabe AMI and theirs ids, this is how;
   assuming you want the ones friom quickstart/owned by amazon


#List Available AMIs

-- to filter for linux;

```bash
aws ec2 describe-images \
--owner amazon \
--filters "Name=name,Values=amzn2-ami-hvm-*" \
--query "Images[*].[ImageId,Name,CreationDate]" \
--output table

--to filter for ubuntu;

```bash
aws ec2 describe-images \
--owner amazon \
--filters "Name=name,Values=ubuntu/images/hvm-ssd/ubuntu-*-*-amd64-server-*" \
--query "Images[*].[ImageId,Name,CreationDate]" \
--output table



##Launching your instance

```bash 
aws ec2 run-instances \
  --image-id ami-0ecb62995f68bb549 \
  --count 1 \
  --instance-type t3.micro \
  --key-name MyNewKey \
  --security-group-ids sg-0356160c52c6d99c3 \
  --subnet-id subnet-0aaaf877d8862dc2b \
  --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=MyWebServer}]'
 

##common mistake
------Always make sure that the subnet and the security group chosen belong to the same network(vpc)



### You might want to add a block device to your instance, if so, then you have to do it when you're launching 
    the instance.Each instance that you launch has an associated root device volume. You can use block device
    mapping to specify additional Amazon Elastic Block Store (Amazon EBS) volumes or instance store
    volumes to attach to an instance when it's launched. To add a block device to your instance, specify the --block-device-mappings option when you
    use run-instances  ie###


```bash

aws ec2 run-instances \
  --image-id your-image-id \
  --count 1 \
  --instance-type t3.micro \
  --key-name your-key-pair \
  --security-group-ids your-sg-id \
  --subnet-id your-subnet-id \
  --tag-specifications 'ResourceType=instance,Tags=[{Key=Name,Value=MyInstanceName}]' \
  --block-device-mappings "[{\"DeviceName\":\"/dev/sdf\",\"Ebs\":{\"VolumeSize\":20,\"DeleteOnTermination\":false}}]"






