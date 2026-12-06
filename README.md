# 🌐 IP Manager – Gerenciador de IPs

Um aplicativo desenvolvido em **Flutter** para registrar, organizar e gerenciar endereços IP de uma rede de computadores, relacionando cada dispositivo ao seu respectivo departamento.

## 🎯 1. Objetivo

O objetivo do projeto é desenvolver uma aplicação simples para facilitar o controle dos endereços IP utilizados em uma rede corporativa.

O sistema permite organizar os dispositivos por departamento, facilitando a identificação e o gerenciamento dos equipamentos conectados à infraestrutura de rede.

## ⚙️ 2. Funcionalidades

- **Cadastrar IP:** registrar endereço IP, nome do dispositivo e departamento.
- **Listar registros:** visualizar todos os dispositivos cadastrados.
- **Editar registros:** atualizar as informações de um dispositivo.
- **Excluir registros:** remover dispositivos cadastrados.
- **Pesquisar:** localizar dispositivos por endereço IP ou departamento.
- **Filtrar:** visualizar os dispositivos de um departamento específico.

## 💻 3. Exemplo de registros

| Endereço IP | Dispositivo | Departamento |
|---|---|---|
| `192.168.0.10` | PC-FINANCEIRO | Financeiro |
| `192.168.0.11` | PC-RH | Recursos Humanos |
| `192.168.0.12` | PC-TI | Tecnologia |
| `192.168.0.13` | IMPRESSORA-01 | Administrativo |

## 🛠️ 4. Tecnologias utilizadas

- **Flutter:** desenvolvimento da interface do aplicativo.
- **Dart:** linguagem de programação.
- **SQLite:** armazenamento local dos registros.

## 🗄️ 5. Estrutura do banco de dados

Tabela: `dispositivos`

| Campo | Tipo | Descrição |
|---|---|---|
| `id` | INTEGER | Identificador do registro |
| `ip` | TEXT | Endereço IP do dispositivo |
| `dispositivo` | TEXT | Nome do equipamento |
| `departamento` | TEXT | Departamento responsável |
| `descricao` | TEXT | Informações adicionais |

## 📌 6. Status do projeto

Projeto desenvolvido com finalidade de aprendizado, aplicando conceitos de desenvolvimento mobile, gerenciamento de dados e operações CRUD (Create, Read, Update e Delete).

---

**Desenvolvido por:** Tiago Santini da Silva

**Projeto:** IP Manager – Gerenciador de IPs
