# paintbox

> uma ideia fofa para pintar hoje 🎨

Sabe quando dá vontade de pintar mas a cabeça trava no "tá, mas pintar o quê"? O paintbox resolve isso. Você abre, aperta **gerar**, e ele te entrega uma frasezinha do tipo:

> uma raposa sonolenta dormindo sob folhas de outono, aquarela

Aí é só pegar o pincel. Se quiser guiar o sorteio, escolhe umas categorias antes (bichos, paisagens, objetos, roupas, comidas, plantas, fantasia). Se não escolher nada, ele sorteia do baú inteiro, e tá tudo bem também.

Cada ideia ganha uma URL com semente, tipo `/?s=42&c=animals`. Manda pra alguém e a pessoa vê exatamente a mesma ideia. Dá pra pintar em dupla, cada uma na sua casa, a mesma raposa.

## Como funciona por dentro

Nenhuma IA aqui, prometo. É um gerador combinatório bobinho de propósito: o charme mora no léxico, não no motor. O léxico é uma coleção curada de frases em português (sujeitos, ações, cenários, climas, técnicas) que o gerador costura usando templates com pesos. Traços de compatibilidade garantem que a raposa durma sob as folhas e o bule de porcelana não saia correndo por aí.

A arquitetura segue Functional Core / Imperative Shell:

- `Paintbox.Generator` e `Paintbox.Lexicon.PtBr` são puros, o RNG é passado explicitamente, mesma semente gera sempre a mesma ideia (é assim que os testes funcionam, sem mock nenhum).
- `Paintbox.generate/1` é a fronteira, e a LiveView só cola as pecinhas.

Sem banco, sem Ecto, sem processo extra. O app inteiro é uma página.

## Rodando na sua máquina

Precisa de Elixir 1.20 e OTP 28. Depois:

```bash
mix setup
mix phx.server
```

Abre [localhost:4000](http://localhost:4000) e pinta.

Os testes rodam com `mix test`. Tem um teste de lint do léxico que confere as regras de escrita, então se você adicionar uma entrada errada ele reclama na hora.

## Mexendo no léxico

Essa é a parte divertida. Tudo mora em `lib/paintbox/lexicon/pt_br.ex`, e as regras completas estão no moduledoc de lá. O resumo:

- **sujeitos** são frases nominais completas ("uma raposa sonolenta"), o gênero gramatical fica trancado dentro da entrada;
- **ações** começam com gerúndio ("dormindo sob folhas de outono"), porque gerúndio não concorda com ninguém;
- **cenários e climas** começam com preposição ("perto de uma janela chuvosa"), nada de adjetivo solto que precise concordar.

O teste rápido: qualquer sujeito tem que poder vir antes de qualquer ação compatível sem mudar uma letra em nenhuma das duas frases. Se passou, entra.

## Deploy na Fly

O `Dockerfile` já vem pronto, Alpine + `mix release`, imagem pequenininha. Do zero:

```bash
fly launch --no-deploy
fly secrets set SECRET_KEY_BASE=$(mix phx.gen.secret)
fly deploy
```

Confere se o `PHX_HOST` no `fly.toml` aponta pro hostname do app. Uma máquina compartilhada de 256MB dá e sobra, aqui não tem banco nem fila, só ideias fofas.

## O que fica pra depois

Imagem de referência (a fresta já existe, é o behaviour `Paintbox.ImageSource`), léxico em inglês, favoritas. Só entram se fizerem falta de verdade no uso.
