# Linux Sosayon Setup

Configuración reproducible y segura para un escritorio Debian/XFCE ligero: panel vertical, OpenCode local y herramientas de diagnóstico.

No es una imagen ISO completa. Una ISO clonada puede contener cuentas, sesiones, claves Wi-Fi, tokens, historiales y software con licencias no redistribuibles. Este repositorio permite reconstruir solo los ajustes compartibles.

## Incluye

- Panel XFCE izquierdo, compacto, translúcido y con ocultación automática.
- Plantilla de OpenCode para Ollama local, sin claves de API.
- Scripts de diagnóstico y de instalación reversibles.

## No incluye

- Contraseñas, tokens, claves API, sesiones, historial o datos personales.
- Modelos de Ollama, cachés, archivos de proyectos, máquinas virtuales o ISOs.
- Software propietario, juegos, música, texturas o licencias de terceros.

## Requisitos

- Debian/Ubuntu con XFCE.
- `xfconf-query` y `xfce4-panel` para aplicar el panel.
- OpenCode y Ollama son opcionales; instala ambos por sus canales oficiales.

## Uso

```bash
git clone https://github.com/32sosayon/linux-sosayon-setup.git
cd linux-sosayon-setup
./scripts/check-system.sh
./scripts/apply-xfce-panel.sh
```

`apply-xfce-panel.sh` crea una copia de la configuración actual en `~/.config/xfce4/backups/` antes de aplicar cambios. Para volver atrás, restaura el XML de esa carpeta o ajusta el panel desde **Configuración → Panel**.

## OpenCode local

Revisa `config/opencode.jsonc.example`. Es una plantilla sin credenciales para Ollama en `127.0.0.1:11435`. Copia manualmente las secciones que necesites a `~/.config/opencode/opencode.jsonc`; no sobrescribas una configuración existente sin revisarla.

No añadas claves al repositorio. Para proveedores remotos, usa variables de entorno o el flujo OAuth oficial.

## Rendimiento

Ejecuta `./scripts/check-system.sh` antes de ajustar nada. En equipos con poca RAM:

1. No ejecutes una VM de Windows mientras uses navegador, IA local o edición de video.
2. Desactiva el inicio automático de la VM cuando termine su instalación.
3. Limpia cachés solo después de revisar qué ocupan; nunca borres configuraciones ni datos personales a ciegas.

### Ahorro automático con batería baja

El monitor opcional reduce los recursos de la VM local de Windows cuando la batería baja a 20% o menos y los restaura al conectar el cargador. No suspende ni apaga la VM.

```bash
./scripts/install-battery-saver.sh
systemctl --user status sosayon-battery-saver.timer
```

El límite predeterminado es 20%. Puedes desinstalarlo con:

```bash
systemctl --user disable --now sosayon-battery-saver.timer
rm ~/.config/systemd/user/sosayon-battery-saver.{service,timer}
rm ~/.local/bin/sosayon-battery-saver
systemctl --user daemon-reload
```

## Licencia

MIT. Consulta [SECURITY.md](SECURITY.md) antes de publicar cambios.

![Linux Sosayon Setup](promo.svg)

## Verificación automática

Los scripts se revisan con ShellCheck en cada push y pull request.
