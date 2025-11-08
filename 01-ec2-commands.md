--AWS EC2 OPERATIONS COMMANDS FOR THE AWS CLI

#KEY PAIRS
 
#Creating Amazon Ec2 Key Pairs In The AWS CLI

--
aws ec2 create-key-pair
--key-name name-of-the-key-pair
--query 'KeyMaterial'                                   #show only the value of the KeyMaterial field
--output text > name-of-the-key-pair.pem                #converts the result into plain text


-----then run this immediately to protect the key
sudo chmod 400 name-of-the-key-pair.pem



-----After creating you key pair you might want to view it, this is how;
##Describe key pair
--
aws ec2 describe-key-pairs --key-name name-of-the-key-pair

------You might want to delete your key pair, this is how;

###Deleting your key pairs
--
aws ec2 delete-key-pair --key-name name-of-the-key-pair




##SECURITY GROUPS
----Creating, configuring, and deleting Amazon EC2 security groups in the AWS CLI

#Creating security groups

--
aws ec2 create-security-group 
--group-name GroupName
--description 'Group-description'
--vpc-id vpc-id

----To view the initial information for a security group, run ;
--
aws ec2 describe-security-group
--group-id group-id


##when you want to filter security groups by a particular vpc;
--
aws ec2 describe-security-groups 
--filters "Name=vpc-id, Values=vpc-123abc45"


###Add rules to your security group
aws ec2 authorize-security-group-ingress
--group-id group-id
--protocol i.e tcp
--port i.e 22
--cidr i.e  x.x.x.x/x

