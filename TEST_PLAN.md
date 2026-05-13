# 🧪 Plano de Testes - Módulo de Orçamentos Refatorado

## Teste 1: Criar Template

**Endpoint**: `POST /api/event-templates`

**Request**:
```json
{
  "name": "Casamento Premium",
  "description": "Pacote completo para casamentos com buffet premium",
  "event_type": "Casamento"
}
```

**Expected Response** (201):
```json
{
  "success": true,
  "data": {
    "id": "uuid",
    "tenant_id": "uuid",
    "name": "Casamento Premium",
    "description": "Pacote completo para casamentos com buffet premium",
    "event_type": "Casamento",
    "created_at": "ISO timestamp",
    "updated_at": "ISO timestamp"
  }
}
```

---

## Teste 2: Adicionar Items ao Template

**Endpoint**: `POST /api/event-templates/{template_id}/items`

**Request 1**:
```json
{
  "name": "Entrada Fria",
  "unit": "unidade",
  "quantity_per_person": 2,
  "cost_per_unit": 15.50
}
```

**Request 2**:
```json
{
  "name": "Carne Vermelha",
  "unit": "g",
  "quantity_per_person": 200,
  "cost_per_unit": 0.25
}
```

**Request 3**:
```json
{
  "name": "Arroz com Brócolis",
  "unit": "g",
  "quantity_per_person": 100,
  "cost_per_unit": 0.10
}
```

**Request 4**:
```json
{
  "name": "Refrigerante",
  "unit": "ml",
  "quantity_per_person": 500,
  "cost_per_unit": 0.008
}
```

**Expected Response** (201): Item criado com ID e timestamps

---

## Teste 3: Obter Template com Items

**Endpoint**: `GET /api/event-templates/{template_id}`

**Expected Response**:
```json
{
  "success": true,
  "data": {
    "id": "uuid",
    "tenant_id": "uuid",
    "name": "Casamento Premium",
    "description": "...",
    "event_type": "Casamento",
    "created_at": "...",
    "updated_at": "...",
    "items": [
      {
        "id": "uuid",
        "template_id": "uuid",
        "tenant_id": "uuid",
        "name": "Entrada Fria",
        "unit": "unidade",
        "quantity_per_person": 2,
        "cost_per_unit": 15.50,
        "created_at": "...",
        "updated_at": "..."
      },
      // ... outros items
    ]
  }
}
```

---

## Teste 4: Simular Orçamento (Teste Principal)

**Endpoint**: `POST /api/quotations/simulate`

### Caso 1: Simulação Simples (sem margem, sem desconto)
```json
{
  "template_id": "uuid",
  "number_of_guests": 100,
  "margin_percentage": 0,
  "discount": 0
}
```

**Cálculo Manual Esperado**:
- Entrada Fria: 2 × 100 × 15.50 = 3,100.00
- Carne: 200g × 100 × 0.25 = 5,000.00
- Arroz: 100g × 100 × 0.10 = 1,000.00
- Refrigerante: 500ml × 100 × 0.008 = 400.00
- **Total**: 9,500.00

**Expected Response**:
```json
{
  "success": true,
  "data": {
    "template_id": "uuid",
    "template_name": "Casamento Premium",
    "template_description": "...",
    "template_event_type": "Casamento",
    "number_of_guests": 100,
    "items": [
      {
        "id": "uuid",
        "name": "Entrada Fria",
        "unit": "unidade",
        "quantity_per_person": 2,
        "total_quantity": 200,
        "cost_per_unit": 15.50,
        "total_cost": 3100.00
      },
      // ... outros items
    ],
    "total_cost": 9500.00,
    "margin_percentage": 0,
    "margin_amount": 0,
    "price_with_margin": 9500.00,
    "discount": 0,
    "final_price": 9500.00
  }
}
```

### Caso 2: Com Margem (30%)
```json
{
  "template_id": "uuid",
  "number_of_guests": 100,
  "margin_percentage": 30,
  "discount": 0
}
```

**Cálculo Esperado**:
- total_cost: 9,500.00
- margin_amount: 9,500 × 0.30 = 2,850.00
- price_with_margin: 9,500 + 2,850 = 12,350.00
- discount: 0
- **final_price**: 12,350.00 ✓

### Caso 3: Com Margem E Desconto
```json
{
  "template_id": "uuid",
  "number_of_guests": 100,
  "margin_percentage": 30,
  "discount": 500
}
```

**Cálculo Esperado**:
- total_cost: 9,500.00
- margin_amount: 2,850.00
- price_with_margin: 12,350.00
- discount: 500.00
- **final_price**: 11,850.00 ✓

### Caso 4: Quantidade Pequena
```json
{
  "template_id": "uuid",
  "number_of_guests": 10,
  "margin_percentage": 50,
  "discount": 0
}
```

**Cálculo Esperado**:
- total_cost: 950.00
- margin_amount: 475.00
- price_with_margin: 1,425.00
- **final_price**: 1,425.00 ✓

---

## Teste 5: Listar Templates

**Endpoint**: `GET /api/event-templates`

**Expected Response**:
```json
{
  "success": true,
  "data": [
    {
      "id": "uuid1",
      "name": "Casamento Premium",
      "description": "...",
      "event_type": "Casamento",
      "created_at": "...",
      "updated_at": "..."
    },
    // ... outros templates
  ]
}
```

---

## Teste 6: Atualizar Template

**Endpoint**: `PUT /api/event-templates/{template_id}`

