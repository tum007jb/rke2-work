
NODES=$(kubectl get no -l node-role.kubernetes.io/master=true -o jsonpath='{.items[*].metadata.name}')
# วน Loop เพื่อ SSH เข้าไปเช็ค Certificate
for node in $NODES; do
  echo "-----------------------------------------------------------------"
  echo "🔍 Checking Certificate on: $node"
  echo "-----------------------------------------------------------------"
  # ใช้ Full Path ของ RKE2 และสั่งออกเป็น Table
  ssh -o StrictHostKeyChecking=no $node " rke2 certificate check --output table"
  echo -e "\n"
done