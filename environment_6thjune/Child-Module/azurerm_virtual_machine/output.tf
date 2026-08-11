#####################################
# VM Names
#####################################

# output "vm_names" {
#   value = {
#     for k, v in azurerm_windows_virtual_machine.vm_jump : k => v.name
#   }
# }

# #####################################
# # VM IDs
# #####################################

# output "vm_ids" {
#   value = {
#     for k, v in azurerm_windows_virtual_machine.vm_jump : k => v.id
#   }
# }

# #####################################
# # Computer Names
# #####################################

# output "computer_names" {
#   value = {
#     for k, v in azurerm_windows_virtual_machine.vm_jump : k => v.computer_name
#   }
# }

# #####################################
