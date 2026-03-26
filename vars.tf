variable "nodes_name" {
    description = "proxmox nodes names"
    type           = list(string)
    default        = [
        "hv-epyc-02",
        "hv-r630-01",
    ]
}

variable "vmids" {
    description = "Reserved VMIDs"
    type       = list(string)
    default    = [
        "4008",
        "4009",
    ]
}

variable "ips" {
    description = "Reserved IPs for VMs"
    type       = list(string)
    default    = [
        "172.16.141.8/16",
       "172.16.141.9/16",
    ]
}