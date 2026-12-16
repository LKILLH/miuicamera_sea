# MiuiCamera patcheada na device tree sea/ocean

Integra a MiuiCamera do módulo `miuicamera_sea` (patch direto no APK, sem LSPosed)
como app privilegiado em `system_ext`, igual ao módulo funcional.

## Como aplicar

1. Copie a pasta `device/xiaomi/sea/miuicamera/` deste pacote para a tree
   (`device/xiaomi/sea/miuicamera/`).
2. Cole o conteúdo de `miuicamera/device.mk.snippet` no
   `device/xiaomi/sea/device.mk`, antes do
   `$(call inherit-product, vendor/xiaomi/sea/sea-vendor.mk)`.
3. Copie os binários do ZIP de backup do módulo
   (`miuicamera_sea-patched-*.zip`, gerado pelo script de extração) para os
   lugares abaixo. Não commite os `.gitkeep` depois de popular as pastas.

## Onde copiar cada binário (origem no ZIP do módulo → destino na tree)

| Origem no ZIP do módulo | Destino |
|---|---|
| `system_ext/priv-app/MiuiCamera/MiuiCamera.apk` | `miuicamera/MiuiCamera.apk` |
| `system_ext/priv-app/MiuiCamera/lib/arm64/*.so` (15 libs) | `miuicamera/lib/arm64/` |
| `system_ext/lib64/*.so` (libs de apoio) | `miuicamera/lib64/` |
| `system_ext/etc/cameraopt.json` | `miuicamera/etc/` |
| `system_ext/etc/cameracustomize.json` | `miuicamera/etc/` |
| `system_ext/etc/cameraopt_thirdParty.json` | `miuicamera/etc/` |
| `system_ext/etc/camerascene.json` | `miuicamera/etc/` |
| `product/etc/permissions/privapp-permissions-miuicamera.xml` | `miuicamera/etc/permissions/` |
| `system_ext/etc/permissions/miui-cameraopt.xml` | `miuicamera/etc/permissions/` |
| `system_ext/etc/permissions/com.xiaomi.hardware.camera.companion.xml` | `miuicamera/etc/permissions/` |
| `system_ext/framework/miui-cameraopt.jar` | `miuicamera/framework/` |
| `system_ext/framework/com.xiaomi.hardware.camera.companion-V1.jar` | `miuicamera/framework/` |
| `product/etc/device_features/ocean.xml` | `miuicamera/device_features/` |
| `product/etc/device_features/sea.xml` | `miuicamera/device_features/` |

### As 15 libs de `lib/arm64` (conferir contagem)

```
libMiVideoFilter.so
libcamera_algoup_jni.xiaomi.so      (patcheada: DT_NEEDED libmicam_shim.so)
libcamera_ispinterface_jni.xiaomi.so (idem)
libcamera_mianode_jni.xiaomi.so      (idem)
libcameraimpl.so
libcameraopt.so
libcameraopt_jni.so
libmicam_shim.so                     (exporta BnProducerListener::onBufferDetached)
libmivideo.so
libopencl-camera.so
vendor.mediatek.hardware.camera.atms-V1-ndk.so
vendor.mediatek.hardware.camera.atms@1.0.so
vendor.mediatek.hardware.camera.isphal-V1-ndk.so
vendor.mediatek.hardware.camera.isphal@1.0.so
vendor.xiaomi.hardware.quickcamera-V1-ndk.so
```

As libs de apoio em `lib64/` são as mesmas do módulo em `system_ext/lib64`
(inclui outra cópia de `libmicam_shim.so` e das JNI patcheadas). Copie todas
as `.so` de lá; o `miuicamera.mk` instala por wildcard.

## Por que system_ext e não product

Em `product/priv-app` o namespace do linker não enxerga `libbinder.so` e o
`libcamera_algoup_jni.xiaomi.so` falha com `UnsatisfiedLinkError` (provado no
aparelho em 16/12/2026). Em `system_ext/priv-app` carrega. Por isso
`system_ext_specific: true` no `Android.bp` e destinos
`$(TARGET_COPY_OUT_SYSTEM_EXT)` no `miuicamera.mk`.

## Assinatura

O APK é patcheado e assinado com chave própria (debug), por isso
`presigned: true`. Não use `certificate: "platform"`: reassinaria o APK e
quebraria a consistência com o que foi testado. Como priv-app via imagem, a
assinatura diferente da Xiaomi é aceita.

## Conflito com Aperture

O `Android.bp` usa `overrides: ["Aperture"]` para não ter duas câmeras
padrão. Se quiser manter o Aperture instalado, remova essa linha — mas aí
defina a câmera padrão manualmente e confira intents `IMAGE_CAPTURE`.

## SELinux

Se o app não abrir na build, procure `avc: denied` para `com.android.camera`
no logcat. Pontos prováveis: leitura das libs em `lib/arm64`, acesso a
`/data/user/0/com.android.camera/files` (calibração MiCamCal) e propriedades
Xiaomi. Corrija com regra mínima em `sepolicy/` da tree, sem `permissive`.
Labels esperados: APK e libs `u:object_r:system_file:s0` /
`system_lib_file` conforme a partição.

## Teste após build

1. `pm path com.android.camera` → `/system_ext/priv-app/MiuiCamera/MiuiCamera.apk`
2. Abrir a câmera: não pode fechar sozinha (CTA patcheado).
3. Foto normal e 108MP: arquivo em MB, resolução cheia (não 1440x1080 em KB).
4. Vídeo traseiro nas três qualidades do painel: 720P, 1080P e 4K
   (o 4K grava QHD 2560x1440 a 50 Mbps; conferir com ffprobe).
5. Vídeo frontal e slow motion 720p120.
6. Log sem `UnsatisfiedLinkError`, sem crash de `camerahalserver`/`libvidhance`.

## Limitações conhecidas

- 1080p60 não é exposto pelo HAL (ae ranges máx. 30); painel só tem 30fps.
- `com.miui.gallery` ausente: thumbnail/parallel provider degradam, sem
  bloquear foto/vídeo (parallel processing desligado no patch).
- Não colocar o APK em `proprietary-files.txt`: ele é patcheado, não blob
  extraível da stock.
