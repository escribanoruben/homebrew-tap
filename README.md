# homebrew-tap

[Fórmulas Homebrew](https://docs.brew.sh/Formula-Cookbook) para herramientas de [escribanoruben](https://github.com/escribanoruben).

Origen en Forgejo; espejo público en GitHub para instalar sin VPN.

## Instalar

```bash
brew tap escribanoruben/tap https://github.com/escribanoruben/homebrew-tap
brew install odoo-mcp tale
```

Actualizar:

```bash
brew upgrade odoo-mcp tale
```

## Fórmulas

| Fórmula | Proyecto | Notas |
|---------|----------|--------|
| `odoo-mcp` | [odoo_mcp](https://github.com/escribanoruben/odoo_mcp) | Servidor MCP para Odoo; credenciales y cliente MCP aparte |
| `tale` | [tale](https://github.com/escribanoruben/tale) | Contraseñas CSPRNG y frases mnemotécnicas (Tales Vault System) |

Los binarios se descargan desde **GitHub Releases** de cada proyecto.

## Mantenimiento

Tras cada release upstream, actualiza `Formula/*.rb` (version, url, sha256), o automatiza con GoReleaser (`brews:` → commit en este repo).