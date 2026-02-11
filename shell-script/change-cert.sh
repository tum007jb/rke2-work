ODES=$(kubectl get no -l node-role.kubernetes.io/master=true -o jsonpath='{.items[*].metadata.name}') for node in $NODES; do echo ">>> [Processing $node] Rotating certificates and restarting..." # สั่ง Rotate และ Restart ในคำสั่งเดียว ssh -o StrictHostKeyChecking=no $node "sudo /var/lib/rancher/rke2/bin/rke2 certificate rotate && sudo systemctl restart rke2-server" echo ">>> Waiting for $node to be Ready..." # รอจนกว่า Node จะกลับมาเป็น Ready ก่อนไป Node ถัดไป until kubectl get node $node | grep -q " Ready"; do sleep 5; done echo "✅ $node is Ready!" done

sudo rke2 certificate rotate
