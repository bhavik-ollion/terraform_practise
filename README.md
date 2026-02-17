# Terraform state:
         - Terraform state is a file that terraform used to track the infrastructue it created which contain information of things it need to create and apply.
         - In our case when we will run terraform apply the state will get created which will have info like VPC, subnet, firewall etc


# Why should the state never be local in teams:
        - Keeping state locally is dangerous in team environmen. If we keep it local there will be no collaboration, high risk of state loss
        - In our case the bucket we created is used to store the terraform state remotely instead of locally

    
# Explanation of why default networks are risky
        - Default networks are risky because they include permissive firewall rules, lack proper isolation, limited IP planning and do not meet security aspects so using Custom VPC is the best practise
        = The VPC in our case is bhavik-vpc, created using the Terraform resource google_compute_network.vpc

# Why service accounts matter
        - Service accounts matter because they provide secure, identity-based access to GCP service while enabling the required remotely
        - In our code we have created  service accounts for every assignment


# Why Public IPs Should Be Avoided by Default
        - Public IPs should be avoided by default because they expose resources to the internet, increase security risks, and violate least-exposure best practices.


# Why managed DBs are preferred
        - Managed database are prefered because they reduce operational overhead, provide automated backups, enable easy scaling, and has built in security feature
        - In our case we have used cloud SQL as our managed Database

# Why DBs should not be public
        - Database should not be public because they contain sensitve data which can cause a high risk of atack.

# What would break production
        - Production can break due to destructive replacements, database recreation, IP changes, firewall misconfigurations, or unreviewed applies.


How Terraform prevents accidental changes
        Terraform prevents accidental changes by providing terraform plan previews, explicit change indicators, state tracking, validation, and lifecycle safeguards.
        
