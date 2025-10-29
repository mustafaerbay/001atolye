Terraform ile ec2 kurulumu

##
---
to apply
```
terraform plan \      
-var="instance_ami=ami-0a116fa7c861dd5f9" \
-var="region=eu-central-1" \
-var="tag=atolyeDemo" \
-var="instance_type=t3.micro" \
-var="environment=prod" \
-out=plan
```

---
to destroy
 ```
terraform plan -destroy \
-var="instance_ami=ami-0a116fa7c861dd5f9" \
-var="region=eu-central-1" \
-var="tag=atolyeDemo" \
-var="instance_type=t3.micro" \
-var="environment=prod" \
-out=plan
```

![Alt text](/screenshot/image.png)