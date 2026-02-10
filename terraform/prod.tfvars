#--- Global Variables ---
env_name = "prod"

# --- Compute ---
ami_id = "ami-0317b0f0a0144b137"
instance_type = "t2.micro"

#--- Network ---
vpc_cidr = "10.0.0.0/16"
public_subnets = {
  sn1 = "10.0.1.0/24"
  sn2 = "10.0.2.0/24"
}
