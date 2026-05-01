#Florez-post-u5
#Comandos utilizados en el laboratorio

#Crear Maquina Virtual (VM)
VBoxManage createvm --name "Lab5-Alpine" --ostype "Linux_64" --register

#Instalacion del sistema operativo
VBoxManage startvm "Lab5-Alpine" --type gui
ip addr show eth0
ping -c 3 8.8.8.8

#Modos de red
VBoxManage modifyvm "Lab5-Alpine" --nic1 bridged --bridgeadapter1 "Realtek 8822CE Wireless LAN 802.11ac PCI-E NIC"
VBoxManage modifyvm "Lab5-Alpine" --nic1 nat

#Snapshots
VBoxManage snapshot "Lab5-Alpine" take "snap_base" --description "Alpine Linux 3.23 recien instalado sin modificaciones"
VBoxManage snapshot "Lab5-Alpine" take "snap_con_herramientas" --description "Alpine con curl wget nano y htop instalados"
VBoxManage snapshot "Lab5-Alpine" list
VBoxManage snapshot "Lab5-Alpine" restore "snap_base"
VBoxManage startvm  "Lab5-Alpine"" Lab5-Alpine" --type gui


#Exportar OVA
VBoxManage export "Lab5-Alpine" --output "Lab5-Alpine-export.ova" --manifest