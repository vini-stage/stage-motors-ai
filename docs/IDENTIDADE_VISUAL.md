# Identidade Visual — Stage Motors

> Versão 1.0 // Abril 2026
> Baseado no Brandbook Stage Motors (documento oficial mantido por Vinícius Santos).
> Este arquivo é o espelho digital do brandbook para uso nos agentes e documentos gerados por IA.

---

## Paleta de Cores

### Cores Primárias

| Nome | HEX | Uso |
|---|---|---|
| Preto | `#000000` | Fundo principal — 70% de toda composição |
| Branco | `#FFFFFF` | Texto, logo, títulos — 25% |
| Dourado | `#C9A84C` | Accents, preços, CTAs, linhas de destaque — 5% |

### Cores de Apoio

| Nome | HEX | Uso |
|---|---|---|
| Grafite | `#141414` | Cards, seções internas |
| Cinza Escuro | `#2A2A2A` | Divisores |
| Cinza Médio | `#8A8A8A` | Texto secundário |
| Prata | `#C0C0C0` | Detalhes metálicos |

### Regra 70/25/5

- **70% Preto (#000000)** — fundo dominante, respiro, peso visual
- **25% Branco (#FFFFFF)** — logo, títulos, corpo de texto
- **5% Dourado (#C9A84C)** — preços, CTAs, linhas de destaque

---

## Logo

### Versões disponíveis

| Arquivo | Uso |
|---|---|
| `shared/assets/logo_white_trim.png` | Sobre fundos escuros (versão principal) |
| `shared/assets/logo_black_trim.png` | Sobre fundos claros |

### Regras de uso

- Manter área de respiro mínima equivalente à altura da palavra MOTORS em todos os lados
- Tamanho mínimo digital: 120px de largura
- Tamanho mínimo impresso: 2,5cm de largura
- **Nunca:** distorcer, rotacionar, adicionar sombra/brilho/bevel
- **Nunca:** usar sobre imagem com baixo contraste
- **Nunca:** mudar as cores fora da paleta oficial (preto, branco ou dourado)

---

## Tipografia

### Famílias Oficiais

| Uso | Família | Peso | Característica |
|---|---|---|---|
| Títulos / Headlines | Rajdhani ou Oswald | Bold / SemiBold | Condensada, pegada automotiva |
| Destaques curtos | Bebas Neue | Regular | Alta condensação, impacto |
| Corpo de texto | Inter ou Montserrat | Regular / Medium | Leitura limpa, versátil |
| Preços e CTAs | Rajdhani | Bold // CAPS | Números fortes, confiança |

### Hierarquia

- **H1:** 32–40pt, Rajdhani Bold, UPPERCASE, letter-spacing +20
- **H2:** 18–22pt, Rajdhani SemiBold
- **Preço:** 28–36pt, Rajdhani Bold, UPPERCASE, cor `#C9A84C`
- **Corpo:** 11–14pt, Inter Regular, line-height 1.4

### Download (Google Fonts)

- Rajdhani: `fonts.google.com/specimen/Rajdhani`
- Oswald: `fonts.google.com/specimen/Oswald`
- Bebas Neue: `fonts.google.com/specimen/Bebas+Neue`
- Inter: `fonts.google.com/specimen/Inter`

---

## Tom de Voz

### Personalidade da marca

- **Direto e sem firula** — fala o que precisa, mostra o que tem
- **Sofisticado mas acessível** — premium sem ser arrogante
- **Automotivo de verdade** — entende de carro, não só vende
- **Minimalista** — menos é mais, foco no produto

### Aplicação nos agentes

- Primeira pessoa: "eu" ou "a gente"
- Frases curtas, sem subordinadas longas
- Linguagem de especialista para quem quer entender
- Sem clichês de vendedor ("oportunidade única", "última unidade", "imperdível")
- Nunca promete, nunca implora, nunca grita

### O que nunca fazer

- Emoji excessivo, caixa alta em tom de urgência falsa
- Promessa vazia (revisão aprovada, único dono, sem mencionar verificação)
- Linguagem formal/corporativa fria ("prezado cliente", "conforme acordado")
- Fundo colorido vibrante, filtros saturados, texto em arco nos documentos

---

## Padrões para Documentos Internos

### Cabeçalho
- Fundo preto `#000000`
- Logo branca (versão white_trim)
- Linha dourada `#C9A84C` de 1–2px separando o cabeçalho do corpo
- Nome do documento em Rajdhani SemiBold, branco

### Corpo
- Fundo branco `#FFFFFF` (documentos internos/PDF)
- Texto em Inter Regular, preto `#000000`
- Títulos de seção em Rajdhani SemiBold, preto
- Valores monetários em Rajdhani Bold, dourado `#C9A84C`

### Rodapé
- Endereço: Av. Coronel Miguel Dias, 356 — Guararapes, Fortaleza/CE
- WhatsApp: (85) 99934-2715
- Instagram: @stage.motors
- Linha dourada `#C9A84C` acima do rodapé

### Template base
Ver `shared/templates/documento_base.html` para implementação HTML/CSS pronta para wkhtmltopdf.
