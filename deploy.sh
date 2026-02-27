ssh -i "C:\Users\HP\Downloads\School.pem" -o StrictHostKeyChecking=no ec2-user@65.2.169.221 << 'EOF'
sudo dnf clean all
sudo rm -rf /tmp/*
sudo journalctl --vacuum-time=1d
cd ~/kaplvrikshlanding
npm run build
pm2 restart ecosystem.config.js
EOF
