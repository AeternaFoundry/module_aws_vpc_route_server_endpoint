resource "aws_vpc_route_server_endpoint" "vpc_route_server_endpoints" {
  for_each = var.vpc_route_server_endpoints

  route_server_id = each.value.route_server_id
  subnet_id       = each.value.subnet_id
  region          = each.value.region
  tags            = each.value.tags

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
    }
  }
}

