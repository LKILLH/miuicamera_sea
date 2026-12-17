# MiuiCamera sea/ocean

## Creditos

**Todos os creditos deste projeto sao de Yuri (LKILLH).**

Port, patches, testes em aparelho, modulo e tree da MiuiCamera para
Redmi Note 12S (sea/ocean): Yuri.

## O que e

Tree separada da MiuiCamera patcheada (patch direto no APK, sem LSPosed)
para Redmi Note 12S (sea/ocean), como app privilegiado em `system_ext`.

Uso na ROM: copiar `miuicamera/` para `device/xiaomi/sea/miuicamera`,
incluir `miuicamera/miuicamera.mk` no device.mk.
Antes de buildar: `git lfs pull` (APK e libs estao no Git LFS).

## OBRIGATORIO para 108MP

Sem esta prop o cameraserver arredonda o JPEG 12000x9000 para 1920x1440:

```
persist.vendor.camera.privapp.list=com.android.camera
```

Ela ja vai no `miuicamera.mk` (tree) e em `miuicamera/system.prop` (modulo).

## Changelog v13

- Video traseiro QHD 2560x1440 50Mbps no painel (720P / 1080P / "4K")
- Opcao 60fps liberada na interface (HAL grava ~30fps)
- Miniatura da foto abre no Google Fotos sem galeria MIUI
- Modo retrato funcionando (foto plana, sem bokeh do algo)
- 108MP real 12000x9000 com a prop privapp acima
- Foto normal 4000x3000, sem placeholder em KB
- CTA/securitycenter, EIS/vidhance e parallel corrigidos no APK

## Limitacoes

- 1080p60 real nao e exposto pelo HAL do ocean
- Retrato sem desfoque, 108MP sem remosaic do algo Xiaomi
