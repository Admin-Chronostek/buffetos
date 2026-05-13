# 🎯 Guia de Implementação - Refatoração do Módulo de Orçamentos

## 📋 Resumo das Alterações

Este documento descreve a refatoração completa do módulo de orçamentos do BuffetOS para um sistema inteligente baseado em templates reutilizáveis e simulação automática.

---

## 🏗️ Estrutura Implementada

### 1. **Banco de Dados**

#### Novas Tabelas:
- **event_templates**: Armazena templates de eventos reutilizáveis
- **template_items**: Armazena itens configuráveis de cada template

**Migration**: `backend/migrations/create_event_templates_tables.sql`

Características:
- Isolamento por tenant (multi-tenant safe)
- Row Level Security habilitado
- Índices em tenant_id para performance

---

### 2. **Backend - API REST**

#### Endpoints de Templates

**Gerenciamento de Templates:**
```
GET    /api/event-templates                  # Listar todos os templates
POST   /api/event-templates                  # Criar novo template
GET    /api/event-templates/:id              # Obter template com items
PUT    /api/event-templates/:id              # Atualizar template
DELETE /api/event-templates/:id              # Deletar template
```

**Gerenciamento de Items do Template:**
```
POST   /api/event-templates/:id/items        # Criar item do template
PUT    /api/event-templates/items/:id        # Atualizar item
DELETE /api/event-templates/items/:id        # Deletar item
```

**Simulação e Geração:**
```
POST   /api/quotations/simulate              # Simular orçamento
POST   /api/quotations/:id/generate-proposal # Gerar proposta em PDF
```

---

### 3. **Models**

**Arquivo**: `backend/models/templateModels.js`

Funções principais:
- `createEventTemplate()` - Criar novo template
- `getAllEventTemplates()` - Listar templates
- `getTemplateWithItems()` - Obter template completo com items
- `createTemplateItem()` - Adicionar item ao template
- `updateTemplateItem()` - Atualizar item
- `deleteTemplateItem()` - Remover item

---

### 4. **Services**

#### Serviço de Cálculo (`backend/services/calculationService.js`)

Função principal: `simulateQuotation()`

**Lógica de Cálculo:**
```javascript
Para cada item do template:
  - total_quantity = quantity_per_person * number_of_guests
  - total_cost = total_quantity * cost_per_unit

Totalizadores:
  - total_cost = soma de todos os itens
  - margin_amount = total_cost * (margin_percentage / 100)
  - price_with_margin = total_cost + margin_amount
  - final_price = price_with_margin - discount
```

#### Serviço de PDF (`backend/services/pdfService.js`)

Função principal: `generateProposalHTML()`

Gera HTML profissional com:
- Capa com informações do evento
- Resumo detalhado
- Lista de itens calculados
- Totalizadores
- Diferenciais do serviço
- Condições de pagamento
- Observações e CTA

---

### 5. **Frontend - Componentes**

#### QuotationSimulator Refatorado (`app/buffet/QuotationSimulator.jsx`)

**Recursos Principais:**
- 🎯 **Modo Template** (novo): Simulação inteligente com templates reutilizáveis
- ✏️ **Modo Manual**: Formulário flexível com presets (compatível com versão anterior)

**Modo Template:**
1. Seleção de template
2. Configuração do evento (cliente, convidados, margem, desconto)
3. Simulação em tempo real
4. Salvamento como orçamento

**Fluxo de Trabalho:**
```
Selecionar Template 
  ↓
Configurar Evento (clientes, convidados, margens)
  ↓
Simular (cálculo automático)
  ↓
Revisar Valores
  ↓
Salvar Orçamento
```

#### API JavaScript (`app/lib/templatesAPI.js`)

Funções disponíveis:
```javascript
// Templates
getAllTemplates()
getTemplate(id)
createTemplate(data)
updateTemplate(id, data)
deleteTemplate(id)

// Items
createTemplateItem(templateId, data)
updateTemplateItem(itemId, data)
deleteTemplateItem(itemId)

// Simulation & PDF
simulateQuotation(data)
generateProposal(quotationId, data)
```

---

## 🚀 Como Usar

### 1. **Aplicar Migrations**

```bash
# Execute no banco de dados
psql -U user -d database < backend/migrations/create_event_templates_tables.sql
```

### 2. **Criar Templates**

Via API:
```bash
POST /api/event-templates
{
  "name": "Casamento Básico",
  "description": "Pacote completo para casamentos",
  "event_type": "Casamento"
}
```

### 3. **Adicionar Items ao Template**

```bash
POST /api/event-templates/{template_id}/items
{
  "name": "Carne Vermelha",
  "unit": "g",
  "quantity_per_person": 150,
  "cost_per_unit": 0.15
}
```

### 4. **Simular Orçamento**

```bash
POST /api/quotations/simulate
{
  "template_id": "uuid",
  "number_of_guests": 100,
  "margin_percentage": 30,
  "discount": 100
}
```

