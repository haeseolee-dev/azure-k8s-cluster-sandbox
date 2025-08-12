variable "common_tags" {
  type = object({
    CreateDate  = string
    ServiceName = string
  })
  default = {
    CreateDate  = ""
    ServiceName = ""
  }
}
