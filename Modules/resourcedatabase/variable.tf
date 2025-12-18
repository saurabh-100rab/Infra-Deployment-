variable "sqlvar" {
    type = map(object({
        name        = string
        rg_name     = string
        location    = string   
        name_mssql  = string
    }))  
}