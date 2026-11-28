# Vida Urbana

Protótipo inicial multiplayer 3D em Godot 4.

## Recursos planejados

- Mundo 3D em terceira pessoa
- Servidor dedicado ou sala local
- Movimentação, corrida e câmera
- Código de sala ou IP
- Botão pressionar para falar
- Chat de voz por proximidade
- Exportações para PC, Android e iOS

## Desenvolvimento atual

Esta primeira versão estabelece projeto, estruturas de rede e interface. O chat de voz ainda precisa ser conectado a um transporte real, como WebRTC, e o cenário 3D precisa receber os recursos gráficos.

## Executar

1. Instale Godot 4.3 ou superior.
2. Abra `project.godot`.
3. Clique em Executar.
4. Em uma máquina, clique em **Criar servidor**.
5. Nas outras máquinas, digite o IP e clique em **Entrar**.

Libere a porta TCP/UDP `27015` no roteador e no firewall para conexões pela internet.
