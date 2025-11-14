#Create bucket

```bash 
aws s3 mb s3://unique-bucket-name


##List your buckets 

```bash
aws s3 ls  # Lists all your available buckets

###list your objects in a particular bucket

aws s3 ls s3://your-bucket-name

#### To filter objects by object prefix:
```bash
aws s3api list-objects-v2 \
  --bucket your-bucket-name \
  --prefix object-prefix


#####To delete a bucket an empty bucket:
```bash 
aws s3 rb s3://your-bucket-name


######To delete a non-empty bucket

``bash aws s3 rb s3://your-bucket-name --force

#######To delete an object
```bash 
aws s3 rm s3://your-bucket-name/object-name


########Uploading objects fro your current directory to s3
``` bash
aws s3 mv object-name s3://your-bucket-name


#########To download an object from s3 to your workind Directory:
```bash
aws s3 mv s3://your-bucket-name/object-name ./


##########To copy an object from your current working directory to s3:
```bash
aws s3 cp file-name s3://your-bucket-name

############To copy an object from s3 to your current working Directory:
```bash 
aws s3 cp s3://your-bucket-name/object-name ./


###########You want to check metadata of a particular object:
```bash 
aws s3api head-object \
--bucket your-bucket-name \
--key object-key

