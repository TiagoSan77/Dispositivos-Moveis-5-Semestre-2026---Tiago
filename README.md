Proposta: IP Manager – Gerenciador de IPs
1. Objetivo
Desenvolver um aplicativo em Flutter para registrar e organizar os endereços IP utilizados em uma rede de computadores, relacionando cada endereço a um departamento da empresa.
O sistema permitirá manter um controle simples dos dispositivos e identificar quais endereços IP estão associados a cada setor.
2. Funcionalidades
•	Cadastrar IP: registrar endereço IP, nome do dispositivo e departamento.
•	Listar registros: visualizar todos os IPs cadastrados.
•	Editar: atualizar informações de um dispositivo.
•	Excluir: remover registros.
•	Pesquisar: localizar dispositivos por IP ou departamento.
•	Filtrar: visualizar os dispositivos de um departamento específico.
3. Exemplo de registros
Endereço IP	Dispositivo	Departamento
192.168.0.10	PC-FINANCEIRO	Financeiro
192.168.0.11	PC-RH	Recursos Humanos
192.168.0.12	PC-TI	Tecnologia
192.168.0.13	IMPRESSORA-01	Administrativo
4. Tecnologias
•	Flutter: desenvolvimento da interface.
•	Dart: linguagem de programação.
•	SQLite: armazenamento dos registros localmente.
5. Estrutura do banco de dados
Tabela: dispositivos
Campo	Tipo
id	INTEGER
ip	TEXT
dispositivo	TEXT
departamento	TEXT
descricao	TEXT

