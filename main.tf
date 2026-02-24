provider "aws" {
    region = "us-east-1"
    profile = "admin"

}



module "sg_module" {
    source = "./sg_module"
  
}
module "ec2_modul1" {
    sg_id = "${module.sg_module.sg_id_output}"
    varsub = "${module.sg_module.subnet_id_output}"
    keyn = "febcourse"
    source = "./ec2_module"
    tagname = "t2ec2i"
  
}

module "ec2_modul2" {
    sg_id = "${module.sg_module.sg_id_output}"
    varsub = "${module.sg_module.subnet_id_output}"
    keyn = "febcourse"
    tagname = "t2ec2ii"
    source = "./ec2_module"
  
}