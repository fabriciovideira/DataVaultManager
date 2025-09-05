# DataVault Manager

Um pequeno projeto Delphi que demonstra o uso de **herança** e **coleções genéricas (TDictionary)** para gerenciamento de dados chave/valor (ex.: Nome → Telefone, Produto → Descrição).  
O sistema possui uma interface simples em VCL e uma camada de gerenciamento desacoplada.

---

## ✨ Funcionalidades

- Adicionar chave/valor
- Buscar valor pela chave
- Atualizar valor existente
- Excluir itens
- Listar todas as chaves
- Limpar todos os dados
- Atualização automática da interface ao alterar o dicionário

---

## 📂 Estrutura do Projeto

src/
├─units/
  └─ uDataVault.pas → Classe abstrata com contrato para gerenciar dados e Implementação concreta usando TDictionary<string,string>
├─forms  
  ├─ uMain.pas → Formulário principal (UI em VCL)
  └─ uMain.dfm → Layout da interface (TListBox, TEdit, TMemo, Botões)

---

## 🖥️ Interface

O formulário contém:
- `TListBox` → exibe as chaves
- `TEdit` → entrada de chave
- `TMemo` → exibição/edição do valor
- Botões:
  - **Adicionar**
  - **Buscar**
  - **Atualizar**
  - **Excluir**
  - **Limpar**

---

## 🔧 Classes Principais

### `TDataManagerBase`
- Classe abstrata que define a interface de gerenciamento de dados.
- Contém métodos virtuais abstratos (`Add`, `GetValue`, `Update`, `Delete`, `GetKeys`).
- Expõe um evento `OnChanged` para notificar a UI.

### `TDataVaultManager`
- Herda de `TDataManagerBase`.
- Implementa a lógica usando `TDictionary<string,string>`.
- Responsável por armazenar e manipular os dados.

---

## 🚀 Como Usar

1. Abra o projeto no Delphi (versão XE2 ou superior).
2. Compile e execute.
3. Utilize os botões para manipular os dados:
   - Digite uma **chave** no `TEdit`.
   - Digite o **valor** no `TMemo`.
   - Clique em **Adicionar**.
   - A lista de chaves será atualizada automaticamente.

---

## 📖 Extensões Futuras

- **Persistência em arquivo JSON/INI** para manter os dados entre execuções.
- **Comparador case-insensitive** nas chaves.
- **Suporte a múltiplos tipos de valores** (ex.: `TObject` ou `record` em vez de apenas `string`).
- **Versão FMX** para rodar em Windows/Mac/Linux/Mobile.

---

## 🛠️ Tecnologias

- **Delphi VCL**
- **Generics.Collections (TDictionary)**
- **Programação Orientada a Objetos**
- **Eventos para desacoplamento da UI**

---

## 📜 Licença

Projeto educacional. Uso livre para estudo e demonstração.