**Request**:
```json
{
  "name": "Casamento VIP",
  "description": "Novo nome atualizado"
}
```

**Expected Response**: Template atualizado com novos valores

---

## Teste 7: Atualizar Item

**Endpoint**: `PUT /api/event-templates/items/{item_id}`

**Request**:
```json
{
  "name": "Entrada Premium",
  "cost_per_unit": 18.00,
  "quantity_per_person": 3
}
```

**Expected Response**: Item atualizado

---

## Teste 8: Salvar Simulação como Quotation

**Frontend Flow**:
1. Selecionar template
2. Preencher cliente, convidados, margem, desconto
3. Clicar em "Simular Orçamento"
4. Revisar valores
5. Clicar em "Salvar Orçamento"

**Backend Call**: `POST /api/quotations`

**Dados Salvos**:
- ✓ client_id
- ✓ event_type
- ✓ guest_count
- ✓ items (com valores corretos)
- ✓ total_amount (final_price)
- ✓ status: "draft"
- ✓ margin_percentage
- ✓ margin_amount
- ✓ price_with_margin
- ✓ discount

---

## Teste 9: Gerar Proposta PDF

**Endpoint**: `POST /api/quotations/{quotation_id}/generate-proposal`

**Request**:
```json
{
  "company_name": "ChronosTek Buffet",
  "payment_conditions": "50% entrada, 50% 15 dias antes",
  "validity_days": 30
}
```

**Expected Response**:
```json
{
  "success": true,
  "data": {
    "html": "<html>...</html>",
    "quotation_id": "uuid",
    "message": "Use a HTML para gerar PDF via Puppeteer ou similar"
  }
}
```

**Verificar no HTML**:
- ✓ Logo/Nome da empresa
- ✓ Nome do cliente
- ✓ Tipo de evento
- ✓ Data do evento
- ✓ Número de convidados
- ✓ Items com quantidades calculadas
- ✓ Totais corretos
- ✓ Diferenciais do serviço
- ✓ Condições de pagamento
- ✓ Validade

---

## Teste 10: Deletar Items

**Endpoint**: `DELETE /api/event-templates/items/{item_id}`

**Expected Response** (200):
```json
{
  "success": true,
  "message": "Item deletado com sucesso"
}
```

---

## Teste 11: Deletar Template

**Endpoint**: `DELETE /api/event-templates/{template_id}`

**Expected Response** (200):
```json
{
  "success": true,
  "message": "Template deletado com sucesso"
}
```

**Verificar**: Items relacionados também foram deletados (cascade)

---

## Teste 12: Modo Manual (Backwards Compatibility)

**Frontend**:
1. Clicar em "✏️ Modo Manual"
2. Selecionar tipo de evento (presets)
3. Preencher cliente e dados do evento
4. Adicionar/editar items manualmente
5. Criar orçamento

**Verificar**:
- ✓ Presets carregam corretamente
- ✓ Items podem ser adicionados/removidos
- ✓ Orçamento é salvo corretamente
- ✓ Não há diferença na estrutura salva

---

## Teste 13: Validações

### Teste de Campos Obrigatórios

**Simular sem template_id**:
```json
{
  "number_of_guests": 100,
  "margin_percentage": 30,
  "discount": 0
}
```
Expected: 400 Bad Request com mensagem de erro

**Simular sem number_of_guests**:
```json
{
  "template_id": "uuid",
  "margin_percentage": 30,
  "discount": 0
}
```
Expected: 400 Bad Request

**Simular com number_of_guests < 1**:
```json
{
  "template_id": "uuid",
  "number_of_guests": 0,
  "margin_percentage": 30,
  "discount": 0
}
```
Expected: 400 Bad Request

---

## Teste 14: Multi-tenancy

**Verificar**: Cada tenant vê apenas seus templates

1. Criar template para Tenant A
2. Trocar para Tenant B
3. Verificar se template de A não aparece em B
4. Verificar se simulação usa template correto

---

## Teste 15: Performance

**Simular com 1000 convidados**:
```json
{
  "template_id": "uuid",
  "number_of_guests": 1000,
  "margin_percentage": 50,
  "discount": 5000
}
```

**Verificar**:
- ✓ Resposta em < 500ms
- ✓ Cálculos corretos
- ✓ Sem erros

---

## Checklist de Testes

- [ ] Teste 1: Criar Template
- [ ] Teste 2: Adicionar Items
- [ ] Teste 3: Obter Template com Items
- [ ] Teste 4: Simular (4 casos)
- [ ] Teste 5: Listar Templates
- [ ] Teste 6: Atualizar Template
- [ ] Teste 7: Atualizar Item
- [ ] Teste 8: Salvar Simulação
- [ ] Teste 9: Gerar Proposta
- [ ] Teste 10: Deletar Items
- [ ] Teste 11: Deletar Template
- [ ] Teste 12: Modo Manual
- [ ] Teste 13: Validações
- [ ] Teste 14: Multi-tenancy
- [ ] Teste 15: Performance

---

## Ferramentas Recomendadas

- **Postman/Insomnia**: Testar API
- **Browser DevTools**: Testar Frontend
- **Database Admin**: Verificar dados no banco

---

## Notas Importantes

1. **Sempre passar tenant_id** no contexto da requisição
2. **Validar cálculos manualmente** em pelo menos 3 casos
3. **Testar com dados reais** de eventos passados
4. **Verificar isolamento de tenant** em todos os testes
5. **Documentar qualquer comportamento inesperado**
