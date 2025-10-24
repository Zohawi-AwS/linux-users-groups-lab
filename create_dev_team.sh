#! /bin/bash
groupadd dev_team
for user in Jenkins ansible terraform; do
	useradd -m -s /bin/bash -G  wheel,dev_team $user
	echo "$user:passwor9d" | chpasswd
done
echo "Dev team created  successfully!"
