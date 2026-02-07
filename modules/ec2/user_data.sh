#!/bin/bash
# ---------------------------------------------
# Update system and install Docker
# ---------------------------------------------
yum update -y
yum install -y docker
systemctl start docker
systemctl enable docker

# Wait for Docker daemon to be ready
sleep 10

# ---------------------------------------------
# Create directory for Strapi (optional)
# ---------------------------------------------
mkdir -p /home/ec2-user/strapi
cd /home/ec2-user/strapi

# ---------------------------------------------
# Run Strapi container
# ---------------------------------------------
docker run -d \
  --name strapi \
  --restart unless-stopped \
  -p 80:1337 \
  -e NODE_ENV=production \
  -e ADMIN_JWT_SECRET=prod_admin_secret \
  -e JWT_SECRET=prod_jwt_secret \
  -e API_TOKEN_SALT=prod_token_salt \
  -e APP_KEYS=key1,key2,key3,key4 \
  manishkjain/strapi:latest

# Wait a few seconds for container to start
sleep 10

# ---------------------------------------------
# Add /health endpoint inside container
# ---------------------------------------------
docker exec strapi sh -c "mkdir -p /app/src/api/health/controllers /app/src/api/health/routes"

docker exec strapi sh -c "cat <<'EOF' > /app/src/api/health/controllers/health.js
module.exports = {
  async health(ctx) {
    ctx.send({ status: 'ok' });
  }
};
EOF"

docker exec strapi sh -c "cat <<'EOF' > /app/src/api/health/routes/health.js
module.exports = [
  {
    method: 'GET',
    path: '/health',
    handler: 'health.health'
  }
];
EOF"

echo "✅ Strapi container started and /health endpoint added"
