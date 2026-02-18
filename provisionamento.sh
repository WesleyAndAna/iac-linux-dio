#!/bin/bash

echo "=============================="
echo "INICIANDO PROVISIONAMENTO..."
echo "=============================="

# -----------------------------------
# BLOCO DE LIMPEZA (DESCOMENTE SE NECESSÁRIO)
# -----------------------------------

# echo "Removendo diretórios antigos..."
# rm -rf /publico /adm /ven /sec 2>/dev/null

# echo "Removendo usuários antigos..."
# for user in carlos maria joao debora sebastiana roberto josefina amanda rogerio
# do
#     userdel -r $user 2>/dev/null
# done

# echo "Removendo grupos antigos..."
# for group in GRP_ADM GRP_VEN GRP_SEC
# do
#     groupdel $group 2>/dev/null
# done

# -----------------------------------
# CRIANDO GRUPOS
# -----------------------------------

echo "Criando grupos..."
groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

# -----------------------------------
# CRIANDO DIRETÓRIOS
# -----------------------------------

echo "Criando diretórios..."
mkdir /publico
mkdir /adm
mkdir /ven
mkdir /sec

# -----------------------------------
# CRIANDO USUÁRIOS
# -----------------------------------

echo "Criando usuários do ADM..."
for user in carlos maria joao
do
    useradd $user -m -s /bin/bash -g GRP_ADM
done

echo "Criando usuários do VEN..."
for user in debora sebastiana roberto
do
    useradd $user -m -s /bin/bash -g GRP_VEN
done

echo "Criando usuários do SEC..."
for user in josefina amanda rogerio
do
    useradd $user -m -s /bin/bash -g GRP_SEC
done

# -----------------------------------
# DEFININDO PROPRIETÁRIOS
# -----------------------------------

echo "Definindo proprietários..."
chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec
chown root:root /publico

# -----------------------------------
# DEFININDO PERMISSÕES
# -----------------------------------

echo "Definindo permissões..."
chmod 770 /adm
chmod 770 /ven
chmod 770 /sec
chmod 777 /publico

echo "=============================="
echo "PROVISIONAMENTO CONCLUÍDO!"
echo "=============================="
