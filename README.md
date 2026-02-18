# iac-linux-dio
Seguindo o tutorial do professor Denilson Bonatti

# 🚀 Infraestrutura como Código - Linux

Projeto desenvolvido para a Jornada DevOps com AWS - DIO.

## 📌 Objetivo

Automatizar a criação de:

- Diretórios
- Grupos
- Usuários
- Permissões

Utilizando Shell Script como prática de Infraestrutura como Código (IaC).

---

## 🛠 Estrutura Criada

### 📁 Diretórios
- /publico
- /adm
- /ven
- /sec

### 👥 Grupos
- GRP_ADM
- GRP_VEN
- GRP_SEC

### 👤 Usuários

**GRP_ADM**
- carlos
- maria
- joao

**GRP_VEN**
- debora
- sebastiana
- roberto

**GRP_SEC**
- josefina
- amanda
- rogerio

---

## 🔐 Permissões

- Diretórios departamentais → `770`
- Diretório público → `777`
- Proprietário de todas as pastas → `root`

---

## ▶ Como executar

```bash
chmod +x provisionamento.sh
sudo ./provisionamento.sh
