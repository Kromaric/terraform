resource "proxmox_vm_qemu" "kube" {
    count                     = 2
    name                      = "i1-dev4-${count.index + 1}"
    desc                      = "vm terraform kube"
    vmid                      = var.vmids[count.index]
    target_node               = var.nodes_name[count.index]

    pool                      = "I1"

    cpu_type                  = "x86-64-v2-AES"
    cores                     = 2
    memory                    = 4096

    os_type                   = "cloudinit"
    ciuser                    = "romaric"
    
    sshkeys                   = ""
    full_clone                = false
    clone                     = "deb-trixie-cloudinit-I1-12T"

    serial {
        id                    = 0
    }

    scsihw                    = "virtio-scsi-single"
    disks {
        ide {
            ide3 {
                cloudinit {
                    storage = "I1-12T"
                }
            }
        }
        scsi {
            scsi0 {
                disk {
                    storage = "I1-12T"
                    size   = 25
                    format = "qcow2"
                }
            }  
        }
    }

    

    network {
        id = 0
        bridge    = "vmbr0"
        model     = "virtio"
    }

    ipconfig0 = "ip=${var.ips[count.index]},gw=172.16.255.254"
}