Resposta:
```json
{
  "success": true,
  "data": {
    "template_id": "uuid",
    "template_name": "Casamento Básico",
    "number_of_guests": 100,
    "items": [
      {
        "name": "Carne Vermelha",
        "unit": "g",
        "quantity_per_person": 150,
        "total_quantity": 15000,
        "cost_per_unit": 0.15,
        "total_cost": 2250.00
      }
    ],
    "total_cost": 5000.00,
    "margin_percentage": 30,
    "margin_amount": 1500.00,
    "price_with_margin": 6500.00,
    "discount": 100.00,
    "final_price": 6400.00
  }
}
```

### 5. **Salvar como Orçamento**

O QuotationSimulator automaticamente transforma a simulação em orçamento ao clicar em "Salvar Orçamento".

---

## 🔧 Configuração & Customização

### Margens Padrão

Editar em `app/buffet/QuotationSimulator.jsx`:
```javascript
const [marginPercentage, setMarginPercentage] = useState(30); // % de margem padrão
```

### Unidades Disponíveis

No frontend, ao criar items:
```javascript
unidade, g (gramas), ml (mililitros), kg (quilos), l (litros)
```

### Campos de Quotation

Quando uma simulação é salva como quotation, os seguintes campos são preservados:
```
- margin_percentage
- margin_amount
- price_with_margin
- discount
- template_name
- template_description
```

---

## ✅ Testes Recomendados

### 1. **Teste de Template**
- [ ] Criar novo template
- [ ] Adicionar 3+ items
- [ ] Editar template
- [ ] Deletar template

### 2. **Teste de Simulação**
- [ ] Simular com diferentes números de convidados
- [ ] Testar margem de 0%, 30%, 50%
- [ ] Testar desconto diferente de zero
- [ ] Verificar cálculos finais

### 3. **Teste de Integração**
- [ ] Salvar simulação como quotation
- [ ] Verificar se items estão corretos
- [ ] Verificar se total_amount é consistente
- [ ] Verificar se pode editar quotation salva

### 4. **Teste de Modo Manual**
- [ ] Verificar compatibilidade com formulário anterior
- [ ] Testar presets de eventos
- [ ] Testar adicionar/remover items

---

## 📊 Dados de Teste

### Template Exemplo 1: Casamento
```json
{
  "name": "Casamento Completo",
  "description": "Pacote premium com entrada, prato e sobremesa",
  "event_type": "Casamento",
  "items": [
    {
      "name": "Entrada Fria",
      "unit": "unidade",
      "quantity_per_person": 2,
      "cost_per_unit": 15.00
    },
    {
      "name": "Prato Principal",
      "unit": "g",
      "quantity_per_person": 250,
      "cost_per_unit": 0.30
    },
    {
      "name": "Sobremesa",
      "unit": "unidade",
      "quantity_per_person": 1,
      "cost_per_unit": 12.00
    },
    {
      "name": "Bebidas",
      "unit": "ml",
      "quantity_per_person": 500,
      "cost_per_unit": 0.008
    }
  ]
}
```

### Simulação Exemplo
```bash
POST /api/quotations/simulate
{
  "template_id": "<id>",
  "number_of_guests": 50,
  "margin_percentage": 35,
  "discount": 200
}
```

---

## 🎯 Funcionalidades Preservadas

✅ Todas as funcionalidades existentes de orçamentos foram mantidas:
- Criar orçamento manualmente
- Editar orçamento
- Deletar orçamento
- Duplicar orçamento
- Aprovar orçamento
- Cancelar orçamento
- Filtrar orçamentos
- Exibir detalhes

---

## 📝 Notas Importantes

1. **Multi-tenancy**: Todos os templates e items são isolados por tenant
2. **Compatibilidade**: Modo manual continua funcionando com presets
3. **Sem Breaking Changes**: Quotations existentes não foram alteradas
4. **Performance**: Índices adicionados em tenant_id para queries rápidas
5. **Segurança**: Row Level Security configurado em todas as novas tabelas

---

## 🚨 Possíveis Problemas e Soluções

### Problema: "Template não encontrado"
**Solução**: Verificar se o template_id está correto e se pertence ao tenant atual

### Problema: Cálculos incorretos
**Solução**: Verificar se quantity_per_person e cost_per_unit estão em decimal (float)

### Problema: Permissão negada
**Solução**: Verificar se tenant_id está sendo passado corretamente no contexto

---

## 📞 Próximos Passos

1. **PDF Generation**: Implementar Puppeteer para gerar PDFs
2. **Email Integration**: Enviar propostas por email
3. **WhatsApp Integration**: Compartilhar via WhatsApp
4. **Analytics**: Dashboard de templates mais usados
5. **Templates Compartilhados**: Permitir compartilhar templates entre usuários

---

## 📚 Referências

- Arquivos criados: `backend/migrations/create_event_templates_tables.sql`
- Models: `backend/models/templateModels.js`
- Services: `backend/services/calculationService.js`, `pdfService.js`
- Routes: `backend/routes/templatesRoutes.js`
- API: `app/lib/templatesAPI.js`
- Component: `app/buffet/QuotationSimulator.jsx` (refatorado)
