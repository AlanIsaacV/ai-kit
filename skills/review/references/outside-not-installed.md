# `outside` on a host without its role

Read by `review` at step 5 on Codex, and on any host where the `ai-kit:outside`
role cannot be selected by name.

**`outside` is launched only as its own installed role**, `ai-kit:outside` on
Claude Code, which carries the `disallowedTools` that keep the shell and every
editing tool away from it. It is not installed on Codex: Codex ignores
`disallowedTools` and its read-only sandbox does not cover MCP tool calls, so
nothing but the contract would stand between `outside` and a tool that writes.
On Codex, and on any host where the role cannot be selected by name, it is not
launched, not even through the runtime's fallback of handing the contract to a
fresh subagent, and its section is one line:

> No corrió outside: en este host no está instalado como rol propio, y sin él
> nada más que el contrato lo separa de una herramienta que escribe (en Codex,
> `disallowedTools` se ignora y el sandbox de solo lectura no cubre las
> llamadas a herramientas MCP).
