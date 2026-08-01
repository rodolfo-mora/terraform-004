# data "aws_vpc" "main" {
#   filter {
#     name = "tag:Name"
#     values = [var.vpc_name]
#   }
# }

# data "aws_subnet" "main" {
#   filter {
#     name = "tag:Name"
#     values = [var.subnet_name]
#   }
# }

# data "aws_regions" "main" {
#   all_regions = true
# }