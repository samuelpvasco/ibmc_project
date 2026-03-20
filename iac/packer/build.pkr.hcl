
build {
    name    = "ubuntu-ami"
    sources = ["source.amazon-ebs.ubuntu"]

    provisioner "ansible"{
        playbook_file = "../ansible/playbook.yml"
    }
}