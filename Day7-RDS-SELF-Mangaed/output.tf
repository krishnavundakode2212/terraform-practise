output "redis_endpoint" {
  value = aws_elasticache_cluster.redis.cache_nodes[0].address
}

output "redis_port" {
  value = aws_elasticache_cluster.redis.cache_nodes[0].port
}

output "rds_endpoint" {
  value = aws_db_instance.testdb.endpoint
}

output "replica_endpoint" {
  value = aws_db_instance.replica.endpoint
}