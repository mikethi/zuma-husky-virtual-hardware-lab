# Husky DTB Build Rule Inspection V7

**Mode:** read-only.

## Search results

- Kernel DTS Makefiles/Kbuild files: 48
- Kernel DTS build-rule matches: 786
- Omamobile build/configuration matches: 187
- Exact Husky DTB matches in kernel DTS build files: 2
- Overlay-related matches in Omamobile: 7

## Overlay source

- Path: `device/husky/husky-m1-overlay.dts`
- Exists: `True`
- Size: `586` bytes
- SHA-256: `67ff87dade6474f8deb8e359db6011a0cbabbceefdfd1964bb22b118528167d3`

## Kernel DTS build-rule matches

### `arch/arm64/boot/dts/xilinx/Makefile:24`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-sm-k26-revA.dtb
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-smk-k26-revA.dtb

zynqmp-sm-k26-revA-sck-kv-g-revA-dtbs := zynqmp-sm-k26-revA.dtb zynqmp-sck-kv-g-revA.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-sm-k26-revA-sck-kv-g-revA.dtb
zynqmp-sm-k26-revA-sck-kv-g-revB-dtbs := zynqmp-sm-k26-revA.dtb zynqmp-sck-kv-g-revB.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-sm-k26-revA-sck-kv-g-revB.dtb
```

### `arch/arm64/boot/dts/xilinx/Makefile:26`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

zynqmp-sm-k26-revA-sck-kv-g-revA-dtbs := zynqmp-sm-k26-revA.dtb zynqmp-sck-kv-g-revA.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-sm-k26-revA-sck-kv-g-revA.dtb
zynqmp-sm-k26-revA-sck-kv-g-revB-dtbs := zynqmp-sm-k26-revA.dtb zynqmp-sck-kv-g-revB.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-sm-k26-revA-sck-kv-g-revB.dtb
zynqmp-smk-k26-revA-sck-kv-g-revA-dtbs := zynqmp-smk-k26-revA.dtb zynqmp-sck-kv-g-revA.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-smk-k26-revA-sck-kv-g-revA.dtb
```

### `arch/arm64/boot/dts/xilinx/Makefile:28`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-sm-k26-revA-sck-kv-g-revA.dtb
zynqmp-sm-k26-revA-sck-kv-g-revB-dtbs := zynqmp-sm-k26-revA.dtb zynqmp-sck-kv-g-revB.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-sm-k26-revA-sck-kv-g-revB.dtb
zynqmp-smk-k26-revA-sck-kv-g-revA-dtbs := zynqmp-smk-k26-revA.dtb zynqmp-sck-kv-g-revA.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-smk-k26-revA-sck-kv-g-revA.dtb
zynqmp-smk-k26-revA-sck-kv-g-revB-dtbs := zynqmp-smk-k26-revA.dtb zynqmp-sck-kv-g-revB.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-smk-k26-revA-sck-kv-g-revB.dtb
```

### `arch/arm64/boot/dts/xilinx/Makefile:30`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-sm-k26-revA-sck-kv-g-revB.dtb
zynqmp-smk-k26-revA-sck-kv-g-revA-dtbs := zynqmp-smk-k26-revA.dtb zynqmp-sck-kv-g-revA.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-smk-k26-revA-sck-kv-g-revA.dtb
zynqmp-smk-k26-revA-sck-kv-g-revB-dtbs := zynqmp-smk-k26-revA.dtb zynqmp-sck-kv-g-revB.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-smk-k26-revA-sck-kv-g-revB.dtb

zynqmp-sm-k26-revA-sck-kr-g-revA-dtbs := zynqmp-sm-k26-revA.dtb zynqmp-sck-kr-g-revA.dtbo
```

### `arch/arm64/boot/dts/xilinx/Makefile:33`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
zynqmp-smk-k26-revA-sck-kv-g-revB-dtbs := zynqmp-smk-k26-revA.dtb zynqmp-sck-kv-g-revB.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-smk-k26-revA-sck-kv-g-revB.dtb

zynqmp-sm-k26-revA-sck-kr-g-revA-dtbs := zynqmp-sm-k26-revA.dtb zynqmp-sck-kr-g-revA.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-sm-k26-revA-sck-kr-g-revA.dtb
zynqmp-sm-k26-revA-sck-kr-g-revB-dtbs := zynqmp-sm-k26-revA.dtb zynqmp-sck-kr-g-revB.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-sm-k26-revA-sck-kr-g-revB.dtb
```

### `arch/arm64/boot/dts/xilinx/Makefile:35`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

zynqmp-sm-k26-revA-sck-kr-g-revA-dtbs := zynqmp-sm-k26-revA.dtb zynqmp-sck-kr-g-revA.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-sm-k26-revA-sck-kr-g-revA.dtb
zynqmp-sm-k26-revA-sck-kr-g-revB-dtbs := zynqmp-sm-k26-revA.dtb zynqmp-sck-kr-g-revB.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-sm-k26-revA-sck-kr-g-revB.dtb
zynqmp-smk-k26-revA-sck-kr-g-revA-dtbs := zynqmp-smk-k26-revA.dtb zynqmp-sck-kr-g-revA.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-smk-k26-revA-sck-kr-g-revA.dtb
```

### `arch/arm64/boot/dts/xilinx/Makefile:37`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-sm-k26-revA-sck-kr-g-revA.dtb
zynqmp-sm-k26-revA-sck-kr-g-revB-dtbs := zynqmp-sm-k26-revA.dtb zynqmp-sck-kr-g-revB.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-sm-k26-revA-sck-kr-g-revB.dtb
zynqmp-smk-k26-revA-sck-kr-g-revA-dtbs := zynqmp-smk-k26-revA.dtb zynqmp-sck-kr-g-revA.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-smk-k26-revA-sck-kr-g-revA.dtb
zynqmp-smk-k26-revA-sck-kr-g-revB-dtbs := zynqmp-smk-k26-revA.dtb zynqmp-sck-kr-g-revB.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-smk-k26-revA-sck-kr-g-revB.dtb
```

### `arch/arm64/boot/dts/xilinx/Makefile:39`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-sm-k26-revA-sck-kr-g-revB.dtb
zynqmp-smk-k26-revA-sck-kr-g-revA-dtbs := zynqmp-smk-k26-revA.dtb zynqmp-sck-kr-g-revA.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-smk-k26-revA-sck-kr-g-revA.dtb
zynqmp-smk-k26-revA-sck-kr-g-revB-dtbs := zynqmp-smk-k26-revA.dtb zynqmp-sck-kr-g-revB.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-smk-k26-revA-sck-kr-g-revB.dtb

zynqmp-sm-k24-revA-sck-kd-g-revA-dtbs := zynqmp-sm-k24-revA.dtb zynqmp-sck-kd-g-revA.dtbo
```

### `arch/arm64/boot/dts/xilinx/Makefile:42`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
zynqmp-smk-k26-revA-sck-kr-g-revB-dtbs := zynqmp-smk-k26-revA.dtb zynqmp-sck-kr-g-revB.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-smk-k26-revA-sck-kr-g-revB.dtb

zynqmp-sm-k24-revA-sck-kd-g-revA-dtbs := zynqmp-sm-k24-revA.dtb zynqmp-sck-kd-g-revA.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-sm-k24-revA-sck-kd-g-revA.dtb
zynqmp-smk-k24-revA-sck-kd-g-revA-dtbs := zynqmp-smk-k24-revA.dtb zynqmp-sck-kd-g-revA.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-smk-k24-revA-sck-kd-g-revA.dtb
```

### `arch/arm64/boot/dts/xilinx/Makefile:44`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

zynqmp-sm-k24-revA-sck-kd-g-revA-dtbs := zynqmp-sm-k24-revA.dtb zynqmp-sck-kd-g-revA.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-sm-k24-revA-sck-kd-g-revA.dtb
zynqmp-smk-k24-revA-sck-kd-g-revA-dtbs := zynqmp-smk-k24-revA.dtb zynqmp-sck-kd-g-revA.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-smk-k24-revA-sck-kd-g-revA.dtb

zynqmp-sm-k24-revA-sck-kv-g-revB-dtbs := zynqmp-sm-k24-revA.dtb zynqmp-sck-kv-g-revB.dtbo
```

### `arch/arm64/boot/dts/xilinx/Makefile:47`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
zynqmp-smk-k24-revA-sck-kd-g-revA-dtbs := zynqmp-smk-k24-revA.dtb zynqmp-sck-kd-g-revA.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-smk-k24-revA-sck-kd-g-revA.dtb

zynqmp-sm-k24-revA-sck-kv-g-revB-dtbs := zynqmp-sm-k24-revA.dtb zynqmp-sck-kv-g-revB.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-sm-k24-revA-sck-kv-g-revB.dtb
zynqmp-smk-k24-revA-sck-kv-g-revB-dtbs := zynqmp-smk-k24-revA.dtb zynqmp-sck-kv-g-revB.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-smk-k24-revA-sck-kv-g-revB.dtb
```

### `arch/arm64/boot/dts/xilinx/Makefile:49`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

zynqmp-sm-k24-revA-sck-kv-g-revB-dtbs := zynqmp-sm-k24-revA.dtb zynqmp-sck-kv-g-revB.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-sm-k24-revA-sck-kv-g-revB.dtb
zynqmp-smk-k24-revA-sck-kv-g-revB-dtbs := zynqmp-smk-k24-revA.dtb zynqmp-sck-kv-g-revB.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-smk-k24-revA-sck-kv-g-revB.dtb

zynqmp-sm-k24-revA-sck-kr-g-revB-dtbs := zynqmp-sm-k24-revA.dtb zynqmp-sck-kr-g-revB.dtbo
```

### `arch/arm64/boot/dts/xilinx/Makefile:52`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
zynqmp-smk-k24-revA-sck-kv-g-revB-dtbs := zynqmp-smk-k24-revA.dtb zynqmp-sck-kv-g-revB.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-smk-k24-revA-sck-kv-g-revB.dtb

zynqmp-sm-k24-revA-sck-kr-g-revB-dtbs := zynqmp-sm-k24-revA.dtb zynqmp-sck-kr-g-revB.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-sm-k24-revA-sck-kr-g-revB.dtb
zynqmp-smk-k24-revA-sck-kr-g-revB-dtbs := zynqmp-smk-k24-revA.dtb zynqmp-sck-kr-g-revB.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-smk-k24-revA-sck-kr-g-revB.dtb
```

### `arch/arm64/boot/dts/xilinx/Makefile:54`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

zynqmp-sm-k24-revA-sck-kr-g-revB-dtbs := zynqmp-sm-k24-revA.dtb zynqmp-sck-kr-g-revB.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-sm-k24-revA-sck-kr-g-revB.dtb
zynqmp-smk-k24-revA-sck-kr-g-revB-dtbs := zynqmp-smk-k24-revA.dtb zynqmp-sck-kr-g-revB.dtbo
dtb-$(CONFIG_ARCH_ZYNQMP) += zynqmp-smk-k24-revA-sck-kr-g-revB.dtb

dtb-$(CONFIG_ARCH_ZYNQMP) += versal-net-vn-x-b2197-01-revA.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:4`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
# SPDX-License-Identifier: GPL-2.0
dtb-$(CONFIG_ARCH_QCOM)	+= apq8016-sbc.dtb

apq8016-sbc-d3-camera-mezzanine-dtbs	:= apq8016-sbc.dtb apq8016-sbc-d3-camera-mezzanine.dtbo
apq8016-sbc-usb-host-dtbs		:= apq8016-sbc.dtb apq8016-sbc-usb-host.dtbo

dtb-$(CONFIG_ARCH_QCOM) += sar2130p-qar2130p.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:5`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= apq8016-sbc.dtb

apq8016-sbc-d3-camera-mezzanine-dtbs	:= apq8016-sbc.dtb apq8016-sbc-d3-camera-mezzanine.dtbo
apq8016-sbc-usb-host-dtbs		:= apq8016-sbc.dtb apq8016-sbc-usb-host.dtbo

dtb-$(CONFIG_ARCH_QCOM) += sar2130p-qar2130p.dtb

```

### `arch/arm64/boot/dts/qcom/Makefile:23`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= glymur-crd.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk.dtb

hamoa-iot-evk-el2-dtbs	:= hamoa-iot-evk.dtb x1-el2.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk-el2.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-lenovo-ideacentre-mini-01q8x10.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:49`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-qrd.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk.dtb

lemans-evk-camera-csi1-imx577-dtbs	:= lemans-evk.dtb lemans-evk-camera-csi1-imx577.dtbo
lemans-evk-camera-dtbs	:= lemans-evk.dtb lemans-evk-camera.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk-camera-csi1-imx577.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:50`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk.dtb

lemans-evk-camera-csi1-imx577-dtbs	:= lemans-evk.dtb lemans-evk-camera-csi1-imx577.dtbo
lemans-evk-camera-dtbs	:= lemans-evk.dtb lemans-evk-camera.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk-camera-csi1-imx577.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk-camera.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:55`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk-camera-csi1-imx577.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk-camera.dtb

lemans-evk-el2-dtbs := lemans-evk.dtb lemans-el2.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk-el2.dtb
lemans-evk-ifp-mezzanine-dtbs	:= lemans-evk.dtb lemans-evk-ifp-mezzanine.dtbo
```

### `arch/arm64/boot/dts/qcom/Makefile:58`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
lemans-evk-el2-dtbs := lemans-evk.dtb lemans-el2.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk-el2.dtb
lemans-evk-ifp-mezzanine-dtbs	:= lemans-evk.dtb lemans-evk-ifp-mezzanine.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk-ifp-mezzanine.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= mahua-crd.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= milos-fairphone-fp6.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:66`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk.dtb

monaco-evk-camera-imx577-dtbs	:= monaco-evk.dtb monaco-evk-camera-imx577.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk-camera-imx577.dtb

monaco-evk-el2-dtbs := monaco-evk.dtb monaco-el2.dtbo
```

### `arch/arm64/boot/dts/qcom/Makefile:69`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
monaco-evk-camera-imx577-dtbs	:= monaco-evk.dtb monaco-evk-camera-imx577.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk-camera-imx577.dtb

monaco-evk-el2-dtbs := monaco-evk.dtb monaco-el2.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk-el2.dtb
monaco-evk-ifp-mezzanine-dtbs	:= monaco-evk.dtb monaco-evk-ifp-mezzanine.dtbo
```

### `arch/arm64/boot/dts/qcom/Makefile:72`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
monaco-evk-el2-dtbs := monaco-evk.dtb monaco-el2.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk-el2.dtb
monaco-evk-ifp-mezzanine-dtbs	:= monaco-evk.dtb monaco-evk-ifp-mezzanine.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk-ifp-mezzanine.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= msm8216-samsung-fortuna3g.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-acer-a1-724.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:165`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= msm8998-xiaomi-sagit.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= purwa-iot-evk.dtb

purwa-iot-evk-el2-dtbs	:= purwa-iot-evk.dtb x1-el2.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= purwa-iot-evk-el2.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= qcm6490-fairphone-fp5.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:176`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= qcs404-evb-4000.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= qcs615-ride.dtb

qcs615-ride-el2-dtbs := qcs615-ride.dtb talos-el2.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= qcs615-ride-el2.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= qcs6490-radxa-dragon-q6a.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:182`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= qcs6490-radxa-dragon-q6a.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= qcs6490-rb3gen2.dtb

qcs6490-rb3gen2-vision-mezzanine-dtbs := qcs6490-rb3gen2.dtb qcs6490-rb3gen2-vision-mezzanine.dtbo
qcs6490-rb3gen2-industrial-mezzanine-dtbs := qcs6490-rb3gen2.dtb qcs6490-rb3gen2-industrial-mezzanine.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= qcs6490-rb3gen2-industrial-mezzanine.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:183`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= qcs6490-rb3gen2.dtb

qcs6490-rb3gen2-vision-mezzanine-dtbs := qcs6490-rb3gen2.dtb qcs6490-rb3gen2-vision-mezzanine.dtbo
qcs6490-rb3gen2-industrial-mezzanine-dtbs := qcs6490-rb3gen2.dtb qcs6490-rb3gen2-industrial-mezzanine.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= qcs6490-rb3gen2-industrial-mezzanine.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= qcs6490-rb3gen2-vision-mezzanine.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:192`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= qcs6490-vicharak-axon-mini.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= qcs8300-ride.dtb

qcs8300-ride-el2-dtbs := qcs8300-ride.dtb monaco-el2.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= qcs8300-ride-el2.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= qcs8550-aim300-aiot.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:200`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride-r3.dtb

qcs9100-ride-el2-dtbs := qcs9100-ride.dtb lemans-el2.dtbo
qcs9100-ride-r3-el2-dtbs := qcs9100-ride-r3.dtb lemans-el2.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:201`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride-r3.dtb

qcs9100-ride-el2-dtbs := qcs9100-ride.dtb lemans-el2.dtbo
qcs9100-ride-r3-el2-dtbs := qcs9100-ride-r3.dtb lemans-el2.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride-el2.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride-r3-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:209`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= qrb2210-arduino-imola.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= qrb2210-rb1.dtb

qrb2210-rb1-vision-mezzanine-dtbs	:= qrb2210-rb1.dtb qrb2210-rb1-vision-mezzanine.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= qrb2210-rb1-vision-mezzanine.dtb

```

### `arch/arm64/boot/dts/qcom/Makefile:216`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= qrb4210-rb2.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= qrb5165-rb5.dtb

qrb5165-rb5-vision-mezzanine-dtbs	:= qrb5165-rb5.dtb qrb5165-rb5-vision-mezzanine.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= qrb5165-rb5-vision-mezzanine.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= qru1000-idp.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:223`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= sa8155p-adp.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= sa8295p-adp.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= sa8540p-ride.dtb
sc7180-acer-aspire1-el2-dtbs	:= sc7180-acer-aspire1.dtb sc7180-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= sc7180-acer-aspire1.dtb sc7180-acer-aspire1-el2.dtb
sc7180-ecs-liva-qc710-el2-dtbs	:= sc7180-ecs-liva-qc710.dtb sc7180-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= sc7180-ecs-liva-qc710.dtb sc7180-ecs-liva-qc710-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:225`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= sa8540p-ride.dtb
sc7180-acer-aspire1-el2-dtbs	:= sc7180-acer-aspire1.dtb sc7180-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= sc7180-acer-aspire1.dtb sc7180-acer-aspire1-el2.dtb
sc7180-ecs-liva-qc710-el2-dtbs	:= sc7180-ecs-liva-qc710.dtb sc7180-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= sc7180-ecs-liva-qc710.dtb sc7180-ecs-liva-qc710-el2.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= sc7180-idp.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= sc7180-trogdor-coachz-r1.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:292`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= sc7280-crd-r3.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= sc8180x-lenovo-flex-5g.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= sc8180x-primus.dtb
sc8280xp-crd-el2-dtbs	:= sc8280xp-crd.dtb sc8280xp-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-crd.dtb sc8280xp-crd-el2.dtb
sc8280xp-huawei-gaokun3-el2-dtbs	:= sc8280xp-huawei-gaokun3.dtb sc8280xp-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-huawei-gaokun3.dtb sc8280xp-huawei-gaokun3-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:294`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= sc8180x-primus.dtb
sc8280xp-crd-el2-dtbs	:= sc8280xp-crd.dtb sc8280xp-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-crd.dtb sc8280xp-crd-el2.dtb
sc8280xp-huawei-gaokun3-el2-dtbs	:= sc8280xp-huawei-gaokun3.dtb sc8280xp-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-huawei-gaokun3.dtb sc8280xp-huawei-gaokun3-el2.dtb
sc8280xp-lenovo-thinkpad-x13s-el2-dtbs	:= sc8280xp-lenovo-thinkpad-x13s.dtb sc8280xp-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-lenovo-thinkpad-x13s.dtb sc8280xp-lenovo-thinkpad-x13s-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:296`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-crd.dtb sc8280xp-crd-el2.dtb
sc8280xp-huawei-gaokun3-el2-dtbs	:= sc8280xp-huawei-gaokun3.dtb sc8280xp-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-huawei-gaokun3.dtb sc8280xp-huawei-gaokun3-el2.dtb
sc8280xp-lenovo-thinkpad-x13s-el2-dtbs	:= sc8280xp-lenovo-thinkpad-x13s.dtb sc8280xp-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-lenovo-thinkpad-x13s.dtb sc8280xp-lenovo-thinkpad-x13s-el2.dtb
sc8280xp-microsoft-arcata-el2-dtbs	:= sc8280xp-microsoft-arcata.dtb sc8280xp-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-microsoft-arcata.dtb sc8280xp-microsoft-arcata-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:298`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-huawei-gaokun3.dtb sc8280xp-huawei-gaokun3-el2.dtb
sc8280xp-lenovo-thinkpad-x13s-el2-dtbs	:= sc8280xp-lenovo-thinkpad-x13s.dtb sc8280xp-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-lenovo-thinkpad-x13s.dtb sc8280xp-lenovo-thinkpad-x13s-el2.dtb
sc8280xp-microsoft-arcata-el2-dtbs	:= sc8280xp-microsoft-arcata.dtb sc8280xp-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-microsoft-arcata.dtb sc8280xp-microsoft-arcata-el2.dtb
sc8280xp-microsoft-blackrock-el2-dtbs	:= sc8280xp-microsoft-blackrock.dtb sc8280xp-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-microsoft-blackrock.dtb sc8280xp-microsoft-blackrock-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:300`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-lenovo-thinkpad-x13s.dtb sc8280xp-lenovo-thinkpad-x13s-el2.dtb
sc8280xp-microsoft-arcata-el2-dtbs	:= sc8280xp-microsoft-arcata.dtb sc8280xp-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-microsoft-arcata.dtb sc8280xp-microsoft-arcata-el2.dtb
sc8280xp-microsoft-blackrock-el2-dtbs	:= sc8280xp-microsoft-blackrock.dtb sc8280xp-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-microsoft-blackrock.dtb sc8280xp-microsoft-blackrock-el2.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= sda660-inforce-ifc6560.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= sdm450-lenovo-tbx605f.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:317`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= sdm670-google-sargo.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= sdm845-db845c.dtb

sdm845-db845c-navigation-mezzanine-dtbs	:= sdm845-db845c.dtb sdm845-db845c-navigation-mezzanine.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= sdm845-db845c-navigation-mezzanine.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= sdm845-google-crosshatch.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:387`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= sm8450-sony-xperia-nagara-pdx223.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= sm8450-sony-xperia-nagara-pdx224.dtb

sm8550-hdk-display-card-dtbs	:= sm8550-hdk.dtb sm8550-hdk-display-card.dtbo
sm8550-hdk-display-card-rear-camera-card-dtbs	:= sm8550-hdk.dtb sm8550-hdk-display-card.dtbo sm8550-hdk-rear-camera-card.dtbo
sm8550-hdk-rear-camera-card-dtbs	:= sm8550-hdk.dtb sm8550-hdk-rear-camera-card.dtbo

```

### `arch/arm64/boot/dts/qcom/Makefile:388`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= sm8450-sony-xperia-nagara-pdx224.dtb

sm8550-hdk-display-card-dtbs	:= sm8550-hdk.dtb sm8550-hdk-display-card.dtbo
sm8550-hdk-display-card-rear-camera-card-dtbs	:= sm8550-hdk.dtb sm8550-hdk-display-card.dtbo sm8550-hdk-rear-camera-card.dtbo
sm8550-hdk-rear-camera-card-dtbs	:= sm8550-hdk.dtb sm8550-hdk-rear-camera-card.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= sm8550-hdk-display-card-rear-camera-card.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:389`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

sm8550-hdk-display-card-dtbs	:= sm8550-hdk.dtb sm8550-hdk-display-card.dtbo
sm8550-hdk-display-card-rear-camera-card-dtbs	:= sm8550-hdk.dtb sm8550-hdk-display-card.dtbo sm8550-hdk-rear-camera-card.dtbo
sm8550-hdk-rear-camera-card-dtbs	:= sm8550-hdk.dtb sm8550-hdk-rear-camera-card.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= sm8550-hdk-display-card-rear-camera-card.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= sm8550-hdk-display-card.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:401`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= sm8550-sony-xperia-yodo-pdx234.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= sm8650-ayaneo-pocket-s2.dtb

sm8650-hdk-display-card-dtbs	:= sm8650-hdk.dtb sm8650-hdk-display-card.dtbo
sm8650-hdk-display-card-rear-camera-card-dtbs	:= sm8650-hdk.dtb sm8650-hdk-display-card.dtbo sm8650-hdk-rear-camera-card.dtbo
sm8650-hdk-rear-camera-card-dtbs	:= sm8650-hdk.dtb sm8650-hdk-rear-camera-card.dtbo

```

### `arch/arm64/boot/dts/qcom/Makefile:402`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= sm8650-ayaneo-pocket-s2.dtb

sm8650-hdk-display-card-dtbs	:= sm8650-hdk.dtb sm8650-hdk-display-card.dtbo
sm8650-hdk-display-card-rear-camera-card-dtbs	:= sm8650-hdk.dtb sm8650-hdk-display-card.dtbo sm8650-hdk-rear-camera-card.dtbo
sm8650-hdk-rear-camera-card-dtbs	:= sm8650-hdk.dtb sm8650-hdk-rear-camera-card.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= sm8650-hdk-display-card-rear-camera-card.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:403`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

sm8650-hdk-display-card-dtbs	:= sm8650-hdk.dtb sm8650-hdk-display-card.dtbo
sm8650-hdk-display-card-rear-camera-card-dtbs	:= sm8650-hdk.dtb sm8650-hdk-display-card.dtbo sm8650-hdk-rear-camera-card.dtbo
sm8650-hdk-rear-camera-card-dtbs	:= sm8650-hdk.dtb sm8650-hdk-rear-camera-card.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= sm8650-hdk-display-card-rear-camera-card.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= sm8650-hdk-display-card.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:415`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= sm8750-qrd.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= talos-evk.dtb

talos-evk-el2-dtbs	:= talos-evk.dtb talos-el2.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= talos-evk-el2.dtb
talos-evk-usb1-peripheral-dtbs := talos-evk.dtb talos-evk-usb1-peripheral.dtbo
```

### `arch/arm64/boot/dts/qcom/Makefile:418`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
talos-evk-el2-dtbs	:= talos-evk.dtb talos-el2.dtbo

dtb-$(CONFIG_ARCH_QCOM)	+= talos-evk-el2.dtb
talos-evk-usb1-peripheral-dtbs := talos-evk.dtb talos-evk-usb1-peripheral.dtbo
dtb-$(CONFIG_ARCH_QCOM) += talos-evk-usb1-peripheral.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= talos-evk-camera-imx577.dtbo
talos-evk-camera-imx577-dtbs	:= talos-evk.dtb talos-evk-camera-imx577.dtbo
```

### `arch/arm64/boot/dts/qcom/Makefile:420`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= talos-evk-el2.dtb
talos-evk-usb1-peripheral-dtbs := talos-evk.dtb talos-evk-usb1-peripheral.dtbo
dtb-$(CONFIG_ARCH_QCOM) += talos-evk-usb1-peripheral.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= talos-evk-camera-imx577.dtbo
talos-evk-camera-imx577-dtbs	:= talos-evk.dtb talos-evk-camera-imx577.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= talos-evk-camera-imx577.dtb
talos-evk-lvds-auo,g133han01-dtbs	:= \
```

### `arch/arm64/boot/dts/qcom/Makefile:421`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
talos-evk-usb1-peripheral-dtbs := talos-evk.dtb talos-evk-usb1-peripheral.dtbo
dtb-$(CONFIG_ARCH_QCOM) += talos-evk-usb1-peripheral.dtb
dtb-$(CONFIG_ARCH_QCOM)	+= talos-evk-camera-imx577.dtbo
talos-evk-camera-imx577-dtbs	:= talos-evk.dtb talos-evk-camera-imx577.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= talos-evk-camera-imx577.dtb
talos-evk-lvds-auo,g133han01-dtbs	:= \
	talos-evk.dtb talos-evk-lvds-auo,g133han01.dtbo
```

### `arch/arm64/boot/dts/qcom/Makefile:423`

Tags: `DTB_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= talos-evk-camera-imx577.dtbo
talos-evk-camera-imx577-dtbs	:= talos-evk.dtb talos-evk-camera-imx577.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= talos-evk-camera-imx577.dtb
talos-evk-lvds-auo,g133han01-dtbs	:= \
	talos-evk.dtb talos-evk-lvds-auo,g133han01.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= talos-evk-lvds-auo,g133han01.dtb
x1e001de-devkit-el2-dtbs	:= x1e001de-devkit.dtb x1-el2.dtbo
```

### `arch/arm64/boot/dts/qcom/Makefile:424`

Tags: `DTBO_BUILD`

```make
talos-evk-camera-imx577-dtbs	:= talos-evk.dtb talos-evk-camera-imx577.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= talos-evk-camera-imx577.dtb
talos-evk-lvds-auo,g133han01-dtbs	:= \
	talos-evk.dtb talos-evk-lvds-auo,g133han01.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= talos-evk-lvds-auo,g133han01.dtb
x1e001de-devkit-el2-dtbs	:= x1e001de-devkit.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e001de-devkit.dtb x1e001de-devkit-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:426`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
talos-evk-lvds-auo,g133han01-dtbs	:= \
	talos-evk.dtb talos-evk-lvds-auo,g133han01.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= talos-evk-lvds-auo,g133han01.dtb
x1e001de-devkit-el2-dtbs	:= x1e001de-devkit.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e001de-devkit.dtb x1e001de-devkit-el2.dtb
x1e78100-lenovo-thinkpad-t14s-el2-dtbs	:= x1e78100-lenovo-thinkpad-t14s.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e78100-lenovo-thinkpad-t14s.dtb x1e78100-lenovo-thinkpad-t14s-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:428`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= talos-evk-lvds-auo,g133han01.dtb
x1e001de-devkit-el2-dtbs	:= x1e001de-devkit.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e001de-devkit.dtb x1e001de-devkit-el2.dtb
x1e78100-lenovo-thinkpad-t14s-el2-dtbs	:= x1e78100-lenovo-thinkpad-t14s.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e78100-lenovo-thinkpad-t14s.dtb x1e78100-lenovo-thinkpad-t14s-el2.dtb
x1e78100-lenovo-thinkpad-t14s-oled-el2-dtbs	:= x1e78100-lenovo-thinkpad-t14s-oled.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e78100-lenovo-thinkpad-t14s-oled.dtb x1e78100-lenovo-thinkpad-t14s-oled-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:430`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1e001de-devkit.dtb x1e001de-devkit-el2.dtb
x1e78100-lenovo-thinkpad-t14s-el2-dtbs	:= x1e78100-lenovo-thinkpad-t14s.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e78100-lenovo-thinkpad-t14s.dtb x1e78100-lenovo-thinkpad-t14s-el2.dtb
x1e78100-lenovo-thinkpad-t14s-oled-el2-dtbs	:= x1e78100-lenovo-thinkpad-t14s-oled.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e78100-lenovo-thinkpad-t14s-oled.dtb x1e78100-lenovo-thinkpad-t14s-oled-el2.dtb
x1e80100-asus-vivobook-s15-el2-dtbs	:= x1e80100-asus-vivobook-s15.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-asus-vivobook-s15.dtb x1e80100-asus-vivobook-s15-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:432`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1e78100-lenovo-thinkpad-t14s.dtb x1e78100-lenovo-thinkpad-t14s-el2.dtb
x1e78100-lenovo-thinkpad-t14s-oled-el2-dtbs	:= x1e78100-lenovo-thinkpad-t14s-oled.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e78100-lenovo-thinkpad-t14s-oled.dtb x1e78100-lenovo-thinkpad-t14s-oled-el2.dtb
x1e80100-asus-vivobook-s15-el2-dtbs	:= x1e80100-asus-vivobook-s15.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-asus-vivobook-s15.dtb x1e80100-asus-vivobook-s15-el2.dtb
x1e80100-asus-zenbook-a14-el2-dtbs	:= x1e80100-asus-zenbook-a14.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-asus-zenbook-a14.dtb x1e80100-asus-zenbook-a14-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:434`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1e78100-lenovo-thinkpad-t14s-oled.dtb x1e78100-lenovo-thinkpad-t14s-oled-el2.dtb
x1e80100-asus-vivobook-s15-el2-dtbs	:= x1e80100-asus-vivobook-s15.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-asus-vivobook-s15.dtb x1e80100-asus-vivobook-s15-el2.dtb
x1e80100-asus-zenbook-a14-el2-dtbs	:= x1e80100-asus-zenbook-a14.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-asus-zenbook-a14.dtb x1e80100-asus-zenbook-a14-el2.dtb
x1e80100-crd-el2-dtbs	:= x1e80100-crd.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-crd.dtb x1e80100-crd-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:436`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-asus-vivobook-s15.dtb x1e80100-asus-vivobook-s15-el2.dtb
x1e80100-asus-zenbook-a14-el2-dtbs	:= x1e80100-asus-zenbook-a14.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-asus-zenbook-a14.dtb x1e80100-asus-zenbook-a14-el2.dtb
x1e80100-crd-el2-dtbs	:= x1e80100-crd.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-crd.dtb x1e80100-crd-el2.dtb
x1e80100-dell-inspiron-14-plus-7441-el2-dtbs	:= x1e80100-dell-inspiron-14-plus-7441.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-dell-inspiron-14-plus-7441.dtb x1e80100-dell-inspiron-14-plus-7441-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:438`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-asus-zenbook-a14.dtb x1e80100-asus-zenbook-a14-el2.dtb
x1e80100-crd-el2-dtbs	:= x1e80100-crd.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-crd.dtb x1e80100-crd-el2.dtb
x1e80100-dell-inspiron-14-plus-7441-el2-dtbs	:= x1e80100-dell-inspiron-14-plus-7441.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-dell-inspiron-14-plus-7441.dtb x1e80100-dell-inspiron-14-plus-7441-el2.dtb
x1e80100-dell-latitude-7455-el2-dtbs	:= x1e80100-dell-latitude-7455.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-dell-latitude-7455.dtb x1e80100-dell-latitude-7455-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:440`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-crd.dtb x1e80100-crd-el2.dtb
x1e80100-dell-inspiron-14-plus-7441-el2-dtbs	:= x1e80100-dell-inspiron-14-plus-7441.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-dell-inspiron-14-plus-7441.dtb x1e80100-dell-inspiron-14-plus-7441-el2.dtb
x1e80100-dell-latitude-7455-el2-dtbs	:= x1e80100-dell-latitude-7455.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-dell-latitude-7455.dtb x1e80100-dell-latitude-7455-el2.dtb
x1e80100-dell-xps13-9345-el2-dtbs	:= x1e80100-dell-xps13-9345.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-dell-xps13-9345.dtb x1e80100-dell-xps13-9345-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:442`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-dell-inspiron-14-plus-7441.dtb x1e80100-dell-inspiron-14-plus-7441-el2.dtb
x1e80100-dell-latitude-7455-el2-dtbs	:= x1e80100-dell-latitude-7455.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-dell-latitude-7455.dtb x1e80100-dell-latitude-7455-el2.dtb
x1e80100-dell-xps13-9345-el2-dtbs	:= x1e80100-dell-xps13-9345.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-dell-xps13-9345.dtb x1e80100-dell-xps13-9345-el2.dtb
x1e80100-hp-elitebook-ultra-g1q-el2-dtbs := x1e80100-hp-elitebook-ultra-g1q.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-hp-elitebook-ultra-g1q.dtb x1e80100-hp-elitebook-ultra-g1q-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:444`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-dell-latitude-7455.dtb x1e80100-dell-latitude-7455-el2.dtb
x1e80100-dell-xps13-9345-el2-dtbs	:= x1e80100-dell-xps13-9345.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-dell-xps13-9345.dtb x1e80100-dell-xps13-9345-el2.dtb
x1e80100-hp-elitebook-ultra-g1q-el2-dtbs := x1e80100-hp-elitebook-ultra-g1q.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-hp-elitebook-ultra-g1q.dtb x1e80100-hp-elitebook-ultra-g1q-el2.dtb
x1e80100-hp-omnibook-x14-el2-dtbs	:= x1e80100-hp-omnibook-x14.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-hp-omnibook-x14.dtb x1e80100-hp-omnibook-x14-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:446`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-dell-xps13-9345.dtb x1e80100-dell-xps13-9345-el2.dtb
x1e80100-hp-elitebook-ultra-g1q-el2-dtbs := x1e80100-hp-elitebook-ultra-g1q.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-hp-elitebook-ultra-g1q.dtb x1e80100-hp-elitebook-ultra-g1q-el2.dtb
x1e80100-hp-omnibook-x14-el2-dtbs	:= x1e80100-hp-omnibook-x14.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-hp-omnibook-x14.dtb x1e80100-hp-omnibook-x14-el2.dtb
x1e80100-honor-magicbook-art-14-el2-dtbs := x1e80100-honor-magicbook-art-14.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM) += x1e80100-honor-magicbook-art-14.dtb x1e80100-honor-magicbook-art-14-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:448`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-hp-elitebook-ultra-g1q.dtb x1e80100-hp-elitebook-ultra-g1q-el2.dtb
x1e80100-hp-omnibook-x14-el2-dtbs	:= x1e80100-hp-omnibook-x14.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-hp-omnibook-x14.dtb x1e80100-hp-omnibook-x14-el2.dtb
x1e80100-honor-magicbook-art-14-el2-dtbs := x1e80100-honor-magicbook-art-14.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM) += x1e80100-honor-magicbook-art-14.dtb x1e80100-honor-magicbook-art-14-el2.dtb
x1e80100-lenovo-yoga-slim7x-el2-dtbs	:= x1e80100-lenovo-yoga-slim7x.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-lenovo-yoga-slim7x.dtb x1e80100-lenovo-yoga-slim7x-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:450`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-hp-omnibook-x14.dtb x1e80100-hp-omnibook-x14-el2.dtb
x1e80100-honor-magicbook-art-14-el2-dtbs := x1e80100-honor-magicbook-art-14.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM) += x1e80100-honor-magicbook-art-14.dtb x1e80100-honor-magicbook-art-14-el2.dtb
x1e80100-lenovo-yoga-slim7x-el2-dtbs	:= x1e80100-lenovo-yoga-slim7x.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-lenovo-yoga-slim7x.dtb x1e80100-lenovo-yoga-slim7x-el2.dtb
x1e80100-medion-sprchrgd-14-s1-el2-dtbs	:= x1e80100-medion-sprchrgd-14-s1.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-medion-sprchrgd-14-s1.dtb x1e80100-medion-sprchrgd-14-s1-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:452`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM) += x1e80100-honor-magicbook-art-14.dtb x1e80100-honor-magicbook-art-14-el2.dtb
x1e80100-lenovo-yoga-slim7x-el2-dtbs	:= x1e80100-lenovo-yoga-slim7x.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-lenovo-yoga-slim7x.dtb x1e80100-lenovo-yoga-slim7x-el2.dtb
x1e80100-medion-sprchrgd-14-s1-el2-dtbs	:= x1e80100-medion-sprchrgd-14-s1.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-medion-sprchrgd-14-s1.dtb x1e80100-medion-sprchrgd-14-s1-el2.dtb
x1e80100-microsoft-denali-oled-el2-dtbs	:= x1e80100-microsoft-denali-oled.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-microsoft-denali-oled.dtb x1e80100-microsoft-denali-oled-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:454`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-lenovo-yoga-slim7x.dtb x1e80100-lenovo-yoga-slim7x-el2.dtb
x1e80100-medion-sprchrgd-14-s1-el2-dtbs	:= x1e80100-medion-sprchrgd-14-s1.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-medion-sprchrgd-14-s1.dtb x1e80100-medion-sprchrgd-14-s1-el2.dtb
x1e80100-microsoft-denali-oled-el2-dtbs	:= x1e80100-microsoft-denali-oled.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-microsoft-denali-oled.dtb x1e80100-microsoft-denali-oled-el2.dtb
x1e80100-microsoft-romulus13-el2-dtbs	:= x1e80100-microsoft-romulus13.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-microsoft-romulus13.dtb x1e80100-microsoft-romulus13-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:456`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-medion-sprchrgd-14-s1.dtb x1e80100-medion-sprchrgd-14-s1-el2.dtb
x1e80100-microsoft-denali-oled-el2-dtbs	:= x1e80100-microsoft-denali-oled.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-microsoft-denali-oled.dtb x1e80100-microsoft-denali-oled-el2.dtb
x1e80100-microsoft-romulus13-el2-dtbs	:= x1e80100-microsoft-romulus13.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-microsoft-romulus13.dtb x1e80100-microsoft-romulus13-el2.dtb
x1e80100-microsoft-romulus15-el2-dtbs	:= x1e80100-microsoft-romulus15.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-microsoft-romulus15.dtb x1e80100-microsoft-romulus15-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:458`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-microsoft-denali-oled.dtb x1e80100-microsoft-denali-oled-el2.dtb
x1e80100-microsoft-romulus13-el2-dtbs	:= x1e80100-microsoft-romulus13.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-microsoft-romulus13.dtb x1e80100-microsoft-romulus13-el2.dtb
x1e80100-microsoft-romulus15-el2-dtbs	:= x1e80100-microsoft-romulus15.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-microsoft-romulus15.dtb x1e80100-microsoft-romulus15-el2.dtb
x1e80100-qcp-el2-dtbs	:= x1e80100-qcp.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-qcp.dtb x1e80100-qcp-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:460`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-microsoft-romulus13.dtb x1e80100-microsoft-romulus13-el2.dtb
x1e80100-microsoft-romulus15-el2-dtbs	:= x1e80100-microsoft-romulus15.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-microsoft-romulus15.dtb x1e80100-microsoft-romulus15-el2.dtb
x1e80100-qcp-el2-dtbs	:= x1e80100-qcp.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-qcp.dtb x1e80100-qcp-el2.dtb
x1p42100-asus-vivobook-s15-el2-dtbs	:= x1p42100-asus-vivobook-s15.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-asus-vivobook-s15.dtb x1p42100-asus-vivobook-s15-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:462`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-microsoft-romulus15.dtb x1e80100-microsoft-romulus15-el2.dtb
x1e80100-qcp-el2-dtbs	:= x1e80100-qcp.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-qcp.dtb x1e80100-qcp-el2.dtb
x1p42100-asus-vivobook-s15-el2-dtbs	:= x1p42100-asus-vivobook-s15.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-asus-vivobook-s15.dtb x1p42100-asus-vivobook-s15-el2.dtb
x1p42100-asus-zenbook-a14-el2-dtbs	:= x1p42100-asus-zenbook-a14.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-asus-zenbook-a14.dtb x1p42100-asus-zenbook-a14-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:464`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-qcp.dtb x1e80100-qcp-el2.dtb
x1p42100-asus-vivobook-s15-el2-dtbs	:= x1p42100-asus-vivobook-s15.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-asus-vivobook-s15.dtb x1p42100-asus-vivobook-s15-el2.dtb
x1p42100-asus-zenbook-a14-el2-dtbs	:= x1p42100-asus-zenbook-a14.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-asus-zenbook-a14.dtb x1p42100-asus-zenbook-a14-el2.dtb
x1p42100-asus-zenbook-a14-lcd-el2-dtbs	:= x1p42100-asus-zenbook-a14-lcd.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-asus-zenbook-a14-lcd.dtb x1p42100-asus-zenbook-a14-lcd-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:466`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-asus-vivobook-s15.dtb x1p42100-asus-vivobook-s15-el2.dtb
x1p42100-asus-zenbook-a14-el2-dtbs	:= x1p42100-asus-zenbook-a14.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-asus-zenbook-a14.dtb x1p42100-asus-zenbook-a14-el2.dtb
x1p42100-asus-zenbook-a14-lcd-el2-dtbs	:= x1p42100-asus-zenbook-a14-lcd.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-asus-zenbook-a14-lcd.dtb x1p42100-asus-zenbook-a14-lcd-el2.dtb
x1p42100-crd-el2-dtbs	:= x1p42100-crd.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-crd.dtb x1p42100-crd-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:468`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-asus-zenbook-a14.dtb x1p42100-asus-zenbook-a14-el2.dtb
x1p42100-asus-zenbook-a14-lcd-el2-dtbs	:= x1p42100-asus-zenbook-a14-lcd.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-asus-zenbook-a14-lcd.dtb x1p42100-asus-zenbook-a14-lcd-el2.dtb
x1p42100-crd-el2-dtbs	:= x1p42100-crd.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-crd.dtb x1p42100-crd-el2.dtb
x1p42100-hp-omnibook-x14-el2-dtbs := x1p42100-hp-omnibook-x14.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-hp-omnibook-x14.dtb x1p42100-hp-omnibook-x14-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:470`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-asus-zenbook-a14-lcd.dtb x1p42100-asus-zenbook-a14-lcd-el2.dtb
x1p42100-crd-el2-dtbs	:= x1p42100-crd.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-crd.dtb x1p42100-crd-el2.dtb
x1p42100-hp-omnibook-x14-el2-dtbs := x1p42100-hp-omnibook-x14.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-hp-omnibook-x14.dtb x1p42100-hp-omnibook-x14-el2.dtb
x1p42100-lenovo-thinkbook-16-el2-dtbs	:= x1p42100-lenovo-thinkbook-16.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-lenovo-thinkbook-16.dtb x1p42100-lenovo-thinkbook-16-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:472`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-crd.dtb x1p42100-crd-el2.dtb
x1p42100-hp-omnibook-x14-el2-dtbs := x1p42100-hp-omnibook-x14.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-hp-omnibook-x14.dtb x1p42100-hp-omnibook-x14-el2.dtb
x1p42100-lenovo-thinkbook-16-el2-dtbs	:= x1p42100-lenovo-thinkbook-16.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-lenovo-thinkbook-16.dtb x1p42100-lenovo-thinkbook-16-el2.dtb
x1p64100-microsoft-denali-el2-dtbs	:= x1p64100-microsoft-denali.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p64100-microsoft-denali.dtb x1p64100-microsoft-denali-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:474`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-hp-omnibook-x14.dtb x1p42100-hp-omnibook-x14-el2.dtb
x1p42100-lenovo-thinkbook-16-el2-dtbs	:= x1p42100-lenovo-thinkbook-16.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-lenovo-thinkbook-16.dtb x1p42100-lenovo-thinkbook-16-el2.dtb
x1p64100-microsoft-denali-el2-dtbs	:= x1p64100-microsoft-denali.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p64100-microsoft-denali.dtb x1p64100-microsoft-denali-el2.dtb
x1p42100-microsoft-sp12in-el2-dtbs	:= x1p42100-microsoft-sp12in.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-microsoft-sp12in.dtb x1p42100-microsoft-sp12in-el2.dtb
```

### `arch/arm64/boot/dts/qcom/Makefile:476`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-lenovo-thinkbook-16.dtb x1p42100-lenovo-thinkbook-16-el2.dtb
x1p64100-microsoft-denali-el2-dtbs	:= x1p64100-microsoft-denali.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p64100-microsoft-denali.dtb x1p64100-microsoft-denali-el2.dtb
x1p42100-microsoft-sp12in-el2-dtbs	:= x1p42100-microsoft-sp12in.dtb x1-el2.dtbo
dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-microsoft-sp12in.dtb x1p42100-microsoft-sp12in-el2.dtb
```

### `arch/arm64/boot/dts/amlogic/Makefile:105`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MESON) += meson-sm1-x96-air.dtb

# Overlays
meson-g12a-fbx8am-brcm-dtbs	:= meson-g12a-fbx8am.dtb meson-g12a-fbx8am-brcm.dtbo
meson-g12a-fbx8am-realtek-dtbs	:= meson-g12a-fbx8am.dtb meson-g12a-fbx8am-realtek.dtbo
meson-g12b-a311d-khadas-vim3-ts050-dtbs := meson-g12b-a311d-khadas-vim3.dtb meson-khadas-vim3-ts050.dtbo
meson-sm1-khadas-vim3l-ts050-dtbs	:= meson-sm1-khadas-vim3l.dtb meson-khadas-vim3-ts050.dtbo
```

### `arch/arm64/boot/dts/amlogic/Makefile:106`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

# Overlays
meson-g12a-fbx8am-brcm-dtbs	:= meson-g12a-fbx8am.dtb meson-g12a-fbx8am-brcm.dtbo
meson-g12a-fbx8am-realtek-dtbs	:= meson-g12a-fbx8am.dtb meson-g12a-fbx8am-realtek.dtbo
meson-g12b-a311d-khadas-vim3-ts050-dtbs := meson-g12b-a311d-khadas-vim3.dtb meson-khadas-vim3-ts050.dtbo
meson-sm1-khadas-vim3l-ts050-dtbs	:= meson-sm1-khadas-vim3l.dtb meson-khadas-vim3-ts050.dtbo
```

### `arch/arm64/boot/dts/amlogic/Makefile:107`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
# Overlays
meson-g12a-fbx8am-brcm-dtbs	:= meson-g12a-fbx8am.dtb meson-g12a-fbx8am-brcm.dtbo
meson-g12a-fbx8am-realtek-dtbs	:= meson-g12a-fbx8am.dtb meson-g12a-fbx8am-realtek.dtbo
meson-g12b-a311d-khadas-vim3-ts050-dtbs := meson-g12b-a311d-khadas-vim3.dtb meson-khadas-vim3-ts050.dtbo
meson-sm1-khadas-vim3l-ts050-dtbs	:= meson-sm1-khadas-vim3l.dtb meson-khadas-vim3-ts050.dtbo
```

### `arch/arm64/boot/dts/amlogic/Makefile:108`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
meson-g12a-fbx8am-brcm-dtbs	:= meson-g12a-fbx8am.dtb meson-g12a-fbx8am-brcm.dtbo
meson-g12a-fbx8am-realtek-dtbs	:= meson-g12a-fbx8am.dtb meson-g12a-fbx8am-realtek.dtbo
meson-g12b-a311d-khadas-vim3-ts050-dtbs := meson-g12b-a311d-khadas-vim3.dtb meson-khadas-vim3-ts050.dtbo
meson-sm1-khadas-vim3l-ts050-dtbs	:= meson-sm1-khadas-vim3l.dtb meson-khadas-vim3-ts050.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:67`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
DTC_FLAGS_fsl-lx2162a-qds := -Wno-interrupt_map
dtb-$(CONFIG_ARCH_LAYERSCAPE) += fsl-lx2162a-qds.dtb

fsl-ls1028a-qds-13bb-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-13bb.dtbo
fsl-ls1028a-qds-65bb-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-65bb.dtbo
fsl-ls1028a-qds-7777-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-7777.dtbo
fsl-ls1028a-qds-85bb-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-85bb.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:68`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_LAYERSCAPE) += fsl-lx2162a-qds.dtb

fsl-ls1028a-qds-13bb-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-13bb.dtbo
fsl-ls1028a-qds-65bb-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-65bb.dtbo
fsl-ls1028a-qds-7777-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-7777.dtbo
fsl-ls1028a-qds-85bb-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-85bb.dtbo
fsl-ls1028a-qds-899b-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-899b.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:69`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

fsl-ls1028a-qds-13bb-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-13bb.dtbo
fsl-ls1028a-qds-65bb-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-65bb.dtbo
fsl-ls1028a-qds-7777-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-7777.dtbo
fsl-ls1028a-qds-85bb-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-85bb.dtbo
fsl-ls1028a-qds-899b-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-899b.dtbo
fsl-ls1028a-qds-9999-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-9999.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:70`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
fsl-ls1028a-qds-13bb-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-13bb.dtbo
fsl-ls1028a-qds-65bb-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-65bb.dtbo
fsl-ls1028a-qds-7777-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-7777.dtbo
fsl-ls1028a-qds-85bb-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-85bb.dtbo
fsl-ls1028a-qds-899b-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-899b.dtbo
fsl-ls1028a-qds-9999-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-9999.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:71`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
fsl-ls1028a-qds-65bb-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-65bb.dtbo
fsl-ls1028a-qds-7777-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-7777.dtbo
fsl-ls1028a-qds-85bb-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-85bb.dtbo
fsl-ls1028a-qds-899b-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-899b.dtbo
fsl-ls1028a-qds-9999-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-9999.dtbo

dtb-$(CONFIG_ARCH_LAYERSCAPE) += fsl-ls1028a-qds-13bb.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:72`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
fsl-ls1028a-qds-7777-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-7777.dtbo
fsl-ls1028a-qds-85bb-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-85bb.dtbo
fsl-ls1028a-qds-899b-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-899b.dtbo
fsl-ls1028a-qds-9999-dtbs := fsl-ls1028a-qds.dtb fsl-ls1028a-qds-9999.dtbo

dtb-$(CONFIG_ARCH_LAYERSCAPE) += fsl-ls1028a-qds-13bb.dtb
dtb-$(CONFIG_ARCH_LAYERSCAPE) += fsl-ls1028a-qds-65bb.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:82`

Tags: `DTB_BUILD`

```make
dtb-$(CONFIG_ARCH_LAYERSCAPE) += fsl-ls1028a-qds-9999.dtb

DTC_FLAGS_fsl-lx2160a-tqmlx2160a-mblx2160a := -Wno-interrupt_map
fsl-lx2160a-tqmlx2160a-mblx2160a-12-11-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_12_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_11_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-12-7-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:83`

Tags: `DTBO_BUILD`

```make

DTC_FLAGS_fsl-lx2160a-tqmlx2160a-mblx2160a := -Wno-interrupt_map
fsl-lx2160a-tqmlx2160a-mblx2160a-12-11-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_12_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_11_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-12-7-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_12_x_x.dtbo \
```

### `arch/arm64/boot/dts/freescale/Makefile:84`

Tags: `DTBO_BUILD`

```make
DTC_FLAGS_fsl-lx2160a-tqmlx2160a-mblx2160a := -Wno-interrupt_map
fsl-lx2160a-tqmlx2160a-mblx2160a-12-11-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_12_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_11_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-12-7-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_12_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_7_x.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:85`

Tags: `DTB_BUILD`

```make
fsl-lx2160a-tqmlx2160a-mblx2160a-12-11-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_12_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_11_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-12-7-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_12_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_7_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-12-8-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:86`

Tags: `DTBO_BUILD`

```make
	fsl-lx2160a-tqmlx2160a-mblx2160a_12_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_11_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-12-7-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_12_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_7_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-12-8-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_12_x_x.dtbo \
```

### `arch/arm64/boot/dts/freescale/Makefile:87`

Tags: `DTBO_BUILD`

```make
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_11_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-12-7-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_12_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_7_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-12-8-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_12_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_8_x.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:88`

Tags: `DTB_BUILD`

```make
fsl-lx2160a-tqmlx2160a-mblx2160a-12-7-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_12_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_7_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-12-8-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_12_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_8_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-14-7-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:89`

Tags: `DTBO_BUILD`

```make
	fsl-lx2160a-tqmlx2160a-mblx2160a_12_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_7_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-12-8-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_12_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_8_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-14-7-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_14_x_x.dtbo \
```

### `arch/arm64/boot/dts/freescale/Makefile:90`

Tags: `DTBO_BUILD`

```make
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_7_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-12-8-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_12_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_8_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-14-7-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_14_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_7_x.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:91`

Tags: `DTB_BUILD`

```make
fsl-lx2160a-tqmlx2160a-mblx2160a-12-8-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_12_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_8_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-14-7-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_14_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_7_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-14-8-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:92`

Tags: `DTBO_BUILD`

```make
	fsl-lx2160a-tqmlx2160a-mblx2160a_12_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_8_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-14-7-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_14_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_7_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-14-8-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_14_x_x.dtbo \
```

### `arch/arm64/boot/dts/freescale/Makefile:93`

Tags: `DTBO_BUILD`

```make
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_8_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-14-7-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_14_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_7_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-14-8-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_14_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_8_x.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:94`

Tags: `DTB_BUILD`

```make
fsl-lx2160a-tqmlx2160a-mblx2160a-14-7-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_14_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_7_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-14-8-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_14_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_8_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-14-11-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:95`

Tags: `DTBO_BUILD`

```make
	fsl-lx2160a-tqmlx2160a-mblx2160a_14_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_7_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-14-8-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_14_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_8_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-14-11-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_14_x_x.dtbo \
```

### `arch/arm64/boot/dts/freescale/Makefile:96`

Tags: `DTBO_BUILD`

```make
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_7_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-14-8-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_14_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_8_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-14-11-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_14_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_11_x.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:97`

Tags: `DTB_BUILD`

```make
fsl-lx2160a-tqmlx2160a-mblx2160a-14-8-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_14_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_8_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-14-11-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_14_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_11_x.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:98`

Tags: `DTBO_BUILD`

```make
	fsl-lx2160a-tqmlx2160a-mblx2160a_14_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_8_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-14-11-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_14_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_11_x.dtbo

dtb-$(CONFIG_ARCH_LAYERSCAPE) += fsl-lx2160a-tqmlx2160a-mblx2160a-12-11-x.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:99`

Tags: `DTBO_BUILD`

```make
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_8_x.dtbo
fsl-lx2160a-tqmlx2160a-mblx2160a-14-11-x-dtbs := fsl-lx2160a-tqmlx2160a-mblx2160a.dtb \
	fsl-lx2160a-tqmlx2160a-mblx2160a_14_x_x.dtbo \
	fsl-lx2160a-tqmlx2160a-mblx2160a_x_11_x.dtbo

dtb-$(CONFIG_ARCH_LAYERSCAPE) += fsl-lx2160a-tqmlx2160a-mblx2160a-12-11-x.dtb
dtb-$(CONFIG_ARCH_LAYERSCAPE) += fsl-lx2160a-tqmlx2160a-mblx2160a-12-8-x.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:114`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8dx-colibri-iris.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8dxl-evk.dtb

imx8dxl-evk-pcie-ep-dtbs += imx8dxl-evk.dtb imx-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8dxl-evk-pcie-ep.dtb
DTC_FLAGS_imx8dxl-hummingboard-telematics := -@
dtb-$(CONFIG_ARCH_MXC) += imx8dxl-hummingboard-telematics.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:129`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mm-evk.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-evkb.dtb

imx8mm-evk-pcie-ep-dtbs += imx8mm-evk.dtb imx-pcie0-ep.dtbo
imx8mm-evkb-pcie-ep-dtbs += imx8mm-evkb.dtb imx-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-evk-pcie-ep.dtb imx8mm-evkb-pcie-ep.dtb

```

### `arch/arm64/boot/dts/freescale/Makefile:130`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mm-evkb.dtb

imx8mm-evk-pcie-ep-dtbs += imx8mm-evk.dtb imx-pcie0-ep.dtbo
imx8mm-evkb-pcie-ep-dtbs += imx8mm-evkb.dtb imx-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-evk-pcie-ep.dtb imx8mm-evkb-pcie-ep.dtb

dtb-$(CONFIG_ARCH_MXC) += imx8mm-hummingboard-ripple.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:146`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mm-phg.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-phyboard-polis-rdk.dtb

imx8mm-phyboard-polis-peb-av-10-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phyboard-polis-peb-av-10.dtbo
imx8mm-phyboard-polis-peb-av-10-etml1010g3dra-dtbs += imx8mm-phyboard-polis-rdk.dtb \
	imx8mm-phyboard-polis-peb-av-10-etml1010g3dra.dtbo
imx8mm-phyboard-polis-peb-av-10-ph128800t006-dtbs += imx8mm-phyboard-polis-rdk.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:147`

Tags: `DTB_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mm-phyboard-polis-rdk.dtb

imx8mm-phyboard-polis-peb-av-10-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phyboard-polis-peb-av-10.dtbo
imx8mm-phyboard-polis-peb-av-10-etml1010g3dra-dtbs += imx8mm-phyboard-polis-rdk.dtb \
	imx8mm-phyboard-polis-peb-av-10-etml1010g3dra.dtbo
imx8mm-phyboard-polis-peb-av-10-ph128800t006-dtbs += imx8mm-phyboard-polis-rdk.dtb \
	imx8mm-phyboard-polis-peb-av-10-ph128800t006.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:148`

Tags: `DTBO_BUILD`

```make

imx8mm-phyboard-polis-peb-av-10-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phyboard-polis-peb-av-10.dtbo
imx8mm-phyboard-polis-peb-av-10-etml1010g3dra-dtbs += imx8mm-phyboard-polis-rdk.dtb \
	imx8mm-phyboard-polis-peb-av-10-etml1010g3dra.dtbo
imx8mm-phyboard-polis-peb-av-10-ph128800t006-dtbs += imx8mm-phyboard-polis-rdk.dtb \
	imx8mm-phyboard-polis-peb-av-10-ph128800t006.dtbo
imx8mm-phyboard-polis-peb-eval-01-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phyboard-polis-peb-eval-01.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:149`

Tags: `DTB_BUILD`

```make
imx8mm-phyboard-polis-peb-av-10-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phyboard-polis-peb-av-10.dtbo
imx8mm-phyboard-polis-peb-av-10-etml1010g3dra-dtbs += imx8mm-phyboard-polis-rdk.dtb \
	imx8mm-phyboard-polis-peb-av-10-etml1010g3dra.dtbo
imx8mm-phyboard-polis-peb-av-10-ph128800t006-dtbs += imx8mm-phyboard-polis-rdk.dtb \
	imx8mm-phyboard-polis-peb-av-10-ph128800t006.dtbo
imx8mm-phyboard-polis-peb-eval-01-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phyboard-polis-peb-eval-01.dtbo
imx8mm-phycore-no-eth-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phycore-no-eth.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:150`

Tags: `DTBO_BUILD`

```make
imx8mm-phyboard-polis-peb-av-10-etml1010g3dra-dtbs += imx8mm-phyboard-polis-rdk.dtb \
	imx8mm-phyboard-polis-peb-av-10-etml1010g3dra.dtbo
imx8mm-phyboard-polis-peb-av-10-ph128800t006-dtbs += imx8mm-phyboard-polis-rdk.dtb \
	imx8mm-phyboard-polis-peb-av-10-ph128800t006.dtbo
imx8mm-phyboard-polis-peb-eval-01-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phyboard-polis-peb-eval-01.dtbo
imx8mm-phycore-no-eth-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phycore-no-eth.dtbo
imx8mm-phycore-no-spiflash-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phycore-no-spiflash.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:151`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
	imx8mm-phyboard-polis-peb-av-10-etml1010g3dra.dtbo
imx8mm-phyboard-polis-peb-av-10-ph128800t006-dtbs += imx8mm-phyboard-polis-rdk.dtb \
	imx8mm-phyboard-polis-peb-av-10-ph128800t006.dtbo
imx8mm-phyboard-polis-peb-eval-01-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phyboard-polis-peb-eval-01.dtbo
imx8mm-phycore-no-eth-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phycore-no-eth.dtbo
imx8mm-phycore-no-spiflash-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phycore-no-spiflash.dtbo
imx8mm-phycore-rpmsg-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phycore-rpmsg.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:152`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mm-phyboard-polis-peb-av-10-ph128800t006-dtbs += imx8mm-phyboard-polis-rdk.dtb \
	imx8mm-phyboard-polis-peb-av-10-ph128800t006.dtbo
imx8mm-phyboard-polis-peb-eval-01-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phyboard-polis-peb-eval-01.dtbo
imx8mm-phycore-no-eth-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phycore-no-eth.dtbo
imx8mm-phycore-no-spiflash-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phycore-no-spiflash.dtbo
imx8mm-phycore-rpmsg-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phycore-rpmsg.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:153`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
	imx8mm-phyboard-polis-peb-av-10-ph128800t006.dtbo
imx8mm-phyboard-polis-peb-eval-01-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phyboard-polis-peb-eval-01.dtbo
imx8mm-phycore-no-eth-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phycore-no-eth.dtbo
imx8mm-phycore-no-spiflash-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phycore-no-spiflash.dtbo
imx8mm-phycore-rpmsg-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phycore-rpmsg.dtbo

dtb-$(CONFIG_ARCH_MXC) += imx8mm-phyboard-polis-peb-av-10.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:154`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mm-phyboard-polis-peb-eval-01-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phyboard-polis-peb-eval-01.dtbo
imx8mm-phycore-no-eth-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phycore-no-eth.dtbo
imx8mm-phycore-no-spiflash-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phycore-no-spiflash.dtbo
imx8mm-phycore-rpmsg-dtbs += imx8mm-phyboard-polis-rdk.dtb imx8mm-phycore-rpmsg.dtbo

dtb-$(CONFIG_ARCH_MXC) += imx8mm-phyboard-polis-peb-av-10.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-phyboard-polis-peb-av-10-etml1010g3dra.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:180`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mm-venice-gw7902.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-venice-gw7903.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-venice-gw7904.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-dev-nau8822-btl.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-dsi-to-lvds-panel-cap-touch-10inch.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-nonwifi-dahlia-dsi-to-hdmi.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:181`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mm-venice-gw7903.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-venice-gw7904.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-dev-nau8822-btl.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-dsi-to-lvds-panel-cap-touch-10inch.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-nonwifi-dahlia-dsi-to-hdmi.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-nonwifi-dahlia-panel-cap-touch-10inch-dsi.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:182`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mm-venice-gw7904.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-dev-nau8822-btl.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-dsi-to-lvds-panel-cap-touch-10inch.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-nonwifi-dahlia-dsi-to-hdmi.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-nonwifi-dahlia-panel-cap-touch-10inch-dsi.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-nonwifi-dahlia.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:193`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-nonwifi-yavia-dsi-to-hdmi.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-nonwifi-yavia.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-nonwifi-zinnia.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-panel-cap-touch-10inch-dsi.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-panel-cap-touch-7inch-dsi.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-uart4-mcu.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-wifi-dahlia-dsi-to-hdmi.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:194`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-nonwifi-yavia.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-nonwifi-zinnia.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-panel-cap-touch-10inch-dsi.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-panel-cap-touch-7inch-dsi.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-uart4-mcu.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-wifi-dahlia-dsi-to-hdmi.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-wifi-dahlia-panel-cap-touch-10inch-dsi.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:195`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-nonwifi-zinnia.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-panel-cap-touch-10inch-dsi.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-panel-cap-touch-7inch-dsi.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-uart4-mcu.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-wifi-dahlia-dsi-to-hdmi.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-wifi-dahlia-panel-cap-touch-10inch-dsi.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-wifi-dahlia.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:211`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-wifi-yavia.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-wifi-zinnia.dtb

imx8mm-verdin-nonwifi-dahlia-dsi-to-hdmi-dtbs := imx8mm-verdin-nonwifi-dahlia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-nonwifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := imx8mm-verdin-nonwifi-dahlia.dtb \
	imx8mm-verdin-panel-cap-touch-10inch-dsi.dtbo
imx8mm-verdin-nonwifi-dev-dsi-to-hdmi-dtbs := imx8mm-verdin-nonwifi-dev.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:212`

Tags: `DTB_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-wifi-zinnia.dtb

imx8mm-verdin-nonwifi-dahlia-dsi-to-hdmi-dtbs := imx8mm-verdin-nonwifi-dahlia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-nonwifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := imx8mm-verdin-nonwifi-dahlia.dtb \
	imx8mm-verdin-panel-cap-touch-10inch-dsi.dtbo
imx8mm-verdin-nonwifi-dev-dsi-to-hdmi-dtbs := imx8mm-verdin-nonwifi-dev.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-nonwifi-yavia-dsi-to-hdmi-dtbs := imx8mm-verdin-nonwifi-yavia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:213`

Tags: `DTBO_BUILD`

```make

imx8mm-verdin-nonwifi-dahlia-dsi-to-hdmi-dtbs := imx8mm-verdin-nonwifi-dahlia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-nonwifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := imx8mm-verdin-nonwifi-dahlia.dtb \
	imx8mm-verdin-panel-cap-touch-10inch-dsi.dtbo
imx8mm-verdin-nonwifi-dev-dsi-to-hdmi-dtbs := imx8mm-verdin-nonwifi-dev.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-nonwifi-yavia-dsi-to-hdmi-dtbs := imx8mm-verdin-nonwifi-yavia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-wifi-dahlia-dsi-to-hdmi-dtbs := imx8mm-verdin-wifi-dahlia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:214`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mm-verdin-nonwifi-dahlia-dsi-to-hdmi-dtbs := imx8mm-verdin-nonwifi-dahlia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-nonwifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := imx8mm-verdin-nonwifi-dahlia.dtb \
	imx8mm-verdin-panel-cap-touch-10inch-dsi.dtbo
imx8mm-verdin-nonwifi-dev-dsi-to-hdmi-dtbs := imx8mm-verdin-nonwifi-dev.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-nonwifi-yavia-dsi-to-hdmi-dtbs := imx8mm-verdin-nonwifi-yavia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-wifi-dahlia-dsi-to-hdmi-dtbs := imx8mm-verdin-wifi-dahlia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-wifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := imx8mm-verdin-wifi-dahlia.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:215`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mm-verdin-nonwifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := imx8mm-verdin-nonwifi-dahlia.dtb \
	imx8mm-verdin-panel-cap-touch-10inch-dsi.dtbo
imx8mm-verdin-nonwifi-dev-dsi-to-hdmi-dtbs := imx8mm-verdin-nonwifi-dev.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-nonwifi-yavia-dsi-to-hdmi-dtbs := imx8mm-verdin-nonwifi-yavia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-wifi-dahlia-dsi-to-hdmi-dtbs := imx8mm-verdin-wifi-dahlia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-wifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := imx8mm-verdin-wifi-dahlia.dtb \
	imx8mm-verdin-panel-cap-touch-10inch-dsi.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:216`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
	imx8mm-verdin-panel-cap-touch-10inch-dsi.dtbo
imx8mm-verdin-nonwifi-dev-dsi-to-hdmi-dtbs := imx8mm-verdin-nonwifi-dev.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-nonwifi-yavia-dsi-to-hdmi-dtbs := imx8mm-verdin-nonwifi-yavia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-wifi-dahlia-dsi-to-hdmi-dtbs := imx8mm-verdin-wifi-dahlia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-wifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := imx8mm-verdin-wifi-dahlia.dtb \
	imx8mm-verdin-panel-cap-touch-10inch-dsi.dtbo
imx8mm-verdin-wifi-dev-dsi-to-hdmi-dtbs := imx8mm-verdin-wifi-dev.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:217`

Tags: `DTB_BUILD`

```make
imx8mm-verdin-nonwifi-dev-dsi-to-hdmi-dtbs := imx8mm-verdin-nonwifi-dev.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-nonwifi-yavia-dsi-to-hdmi-dtbs := imx8mm-verdin-nonwifi-yavia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-wifi-dahlia-dsi-to-hdmi-dtbs := imx8mm-verdin-wifi-dahlia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-wifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := imx8mm-verdin-wifi-dahlia.dtb \
	imx8mm-verdin-panel-cap-touch-10inch-dsi.dtbo
imx8mm-verdin-wifi-dev-dsi-to-hdmi-dtbs := imx8mm-verdin-wifi-dev.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-wifi-dev-dsi-to-lvds-panel-cap-touch-10inch-dtbs := imx8mm-verdin-wifi-dev.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:218`

Tags: `DTBO_BUILD`

```make
imx8mm-verdin-nonwifi-yavia-dsi-to-hdmi-dtbs := imx8mm-verdin-nonwifi-yavia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-wifi-dahlia-dsi-to-hdmi-dtbs := imx8mm-verdin-wifi-dahlia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-wifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := imx8mm-verdin-wifi-dahlia.dtb \
	imx8mm-verdin-panel-cap-touch-10inch-dsi.dtbo
imx8mm-verdin-wifi-dev-dsi-to-hdmi-dtbs := imx8mm-verdin-wifi-dev.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-wifi-dev-dsi-to-lvds-panel-cap-touch-10inch-dtbs := imx8mm-verdin-wifi-dev.dtb \
	imx8mm-verdin-dsi-to-lvds-panel-cap-touch-10inch.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:219`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mm-verdin-wifi-dahlia-dsi-to-hdmi-dtbs := imx8mm-verdin-wifi-dahlia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-wifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := imx8mm-verdin-wifi-dahlia.dtb \
	imx8mm-verdin-panel-cap-touch-10inch-dsi.dtbo
imx8mm-verdin-wifi-dev-dsi-to-hdmi-dtbs := imx8mm-verdin-wifi-dev.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-wifi-dev-dsi-to-lvds-panel-cap-touch-10inch-dtbs := imx8mm-verdin-wifi-dev.dtb \
	imx8mm-verdin-dsi-to-lvds-panel-cap-touch-10inch.dtbo
imx8mm-verdin-wifi-dev-nau8822-btl-dtbs := imx8mm-verdin-wifi-dev.dtb imx8mm-verdin-dev-nau8822-btl.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:220`

Tags: `DTB_BUILD`

```make
imx8mm-verdin-wifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := imx8mm-verdin-wifi-dahlia.dtb \
	imx8mm-verdin-panel-cap-touch-10inch-dsi.dtbo
imx8mm-verdin-wifi-dev-dsi-to-hdmi-dtbs := imx8mm-verdin-wifi-dev.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-wifi-dev-dsi-to-lvds-panel-cap-touch-10inch-dtbs := imx8mm-verdin-wifi-dev.dtb \
	imx8mm-verdin-dsi-to-lvds-panel-cap-touch-10inch.dtbo
imx8mm-verdin-wifi-dev-nau8822-btl-dtbs := imx8mm-verdin-wifi-dev.dtb imx8mm-verdin-dev-nau8822-btl.dtbo
imx8mm-verdin-wifi-dev-panel-cap-touch-7inch-dsi-dtbs := imx8mm-verdin-wifi-dev.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:221`

Tags: `DTBO_BUILD`

```make
	imx8mm-verdin-panel-cap-touch-10inch-dsi.dtbo
imx8mm-verdin-wifi-dev-dsi-to-hdmi-dtbs := imx8mm-verdin-wifi-dev.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-wifi-dev-dsi-to-lvds-panel-cap-touch-10inch-dtbs := imx8mm-verdin-wifi-dev.dtb \
	imx8mm-verdin-dsi-to-lvds-panel-cap-touch-10inch.dtbo
imx8mm-verdin-wifi-dev-nau8822-btl-dtbs := imx8mm-verdin-wifi-dev.dtb imx8mm-verdin-dev-nau8822-btl.dtbo
imx8mm-verdin-wifi-dev-panel-cap-touch-7inch-dsi-dtbs := imx8mm-verdin-wifi-dev.dtb \
	imx8mm-verdin-panel-cap-touch-7inch-dsi.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:222`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mm-verdin-wifi-dev-dsi-to-hdmi-dtbs := imx8mm-verdin-wifi-dev.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
imx8mm-verdin-wifi-dev-dsi-to-lvds-panel-cap-touch-10inch-dtbs := imx8mm-verdin-wifi-dev.dtb \
	imx8mm-verdin-dsi-to-lvds-panel-cap-touch-10inch.dtbo
imx8mm-verdin-wifi-dev-nau8822-btl-dtbs := imx8mm-verdin-wifi-dev.dtb imx8mm-verdin-dev-nau8822-btl.dtbo
imx8mm-verdin-wifi-dev-panel-cap-touch-7inch-dsi-dtbs := imx8mm-verdin-wifi-dev.dtb \
	imx8mm-verdin-panel-cap-touch-7inch-dsi.dtbo
imx8mm-verdin-wifi-dev-uart4-mcu-dtbs := imx8mm-verdin-wifi-dev.dtb imx8mm-verdin-uart4-mcu.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:223`

Tags: `DTB_BUILD`

```make
imx8mm-verdin-wifi-dev-dsi-to-lvds-panel-cap-touch-10inch-dtbs := imx8mm-verdin-wifi-dev.dtb \
	imx8mm-verdin-dsi-to-lvds-panel-cap-touch-10inch.dtbo
imx8mm-verdin-wifi-dev-nau8822-btl-dtbs := imx8mm-verdin-wifi-dev.dtb imx8mm-verdin-dev-nau8822-btl.dtbo
imx8mm-verdin-wifi-dev-panel-cap-touch-7inch-dsi-dtbs := imx8mm-verdin-wifi-dev.dtb \
	imx8mm-verdin-panel-cap-touch-7inch-dsi.dtbo
imx8mm-verdin-wifi-dev-uart4-mcu-dtbs := imx8mm-verdin-wifi-dev.dtb imx8mm-verdin-uart4-mcu.dtbo
imx8mm-verdin-wifi-yavia-dsi-to-hdmi-dtbs := imx8mm-verdin-wifi-yavia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:224`

Tags: `DTBO_BUILD`

```make
	imx8mm-verdin-dsi-to-lvds-panel-cap-touch-10inch.dtbo
imx8mm-verdin-wifi-dev-nau8822-btl-dtbs := imx8mm-verdin-wifi-dev.dtb imx8mm-verdin-dev-nau8822-btl.dtbo
imx8mm-verdin-wifi-dev-panel-cap-touch-7inch-dsi-dtbs := imx8mm-verdin-wifi-dev.dtb \
	imx8mm-verdin-panel-cap-touch-7inch-dsi.dtbo
imx8mm-verdin-wifi-dev-uart4-mcu-dtbs := imx8mm-verdin-wifi-dev.dtb imx8mm-verdin-uart4-mcu.dtbo
imx8mm-verdin-wifi-yavia-dsi-to-hdmi-dtbs := imx8mm-verdin-wifi-yavia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:225`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mm-verdin-wifi-dev-nau8822-btl-dtbs := imx8mm-verdin-wifi-dev.dtb imx8mm-verdin-dev-nau8822-btl.dtbo
imx8mm-verdin-wifi-dev-panel-cap-touch-7inch-dsi-dtbs := imx8mm-verdin-wifi-dev.dtb \
	imx8mm-verdin-panel-cap-touch-7inch-dsi.dtbo
imx8mm-verdin-wifi-dev-uart4-mcu-dtbs := imx8mm-verdin-wifi-dev.dtb imx8mm-verdin-uart4-mcu.dtbo
imx8mm-verdin-wifi-yavia-dsi-to-hdmi-dtbs := imx8mm-verdin-wifi-yavia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo

imx8mm-tqma8mqml-mba8mx-lvds-g133han01-dtbs += imx8mm-tqma8mqml-mba8mx.dtb imx8mm-tqma8mqml-mba8mx-lvds-g133han01.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:226`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mm-verdin-wifi-dev-panel-cap-touch-7inch-dsi-dtbs := imx8mm-verdin-wifi-dev.dtb \
	imx8mm-verdin-panel-cap-touch-7inch-dsi.dtbo
imx8mm-verdin-wifi-dev-uart4-mcu-dtbs := imx8mm-verdin-wifi-dev.dtb imx8mm-verdin-uart4-mcu.dtbo
imx8mm-verdin-wifi-yavia-dsi-to-hdmi-dtbs := imx8mm-verdin-wifi-yavia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo

imx8mm-tqma8mqml-mba8mx-lvds-g133han01-dtbs += imx8mm-tqma8mqml-mba8mx.dtb imx8mm-tqma8mqml-mba8mx-lvds-g133han01.dtbo
imx8mm-tqma8mqml-mba8mx-lvds-tm070jvhg33-dtbs += imx8mm-tqma8mqml-mba8mx.dtb imx8mm-tqma8mqml-mba8mx-lvds-tm070jvhg33.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:228`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mm-verdin-wifi-dev-uart4-mcu-dtbs := imx8mm-verdin-wifi-dev.dtb imx8mm-verdin-uart4-mcu.dtbo
imx8mm-verdin-wifi-yavia-dsi-to-hdmi-dtbs := imx8mm-verdin-wifi-yavia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo

imx8mm-tqma8mqml-mba8mx-lvds-g133han01-dtbs += imx8mm-tqma8mqml-mba8mx.dtb imx8mm-tqma8mqml-mba8mx-lvds-g133han01.dtbo
imx8mm-tqma8mqml-mba8mx-lvds-tm070jvhg33-dtbs += imx8mm-tqma8mqml-mba8mx.dtb imx8mm-tqma8mqml-mba8mx-lvds-tm070jvhg33.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-tqma8mqml-mba8mx-lvds-g133han01.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-tqma8mqml-mba8mx-lvds-tm070jvhg33.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:229`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mm-verdin-wifi-yavia-dsi-to-hdmi-dtbs := imx8mm-verdin-wifi-yavia.dtb imx8mm-verdin-dsi-to-hdmi.dtbo

imx8mm-tqma8mqml-mba8mx-lvds-g133han01-dtbs += imx8mm-tqma8mqml-mba8mx.dtb imx8mm-tqma8mqml-mba8mx-lvds-g133han01.dtbo
imx8mm-tqma8mqml-mba8mx-lvds-tm070jvhg33-dtbs += imx8mm-tqma8mqml-mba8mx.dtb imx8mm-tqma8mqml-mba8mx-lvds-tm070jvhg33.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mm-tqma8mqml-mba8mx-lvds-g133han01.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-tqma8mqml-mba8mx-lvds-tm070jvhg33.dtb

```

### `arch/arm64/boot/dts/freescale/Makefile:248`

Tags: `DTB_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mn-var-som-symphony-legacy.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mn-venice-gw7902.dtb

imx8mn-vhip4-evalboard-v1-overlay-ksz8794-dtbs := imx8mn-vhip4-evalboard-v1.dtb \
						  imx8mn-vhip4-evalboard-v1-overlay-ksz8794.dtbo
imx8mn-vhip4-evalboard-v1-overlay-ksz9031-dtbs := imx8mn-vhip4-evalboard-v1.dtb \
						  imx8mn-vhip4-evalboard-v1-overlay-ksz9031.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:249`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mn-venice-gw7902.dtb

imx8mn-vhip4-evalboard-v1-overlay-ksz8794-dtbs := imx8mn-vhip4-evalboard-v1.dtb \
						  imx8mn-vhip4-evalboard-v1-overlay-ksz8794.dtbo
imx8mn-vhip4-evalboard-v1-overlay-ksz9031-dtbs := imx8mn-vhip4-evalboard-v1.dtb \
						  imx8mn-vhip4-evalboard-v1-overlay-ksz9031.dtbo
imx8mn-vhip4-evalboard-v2-overlay-adin1300-dtbs := imx8mn-vhip4-evalboard-v2.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:250`

Tags: `DTB_BUILD`

```make

imx8mn-vhip4-evalboard-v1-overlay-ksz8794-dtbs := imx8mn-vhip4-evalboard-v1.dtb \
						  imx8mn-vhip4-evalboard-v1-overlay-ksz8794.dtbo
imx8mn-vhip4-evalboard-v1-overlay-ksz9031-dtbs := imx8mn-vhip4-evalboard-v1.dtb \
						  imx8mn-vhip4-evalboard-v1-overlay-ksz9031.dtbo
imx8mn-vhip4-evalboard-v2-overlay-adin1300-dtbs := imx8mn-vhip4-evalboard-v2.dtb \
						   imx8mn-vhip4-evalboard-v2-overlay-adin1300.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:251`

Tags: `DTBO_BUILD`

```make
imx8mn-vhip4-evalboard-v1-overlay-ksz8794-dtbs := imx8mn-vhip4-evalboard-v1.dtb \
						  imx8mn-vhip4-evalboard-v1-overlay-ksz8794.dtbo
imx8mn-vhip4-evalboard-v1-overlay-ksz9031-dtbs := imx8mn-vhip4-evalboard-v1.dtb \
						  imx8mn-vhip4-evalboard-v1-overlay-ksz9031.dtbo
imx8mn-vhip4-evalboard-v2-overlay-adin1300-dtbs := imx8mn-vhip4-evalboard-v2.dtb \
						   imx8mn-vhip4-evalboard-v2-overlay-adin1300.dtbo
imx8mn-vhip4-evalboard-v2-overlay-ksz8794-dtbs := imx8mn-vhip4-evalboard-v2.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:252`

Tags: `DTB_BUILD`

```make
						  imx8mn-vhip4-evalboard-v1-overlay-ksz8794.dtbo
imx8mn-vhip4-evalboard-v1-overlay-ksz9031-dtbs := imx8mn-vhip4-evalboard-v1.dtb \
						  imx8mn-vhip4-evalboard-v1-overlay-ksz9031.dtbo
imx8mn-vhip4-evalboard-v2-overlay-adin1300-dtbs := imx8mn-vhip4-evalboard-v2.dtb \
						   imx8mn-vhip4-evalboard-v2-overlay-adin1300.dtbo
imx8mn-vhip4-evalboard-v2-overlay-ksz8794-dtbs := imx8mn-vhip4-evalboard-v2.dtb \
						  imx8mn-vhip4-evalboard-v2-overlay-ksz8794.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:253`

Tags: `DTBO_BUILD`

```make
imx8mn-vhip4-evalboard-v1-overlay-ksz9031-dtbs := imx8mn-vhip4-evalboard-v1.dtb \
						  imx8mn-vhip4-evalboard-v1-overlay-ksz9031.dtbo
imx8mn-vhip4-evalboard-v2-overlay-adin1300-dtbs := imx8mn-vhip4-evalboard-v2.dtb \
						   imx8mn-vhip4-evalboard-v2-overlay-adin1300.dtbo
imx8mn-vhip4-evalboard-v2-overlay-ksz8794-dtbs := imx8mn-vhip4-evalboard-v2.dtb \
						  imx8mn-vhip4-evalboard-v2-overlay-ksz8794.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mn-vhip4-evalboard-v1.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:254`

Tags: `DTB_BUILD`

```make
						  imx8mn-vhip4-evalboard-v1-overlay-ksz9031.dtbo
imx8mn-vhip4-evalboard-v2-overlay-adin1300-dtbs := imx8mn-vhip4-evalboard-v2.dtb \
						   imx8mn-vhip4-evalboard-v2-overlay-adin1300.dtbo
imx8mn-vhip4-evalboard-v2-overlay-ksz8794-dtbs := imx8mn-vhip4-evalboard-v2.dtb \
						  imx8mn-vhip4-evalboard-v2-overlay-ksz8794.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mn-vhip4-evalboard-v1.dtb \
			  imx8mn-vhip4-evalboard-v1-overlay-ksz8794.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:255`

Tags: `DTBO_BUILD`

```make
imx8mn-vhip4-evalboard-v2-overlay-adin1300-dtbs := imx8mn-vhip4-evalboard-v2.dtb \
						   imx8mn-vhip4-evalboard-v2-overlay-adin1300.dtbo
imx8mn-vhip4-evalboard-v2-overlay-ksz8794-dtbs := imx8mn-vhip4-evalboard-v2.dtb \
						  imx8mn-vhip4-evalboard-v2-overlay-ksz8794.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mn-vhip4-evalboard-v1.dtb \
			  imx8mn-vhip4-evalboard-v1-overlay-ksz8794.dtb \
			  imx8mn-vhip4-evalboard-v1-overlay-ksz8794.dtbo \
```

### `arch/arm64/boot/dts/freescale/Makefile:258`

Tags: `DTBO_BUILD`

```make
						  imx8mn-vhip4-evalboard-v2-overlay-ksz8794.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mn-vhip4-evalboard-v1.dtb \
			  imx8mn-vhip4-evalboard-v1-overlay-ksz8794.dtb \
			  imx8mn-vhip4-evalboard-v1-overlay-ksz8794.dtbo \
			  imx8mn-vhip4-evalboard-v1-overlay-ksz9031.dtb \
			  imx8mn-vhip4-evalboard-v1-overlay-ksz9031.dtbo \
			  imx8mn-vhip4-evalboard-v2.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:260`

Tags: `DTBO_BUILD`

```make
			  imx8mn-vhip4-evalboard-v1-overlay-ksz8794.dtb \
			  imx8mn-vhip4-evalboard-v1-overlay-ksz8794.dtbo \
			  imx8mn-vhip4-evalboard-v1-overlay-ksz9031.dtb \
			  imx8mn-vhip4-evalboard-v1-overlay-ksz9031.dtbo \
			  imx8mn-vhip4-evalboard-v2.dtb \
			  imx8mn-vhip4-evalboard-v2-overlay-adin1300.dtb \
			  imx8mn-vhip4-evalboard-v2-overlay-adin1300.dtbo \
```

### `arch/arm64/boot/dts/freescale/Makefile:263`

Tags: `DTBO_BUILD`

```make
			  imx8mn-vhip4-evalboard-v1-overlay-ksz9031.dtbo \
			  imx8mn-vhip4-evalboard-v2.dtb \
			  imx8mn-vhip4-evalboard-v2-overlay-adin1300.dtb \
			  imx8mn-vhip4-evalboard-v2-overlay-adin1300.dtbo \
			  imx8mn-vhip4-evalboard-v2-overlay-ksz8794.dtb \
			  imx8mn-vhip4-evalboard-v2-overlay-ksz8794.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:265`

Tags: `DTBO_BUILD`

```make
			  imx8mn-vhip4-evalboard-v2-overlay-adin1300.dtb \
			  imx8mn-vhip4-evalboard-v2-overlay-adin1300.dtbo \
			  imx8mn-vhip4-evalboard-v2-overlay-ksz8794.dtb \
			  imx8mn-vhip4-evalboard-v2-overlay-ksz8794.dtbo

imx8mn-tqma8mqnl-mba8mx-lvds-g133han01-dtbs += imx8mn-tqma8mqnl-mba8mx.dtb imx8mm-tqma8mqml-mba8mx-lvds-g133han01.dtbo
imx8mn-tqma8mqnl-mba8mx-lvds-tm070jvhg33-dtbs += imx8mn-tqma8mqnl-mba8mx.dtb imx8mn-tqma8mqnl-mba8mx-lvds-tm070jvhg33.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:267`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
			  imx8mn-vhip4-evalboard-v2-overlay-ksz8794.dtb \
			  imx8mn-vhip4-evalboard-v2-overlay-ksz8794.dtbo

imx8mn-tqma8mqnl-mba8mx-lvds-g133han01-dtbs += imx8mn-tqma8mqnl-mba8mx.dtb imx8mm-tqma8mqml-mba8mx-lvds-g133han01.dtbo
imx8mn-tqma8mqnl-mba8mx-lvds-tm070jvhg33-dtbs += imx8mn-tqma8mqnl-mba8mx.dtb imx8mn-tqma8mqnl-mba8mx-lvds-tm070jvhg33.dtbo
imx8mn-tqma8mqnl-mba8mx-usbotg-dtbs += imx8mn-tqma8mqnl-mba8mx.dtb imx8mn-tqma8mqnl-mba8mx-usbotg.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mn-tqma8mqnl-mba8mx-lvds-g133han01.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:268`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
			  imx8mn-vhip4-evalboard-v2-overlay-ksz8794.dtbo

imx8mn-tqma8mqnl-mba8mx-lvds-g133han01-dtbs += imx8mn-tqma8mqnl-mba8mx.dtb imx8mm-tqma8mqml-mba8mx-lvds-g133han01.dtbo
imx8mn-tqma8mqnl-mba8mx-lvds-tm070jvhg33-dtbs += imx8mn-tqma8mqnl-mba8mx.dtb imx8mn-tqma8mqnl-mba8mx-lvds-tm070jvhg33.dtbo
imx8mn-tqma8mqnl-mba8mx-usbotg-dtbs += imx8mn-tqma8mqnl-mba8mx.dtb imx8mn-tqma8mqnl-mba8mx-usbotg.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mn-tqma8mqnl-mba8mx-lvds-g133han01.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mn-tqma8mqnl-mba8mx-lvds-tm070jvhg33.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:269`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

imx8mn-tqma8mqnl-mba8mx-lvds-g133han01-dtbs += imx8mn-tqma8mqnl-mba8mx.dtb imx8mm-tqma8mqml-mba8mx-lvds-g133han01.dtbo
imx8mn-tqma8mqnl-mba8mx-lvds-tm070jvhg33-dtbs += imx8mn-tqma8mqnl-mba8mx.dtb imx8mn-tqma8mqnl-mba8mx-lvds-tm070jvhg33.dtbo
imx8mn-tqma8mqnl-mba8mx-usbotg-dtbs += imx8mn-tqma8mqnl-mba8mx.dtb imx8mn-tqma8mqnl-mba8mx-usbotg.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mn-tqma8mqnl-mba8mx-lvds-g133han01.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mn-tqma8mqnl-mba8mx-lvds-tm070jvhg33.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mn-tqma8mqnl-mba8mx-usbotg.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:277`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-ab2.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-aristainetos3-adpismarc.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-aristainetos3-helios.dtb
imx8mp-aristainetos3-helios-lvds-dtbs += imx8mp-aristainetos3-helios.dtb imx8mp-aristainetos3-helios-lvds.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-aristainetos3-helios-lvds.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-aristainetos3-proton2s.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-beacon-kit.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:288`

Tags: `DTB_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-debix-som-a-bmb-08.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-dhcom-drc02.dtb

imx8mp-dhcom-pdk2-overlay-505-200-x12-ch101olhlwh-dtbs := \
	imx8mp-dhcom-pdk2.dtb \
	imx8mp-dhcom-pdk2-overlay-505-200-x12-ch101olhlwh.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:290`

Tags: `DTBO_BUILD`

```make

imx8mp-dhcom-pdk2-overlay-505-200-x12-ch101olhlwh-dtbs := \
	imx8mp-dhcom-pdk2.dtb \
	imx8mp-dhcom-pdk2-overlay-505-200-x12-ch101olhlwh.dtbo

imx8mp-dhcom-pdk2-overlay-531-100-x21-dtbs := \
	imx8mp-dhcom-pdk2.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:292`

Tags: `DTB_BUILD`

```make
	imx8mp-dhcom-pdk2.dtb \
	imx8mp-dhcom-pdk2-overlay-505-200-x12-ch101olhlwh.dtbo

imx8mp-dhcom-pdk2-overlay-531-100-x21-dtbs := \
	imx8mp-dhcom-pdk2.dtb \
	imx8mp-dhcom-pdk2-overlay-531-100-x21.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:294`

Tags: `DTBO_BUILD`

```make

imx8mp-dhcom-pdk2-overlay-531-100-x21-dtbs := \
	imx8mp-dhcom-pdk2.dtb \
	imx8mp-dhcom-pdk2-overlay-531-100-x21.dtbo

imx8mp-dhcom-pdk2-overlay-531-100-x22-dtbs := \
	imx8mp-dhcom-pdk2.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:296`

Tags: `DTB_BUILD`

```make
	imx8mp-dhcom-pdk2.dtb \
	imx8mp-dhcom-pdk2-overlay-531-100-x21.dtbo

imx8mp-dhcom-pdk2-overlay-531-100-x22-dtbs := \
	imx8mp-dhcom-pdk2.dtb \
	imx8mp-dhcom-pdk2-overlay-531-100-x22.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:298`

Tags: `DTBO_BUILD`

```make

imx8mp-dhcom-pdk2-overlay-531-100-x22-dtbs := \
	imx8mp-dhcom-pdk2.dtb \
	imx8mp-dhcom-pdk2-overlay-531-100-x22.dtbo

imx8mp-dhcom-pdk2-overlay-560-300-x12-dtbs := \
	imx8mp-dhcom-pdk2.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:300`

Tags: `DTB_BUILD`

```make
	imx8mp-dhcom-pdk2.dtb \
	imx8mp-dhcom-pdk2-overlay-531-100-x22.dtbo

imx8mp-dhcom-pdk2-overlay-560-300-x12-dtbs := \
	imx8mp-dhcom-pdk2.dtb \
	imx8mp-dhcom-pdk2-overlay-560-300-x12.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:302`

Tags: `DTBO_BUILD`

```make

imx8mp-dhcom-pdk2-overlay-560-300-x12-dtbs := \
	imx8mp-dhcom-pdk2.dtb \
	imx8mp-dhcom-pdk2-overlay-560-300-x12.dtbo

imx8mp-dhcom-pdk2-overlay-eth1xfast-dtbs := \
	imx8mp-dhcom-pdk2.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:304`

Tags: `DTB_BUILD`

```make
	imx8mp-dhcom-pdk2.dtb \
	imx8mp-dhcom-pdk2-overlay-560-300-x12.dtbo

imx8mp-dhcom-pdk2-overlay-eth1xfast-dtbs := \
	imx8mp-dhcom-pdk2.dtb \
	imx8mp-dhcom-som-overlay-eth1xfast.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:306`

Tags: `DTBO_BUILD`

```make

imx8mp-dhcom-pdk2-overlay-eth1xfast-dtbs := \
	imx8mp-dhcom-pdk2.dtb \
	imx8mp-dhcom-som-overlay-eth1xfast.dtbo

imx8mp-dhcom-pdk2-overlay-eth2xfast-dtbs := \
	imx8mp-dhcom-pdk2.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:308`

Tags: `DTB_BUILD`

```make
	imx8mp-dhcom-pdk2.dtb \
	imx8mp-dhcom-som-overlay-eth1xfast.dtbo

imx8mp-dhcom-pdk2-overlay-eth2xfast-dtbs := \
	imx8mp-dhcom-pdk2.dtb \
	imx8mp-dhcom-som-overlay-eth2xfast.dtbo \
	imx8mp-dhcom-pdk-overlay-eth2xfast.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:310`

Tags: `DTBO_BUILD`

```make

imx8mp-dhcom-pdk2-overlay-eth2xfast-dtbs := \
	imx8mp-dhcom-pdk2.dtb \
	imx8mp-dhcom-som-overlay-eth2xfast.dtbo \
	imx8mp-dhcom-pdk-overlay-eth2xfast.dtbo

imx8mp-dhcom-pdk3-overlay-505-200-x36-ch101olhlwh-dtbs := \
```

### `arch/arm64/boot/dts/freescale/Makefile:311`

Tags: `DTBO_BUILD`

```make
imx8mp-dhcom-pdk2-overlay-eth2xfast-dtbs := \
	imx8mp-dhcom-pdk2.dtb \
	imx8mp-dhcom-som-overlay-eth2xfast.dtbo \
	imx8mp-dhcom-pdk-overlay-eth2xfast.dtbo

imx8mp-dhcom-pdk3-overlay-505-200-x36-ch101olhlwh-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:313`

Tags: `DTB_BUILD`

```make
	imx8mp-dhcom-som-overlay-eth2xfast.dtbo \
	imx8mp-dhcom-pdk-overlay-eth2xfast.dtbo

imx8mp-dhcom-pdk3-overlay-505-200-x36-ch101olhlwh-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-505-200-x36-ch101olhlwh.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:315`

Tags: `DTBO_BUILD`

```make

imx8mp-dhcom-pdk3-overlay-505-200-x36-ch101olhlwh-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-505-200-x36-ch101olhlwh.dtbo

imx8mp-dhcom-pdk3-overlay-531-100-x40-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:317`

Tags: `DTB_BUILD`

```make
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-505-200-x36-ch101olhlwh.dtbo

imx8mp-dhcom-pdk3-overlay-531-100-x40-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-531-100-x40.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:319`

Tags: `DTBO_BUILD`

```make

imx8mp-dhcom-pdk3-overlay-531-100-x40-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-531-100-x40.dtbo

imx8mp-dhcom-pdk3-overlay-531-100-x41-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:321`

Tags: `DTB_BUILD`

```make
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-531-100-x40.dtbo

imx8mp-dhcom-pdk3-overlay-531-100-x41-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-531-100-x41.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:323`

Tags: `DTBO_BUILD`

```make

imx8mp-dhcom-pdk3-overlay-531-100-x41-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-531-100-x41.dtbo

imx8mp-dhcom-pdk3-overlay-560-300-x36-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:325`

Tags: `DTB_BUILD`

```make
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-531-100-x41.dtbo

imx8mp-dhcom-pdk3-overlay-560-300-x36-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-560-300-x36.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:327`

Tags: `DTBO_BUILD`

```make

imx8mp-dhcom-pdk3-overlay-560-300-x36-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-560-300-x36.dtbo

imx8mp-dhcom-pdk3-overlay-732-100-x36-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:329`

Tags: `DTB_BUILD`

```make
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-560-300-x36.dtbo

imx8mp-dhcom-pdk3-overlay-732-100-x36-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-732-100-x36.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:331`

Tags: `DTBO_BUILD`

```make

imx8mp-dhcom-pdk3-overlay-732-100-x36-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-732-100-x36.dtbo

imx8mp-dhcom-pdk3-overlay-ea-murata-2ae-x20-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:333`

Tags: `DTB_BUILD`

```make
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-732-100-x36.dtbo

imx8mp-dhcom-pdk3-overlay-ea-murata-2ae-x20-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-ea-murata-2ae-x20.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:335`

Tags: `DTBO_BUILD`

```make

imx8mp-dhcom-pdk3-overlay-ea-murata-2ae-x20-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-ea-murata-2ae-x20.dtbo

imx8mp-dhcom-pdk3-overlay-eth1xfast-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:337`

Tags: `DTB_BUILD`

```make
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-ea-murata-2ae-x20.dtbo

imx8mp-dhcom-pdk3-overlay-eth1xfast-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-som-overlay-eth1xfast.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:339`

Tags: `DTBO_BUILD`

```make

imx8mp-dhcom-pdk3-overlay-eth1xfast-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-som-overlay-eth1xfast.dtbo

imx8mp-dhcom-pdk3-overlay-eth2xfast-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:341`

Tags: `DTB_BUILD`

```make
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-som-overlay-eth1xfast.dtbo

imx8mp-dhcom-pdk3-overlay-eth2xfast-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-som-overlay-eth2xfast.dtbo \
	imx8mp-dhcom-pdk-overlay-eth2xfast.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:343`

Tags: `DTBO_BUILD`

```make

imx8mp-dhcom-pdk3-overlay-eth2xfast-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-som-overlay-eth2xfast.dtbo \
	imx8mp-dhcom-pdk-overlay-eth2xfast.dtbo

imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x29-dtbs := \
```

### `arch/arm64/boot/dts/freescale/Makefile:344`

Tags: `DTBO_BUILD`

```make
imx8mp-dhcom-pdk3-overlay-eth2xfast-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-som-overlay-eth2xfast.dtbo \
	imx8mp-dhcom-pdk-overlay-eth2xfast.dtbo

imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x29-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:346`

Tags: `DTB_BUILD`

```make
	imx8mp-dhcom-som-overlay-eth2xfast.dtbo \
	imx8mp-dhcom-pdk-overlay-eth2xfast.dtbo

imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x29-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x29.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:348`

Tags: `DTBO_BUILD`

```make

imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x29-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x29.dtbo

imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x31-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:350`

Tags: `DTB_BUILD`

```make
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x29.dtbo

imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x31-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x31.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:352`

Tags: `DTBO_BUILD`

```make

imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x31-dtbs := \
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x31.dtbo

dtb-$(CONFIG_ARCH_MXC) += imx8mp-dhcom-som-overlay-eth1xfast.dtbo \
			  imx8mp-dhcom-som-overlay-eth2xfast.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:354`

Tags: `DTBO_BUILD`

```make
	imx8mp-dhcom-pdk3.dtb \
	imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x31.dtbo

dtb-$(CONFIG_ARCH_MXC) += imx8mp-dhcom-som-overlay-eth1xfast.dtbo \
			  imx8mp-dhcom-som-overlay-eth2xfast.dtbo

dtb-$(CONFIG_ARCH_MXC) += imx8mp-dhcom-pdk-overlay-eth2xfast.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:355`

Tags: `DTBO_BUILD`

```make
	imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x31.dtbo

dtb-$(CONFIG_ARCH_MXC) += imx8mp-dhcom-som-overlay-eth1xfast.dtbo \
			  imx8mp-dhcom-som-overlay-eth2xfast.dtbo

dtb-$(CONFIG_ARCH_MXC) += imx8mp-dhcom-pdk-overlay-eth2xfast.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:357`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-dhcom-som-overlay-eth1xfast.dtbo \
			  imx8mp-dhcom-som-overlay-eth2xfast.dtbo

dtb-$(CONFIG_ARCH_MXC) += imx8mp-dhcom-pdk-overlay-eth2xfast.dtbo

dtb-$(CONFIG_ARCH_MXC) += imx8mp-dhcom-pdk2.dtb \
			  imx8mp-dhcom-pdk2-overlay-505-200-x12-ch101olhlwh.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:361`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_MXC) += imx8mp-dhcom-pdk2.dtb \
			  imx8mp-dhcom-pdk2-overlay-505-200-x12-ch101olhlwh.dtb \
			  imx8mp-dhcom-pdk2-overlay-505-200-x12-ch101olhlwh.dtbo \
			  imx8mp-dhcom-pdk2-overlay-531-100-x21.dtb \
			  imx8mp-dhcom-pdk2-overlay-531-100-x21.dtbo \
			  imx8mp-dhcom-pdk2-overlay-531-100-x22.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:363`

Tags: `DTBO_BUILD`

```make
			  imx8mp-dhcom-pdk2-overlay-505-200-x12-ch101olhlwh.dtb \
			  imx8mp-dhcom-pdk2-overlay-505-200-x12-ch101olhlwh.dtbo \
			  imx8mp-dhcom-pdk2-overlay-531-100-x21.dtb \
			  imx8mp-dhcom-pdk2-overlay-531-100-x21.dtbo \
			  imx8mp-dhcom-pdk2-overlay-531-100-x22.dtb \
			  imx8mp-dhcom-pdk2-overlay-531-100-x22.dtbo \
			  imx8mp-dhcom-pdk2-overlay-560-300-x12.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:365`

Tags: `DTBO_BUILD`

```make
			  imx8mp-dhcom-pdk2-overlay-531-100-x21.dtb \
			  imx8mp-dhcom-pdk2-overlay-531-100-x21.dtbo \
			  imx8mp-dhcom-pdk2-overlay-531-100-x22.dtb \
			  imx8mp-dhcom-pdk2-overlay-531-100-x22.dtbo \
			  imx8mp-dhcom-pdk2-overlay-560-300-x12.dtb \
			  imx8mp-dhcom-pdk2-overlay-560-300-x12.dtbo \
			  imx8mp-dhcom-pdk2-overlay-eth1xfast.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:367`

Tags: `DTBO_BUILD`

```make
			  imx8mp-dhcom-pdk2-overlay-531-100-x22.dtb \
			  imx8mp-dhcom-pdk2-overlay-531-100-x22.dtbo \
			  imx8mp-dhcom-pdk2-overlay-560-300-x12.dtb \
			  imx8mp-dhcom-pdk2-overlay-560-300-x12.dtbo \
			  imx8mp-dhcom-pdk2-overlay-eth1xfast.dtb \
			  imx8mp-dhcom-pdk2-overlay-eth2xfast.dtb

```

### `arch/arm64/boot/dts/freescale/Makefile:373`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_MXC) += imx8mp-dhcom-pdk3.dtb \
			  imx8mp-dhcom-pdk3-overlay-505-200-x36-ch101olhlwh.dtb \
			  imx8mp-dhcom-pdk3-overlay-505-200-x36-ch101olhlwh.dtbo \
			  imx8mp-dhcom-pdk3-overlay-531-100-x40.dtb \
			  imx8mp-dhcom-pdk3-overlay-531-100-x40.dtbo \
			  imx8mp-dhcom-pdk3-overlay-531-100-x41.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:375`

Tags: `DTBO_BUILD`

```make
			  imx8mp-dhcom-pdk3-overlay-505-200-x36-ch101olhlwh.dtb \
			  imx8mp-dhcom-pdk3-overlay-505-200-x36-ch101olhlwh.dtbo \
			  imx8mp-dhcom-pdk3-overlay-531-100-x40.dtb \
			  imx8mp-dhcom-pdk3-overlay-531-100-x40.dtbo \
			  imx8mp-dhcom-pdk3-overlay-531-100-x41.dtb \
			  imx8mp-dhcom-pdk3-overlay-531-100-x41.dtbo \
			  imx8mp-dhcom-pdk3-overlay-560-300-x36.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:377`

Tags: `DTBO_BUILD`

```make
			  imx8mp-dhcom-pdk3-overlay-531-100-x40.dtb \
			  imx8mp-dhcom-pdk3-overlay-531-100-x40.dtbo \
			  imx8mp-dhcom-pdk3-overlay-531-100-x41.dtb \
			  imx8mp-dhcom-pdk3-overlay-531-100-x41.dtbo \
			  imx8mp-dhcom-pdk3-overlay-560-300-x36.dtb \
			  imx8mp-dhcom-pdk3-overlay-560-300-x36.dtbo \
			  imx8mp-dhcom-pdk3-overlay-732-100-x36.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:379`

Tags: `DTBO_BUILD`

```make
			  imx8mp-dhcom-pdk3-overlay-531-100-x41.dtb \
			  imx8mp-dhcom-pdk3-overlay-531-100-x41.dtbo \
			  imx8mp-dhcom-pdk3-overlay-560-300-x36.dtb \
			  imx8mp-dhcom-pdk3-overlay-560-300-x36.dtbo \
			  imx8mp-dhcom-pdk3-overlay-732-100-x36.dtb \
			  imx8mp-dhcom-pdk3-overlay-732-100-x36.dtbo \
			  imx8mp-dhcom-pdk3-overlay-ea-murata-2ae-x20.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:381`

Tags: `DTBO_BUILD`

```make
			  imx8mp-dhcom-pdk3-overlay-560-300-x36.dtb \
			  imx8mp-dhcom-pdk3-overlay-560-300-x36.dtbo \
			  imx8mp-dhcom-pdk3-overlay-732-100-x36.dtb \
			  imx8mp-dhcom-pdk3-overlay-732-100-x36.dtbo \
			  imx8mp-dhcom-pdk3-overlay-ea-murata-2ae-x20.dtb \
			  imx8mp-dhcom-pdk3-overlay-ea-murata-2ae-x20.dtbo \
			  imx8mp-dhcom-pdk3-overlay-eth1xfast.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:383`

Tags: `DTBO_BUILD`

```make
			  imx8mp-dhcom-pdk3-overlay-732-100-x36.dtb \
			  imx8mp-dhcom-pdk3-overlay-732-100-x36.dtbo \
			  imx8mp-dhcom-pdk3-overlay-ea-murata-2ae-x20.dtb \
			  imx8mp-dhcom-pdk3-overlay-ea-murata-2ae-x20.dtbo \
			  imx8mp-dhcom-pdk3-overlay-eth1xfast.dtb \
			  imx8mp-dhcom-pdk3-overlay-eth2xfast.dtb \
			  imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x29.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:387`

Tags: `DTBO_BUILD`

```make
			  imx8mp-dhcom-pdk3-overlay-eth1xfast.dtb \
			  imx8mp-dhcom-pdk3-overlay-eth2xfast.dtb \
			  imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x29.dtb \
			  imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x29.dtbo \
			  imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x31.dtb \
			  imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x31.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:389`

Tags: `DTBO_BUILD`

```make
			  imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x29.dtb \
			  imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x29.dtbo \
			  imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x31.dtb \
			  imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x31.dtbo

imx8mp-dhcom-picoitx-overlay-626-100-x2-ch101olhlwh-dtbs := \
	imx8mp-dhcom-picoitx.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:391`

Tags: `DTB_BUILD`

```make
			  imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x31.dtb \
			  imx8mp-dhcom-pdk3-overlay-nxp-spf-29853-c1-ov5640-x31.dtbo

imx8mp-dhcom-picoitx-overlay-626-100-x2-ch101olhlwh-dtbs := \
	imx8mp-dhcom-picoitx.dtb \
	imx8mp-dhcom-picoitx-overlay-626-100-x2-ch101olhlwh.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:393`

Tags: `DTBO_BUILD`

```make

imx8mp-dhcom-picoitx-overlay-626-100-x2-ch101olhlwh-dtbs := \
	imx8mp-dhcom-picoitx.dtb \
	imx8mp-dhcom-picoitx-overlay-626-100-x2-ch101olhlwh.dtbo

dtb-$(CONFIG_ARCH_MXC) += imx8mp-dhcom-picoitx.dtb \
			  imx8mp-dhcom-picoitx-overlay-626-100-x2-ch101olhlwh.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:397`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_MXC) += imx8mp-dhcom-picoitx.dtb \
			  imx8mp-dhcom-picoitx-overlay-626-100-x2-ch101olhlwh.dtb \
			  imx8mp-dhcom-picoitx-overlay-626-100-x2-ch101olhlwh.dtbo

dtb-$(CONFIG_ARCH_MXC) += imx8mp-edm-g-wb.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-evk.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:402`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-edm-g-wb.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-evk.dtb

imx8mp-evk-flexcan2-dtbs += imx8mp-evk.dtb imx8mp-evk-flexcan2.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-evk-flexcan2.dtb

dtb-$(CONFIG_ARCH_MXC) += imx8mp-frdm.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:408`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-frdm.dtb
DTC_FLAGS_imx8mp-hummingboard-iiot := -@
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-panel-dsi-WJ70N3TYJHMNG0.dtbo
imx8mp-hummingboard-iiot-panel-dsi-WJ70N3TYJHMNG0-dtbs += imx8mp-hummingboard-iiot.dtb imx8mp-hummingboard-iiot-panel-dsi-WJ70N3TYJHMNG0.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-panel-dsi-WJ70N3TYJHMNG0.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-panel-lvds-WF70A8SYJHLNGA.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:409`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
DTC_FLAGS_imx8mp-hummingboard-iiot := -@
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-panel-dsi-WJ70N3TYJHMNG0.dtbo
imx8mp-hummingboard-iiot-panel-dsi-WJ70N3TYJHMNG0-dtbs += imx8mp-hummingboard-iiot.dtb imx8mp-hummingboard-iiot-panel-dsi-WJ70N3TYJHMNG0.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-panel-dsi-WJ70N3TYJHMNG0.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-panel-lvds-WF70A8SYJHLNGA.dtbo
imx8mp-hummingboard-iiot-panel-lvds-WF70A8SYJHLNGA-dtbs += imx8mp-hummingboard-iiot.dtb imx8mp-hummingboard-iiot-panel-lvds-WF70A8SYJHLNGA.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:411`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-panel-dsi-WJ70N3TYJHMNG0.dtbo
imx8mp-hummingboard-iiot-panel-dsi-WJ70N3TYJHMNG0-dtbs += imx8mp-hummingboard-iiot.dtb imx8mp-hummingboard-iiot-panel-dsi-WJ70N3TYJHMNG0.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-panel-dsi-WJ70N3TYJHMNG0.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-panel-lvds-WF70A8SYJHLNGA.dtbo
imx8mp-hummingboard-iiot-panel-lvds-WF70A8SYJHLNGA-dtbs += imx8mp-hummingboard-iiot.dtb imx8mp-hummingboard-iiot-panel-lvds-WF70A8SYJHLNGA.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-panel-lvds-WF70A8SYJHLNGA.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-rs485-a.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:412`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mp-hummingboard-iiot-panel-dsi-WJ70N3TYJHMNG0-dtbs += imx8mp-hummingboard-iiot.dtb imx8mp-hummingboard-iiot-panel-dsi-WJ70N3TYJHMNG0.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-panel-dsi-WJ70N3TYJHMNG0.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-panel-lvds-WF70A8SYJHLNGA.dtbo
imx8mp-hummingboard-iiot-panel-lvds-WF70A8SYJHLNGA-dtbs += imx8mp-hummingboard-iiot.dtb imx8mp-hummingboard-iiot-panel-lvds-WF70A8SYJHLNGA.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-panel-lvds-WF70A8SYJHLNGA.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-rs485-a.dtbo
imx8mp-hummingboard-iiot-rs485-a-dtbs += imx8mp-hummingboard-iiot.dtb imx8mp-hummingboard-iiot-rs485-a.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:414`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-panel-lvds-WF70A8SYJHLNGA.dtbo
imx8mp-hummingboard-iiot-panel-lvds-WF70A8SYJHLNGA-dtbs += imx8mp-hummingboard-iiot.dtb imx8mp-hummingboard-iiot-panel-lvds-WF70A8SYJHLNGA.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-panel-lvds-WF70A8SYJHLNGA.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-rs485-a.dtbo
imx8mp-hummingboard-iiot-rs485-a-dtbs += imx8mp-hummingboard-iiot.dtb imx8mp-hummingboard-iiot-rs485-a.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-rs485-a.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-rs485-b.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:415`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mp-hummingboard-iiot-panel-lvds-WF70A8SYJHLNGA-dtbs += imx8mp-hummingboard-iiot.dtb imx8mp-hummingboard-iiot-panel-lvds-WF70A8SYJHLNGA.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-panel-lvds-WF70A8SYJHLNGA.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-rs485-a.dtbo
imx8mp-hummingboard-iiot-rs485-a-dtbs += imx8mp-hummingboard-iiot.dtb imx8mp-hummingboard-iiot-rs485-a.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-rs485-a.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-rs485-b.dtbo
imx8mp-hummingboard-iiot-rs485-b-dtbs += imx8mp-hummingboard-iiot.dtb imx8mp-hummingboard-iiot-rs485-b.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:417`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-rs485-a.dtbo
imx8mp-hummingboard-iiot-rs485-a-dtbs += imx8mp-hummingboard-iiot.dtb imx8mp-hummingboard-iiot-rs485-a.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-rs485-a.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-rs485-b.dtbo
imx8mp-hummingboard-iiot-rs485-b-dtbs += imx8mp-hummingboard-iiot.dtb imx8mp-hummingboard-iiot-rs485-b.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-rs485-b.dtb
DTC_FLAGS_imx8mp-hummingboard-mate := -@
```

### `arch/arm64/boot/dts/freescale/Makefile:418`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mp-hummingboard-iiot-rs485-a-dtbs += imx8mp-hummingboard-iiot.dtb imx8mp-hummingboard-iiot-rs485-a.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-rs485-a.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-rs485-b.dtbo
imx8mp-hummingboard-iiot-rs485-b-dtbs += imx8mp-hummingboard-iiot.dtb imx8mp-hummingboard-iiot-rs485-b.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-iiot-rs485-b.dtb
DTC_FLAGS_imx8mp-hummingboard-mate := -@
dtb-$(CONFIG_ARCH_MXC) += imx8mp-hummingboard-mate.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:432`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-iota2-lumpy.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-kontron-bl-osm-s.dtb

imx8mp-kontron-dl-dtbs += imx8mp-kontron-bl-osm-s.dtb imx8mp-kontron-dl.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-kontron-dl.dtb

dtb-$(CONFIG_ARCH_MXC) += imx8mp-kontron-smarc-eval-carrier.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:437`

Tags: `DTB_BUILD`

```make

dtb-$(CONFIG_ARCH_MXC) += imx8mp-kontron-smarc-eval-carrier.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-libra-rdk-fpsc.dtb
imx8mp-libra-rdk-fpsc-lvds-etml1010g3dra-dtbs += imx8mp-libra-rdk-fpsc.dtb \
	imx8mp-libra-rdk-fpsc-lvds-etml1010g3dra.dtbo
imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01-dtbs += imx8mp-libra-rdk-fpsc.dtb \
	imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:438`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-kontron-smarc-eval-carrier.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-libra-rdk-fpsc.dtb
imx8mp-libra-rdk-fpsc-lvds-etml1010g3dra-dtbs += imx8mp-libra-rdk-fpsc.dtb \
	imx8mp-libra-rdk-fpsc-lvds-etml1010g3dra.dtbo
imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01-dtbs += imx8mp-libra-rdk-fpsc.dtb \
	imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01.dtbo
imx8mp-libra-rdk-fpsc-lvds-peb-av-10-dtbs += imx8mp-libra-rdk-fpsc.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:439`

Tags: `DTB_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-libra-rdk-fpsc.dtb
imx8mp-libra-rdk-fpsc-lvds-etml1010g3dra-dtbs += imx8mp-libra-rdk-fpsc.dtb \
	imx8mp-libra-rdk-fpsc-lvds-etml1010g3dra.dtbo
imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01-dtbs += imx8mp-libra-rdk-fpsc.dtb \
	imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01.dtbo
imx8mp-libra-rdk-fpsc-lvds-peb-av-10-dtbs += imx8mp-libra-rdk-fpsc.dtb \
	imx8mp-libra-rdk-fpsc-lvds-peb-av-10.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:440`

Tags: `DTBO_BUILD`

```make
imx8mp-libra-rdk-fpsc-lvds-etml1010g3dra-dtbs += imx8mp-libra-rdk-fpsc.dtb \
	imx8mp-libra-rdk-fpsc-lvds-etml1010g3dra.dtbo
imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01-dtbs += imx8mp-libra-rdk-fpsc.dtb \
	imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01.dtbo
imx8mp-libra-rdk-fpsc-lvds-peb-av-10-dtbs += imx8mp-libra-rdk-fpsc.dtb \
	imx8mp-libra-rdk-fpsc-lvds-peb-av-10.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-libra-rdk-fpsc-lvds-etml1010g3dra.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:441`

Tags: `DTB_BUILD`

```make
	imx8mp-libra-rdk-fpsc-lvds-etml1010g3dra.dtbo
imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01-dtbs += imx8mp-libra-rdk-fpsc.dtb \
	imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01.dtbo
imx8mp-libra-rdk-fpsc-lvds-peb-av-10-dtbs += imx8mp-libra-rdk-fpsc.dtb \
	imx8mp-libra-rdk-fpsc-lvds-peb-av-10.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-libra-rdk-fpsc-lvds-etml1010g3dra.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:442`

Tags: `DTBO_BUILD`

```make
imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01-dtbs += imx8mp-libra-rdk-fpsc.dtb \
	imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01.dtbo
imx8mp-libra-rdk-fpsc-lvds-peb-av-10-dtbs += imx8mp-libra-rdk-fpsc.dtb \
	imx8mp-libra-rdk-fpsc-lvds-peb-av-10.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-libra-rdk-fpsc-lvds-etml1010g3dra.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-libra-rdk-fpsc-lvds-ph128800t006-zhc01.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-libra-rdk-fpsc-lvds-peb-av-10.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:451`

Tags: `DTB_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-nitrogen-enc-carrier-board.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-nitrogen-smarc-universal-board.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-phyboard-pollux-rdk.dtb
imx8mp-phyboard-pollux-etml1010g3dra-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-etml1010g3dra.dtbo
imx8mp-phyboard-pollux-peb-av-10-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-av-10.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:452`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-nitrogen-smarc-universal-board.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-phyboard-pollux-rdk.dtb
imx8mp-phyboard-pollux-etml1010g3dra-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-etml1010g3dra.dtbo
imx8mp-phyboard-pollux-peb-av-10-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-av-10.dtbo
imx8mp-phyboard-pollux-peb-av-10-etml1010g3dra-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:453`

Tags: `DTB_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-phyboard-pollux-rdk.dtb
imx8mp-phyboard-pollux-etml1010g3dra-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-etml1010g3dra.dtbo
imx8mp-phyboard-pollux-peb-av-10-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-av-10.dtbo
imx8mp-phyboard-pollux-peb-av-10-etml1010g3dra-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-av-10-etml1010g3dra.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:454`

Tags: `DTBO_BUILD`

```make
imx8mp-phyboard-pollux-etml1010g3dra-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-etml1010g3dra.dtbo
imx8mp-phyboard-pollux-peb-av-10-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-av-10.dtbo
imx8mp-phyboard-pollux-peb-av-10-etml1010g3dra-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-av-10-etml1010g3dra.dtbo
imx8mp-phyboard-pollux-peb-av-10-ph128800t006-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:455`

Tags: `DTB_BUILD`

```make
	imx8mp-phyboard-pollux-etml1010g3dra.dtbo
imx8mp-phyboard-pollux-peb-av-10-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-av-10.dtbo
imx8mp-phyboard-pollux-peb-av-10-etml1010g3dra-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-av-10-etml1010g3dra.dtbo
imx8mp-phyboard-pollux-peb-av-10-ph128800t006-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-av-10-ph128800t006.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:456`

Tags: `DTBO_BUILD`

```make
imx8mp-phyboard-pollux-peb-av-10-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-av-10.dtbo
imx8mp-phyboard-pollux-peb-av-10-etml1010g3dra-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-av-10-etml1010g3dra.dtbo
imx8mp-phyboard-pollux-peb-av-10-ph128800t006-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-av-10-ph128800t006.dtbo
imx8mp-phyboard-pollux-ph128800t006-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:457`

Tags: `DTB_BUILD`

```make
	imx8mp-phyboard-pollux-peb-av-10.dtbo
imx8mp-phyboard-pollux-peb-av-10-etml1010g3dra-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-av-10-etml1010g3dra.dtbo
imx8mp-phyboard-pollux-peb-av-10-ph128800t006-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-av-10-ph128800t006.dtbo
imx8mp-phyboard-pollux-ph128800t006-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-ph128800t006.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:458`

Tags: `DTBO_BUILD`

```make
imx8mp-phyboard-pollux-peb-av-10-etml1010g3dra-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-av-10-etml1010g3dra.dtbo
imx8mp-phyboard-pollux-peb-av-10-ph128800t006-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-av-10-ph128800t006.dtbo
imx8mp-phyboard-pollux-ph128800t006-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-ph128800t006.dtbo
imx8mp-phyboard-pollux-rdk-no-eth-dtbs += imx8mp-phyboard-pollux-rdk.dtb imx8mp-phycore-no-eth.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:459`

Tags: `DTB_BUILD`

```make
	imx8mp-phyboard-pollux-peb-av-10-etml1010g3dra.dtbo
imx8mp-phyboard-pollux-peb-av-10-ph128800t006-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-av-10-ph128800t006.dtbo
imx8mp-phyboard-pollux-ph128800t006-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-ph128800t006.dtbo
imx8mp-phyboard-pollux-rdk-no-eth-dtbs += imx8mp-phyboard-pollux-rdk.dtb imx8mp-phycore-no-eth.dtbo
imx8mp-phyboard-pollux-wlbt-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
```

### `arch/arm64/boot/dts/freescale/Makefile:460`

Tags: `DTBO_BUILD`

```make
imx8mp-phyboard-pollux-peb-av-10-ph128800t006-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-av-10-ph128800t006.dtbo
imx8mp-phyboard-pollux-ph128800t006-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-ph128800t006.dtbo
imx8mp-phyboard-pollux-rdk-no-eth-dtbs += imx8mp-phyboard-pollux-rdk.dtb imx8mp-phycore-no-eth.dtbo
imx8mp-phyboard-pollux-wlbt-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-wlbt-05.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:461`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
	imx8mp-phyboard-pollux-peb-av-10-ph128800t006.dtbo
imx8mp-phyboard-pollux-ph128800t006-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-ph128800t006.dtbo
imx8mp-phyboard-pollux-rdk-no-eth-dtbs += imx8mp-phyboard-pollux-rdk.dtb imx8mp-phycore-no-eth.dtbo
imx8mp-phyboard-pollux-wlbt-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-wlbt-05.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-phyboard-pollux-etml1010g3dra.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:462`

Tags: `DTB_BUILD`

```make
imx8mp-phyboard-pollux-ph128800t006-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-ph128800t006.dtbo
imx8mp-phyboard-pollux-rdk-no-eth-dtbs += imx8mp-phyboard-pollux-rdk.dtb imx8mp-phycore-no-eth.dtbo
imx8mp-phyboard-pollux-wlbt-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-wlbt-05.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-phyboard-pollux-etml1010g3dra.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-phyboard-pollux-peb-av-10.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:463`

Tags: `DTBO_BUILD`

```make
	imx8mp-phyboard-pollux-ph128800t006.dtbo
imx8mp-phyboard-pollux-rdk-no-eth-dtbs += imx8mp-phyboard-pollux-rdk.dtb imx8mp-phycore-no-eth.dtbo
imx8mp-phyboard-pollux-wlbt-dtbs += imx8mp-phyboard-pollux-rdk.dtb \
	imx8mp-phyboard-pollux-peb-wlbt-05.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-phyboard-pollux-etml1010g3dra.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-phyboard-pollux-peb-av-10.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-phyboard-pollux-peb-av-10-etml1010g3dra.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:485`

Tags: `DTB_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mp-ras314.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpqs-mb-smarc-2.dtb

imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10-dtbs += imx8mp-tx8p-ml81-moduline-display-106.dtb \
	imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10.dtbo
imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17-dtbs += imx8mp-tx8p-ml81-moduline-display-106.dtb \
	imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:486`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpqs-mb-smarc-2.dtb

imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10-dtbs += imx8mp-tx8p-ml81-moduline-display-106.dtb \
	imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10.dtbo
imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17-dtbs += imx8mp-tx8p-ml81-moduline-display-106.dtb \
	imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:487`

Tags: `DTB_BUILD`

```make

imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10-dtbs += imx8mp-tx8p-ml81-moduline-display-106.dtb \
	imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10.dtbo
imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17-dtbs += imx8mp-tx8p-ml81-moduline-display-106.dtb \
	imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:488`

Tags: `DTBO_BUILD`

```make
imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10-dtbs += imx8mp-tx8p-ml81-moduline-display-106.dtb \
	imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10.dtbo
imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17-dtbs += imx8mp-tx8p-ml81-moduline-display-106.dtb \
	imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tx8p-ml81-moduline-display-106-av101hdt-a10.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tx8p-ml81-moduline-display-106-av123z7m-n17.dtb

```

### `arch/arm64/boot/dts/freescale/Makefile:514`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-yavia.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-zinnia.dtb

imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtbo
imx8mp-evk-lvds0-imx-lvds-hdmi-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds0-imx-lvds-hdmi.dtbo
imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtbo
imx8mp-evk-lvds1-imx-lvds-hdmi-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds1-imx-lvds-hdmi.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:515`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-zinnia.dtb

imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtbo
imx8mp-evk-lvds0-imx-lvds-hdmi-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds0-imx-lvds-hdmi.dtbo
imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtbo
imx8mp-evk-lvds1-imx-lvds-hdmi-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds1-imx-lvds-hdmi.dtbo
imx8mp-evk-mx8-dlvds-lcd1-dtbs += imx8mp-evk.dtb imx8mp-evk-mx8-dlvds-lcd1.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:516`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtbo
imx8mp-evk-lvds0-imx-lvds-hdmi-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds0-imx-lvds-hdmi.dtbo
imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtbo
imx8mp-evk-lvds1-imx-lvds-hdmi-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds1-imx-lvds-hdmi.dtbo
imx8mp-evk-mx8-dlvds-lcd1-dtbs += imx8mp-evk.dtb imx8mp-evk-mx8-dlvds-lcd1.dtbo
imx8mp-evk-pcie-dtbs += imx8mp-evk.dtb imx-m2-pcie.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:517`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtbo
imx8mp-evk-lvds0-imx-lvds-hdmi-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds0-imx-lvds-hdmi.dtbo
imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtbo
imx8mp-evk-lvds1-imx-lvds-hdmi-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds1-imx-lvds-hdmi.dtbo
imx8mp-evk-mx8-dlvds-lcd1-dtbs += imx8mp-evk.dtb imx8mp-evk-mx8-dlvds-lcd1.dtbo
imx8mp-evk-pcie-dtbs += imx8mp-evk.dtb imx-m2-pcie.dtbo
imx8mp-evk-pcie-ep-dtbs += imx8mp-evk-pcie.dtb imx-pcie0-ep.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:518`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mp-evk-lvds0-imx-lvds-hdmi-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds0-imx-lvds-hdmi.dtbo
imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtbo
imx8mp-evk-lvds1-imx-lvds-hdmi-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds1-imx-lvds-hdmi.dtbo
imx8mp-evk-mx8-dlvds-lcd1-dtbs += imx8mp-evk.dtb imx8mp-evk-mx8-dlvds-lcd1.dtbo
imx8mp-evk-pcie-dtbs += imx8mp-evk.dtb imx-m2-pcie.dtbo
imx8mp-evk-pcie-ep-dtbs += imx8mp-evk-pcie.dtb imx-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:519`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtbo
imx8mp-evk-lvds1-imx-lvds-hdmi-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds1-imx-lvds-hdmi.dtbo
imx8mp-evk-mx8-dlvds-lcd1-dtbs += imx8mp-evk.dtb imx8mp-evk-mx8-dlvds-lcd1.dtbo
imx8mp-evk-pcie-dtbs += imx8mp-evk.dtb imx-m2-pcie.dtbo
imx8mp-evk-pcie-ep-dtbs += imx8mp-evk-pcie.dtb imx-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-evk-lvds0-imx-lvds-hdmi.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:520`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mp-evk-lvds1-imx-lvds-hdmi-dtbs += imx8mp-evk.dtb imx8mp-evk-lvds1-imx-lvds-hdmi.dtbo
imx8mp-evk-mx8-dlvds-lcd1-dtbs += imx8mp-evk.dtb imx8mp-evk-mx8-dlvds-lcd1.dtbo
imx8mp-evk-pcie-dtbs += imx8mp-evk.dtb imx-m2-pcie.dtbo
imx8mp-evk-pcie-ep-dtbs += imx8mp-evk-pcie.dtb imx-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-evk-lvds0-imx-dlvds-hdmi-channel0.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-evk-lvds0-imx-lvds-hdmi.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-evk-lvds1-imx-dlvds-hdmi-channel0.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:529`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-evk-pcie.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-evk-pcie-ep.dtb

imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33-dtbs += imx8mp-tqma8mpql-mba8mpxl.dtb imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtbo
imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01-dtbs += imx8mp-tqma8mpql-mba8mpxl.dtb imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtbo
imx8mp-tqma8mpql-mba8mp-ras314-imx219-dtbs += imx8mp-tqma8mpql-mba8mp-ras314.dtb imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtbo
imx8mp-tqma8mpql-mba8mp-ras314-lvds-tm070jvhg33-dtbs += imx8mp-tqma8mpql-mba8mp-ras314.dtb imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:530`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-evk-pcie-ep.dtb

imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33-dtbs += imx8mp-tqma8mpql-mba8mpxl.dtb imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtbo
imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01-dtbs += imx8mp-tqma8mpql-mba8mpxl.dtb imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtbo
imx8mp-tqma8mpql-mba8mp-ras314-imx219-dtbs += imx8mp-tqma8mpql-mba8mp-ras314.dtb imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtbo
imx8mp-tqma8mpql-mba8mp-ras314-lvds-tm070jvhg33-dtbs += imx8mp-tqma8mpql-mba8mp-ras314.dtb imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtbo
imx8mp-tqma8mpql-mba8mp-ras314-lvds-tm070jvhg33-imx219-dtbs += imx8mp-tqma8mpql-mba8mp-ras314.dtb imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtbo imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:531`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33-dtbs += imx8mp-tqma8mpql-mba8mpxl.dtb imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtbo
imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01-dtbs += imx8mp-tqma8mpql-mba8mpxl.dtb imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtbo
imx8mp-tqma8mpql-mba8mp-ras314-imx219-dtbs += imx8mp-tqma8mpql-mba8mp-ras314.dtb imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtbo
imx8mp-tqma8mpql-mba8mp-ras314-lvds-tm070jvhg33-dtbs += imx8mp-tqma8mpql-mba8mp-ras314.dtb imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtbo
imx8mp-tqma8mpql-mba8mp-ras314-lvds-tm070jvhg33-imx219-dtbs += imx8mp-tqma8mpql-mba8mp-ras314.dtb imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtbo imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:532`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33-dtbs += imx8mp-tqma8mpql-mba8mpxl.dtb imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtbo
imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01-dtbs += imx8mp-tqma8mpql-mba8mpxl.dtb imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtbo
imx8mp-tqma8mpql-mba8mp-ras314-imx219-dtbs += imx8mp-tqma8mpql-mba8mp-ras314.dtb imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtbo
imx8mp-tqma8mpql-mba8mp-ras314-lvds-tm070jvhg33-dtbs += imx8mp-tqma8mpql-mba8mp-ras314.dtb imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtbo
imx8mp-tqma8mpql-mba8mp-ras314-lvds-tm070jvhg33-imx219-dtbs += imx8mp-tqma8mpql-mba8mp-ras314.dtb imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtbo imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:533`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01-dtbs += imx8mp-tqma8mpql-mba8mpxl.dtb imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtbo
imx8mp-tqma8mpql-mba8mp-ras314-imx219-dtbs += imx8mp-tqma8mpql-mba8mp-ras314.dtb imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtbo
imx8mp-tqma8mpql-mba8mp-ras314-lvds-tm070jvhg33-dtbs += imx8mp-tqma8mpql-mba8mp-ras314.dtb imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtbo
imx8mp-tqma8mpql-mba8mp-ras314-lvds-tm070jvhg33-imx219-dtbs += imx8mp-tqma8mpql-mba8mp-ras314.dtb imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtbo imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:535`

Tags: `DTBO_BUILD`

```make
imx8mp-tqma8mpql-mba8mp-ras314-lvds-tm070jvhg33-dtbs += imx8mp-tqma8mpql-mba8mp-ras314.dtb imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtbo
imx8mp-tqma8mpql-mba8mp-ras314-lvds-tm070jvhg33-imx219-dtbs += imx8mp-tqma8mpql-mba8mp-ras314.dtb imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtbo imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:537`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mpxl-lvds-g133han01.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mp-ras314-lvds-tm070jvhg33.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:539`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mpxl-lvds-tm070jvhg33.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mp-ras314-imx219.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mp-ras314-lvds-tm070jvhg33.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mp-ras314-lvds-tm070jvhg33-imx219.dtb

```

### `arch/arm64/boot/dts/freescale/Makefile:543`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mp-ras314-lvds-tm070jvhg33.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mp-ras314-lvds-tm070jvhg33-imx219.dtb

imx8mp-tqma8mpqs-mb-smarc-2-lvds-g133han01-dtbs += imx8mp-tqma8mpqs-mb-smarc-2.dtb imx8mp-tqma8mpqs-mb-smarc-2-lvds-g133han01.dtbo
imx8mp-tqma8mpqs-mb-smarc-2-lvds0-tm070jvhg33-dtbs += imx8mp-tqma8mpqs-mb-smarc-2.dtb imx8mp-tqma8mpqs-mb-smarc-2-lvds0-tm070jvhg33.dtbo
imx8mp-tqma8mpqs-mb-smarc-2-lvds1-tm070jvhg33-dtbs += imx8mp-tqma8mpqs-mb-smarc-2.dtb imx8mp-tqma8mpqs-mb-smarc-2-lvds1-tm070jvhg33.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpqs-mb-smarc-2-lvds-g133han01.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:544`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpql-mba8mp-ras314-lvds-tm070jvhg33-imx219.dtb

imx8mp-tqma8mpqs-mb-smarc-2-lvds-g133han01-dtbs += imx8mp-tqma8mpqs-mb-smarc-2.dtb imx8mp-tqma8mpqs-mb-smarc-2-lvds-g133han01.dtbo
imx8mp-tqma8mpqs-mb-smarc-2-lvds0-tm070jvhg33-dtbs += imx8mp-tqma8mpqs-mb-smarc-2.dtb imx8mp-tqma8mpqs-mb-smarc-2-lvds0-tm070jvhg33.dtbo
imx8mp-tqma8mpqs-mb-smarc-2-lvds1-tm070jvhg33-dtbs += imx8mp-tqma8mpqs-mb-smarc-2.dtb imx8mp-tqma8mpqs-mb-smarc-2-lvds1-tm070jvhg33.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpqs-mb-smarc-2-lvds-g133han01.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpqs-mb-smarc-2-lvds0-tm070jvhg33.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:545`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

imx8mp-tqma8mpqs-mb-smarc-2-lvds-g133han01-dtbs += imx8mp-tqma8mpqs-mb-smarc-2.dtb imx8mp-tqma8mpqs-mb-smarc-2-lvds-g133han01.dtbo
imx8mp-tqma8mpqs-mb-smarc-2-lvds0-tm070jvhg33-dtbs += imx8mp-tqma8mpqs-mb-smarc-2.dtb imx8mp-tqma8mpqs-mb-smarc-2-lvds0-tm070jvhg33.dtbo
imx8mp-tqma8mpqs-mb-smarc-2-lvds1-tm070jvhg33-dtbs += imx8mp-tqma8mpqs-mb-smarc-2.dtb imx8mp-tqma8mpqs-mb-smarc-2-lvds1-tm070jvhg33.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpqs-mb-smarc-2-lvds-g133han01.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpqs-mb-smarc-2-lvds0-tm070jvhg33.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpqs-mb-smarc-2-lvds1-tm070jvhg33.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:551`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-tqma8mpqs-mb-smarc-2-lvds1-tm070jvhg33.dtb

dtb-$(CONFIG_ARCH_MXC) += imx8mq-evk.dtb
imx8mq-evk-pcie1-ep-dtbs += imx8mq-evk.dtb imx-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mq-evk-pcie1-ep.dtb

dtb-$(CONFIG_ARCH_MXC) += imx8mq-hummingboard-pulse.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:569`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mq-zii-ultra-rmb3.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mq-zii-ultra-zest.dtb

imx8mq-tqma8mq-mba8mx-lvds-tm070jvhg33-dtbs += imx8mq-tqma8mq-mba8mx.dtb imx8mq-tqma8mq-mba8mx-lvds-tm070jvhg33.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8mq-tqma8mq-mba8mx-lvds-tm070jvhg33.dtb

dtb-$(CONFIG_ARCH_MXC) += imx8qm-apalis-eval.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:583`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8qm-tqma8qm-mba8x.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8qm-var-som-symphony.dtb

imx8qm-mek-ov5640-csi0-dtbs := imx8qm-mek.dtb imx8qm-mek-ov5640-csi0.dtbo
dtb-${CONFIG_ARCH_MXC} += imx8qm-mek-ov5640-csi0.dtb
imx8qm-mek-ov5640-csi1-dtbs := imx8qm-mek.dtb imx8qm-mek-ov5640-csi1.dtbo
dtb-${CONFIG_ARCH_MXC} += imx8qm-mek-ov5640-csi1.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:585`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

imx8qm-mek-ov5640-csi0-dtbs := imx8qm-mek.dtb imx8qm-mek-ov5640-csi0.dtbo
dtb-${CONFIG_ARCH_MXC} += imx8qm-mek-ov5640-csi0.dtb
imx8qm-mek-ov5640-csi1-dtbs := imx8qm-mek.dtb imx8qm-mek-ov5640-csi1.dtbo
dtb-${CONFIG_ARCH_MXC} += imx8qm-mek-ov5640-csi1.dtb
imx8qm-mek-ov5640-dual-dtbs := imx8qm-mek.dtb imx8qm-mek-ov5640-csi0.dtbo imx8qm-mek-ov5640-csi1.dtbo
dtb-${CONFIG_ARCH_MXC} += imx8qm-mek-ov5640-dual.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:587`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-${CONFIG_ARCH_MXC} += imx8qm-mek-ov5640-csi0.dtb
imx8qm-mek-ov5640-csi1-dtbs := imx8qm-mek.dtb imx8qm-mek-ov5640-csi1.dtbo
dtb-${CONFIG_ARCH_MXC} += imx8qm-mek-ov5640-csi1.dtb
imx8qm-mek-ov5640-dual-dtbs := imx8qm-mek.dtb imx8qm-mek-ov5640-csi0.dtbo imx8qm-mek-ov5640-csi1.dtbo
dtb-${CONFIG_ARCH_MXC} += imx8qm-mek-ov5640-dual.dtb

dtb-$(CONFIG_ARCH_MXC) += imx8qp-apalis-v1.1-eval.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:602`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8qxp-colibri-iris-v2.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8qxp-mek.dtb

imx8qxp-mek-pcie-ep-dtbs += imx8qxp-mek.dtb imx-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8qxp-mek-pcie-ep.dtb

imx8qxp-mek-ov5640-csi-dtbs := imx8qxp-mek.dtb imx8qxp-mek-ov5640-csi.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:605`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8qxp-mek-pcie-ep-dtbs += imx8qxp-mek.dtb imx-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx8qxp-mek-pcie-ep.dtb

imx8qxp-mek-ov5640-csi-dtbs := imx8qxp-mek.dtb imx8qxp-mek-ov5640-csi.dtbo
dtb-${CONFIG_ARCH_MXC} += imx8qxp-mek-ov5640-csi.dtb

dtb-$(CONFIG_ARCH_MXC) += imx8qxp-tqma8xqp-mba8xx.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:618`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx91-11x11-frdm-s.dtb
dtb-$(CONFIG_ARCH_MXC) += imx91-phyboard-segin.dtb

imx91-9x9-qsb-can1-dtbs += imx91-9x9-qsb.dtb imx91-9x9-qsb-can1.dtbo
imx91-phyboard-segin-peb-av-18-dtbs += imx91-phyboard-segin.dtb imx91-phyboard-segin-peb-av-18.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx91-9x9-qsb-can1.dtb
dtb-$(CONFIG_ARCH_MXC) += imx91-phyboard-segin-peb-av-18.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:619`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx91-phyboard-segin.dtb

imx91-9x9-qsb-can1-dtbs += imx91-9x9-qsb.dtb imx91-9x9-qsb-can1.dtbo
imx91-phyboard-segin-peb-av-18-dtbs += imx91-phyboard-segin.dtb imx91-phyboard-segin-peb-av-18.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx91-9x9-qsb-can1.dtb
dtb-$(CONFIG_ARCH_MXC) += imx91-phyboard-segin-peb-av-18.dtb

```

### `arch/arm64/boot/dts/freescale/Makefile:626`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx91-tqma9131-mba91xxca.dtb
dtb-$(CONFIG_ARCH_MXC) += imx91-tqma9131-mba93xxca.dtb

imx91-tqma9131-mba91xxca-lvds-tm070jvhg33-dtbs := imx91-tqma9131-mba91xxca.dtb imx93-tqma9352-mba91xxca-lvds-tm070jvhg33.dtbo
imx91-tqma9131-mba91xxca-rgb-cdtech-dc44-dtbs := imx91-tqma9131-mba91xxca.dtb imx93-tqma9352-mba91xxca-rgb-cdtech-dc44.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx91-tqma9131-mba91xxca-lvds-tm070jvhg33.dtb
dtb-$(CONFIG_ARCH_MXC) += imx91-tqma9131-mba91xxca-rgb-cdtech-dc44.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:627`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx91-tqma9131-mba93xxca.dtb

imx91-tqma9131-mba91xxca-lvds-tm070jvhg33-dtbs := imx91-tqma9131-mba91xxca.dtb imx93-tqma9352-mba91xxca-lvds-tm070jvhg33.dtbo
imx91-tqma9131-mba91xxca-rgb-cdtech-dc44-dtbs := imx91-tqma9131-mba91xxca.dtb imx93-tqma9352-mba91xxca-rgb-cdtech-dc44.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx91-tqma9131-mba91xxca-lvds-tm070jvhg33.dtb
dtb-$(CONFIG_ARCH_MXC) += imx91-tqma9131-mba91xxca-rgb-cdtech-dc44.dtb
dtb-$(CONFIG_ARCH_MXC) += imx91-var-dart-sonata.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:635`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_MXC) += imx93-9x9-qsb.dtb

imx93-9x9-qsb-can1-dtbs += imx93-9x9-qsb.dtb imx93-9x9-qsb-can1.dtbo
imx93-9x9-qsb-i3c-dtbs += imx93-9x9-qsb.dtb imx93-9x9-qsb-i3c.dtbo
imx93-9x9-qsb-ontat-kd50g21-40nt-a1-dtbs += imx93-9x9-qsb.dtb imx93-9x9-qsb-ontat-kd50g21-40nt-a1.dtbo
imx93-9x9-qsb-tianma-tm050rdh03-dtbs += imx93-9x9-qsb.dtb imx93-9x9-qsb-tianma-tm050rdh03.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:636`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx93-9x9-qsb.dtb

imx93-9x9-qsb-can1-dtbs += imx93-9x9-qsb.dtb imx93-9x9-qsb-can1.dtbo
imx93-9x9-qsb-i3c-dtbs += imx93-9x9-qsb.dtb imx93-9x9-qsb-i3c.dtbo
imx93-9x9-qsb-ontat-kd50g21-40nt-a1-dtbs += imx93-9x9-qsb.dtb imx93-9x9-qsb-ontat-kd50g21-40nt-a1.dtbo
imx93-9x9-qsb-tianma-tm050rdh03-dtbs += imx93-9x9-qsb.dtb imx93-9x9-qsb-tianma-tm050rdh03.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx93-9x9-qsb-can1.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:637`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

imx93-9x9-qsb-can1-dtbs += imx93-9x9-qsb.dtb imx93-9x9-qsb-can1.dtbo
imx93-9x9-qsb-i3c-dtbs += imx93-9x9-qsb.dtb imx93-9x9-qsb-i3c.dtbo
imx93-9x9-qsb-ontat-kd50g21-40nt-a1-dtbs += imx93-9x9-qsb.dtb imx93-9x9-qsb-ontat-kd50g21-40nt-a1.dtbo
imx93-9x9-qsb-tianma-tm050rdh03-dtbs += imx93-9x9-qsb.dtb imx93-9x9-qsb-tianma-tm050rdh03.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx93-9x9-qsb-can1.dtb
dtb-$(CONFIG_ARCH_MXC) += imx93-9x9-qsb-i3c.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:638`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx93-9x9-qsb-can1-dtbs += imx93-9x9-qsb.dtb imx93-9x9-qsb-can1.dtbo
imx93-9x9-qsb-i3c-dtbs += imx93-9x9-qsb.dtb imx93-9x9-qsb-i3c.dtbo
imx93-9x9-qsb-ontat-kd50g21-40nt-a1-dtbs += imx93-9x9-qsb.dtb imx93-9x9-qsb-ontat-kd50g21-40nt-a1.dtbo
imx93-9x9-qsb-tianma-tm050rdh03-dtbs += imx93-9x9-qsb.dtb imx93-9x9-qsb-tianma-tm050rdh03.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx93-9x9-qsb-can1.dtb
dtb-$(CONFIG_ARCH_MXC) += imx93-9x9-qsb-i3c.dtb
dtb-$(CONFIG_ARCH_MXC) += imx93-9x9-qsb-ontat-kd50g21-40nt-a1.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:646`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_MXC) += imx93-11x11-evk.dtb

imx93-11x11-evk-dy1212w-4856-dtbs += imx93-11x11-evk.dtb imx93-11x11-evk-dy1212w-4856.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx93-11x11-evk-dy1212w-4856.dtb

dtb-$(CONFIG_ARCH_MXC) += imx93-11x11-frdm.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:651`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_MXC) += imx93-11x11-frdm.dtb

imx93-11x11-frdm-pixpaper-dtbs += imx93-11x11-frdm.dtb imx93-11x11-frdm-pixpaper.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx93-11x11-frdm-pixpaper.dtb

dtb-$(CONFIG_ARCH_MXC) += imx93-14x14-evk.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:659`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx93-phyboard-nash.dtb
dtb-$(CONFIG_ARCH_MXC) += imx93-phyboard-segin.dtb

imx93-phyboard-nash-jtag-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-nash-jtag.dtbo
imx93-phyboard-nash-peb-wlbt-07-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-nash-peb-wlbt-07.dtbo
imx93-phyboard-nash-pwm-fan-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-nash-pwm-fan.dtbo
imx93-phyboard-segin-peb-av-02-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-av-02.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:660`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx93-phyboard-segin.dtb

imx93-phyboard-nash-jtag-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-nash-jtag.dtbo
imx93-phyboard-nash-peb-wlbt-07-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-nash-peb-wlbt-07.dtbo
imx93-phyboard-nash-pwm-fan-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-nash-pwm-fan.dtbo
imx93-phyboard-segin-peb-av-02-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-av-02.dtbo
imx93-phyboard-segin-peb-av-18-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-av-18.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:661`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

imx93-phyboard-nash-jtag-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-nash-jtag.dtbo
imx93-phyboard-nash-peb-wlbt-07-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-nash-peb-wlbt-07.dtbo
imx93-phyboard-nash-pwm-fan-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-nash-pwm-fan.dtbo
imx93-phyboard-segin-peb-av-02-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-av-02.dtbo
imx93-phyboard-segin-peb-av-18-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-av-18.dtbo
imx93-phyboard-segin-peb-eval-01-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-eval-01.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:662`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx93-phyboard-nash-jtag-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-nash-jtag.dtbo
imx93-phyboard-nash-peb-wlbt-07-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-nash-peb-wlbt-07.dtbo
imx93-phyboard-nash-pwm-fan-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-nash-pwm-fan.dtbo
imx93-phyboard-segin-peb-av-02-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-av-02.dtbo
imx93-phyboard-segin-peb-av-18-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-av-18.dtbo
imx93-phyboard-segin-peb-eval-01-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-eval-01.dtbo
imx93-phyboard-segin-peb-wlbt-05-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-wlbt-05.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:663`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx93-phyboard-nash-peb-wlbt-07-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-nash-peb-wlbt-07.dtbo
imx93-phyboard-nash-pwm-fan-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-nash-pwm-fan.dtbo
imx93-phyboard-segin-peb-av-02-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-av-02.dtbo
imx93-phyboard-segin-peb-av-18-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-av-18.dtbo
imx93-phyboard-segin-peb-eval-01-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-eval-01.dtbo
imx93-phyboard-segin-peb-wlbt-05-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-wlbt-05.dtbo
imx93-phycore-rpmsg-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-segin.dtb imx93-phycore-rpmsg.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:664`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx93-phyboard-nash-pwm-fan-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-nash-pwm-fan.dtbo
imx93-phyboard-segin-peb-av-02-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-av-02.dtbo
imx93-phyboard-segin-peb-av-18-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-av-18.dtbo
imx93-phyboard-segin-peb-eval-01-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-eval-01.dtbo
imx93-phyboard-segin-peb-wlbt-05-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-wlbt-05.dtbo
imx93-phycore-rpmsg-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-segin.dtb imx93-phycore-rpmsg.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx93-phyboard-nash-jtag.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:665`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx93-phyboard-segin-peb-av-02-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-av-02.dtbo
imx93-phyboard-segin-peb-av-18-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-av-18.dtbo
imx93-phyboard-segin-peb-eval-01-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-eval-01.dtbo
imx93-phyboard-segin-peb-wlbt-05-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-wlbt-05.dtbo
imx93-phycore-rpmsg-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-segin.dtb imx93-phycore-rpmsg.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx93-phyboard-nash-jtag.dtb
dtb-$(CONFIG_ARCH_MXC) += imx93-phyboard-nash-peb-wlbt-07.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:666`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx93-phyboard-segin-peb-av-18-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-av-18.dtbo
imx93-phyboard-segin-peb-eval-01-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-eval-01.dtbo
imx93-phyboard-segin-peb-wlbt-05-dtbs += imx93-phyboard-segin.dtb imx93-phyboard-segin-peb-wlbt-05.dtbo
imx93-phycore-rpmsg-dtbs += imx93-phyboard-nash.dtb imx93-phyboard-segin.dtb imx93-phycore-rpmsg.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx93-phyboard-nash-jtag.dtb
dtb-$(CONFIG_ARCH_MXC) += imx93-phyboard-nash-peb-wlbt-07.dtb
dtb-$(CONFIG_ARCH_MXC) += imx93-phyboard-nash-pwm-fan.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:681`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx93-tqma9352-mba93xxla.dtb
dtb-$(CONFIG_ARCH_MXC) += imx93-tqma9352-mba93xxla-mini.dtb

imx93-tqma9352-mba91xxca-lvds-tm070jvhg33-dtbs := imx93-tqma9352-mba91xxca.dtb imx93-tqma9352-mba91xxca-lvds-tm070jvhg33.dtbo
imx93-tqma9352-mba91xxca-rgb-cdtech-dc44-dtbs := imx93-tqma9352-mba91xxca.dtb imx93-tqma9352-mba91xxca-rgb-cdtech-dc44.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx93-tqma9352-mba91xxca-lvds-tm070jvhg33.dtb
dtb-$(CONFIG_ARCH_MXC) += imx93-tqma9352-mba91xxca-rgb-cdtech-dc44.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:682`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx93-tqma9352-mba93xxla-mini.dtb

imx93-tqma9352-mba91xxca-lvds-tm070jvhg33-dtbs := imx93-tqma9352-mba91xxca.dtb imx93-tqma9352-mba91xxca-lvds-tm070jvhg33.dtbo
imx93-tqma9352-mba91xxca-rgb-cdtech-dc44-dtbs := imx93-tqma9352-mba91xxca.dtb imx93-tqma9352-mba91xxca-rgb-cdtech-dc44.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx93-tqma9352-mba91xxca-lvds-tm070jvhg33.dtb
dtb-$(CONFIG_ARCH_MXC) += imx93-tqma9352-mba91xxca-rgb-cdtech-dc44.dtb

```

### `arch/arm64/boot/dts/freescale/Makefile:686`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx93-tqma9352-mba91xxca-lvds-tm070jvhg33.dtb
dtb-$(CONFIG_ARCH_MXC) += imx93-tqma9352-mba91xxca-rgb-cdtech-dc44.dtb

imx93-tqma9352-mba93xxca-lvds-tm070jvhg33-dtbs += imx93-tqma9352-mba93xxca.dtb imx93-tqma9352-mba93xxla-lvds-tm070jvhg33.dtbo
imx93-tqma9352-mba93xxla-lvds-tm070jvhg33-dtbs += imx93-tqma9352-mba93xxla.dtb imx93-tqma9352-mba93xxla-lvds-tm070jvhg33.dtbo
imx93-tqma9352-mba93xxla-mini-ezurio-wlan-dtbs += imx93-tqma9352-mba93xxla-mini.dtb imx93-tqma9352-mba93xxla-mini-ezurio-wlan.dtbo
imx93-tqma9352-mba93xxla-mini-lvds-tm070jvhg33-dtbs += imx93-tqma9352-mba93xxla-mini.dtb imx93-tqma9352-mba93xxla-lvds-tm070jvhg33.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:687`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx93-tqma9352-mba91xxca-rgb-cdtech-dc44.dtb

imx93-tqma9352-mba93xxca-lvds-tm070jvhg33-dtbs += imx93-tqma9352-mba93xxca.dtb imx93-tqma9352-mba93xxla-lvds-tm070jvhg33.dtbo
imx93-tqma9352-mba93xxla-lvds-tm070jvhg33-dtbs += imx93-tqma9352-mba93xxla.dtb imx93-tqma9352-mba93xxla-lvds-tm070jvhg33.dtbo
imx93-tqma9352-mba93xxla-mini-ezurio-wlan-dtbs += imx93-tqma9352-mba93xxla-mini.dtb imx93-tqma9352-mba93xxla-mini-ezurio-wlan.dtbo
imx93-tqma9352-mba93xxla-mini-lvds-tm070jvhg33-dtbs += imx93-tqma9352-mba93xxla-mini.dtb imx93-tqma9352-mba93xxla-lvds-tm070jvhg33.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:688`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

imx93-tqma9352-mba93xxca-lvds-tm070jvhg33-dtbs += imx93-tqma9352-mba93xxca.dtb imx93-tqma9352-mba93xxla-lvds-tm070jvhg33.dtbo
imx93-tqma9352-mba93xxla-lvds-tm070jvhg33-dtbs += imx93-tqma9352-mba93xxla.dtb imx93-tqma9352-mba93xxla-lvds-tm070jvhg33.dtbo
imx93-tqma9352-mba93xxla-mini-ezurio-wlan-dtbs += imx93-tqma9352-mba93xxla-mini.dtb imx93-tqma9352-mba93xxla-mini-ezurio-wlan.dtbo
imx93-tqma9352-mba93xxla-mini-lvds-tm070jvhg33-dtbs += imx93-tqma9352-mba93xxla-mini.dtb imx93-tqma9352-mba93xxla-lvds-tm070jvhg33.dtbo

dtb-$(CONFIG_ARCH_MXC) += imx93-tqma9352-mba93xxca-lvds-tm070jvhg33.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:689`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx93-tqma9352-mba93xxca-lvds-tm070jvhg33-dtbs += imx93-tqma9352-mba93xxca.dtb imx93-tqma9352-mba93xxla-lvds-tm070jvhg33.dtbo
imx93-tqma9352-mba93xxla-lvds-tm070jvhg33-dtbs += imx93-tqma9352-mba93xxla.dtb imx93-tqma9352-mba93xxla-lvds-tm070jvhg33.dtbo
imx93-tqma9352-mba93xxla-mini-ezurio-wlan-dtbs += imx93-tqma9352-mba93xxla-mini.dtb imx93-tqma9352-mba93xxla-mini-ezurio-wlan.dtbo
imx93-tqma9352-mba93xxla-mini-lvds-tm070jvhg33-dtbs += imx93-tqma9352-mba93xxla-mini.dtb imx93-tqma9352-mba93xxla-lvds-tm070jvhg33.dtbo

dtb-$(CONFIG_ARCH_MXC) += imx93-tqma9352-mba93xxca-lvds-tm070jvhg33.dtb
dtb-$(CONFIG_ARCH_MXC) += imx93-tqma9352-mba93xxla-lvds-tm070jvhg33.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:700`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx93w-evk.dtb
dtb-$(CONFIG_ARCH_MXC) += imx943-evk.dtb

imx943-evk-pcie0-ep-dtbs += imx943-evk.dtb imx-pcie0-ep.dtbo
imx943-evk-pcie1-ep-dtbs += imx943-evk.dtb imx-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx943-evk-pcie0-ep.dtb imx943-evk-pcie1-ep.dtb

```

### `arch/arm64/boot/dts/freescale/Makefile:701`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx943-evk.dtb

imx943-evk-pcie0-ep-dtbs += imx943-evk.dtb imx-pcie0-ep.dtbo
imx943-evk-pcie1-ep-dtbs += imx943-evk.dtb imx-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx943-evk-pcie0-ep.dtb imx943-evk-pcie1-ep.dtb

imx943-evk-sdwifi-dtbs := imx943-evk.dtb imx943-evk-sdwifi.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:704`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx943-evk-pcie1-ep-dtbs += imx943-evk.dtb imx-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx943-evk-pcie0-ep.dtb imx943-evk-pcie1-ep.dtb

imx943-evk-sdwifi-dtbs := imx943-evk.dtb imx943-evk-sdwifi.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx943-evk-sdwifi.dtb

dtb-$(CONFIG_ARCH_MXC) += imx95-15x15-ab2.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:732`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx95-verdin-wifi-yavia.dtb
dtb-$(CONFIG_ARCH_MXC) += imx95-verdin-wifi-zinnia.dtb

imx95-15x15-evk-pcie-dtbs += imx95-15x15-evk.dtb imx-m2-pcie.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx95-15x15-evk-pcie.dtb

imx95-15x15-evk-pcie0-ep-dtbs = imx95-15x15-evk-pcie.dtb imx-pcie0-ep.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:735`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx95-15x15-evk-pcie-dtbs += imx95-15x15-evk.dtb imx-m2-pcie.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx95-15x15-evk-pcie.dtb

imx95-15x15-evk-pcie0-ep-dtbs = imx95-15x15-evk-pcie.dtb imx-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx95-15x15-evk-pcie0-ep.dtb
imx95-19x19-evk-pcie0-ep-dtbs += imx95-19x19-evk.dtb imx-pcie0-ep.dtbo
imx95-19x19-evk-pcie1-ep-dtbs += imx95-19x19-evk.dtb imx-pcie1-ep.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:737`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

imx95-15x15-evk-pcie0-ep-dtbs = imx95-15x15-evk-pcie.dtb imx-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx95-15x15-evk-pcie0-ep.dtb
imx95-19x19-evk-pcie0-ep-dtbs += imx95-19x19-evk.dtb imx-pcie0-ep.dtbo
imx95-19x19-evk-pcie1-ep-dtbs += imx95-19x19-evk.dtb imx-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx95-19x19-evk-pcie0-ep.dtb imx95-19x19-evk-pcie1-ep.dtb
dtb-$(CONFIG_ARCH_MXC) += imx95-libra-rdk-fpsc.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:738`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx95-15x15-evk-pcie0-ep-dtbs = imx95-15x15-evk-pcie.dtb imx-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx95-15x15-evk-pcie0-ep.dtb
imx95-19x19-evk-pcie0-ep-dtbs += imx95-19x19-evk.dtb imx-pcie0-ep.dtbo
imx95-19x19-evk-pcie1-ep-dtbs += imx95-19x19-evk.dtb imx-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_MXC) += imx95-19x19-evk-pcie0-ep.dtb imx95-19x19-evk-pcie1-ep.dtb
dtb-$(CONFIG_ARCH_MXC) += imx95-libra-rdk-fpsc.dtb

```

### `arch/arm64/boot/dts/freescale/Makefile:746`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_MXC) += imx952-evk.dtb

imx8mm-kontron-dl-dtbs			:= imx8mm-kontron-bl.dtb imx8mm-kontron-dl.dtbo
imx8mm-kontron-bl-lte-dtbs		:= imx8mm-kontron-bl.dtb imx8mm-kontron-bl-lte.dtbo

dtb-$(CONFIG_ARCH_MXC) += imx8mm-kontron-dl.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:747`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx952-evk.dtb

imx8mm-kontron-dl-dtbs			:= imx8mm-kontron-bl.dtb imx8mm-kontron-dl.dtbo
imx8mm-kontron-bl-lte-dtbs		:= imx8mm-kontron-bl.dtb imx8mm-kontron-bl-lte.dtbo

dtb-$(CONFIG_ARCH_MXC) += imx8mm-kontron-dl.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-kontron-bl-lte.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:752`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mm-kontron-dl.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-kontron-bl-lte.dtb

imx8mm-venice-gw72xx-0x-imx219-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-imx219.dtbo
imx8mm-venice-gw72xx-0x-rpidsi-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rpidsi.dtbo
imx8mm-venice-gw72xx-0x-rs232-rts-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rs232-rts.dtbo
imx8mm-venice-gw72xx-0x-rs422-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rs422.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:753`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mm-kontron-bl-lte.dtb

imx8mm-venice-gw72xx-0x-imx219-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-imx219.dtbo
imx8mm-venice-gw72xx-0x-rpidsi-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rpidsi.dtbo
imx8mm-venice-gw72xx-0x-rs232-rts-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rs232-rts.dtbo
imx8mm-venice-gw72xx-0x-rs422-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rs422.dtbo
imx8mm-venice-gw72xx-0x-rs485-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rs485.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:754`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

imx8mm-venice-gw72xx-0x-imx219-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-imx219.dtbo
imx8mm-venice-gw72xx-0x-rpidsi-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rpidsi.dtbo
imx8mm-venice-gw72xx-0x-rs232-rts-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rs232-rts.dtbo
imx8mm-venice-gw72xx-0x-rs422-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rs422.dtbo
imx8mm-venice-gw72xx-0x-rs485-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rs485.dtbo
imx8mm-venice-gw73xx-0x-imx219-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-imx219.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:755`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mm-venice-gw72xx-0x-imx219-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-imx219.dtbo
imx8mm-venice-gw72xx-0x-rpidsi-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rpidsi.dtbo
imx8mm-venice-gw72xx-0x-rs232-rts-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rs232-rts.dtbo
imx8mm-venice-gw72xx-0x-rs422-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rs422.dtbo
imx8mm-venice-gw72xx-0x-rs485-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rs485.dtbo
imx8mm-venice-gw73xx-0x-imx219-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-imx219.dtbo
imx8mm-venice-gw73xx-0x-rpidsi-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rpidsi.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:756`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mm-venice-gw72xx-0x-rpidsi-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rpidsi.dtbo
imx8mm-venice-gw72xx-0x-rs232-rts-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rs232-rts.dtbo
imx8mm-venice-gw72xx-0x-rs422-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rs422.dtbo
imx8mm-venice-gw72xx-0x-rs485-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rs485.dtbo
imx8mm-venice-gw73xx-0x-imx219-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-imx219.dtbo
imx8mm-venice-gw73xx-0x-rpidsi-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rpidsi.dtbo
imx8mm-venice-gw73xx-0x-rs232-rts-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rs232-rts.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:757`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mm-venice-gw72xx-0x-rs232-rts-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rs232-rts.dtbo
imx8mm-venice-gw72xx-0x-rs422-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rs422.dtbo
imx8mm-venice-gw72xx-0x-rs485-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rs485.dtbo
imx8mm-venice-gw73xx-0x-imx219-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-imx219.dtbo
imx8mm-venice-gw73xx-0x-rpidsi-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rpidsi.dtbo
imx8mm-venice-gw73xx-0x-rs232-rts-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rs232-rts.dtbo
imx8mm-venice-gw73xx-0x-rs422-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rs422.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:758`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mm-venice-gw72xx-0x-rs422-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rs422.dtbo
imx8mm-venice-gw72xx-0x-rs485-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rs485.dtbo
imx8mm-venice-gw73xx-0x-imx219-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-imx219.dtbo
imx8mm-venice-gw73xx-0x-rpidsi-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rpidsi.dtbo
imx8mm-venice-gw73xx-0x-rs232-rts-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rs232-rts.dtbo
imx8mm-venice-gw73xx-0x-rs422-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rs422.dtbo
imx8mm-venice-gw73xx-0x-rs485-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rs485.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:759`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mm-venice-gw72xx-0x-rs485-dtbs	:= imx8mm-venice-gw72xx-0x.dtb imx8mm-venice-gw72xx-0x-rs485.dtbo
imx8mm-venice-gw73xx-0x-imx219-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-imx219.dtbo
imx8mm-venice-gw73xx-0x-rpidsi-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rpidsi.dtbo
imx8mm-venice-gw73xx-0x-rs232-rts-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rs232-rts.dtbo
imx8mm-venice-gw73xx-0x-rs422-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rs422.dtbo
imx8mm-venice-gw73xx-0x-rs485-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rs485.dtbo
imx8mp-venice-gw74xx-imx219-dtbs	:= imx8mp-venice-gw74xx.dtb imx8mp-venice-gw74xx-imx219.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:760`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mm-venice-gw73xx-0x-imx219-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-imx219.dtbo
imx8mm-venice-gw73xx-0x-rpidsi-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rpidsi.dtbo
imx8mm-venice-gw73xx-0x-rs232-rts-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rs232-rts.dtbo
imx8mm-venice-gw73xx-0x-rs422-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rs422.dtbo
imx8mm-venice-gw73xx-0x-rs485-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rs485.dtbo
imx8mp-venice-gw74xx-imx219-dtbs	:= imx8mp-venice-gw74xx.dtb imx8mp-venice-gw74xx-imx219.dtbo
imx8mp-venice-gw74xx-rpidsi-dtbs	:= imx8mp-venice-gw74xx.dtb imx8mp-venice-gw74xx-rpidsi.dtbo
```

### `arch/arm64/boot/dts/freescale/Makefile:761`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mm-venice-gw73xx-0x-rpidsi-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rpidsi.dtbo
imx8mm-venice-gw73xx-0x-rs232-rts-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rs232-rts.dtbo
imx8mm-venice-gw73xx-0x-rs422-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rs422.dtbo
imx8mm-venice-gw73xx-0x-rs485-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rs485.dtbo
imx8mp-venice-gw74xx-imx219-dtbs	:= imx8mp-venice-gw74xx.dtb imx8mp-venice-gw74xx-imx219.dtbo
imx8mp-venice-gw74xx-rpidsi-dtbs	:= imx8mp-venice-gw74xx.dtb imx8mp-venice-gw74xx-rpidsi.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:762`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mm-venice-gw73xx-0x-rs232-rts-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rs232-rts.dtbo
imx8mm-venice-gw73xx-0x-rs422-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rs422.dtbo
imx8mm-venice-gw73xx-0x-rs485-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rs485.dtbo
imx8mp-venice-gw74xx-imx219-dtbs	:= imx8mp-venice-gw74xx.dtb imx8mp-venice-gw74xx-imx219.dtbo
imx8mp-venice-gw74xx-rpidsi-dtbs	:= imx8mp-venice-gw74xx.dtb imx8mp-venice-gw74xx-rpidsi.dtbo

dtb-$(CONFIG_ARCH_MXC) += imx8mm-venice-gw72xx-0x-imx219.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:763`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
imx8mm-venice-gw73xx-0x-rs422-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rs422.dtbo
imx8mm-venice-gw73xx-0x-rs485-dtbs	:= imx8mm-venice-gw73xx-0x.dtb imx8mm-venice-gw73xx-0x-rs485.dtbo
imx8mp-venice-gw74xx-imx219-dtbs	:= imx8mp-venice-gw74xx.dtb imx8mp-venice-gw74xx-imx219.dtbo
imx8mp-venice-gw74xx-rpidsi-dtbs	:= imx8mp-venice-gw74xx.dtb imx8mp-venice-gw74xx-rpidsi.dtbo

dtb-$(CONFIG_ARCH_MXC) += imx8mm-venice-gw72xx-0x-imx219.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-venice-gw72xx-0x-rpidsi.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:778`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-venice-gw74xx-imx219.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mp-venice-gw74xx-rpidsi.dtb

imx8mm-phygate-tauri-l-rs232-rs232-dtbs		:= imx8mm-phygate-tauri-l.dtb imx8mm-phygate-tauri-l-rs232-rs232.dtbo
imx8mm-phygate-tauri-l-rs232-cts-rts-dtbs	:= imx8mm-phygate-tauri-l.dtb imx8mm-phygate-tauri-l-rs232-rts-cts.dtbo
imx8mm-phygate-tauri-l-rs232-rs485-dtbs		:= imx8mm-phygate-tauri-l.dtb imx8mm-phygate-tauri-l-rs232-rs485.dtbo

```

### `arch/arm64/boot/dts/freescale/Makefile:779`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MXC) += imx8mp-venice-gw74xx-rpidsi.dtb

imx8mm-phygate-tauri-l-rs232-rs232-dtbs		:= imx8mm-phygate-tauri-l.dtb imx8mm-phygate-tauri-l-rs232-rs232.dtbo
imx8mm-phygate-tauri-l-rs232-cts-rts-dtbs	:= imx8mm-phygate-tauri-l.dtb imx8mm-phygate-tauri-l-rs232-rts-cts.dtbo
imx8mm-phygate-tauri-l-rs232-rs485-dtbs		:= imx8mm-phygate-tauri-l.dtb imx8mm-phygate-tauri-l-rs232-rs485.dtbo

dtb-$(CONFIG_ARCH_MXC) += imx8mm-phygate-tauri-l-rs232-rs232.dtb
```

### `arch/arm64/boot/dts/freescale/Makefile:780`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

imx8mm-phygate-tauri-l-rs232-rs232-dtbs		:= imx8mm-phygate-tauri-l.dtb imx8mm-phygate-tauri-l-rs232-rs232.dtbo
imx8mm-phygate-tauri-l-rs232-cts-rts-dtbs	:= imx8mm-phygate-tauri-l.dtb imx8mm-phygate-tauri-l-rs232-rts-cts.dtbo
imx8mm-phygate-tauri-l-rs232-rs485-dtbs		:= imx8mm-phygate-tauri-l.dtb imx8mm-phygate-tauri-l-rs232-rs485.dtbo

dtb-$(CONFIG_ARCH_MXC) += imx8mm-phygate-tauri-l-rs232-rs232.dtb
dtb-$(CONFIG_ARCH_MXC) += imx8mm-phygate-tauri-l-rs232-cts-rts.dtb
```

### `arch/arm64/boot/dts/mediatek/Makefile:17`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-acelink-ew-7886cax.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-mini.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-nand.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-nor.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-sata.dtbo
```

### `arch/arm64/boot/dts/mediatek/Makefile:18`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-mini.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-nand.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-nor.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-sata.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-sd.dtbo
```

### `arch/arm64/boot/dts/mediatek/Makefile:19`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-mini.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-nand.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-nor.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-sata.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-sd.dtbo
mt7986a-bananapi-bpi-r3-emmc-nand-dtbs := \
```

### `arch/arm64/boot/dts/mediatek/Makefile:20`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-nand.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-nor.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-sata.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-sd.dtbo
mt7986a-bananapi-bpi-r3-emmc-nand-dtbs := \
	mt7986a-bananapi-bpi-r3.dtb \
```

### `arch/arm64/boot/dts/mediatek/Makefile:21`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-nand.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-nor.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-sata.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-sd.dtbo
mt7986a-bananapi-bpi-r3-emmc-nand-dtbs := \
	mt7986a-bananapi-bpi-r3.dtb \
	mt7986a-bananapi-bpi-r3-emmc.dtbo \
```

### `arch/arm64/boot/dts/mediatek/Makefile:22`

Tags: `DTB_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-nor.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-sata.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-sd.dtbo
mt7986a-bananapi-bpi-r3-emmc-nand-dtbs := \
	mt7986a-bananapi-bpi-r3.dtb \
	mt7986a-bananapi-bpi-r3-emmc.dtbo \
	mt7986a-bananapi-bpi-r3-nand.dtbo
```

### `arch/arm64/boot/dts/mediatek/Makefile:24`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-sd.dtbo
mt7986a-bananapi-bpi-r3-emmc-nand-dtbs := \
	mt7986a-bananapi-bpi-r3.dtb \
	mt7986a-bananapi-bpi-r3-emmc.dtbo \
	mt7986a-bananapi-bpi-r3-nand.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-emmc-nand.dtb
mt7986a-bananapi-bpi-r3-emmc-nor-dtbs := \
```

### `arch/arm64/boot/dts/mediatek/Makefile:25`

Tags: `DTBO_BUILD`

```make
mt7986a-bananapi-bpi-r3-emmc-nand-dtbs := \
	mt7986a-bananapi-bpi-r3.dtb \
	mt7986a-bananapi-bpi-r3-emmc.dtbo \
	mt7986a-bananapi-bpi-r3-nand.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-emmc-nand.dtb
mt7986a-bananapi-bpi-r3-emmc-nor-dtbs := \
	mt7986a-bananapi-bpi-r3.dtb \
```

### `arch/arm64/boot/dts/mediatek/Makefile:27`

Tags: `DTB_BUILD`

```make
	mt7986a-bananapi-bpi-r3-emmc.dtbo \
	mt7986a-bananapi-bpi-r3-nand.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-emmc-nand.dtb
mt7986a-bananapi-bpi-r3-emmc-nor-dtbs := \
	mt7986a-bananapi-bpi-r3.dtb \
	mt7986a-bananapi-bpi-r3-emmc.dtbo \
	mt7986a-bananapi-bpi-r3-nor.dtbo
```

### `arch/arm64/boot/dts/mediatek/Makefile:29`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-emmc-nand.dtb
mt7986a-bananapi-bpi-r3-emmc-nor-dtbs := \
	mt7986a-bananapi-bpi-r3.dtb \
	mt7986a-bananapi-bpi-r3-emmc.dtbo \
	mt7986a-bananapi-bpi-r3-nor.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-emmc-nor.dtb
mt7986a-bananapi-bpi-r3-sd-nand-dtbs := \
```

### `arch/arm64/boot/dts/mediatek/Makefile:30`

Tags: `DTBO_BUILD`

```make
mt7986a-bananapi-bpi-r3-emmc-nor-dtbs := \
	mt7986a-bananapi-bpi-r3.dtb \
	mt7986a-bananapi-bpi-r3-emmc.dtbo \
	mt7986a-bananapi-bpi-r3-nor.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-emmc-nor.dtb
mt7986a-bananapi-bpi-r3-sd-nand-dtbs := \
	mt7986a-bananapi-bpi-r3.dtb \
```

### `arch/arm64/boot/dts/mediatek/Makefile:32`

Tags: `DTB_BUILD`

```make
	mt7986a-bananapi-bpi-r3-emmc.dtbo \
	mt7986a-bananapi-bpi-r3-nor.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-emmc-nor.dtb
mt7986a-bananapi-bpi-r3-sd-nand-dtbs := \
	mt7986a-bananapi-bpi-r3.dtb \
	mt7986a-bananapi-bpi-r3-sd.dtbo \
	mt7986a-bananapi-bpi-r3-nand.dtbo \
```

### `arch/arm64/boot/dts/mediatek/Makefile:34`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-emmc-nor.dtb
mt7986a-bananapi-bpi-r3-sd-nand-dtbs := \
	mt7986a-bananapi-bpi-r3.dtb \
	mt7986a-bananapi-bpi-r3-sd.dtbo \
	mt7986a-bananapi-bpi-r3-nand.dtbo \
	mt7986a-bananapi-bpi-r3-sata.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-sd-nand.dtb
```

### `arch/arm64/boot/dts/mediatek/Makefile:35`

Tags: `DTBO_BUILD`

```make
mt7986a-bananapi-bpi-r3-sd-nand-dtbs := \
	mt7986a-bananapi-bpi-r3.dtb \
	mt7986a-bananapi-bpi-r3-sd.dtbo \
	mt7986a-bananapi-bpi-r3-nand.dtbo \
	mt7986a-bananapi-bpi-r3-sata.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-sd-nand.dtb
mt7986a-bananapi-bpi-r3-sd-nor-dtbs := \
```

### `arch/arm64/boot/dts/mediatek/Makefile:36`

Tags: `DTBO_BUILD`

```make
	mt7986a-bananapi-bpi-r3.dtb \
	mt7986a-bananapi-bpi-r3-sd.dtbo \
	mt7986a-bananapi-bpi-r3-nand.dtbo \
	mt7986a-bananapi-bpi-r3-sata.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-sd-nand.dtb
mt7986a-bananapi-bpi-r3-sd-nor-dtbs := \
	mt7986a-bananapi-bpi-r3.dtb \
```

### `arch/arm64/boot/dts/mediatek/Makefile:38`

Tags: `DTB_BUILD`

```make
	mt7986a-bananapi-bpi-r3-nand.dtbo \
	mt7986a-bananapi-bpi-r3-sata.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-sd-nand.dtb
mt7986a-bananapi-bpi-r3-sd-nor-dtbs := \
	mt7986a-bananapi-bpi-r3.dtb \
	mt7986a-bananapi-bpi-r3-sd.dtbo \
	mt7986a-bananapi-bpi-r3-nor.dtbo
```

### `arch/arm64/boot/dts/mediatek/Makefile:40`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-sd-nand.dtb
mt7986a-bananapi-bpi-r3-sd-nor-dtbs := \
	mt7986a-bananapi-bpi-r3.dtb \
	mt7986a-bananapi-bpi-r3-sd.dtbo \
	mt7986a-bananapi-bpi-r3-nor.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-sd-nor.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-rfb.dtb
```

### `arch/arm64/boot/dts/mediatek/Makefile:41`

Tags: `DTBO_BUILD`

```make
mt7986a-bananapi-bpi-r3-sd-nor-dtbs := \
	mt7986a-bananapi-bpi-r3.dtb \
	mt7986a-bananapi-bpi-r3-sd.dtbo \
	mt7986a-bananapi-bpi-r3-nor.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-bananapi-bpi-r3-sd-nor.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986a-rfb.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986b-rfb.dtb
```

### `arch/arm64/boot/dts/mediatek/Makefile:47`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7986b-rfb.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-2g5.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-4e.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-8x.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn13.dtbo
```

### `arch/arm64/boot/dts/mediatek/Makefile:50`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-4e.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-8x.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn13.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn14.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn15.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn18.dtbo
```

### `arch/arm64/boot/dts/mediatek/Makefile:51`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-4e.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-8x.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn13.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn14.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn15.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn18.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-emmc.dtbo
```

### `arch/arm64/boot/dts/mediatek/Makefile:52`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-8x.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn13.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn14.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn15.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn18.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-sd.dtbo
```

### `arch/arm64/boot/dts/mediatek/Makefile:53`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn13.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn14.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn15.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn18.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-sd.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-sd.dtbo
```

### `arch/arm64/boot/dts/mediatek/Makefile:54`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn14.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn15.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn18.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-sd.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-sd.dtbo
mt7988a-bananapi-bpi-r4-emmc-dtbs := \
```

### `arch/arm64/boot/dts/mediatek/Makefile:55`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn15.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn18.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-sd.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-sd.dtbo
mt7988a-bananapi-bpi-r4-emmc-dtbs := \
	mt7988a-bananapi-bpi-r4.dtb \
```

### `arch/arm64/boot/dts/mediatek/Makefile:56`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-cn18.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-sd.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-sd.dtbo
mt7988a-bananapi-bpi-r4-emmc-dtbs := \
	mt7988a-bananapi-bpi-r4.dtb \
	mt7988a-bananapi-bpi-r4-emmc.dtbo
```

### `arch/arm64/boot/dts/mediatek/Makefile:57`

Tags: `DTB_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-sd.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-sd.dtbo
mt7988a-bananapi-bpi-r4-emmc-dtbs := \
	mt7988a-bananapi-bpi-r4.dtb \
	mt7988a-bananapi-bpi-r4-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-emmc.dtb
```

### `arch/arm64/boot/dts/mediatek/Makefile:59`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-sd.dtbo
mt7988a-bananapi-bpi-r4-emmc-dtbs := \
	mt7988a-bananapi-bpi-r4.dtb \
	mt7988a-bananapi-bpi-r4-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-emmc.dtb
mt7988a-bananapi-bpi-r4-sd-dtbs := \
	mt7988a-bananapi-bpi-r4.dtb \
```

### `arch/arm64/boot/dts/mediatek/Makefile:61`

Tags: `DTB_BUILD`

```make
	mt7988a-bananapi-bpi-r4.dtb \
	mt7988a-bananapi-bpi-r4-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-emmc.dtb
mt7988a-bananapi-bpi-r4-sd-dtbs := \
	mt7988a-bananapi-bpi-r4.dtb \
	mt7988a-bananapi-bpi-r4-sd.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-sd.dtb
```

### `arch/arm64/boot/dts/mediatek/Makefile:63`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-emmc.dtb
mt7988a-bananapi-bpi-r4-sd-dtbs := \
	mt7988a-bananapi-bpi-r4.dtb \
	mt7988a-bananapi-bpi-r4-sd.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-sd.dtb
mt7988a-bananapi-bpi-r4-2g5-emmc-dtbs := \
	mt7988a-bananapi-bpi-r4-2g5.dtb \
```

### `arch/arm64/boot/dts/mediatek/Makefile:65`

Tags: `DTB_BUILD`

```make
	mt7988a-bananapi-bpi-r4.dtb \
	mt7988a-bananapi-bpi-r4-sd.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-sd.dtb
mt7988a-bananapi-bpi-r4-2g5-emmc-dtbs := \
	mt7988a-bananapi-bpi-r4-2g5.dtb \
	mt7988a-bananapi-bpi-r4-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-2g5-emmc.dtb
```

### `arch/arm64/boot/dts/mediatek/Makefile:67`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-sd.dtb
mt7988a-bananapi-bpi-r4-2g5-emmc-dtbs := \
	mt7988a-bananapi-bpi-r4-2g5.dtb \
	mt7988a-bananapi-bpi-r4-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-2g5-emmc.dtb
mt7988a-bananapi-bpi-r4-2g5-sd-dtbs := \
	mt7988a-bananapi-bpi-r4-2g5.dtb \
```

### `arch/arm64/boot/dts/mediatek/Makefile:69`

Tags: `DTB_BUILD`

```make
	mt7988a-bananapi-bpi-r4-2g5.dtb \
	mt7988a-bananapi-bpi-r4-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-2g5-emmc.dtb
mt7988a-bananapi-bpi-r4-2g5-sd-dtbs := \
	mt7988a-bananapi-bpi-r4-2g5.dtb \
	mt7988a-bananapi-bpi-r4-sd.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-2g5-sd.dtb
```

### `arch/arm64/boot/dts/mediatek/Makefile:71`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-2g5-emmc.dtb
mt7988a-bananapi-bpi-r4-2g5-sd-dtbs := \
	mt7988a-bananapi-bpi-r4-2g5.dtb \
	mt7988a-bananapi-bpi-r4-sd.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-2g5-sd.dtb
mt7988a-bananapi-bpi-r4-pro-8x-emmc-dtbs := \
	mt7988a-bananapi-bpi-r4-pro-8x.dtb \
```

### `arch/arm64/boot/dts/mediatek/Makefile:73`

Tags: `DTB_BUILD`

```make
	mt7988a-bananapi-bpi-r4-2g5.dtb \
	mt7988a-bananapi-bpi-r4-sd.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-2g5-sd.dtb
mt7988a-bananapi-bpi-r4-pro-8x-emmc-dtbs := \
	mt7988a-bananapi-bpi-r4-pro-8x.dtb \
	mt7988a-bananapi-bpi-r4-pro-cn13.dtbo \
	mt7988a-bananapi-bpi-r4-pro-cn14.dtbo \
```

### `arch/arm64/boot/dts/mediatek/Makefile:75`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-2g5-sd.dtb
mt7988a-bananapi-bpi-r4-pro-8x-emmc-dtbs := \
	mt7988a-bananapi-bpi-r4-pro-8x.dtb \
	mt7988a-bananapi-bpi-r4-pro-cn13.dtbo \
	mt7988a-bananapi-bpi-r4-pro-cn14.dtbo \
	mt7988a-bananapi-bpi-r4-pro-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb
```

### `arch/arm64/boot/dts/mediatek/Makefile:76`

Tags: `DTBO_BUILD`

```make
mt7988a-bananapi-bpi-r4-pro-8x-emmc-dtbs := \
	mt7988a-bananapi-bpi-r4-pro-8x.dtb \
	mt7988a-bananapi-bpi-r4-pro-cn13.dtbo \
	mt7988a-bananapi-bpi-r4-pro-cn14.dtbo \
	mt7988a-bananapi-bpi-r4-pro-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb
mt7988a-bananapi-bpi-r4-pro-8x-sd-dtbs := \
```

### `arch/arm64/boot/dts/mediatek/Makefile:77`

Tags: `DTBO_BUILD`

```make
	mt7988a-bananapi-bpi-r4-pro-8x.dtb \
	mt7988a-bananapi-bpi-r4-pro-cn13.dtbo \
	mt7988a-bananapi-bpi-r4-pro-cn14.dtbo \
	mt7988a-bananapi-bpi-r4-pro-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb
mt7988a-bananapi-bpi-r4-pro-8x-sd-dtbs := \
	mt7988a-bananapi-bpi-r4-pro-8x.dtb \
```

### `arch/arm64/boot/dts/mediatek/Makefile:79`

Tags: `DTB_BUILD`

```make
	mt7988a-bananapi-bpi-r4-pro-cn14.dtbo \
	mt7988a-bananapi-bpi-r4-pro-emmc.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb
mt7988a-bananapi-bpi-r4-pro-8x-sd-dtbs := \
	mt7988a-bananapi-bpi-r4-pro-8x.dtb \
	mt7988a-bananapi-bpi-r4-pro-cn13.dtbo \
	mt7988a-bananapi-bpi-r4-pro-cn14.dtbo \
```

### `arch/arm64/boot/dts/mediatek/Makefile:81`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-8x-emmc.dtb
mt7988a-bananapi-bpi-r4-pro-8x-sd-dtbs := \
	mt7988a-bananapi-bpi-r4-pro-8x.dtb \
	mt7988a-bananapi-bpi-r4-pro-cn13.dtbo \
	mt7988a-bananapi-bpi-r4-pro-cn14.dtbo \
	mt7988a-bananapi-bpi-r4-pro-sd.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb
```

### `arch/arm64/boot/dts/mediatek/Makefile:82`

Tags: `DTBO_BUILD`

```make
mt7988a-bananapi-bpi-r4-pro-8x-sd-dtbs := \
	mt7988a-bananapi-bpi-r4-pro-8x.dtb \
	mt7988a-bananapi-bpi-r4-pro-cn13.dtbo \
	mt7988a-bananapi-bpi-r4-pro-cn14.dtbo \
	mt7988a-bananapi-bpi-r4-pro-sd.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb
mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15-dtbs := \
```

### `arch/arm64/boot/dts/mediatek/Makefile:83`

Tags: `DTBO_BUILD`

```make
	mt7988a-bananapi-bpi-r4-pro-8x.dtb \
	mt7988a-bananapi-bpi-r4-pro-cn13.dtbo \
	mt7988a-bananapi-bpi-r4-pro-cn14.dtbo \
	mt7988a-bananapi-bpi-r4-pro-sd.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb
mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15-dtbs := \
	mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb \
```

### `arch/arm64/boot/dts/mediatek/Makefile:85`

Tags: `DTB_BUILD`

```make
	mt7988a-bananapi-bpi-r4-pro-cn14.dtbo \
	mt7988a-bananapi-bpi-r4-pro-sd.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb
mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15-dtbs := \
	mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb \
	mt7988a-bananapi-bpi-r4-pro-cn14.dtbo \
	mt7988a-bananapi-bpi-r4-pro-cn15.dtbo
```

### `arch/arm64/boot/dts/mediatek/Makefile:87`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb
mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15-dtbs := \
	mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb \
	mt7988a-bananapi-bpi-r4-pro-cn14.dtbo \
	mt7988a-bananapi-bpi-r4-pro-cn15.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb
mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18-dtbs := \
```

### `arch/arm64/boot/dts/mediatek/Makefile:88`

Tags: `DTBO_BUILD`

```make
mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15-dtbs := \
	mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb \
	mt7988a-bananapi-bpi-r4-pro-cn14.dtbo \
	mt7988a-bananapi-bpi-r4-pro-cn15.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb
mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18-dtbs := \
	mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb \
```

### `arch/arm64/boot/dts/mediatek/Makefile:90`

Tags: `DTB_BUILD`

```make
	mt7988a-bananapi-bpi-r4-pro-cn14.dtbo \
	mt7988a-bananapi-bpi-r4-pro-cn15.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb
mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18-dtbs := \
	mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb \
	mt7988a-bananapi-bpi-r4-pro-cn13.dtbo \
	mt7988a-bananapi-bpi-r4-pro-cn18.dtbo
```

### `arch/arm64/boot/dts/mediatek/Makefile:92`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-8x-sd-cn15.dtb
mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18-dtbs := \
	mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb \
	mt7988a-bananapi-bpi-r4-pro-cn13.dtbo \
	mt7988a-bananapi-bpi-r4-pro-cn18.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt8167-pumpkin.dtb
```

### `arch/arm64/boot/dts/mediatek/Makefile:93`

Tags: `DTBO_BUILD`

```make
mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18-dtbs := \
	mt7988a-bananapi-bpi-r4-pro-8x-sd.dtb \
	mt7988a-bananapi-bpi-r4-pro-cn13.dtbo \
	mt7988a-bananapi-bpi-r4-pro-cn18.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt7988a-bananapi-bpi-r4-pro-8x-sd-cn18.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt8167-pumpkin.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt8173-elm.dtb
```

### `arch/arm64/boot/dts/mediatek/Makefile:178`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt8390-tungsten-smarc.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt8395-kontron-3-5-sbc-i1200.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt8395-radxa-nio-12l.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt8395-radxa-nio-12l-8-hd-panel.dtbo
mt8395-radxa-nio-12l-8-hd-panel-dtbs := mt8395-radxa-nio-12l.dtb mt8395-radxa-nio-12l-8-hd-panel.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt8395-radxa-nio-12l-8-hd-panel.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt8516-pumpkin.dtb
```

### `arch/arm64/boot/dts/mediatek/Makefile:179`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_MEDIATEK) += mt8395-kontron-3-5-sbc-i1200.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt8395-radxa-nio-12l.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt8395-radxa-nio-12l-8-hd-panel.dtbo
mt8395-radxa-nio-12l-8-hd-panel-dtbs := mt8395-radxa-nio-12l.dtb mt8395-radxa-nio-12l-8-hd-panel.dtbo
dtb-$(CONFIG_ARCH_MEDIATEK) += mt8395-radxa-nio-12l-8-hd-panel.dtb
dtb-$(CONFIG_ARCH_MEDIATEK) += mt8516-pumpkin.dtb

```

### `arch/arm64/boot/dts/broadcom/Makefile:4`

Tags: `DTB_BUILD`

```make
# SPDX-License-Identifier: GPL-2.0

# Enables support for device-tree overlays
DTC_FLAGS := -@

dtb-$(CONFIG_ARCH_BCM2835) += bcm2711-rpi-400.dtb \
			      bcm2711-rpi-4-b.dtb \
```

### `arch/arm64/boot/dts/renesas/Makefile:32`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A774E1) += r8a774e1-hihope-rzg2h-ex-mipi-2.1.dtb

dtb-$(CONFIG_ARCH_R8A77951) += r8a77951-salvator-x.dtb
r8a77951-salvator-x-panel-aa104xd12-dtbs := r8a77951-salvator-x.dtb salvator-panel-aa104xd12.dtbo
dtb-$(CONFIG_ARCH_R8A77951) += r8a77951-salvator-x-panel-aa104xd12.dtb
dtb-$(CONFIG_ARCH_R8A77951) += r8a77951-salvator-xs.dtb
r8a77951-salvator-xs-panel-aa104xd12-dtbs := r8a77951-salvator-xs.dtb salvator-panel-aa104xd12.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:35`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
r8a77951-salvator-x-panel-aa104xd12-dtbs := r8a77951-salvator-x.dtb salvator-panel-aa104xd12.dtbo
dtb-$(CONFIG_ARCH_R8A77951) += r8a77951-salvator-x-panel-aa104xd12.dtb
dtb-$(CONFIG_ARCH_R8A77951) += r8a77951-salvator-xs.dtb
r8a77951-salvator-xs-panel-aa104xd12-dtbs := r8a77951-salvator-xs.dtb salvator-panel-aa104xd12.dtbo
dtb-$(CONFIG_ARCH_R8A77951) += r8a77951-salvator-xs-panel-aa104xd12.dtb
dtb-$(CONFIG_ARCH_R8A77951) += r8a77951-ulcb.dtb
dtb-$(CONFIG_ARCH_R8A77951) += r8a77951-ulcb-kf.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:41`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A77951) += r8a77951-ulcb-kf.dtb

dtb-$(CONFIG_ARCH_R8A77960) += r8a77960-salvator-x.dtb
r8a77960-salvator-x-panel-aa104xd12-dtbs := r8a77960-salvator-x.dtb salvator-panel-aa104xd12.dtbo
dtb-$(CONFIG_ARCH_R8A77960) += r8a77960-salvator-x-panel-aa104xd12.dtb
dtb-$(CONFIG_ARCH_R8A77960) += r8a77960-salvator-xs.dtb
r8a77960-salvator-xs-panel-aa104xd12-dtbs := r8a77960-salvator-xs.dtb salvator-panel-aa104xd12.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:44`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
r8a77960-salvator-x-panel-aa104xd12-dtbs := r8a77960-salvator-x.dtb salvator-panel-aa104xd12.dtbo
dtb-$(CONFIG_ARCH_R8A77960) += r8a77960-salvator-x-panel-aa104xd12.dtb
dtb-$(CONFIG_ARCH_R8A77960) += r8a77960-salvator-xs.dtb
r8a77960-salvator-xs-panel-aa104xd12-dtbs := r8a77960-salvator-xs.dtb salvator-panel-aa104xd12.dtbo
dtb-$(CONFIG_ARCH_R8A77960) += r8a77960-salvator-xs-panel-aa104xd12.dtb
dtb-$(CONFIG_ARCH_R8A77960) += r8a77960-ulcb.dtb
dtb-$(CONFIG_ARCH_R8A77960) += r8a77960-ulcb-kf.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:50`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A77960) += r8a77960-ulcb-kf.dtb

dtb-$(CONFIG_ARCH_R8A77961) += r8a77961-salvator-xs.dtb
r8a77961-salvator-xs-panel-aa104xd12-dtbs := r8a77961-salvator-xs.dtb salvator-panel-aa104xd12.dtbo
dtb-$(CONFIG_ARCH_R8A77961) += r8a77961-salvator-xs-panel-aa104xd12.dtb
dtb-$(CONFIG_ARCH_R8A77961) += r8a77961-ulcb.dtb
dtb-$(CONFIG_ARCH_R8A77961) += r8a77961-ulcb-kf.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:56`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A77961) += r8a77961-ulcb-kf.dtb

dtb-$(CONFIG_ARCH_R8A77965) += r8a77965-salvator-x.dtb
r8a77965-salvator-x-panel-aa104xd12-dtbs := r8a77965-salvator-x.dtb salvator-panel-aa104xd12.dtbo
dtb-$(CONFIG_ARCH_R8A77965) += r8a77965-salvator-x-panel-aa104xd12.dtb
dtb-$(CONFIG_ARCH_R8A77965) += r8a77965-salvator-xs.dtb
r8a77965-salvator-xs-panel-aa104xd12-dtbs := r8a77965-salvator-xs.dtb salvator-panel-aa104xd12.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:59`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
r8a77965-salvator-x-panel-aa104xd12-dtbs := r8a77965-salvator-x.dtb salvator-panel-aa104xd12.dtbo
dtb-$(CONFIG_ARCH_R8A77965) += r8a77965-salvator-x-panel-aa104xd12.dtb
dtb-$(CONFIG_ARCH_R8A77965) += r8a77965-salvator-xs.dtb
r8a77965-salvator-xs-panel-aa104xd12-dtbs := r8a77965-salvator-xs.dtb salvator-panel-aa104xd12.dtbo
dtb-$(CONFIG_ARCH_R8A77965) += r8a77965-salvator-xs-panel-aa104xd12.dtb
dtb-$(CONFIG_ARCH_R8A77965) += r8a77965-ulcb.dtb
dtb-$(CONFIG_ARCH_R8A77965) += r8a77965-ulcb-kf.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:66`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A77965) += r8a779md-geist.dtb

dtb-$(CONFIG_ARCH_R8A77970) += r8a77970-eagle.dtb
dtb-$(CONFIG_ARCH_R8A77970) += r8a77970-eagle-function-expansion.dtbo
r8a77970-eagle-function-expansion-dtbs := r8a77970-eagle.dtb r8a77970-eagle-function-expansion.dtbo
dtb-$(CONFIG_ARCH_R8A77970) += r8a77970-eagle-function-expansion.dtb
dtb-$(CONFIG_ARCH_R8A77970) += r8a77970-v3msk.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:67`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_R8A77970) += r8a77970-eagle.dtb
dtb-$(CONFIG_ARCH_R8A77970) += r8a77970-eagle-function-expansion.dtbo
r8a77970-eagle-function-expansion-dtbs := r8a77970-eagle.dtb r8a77970-eagle-function-expansion.dtbo
dtb-$(CONFIG_ARCH_R8A77970) += r8a77970-eagle-function-expansion.dtb
dtb-$(CONFIG_ARCH_R8A77970) += r8a77970-v3msk.dtb

```

### `arch/arm64/boot/dts/renesas/Makefile:76`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A77980) += r8a77980a-condor-i.dtb

dtb-$(CONFIG_ARCH_R8A77990) += r8a77990-ebisu.dtb
r8a77990-ebisu-panel-aa104xd12-dtbs := r8a77990-ebisu.dtb draak-ebisu-panel-aa104xd12.dtbo
dtb-$(CONFIG_ARCH_R8A77990) += r8a77990-ebisu-panel-aa104xd12.dtb

dtb-$(CONFIG_ARCH_R8A77995) += r8a77995-draak.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:80`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A77990) += r8a77990-ebisu-panel-aa104xd12.dtb

dtb-$(CONFIG_ARCH_R8A77995) += r8a77995-draak.dtb
r8a77995-draak-panel-aa104xd12-dtbs := r8a77995-draak.dtb draak-ebisu-panel-aa104xd12.dtbo
dtb-$(CONFIG_ARCH_R8A77995) += r8a77995-draak-panel-aa104xd12.dtb

dtb-$(CONFIG_ARCH_R8A779A0) += r8a779a0-falcon.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:90`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g0-white-hawk.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g0-white-hawk-cpu.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += white-hawk-ard-audio-da7212.dtbo
r8a779g0-white-hawk-ard-audio-da7212-dtbs := r8a779g0-white-hawk.dtb white-hawk-ard-audio-da7212.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g0-white-hawk-ard-audio-da7212.dtb

```

### `arch/arm64/boot/dts/renesas/Makefile:91`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g0-white-hawk.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g0-white-hawk-cpu.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += white-hawk-ard-audio-da7212.dtbo
r8a779g0-white-hawk-ard-audio-da7212-dtbs := r8a779g0-white-hawk.dtb white-hawk-ard-audio-da7212.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g0-white-hawk-ard-audio-da7212.dtb

dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g2-white-hawk-single.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:95`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g0-white-hawk-ard-audio-da7212.dtb

dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g2-white-hawk-single.dtb
r8a779g2-white-hawk-single-ard-audio-da7212-dtbs := r8a779g2-white-hawk-single.dtb white-hawk-ard-audio-da7212.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g2-white-hawk-single-ard-audio-da7212.dtb

DTC_FLAGS_r8a779g3-sparrow-hawk += -Wno-spi_bus_bridge
```

### `arch/arm64/boot/dts/renesas/Makefile:100`

Tags: `DTBO_BUILD`

```make

DTC_FLAGS_r8a779g3-sparrow-hawk += -Wno-spi_bus_bridge
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j1-imx219.dtbo
r8a779g3-sparrow-hawk-camera-j1-imx219-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-camera-j1-imx219.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j1-imx219.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j1-imx462.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:101`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
DTC_FLAGS_r8a779g3-sparrow-hawk += -Wno-spi_bus_bridge
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j1-imx219.dtbo
r8a779g3-sparrow-hawk-camera-j1-imx219-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-camera-j1-imx219.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j1-imx219.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j1-imx462.dtbo
r8a779g3-sparrow-hawk-camera-j1-imx462-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-camera-j1-imx462.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:103`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j1-imx219.dtbo
r8a779g3-sparrow-hawk-camera-j1-imx219-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-camera-j1-imx219.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j1-imx219.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j1-imx462.dtbo
r8a779g3-sparrow-hawk-camera-j1-imx462-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-camera-j1-imx462.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j1-imx462.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j2-imx219.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:104`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
r8a779g3-sparrow-hawk-camera-j1-imx219-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-camera-j1-imx219.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j1-imx219.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j1-imx462.dtbo
r8a779g3-sparrow-hawk-camera-j1-imx462-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-camera-j1-imx462.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j1-imx462.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j2-imx219.dtbo
r8a779g3-sparrow-hawk-camera-j2-imx219-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-camera-j2-imx219.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:106`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j1-imx462.dtbo
r8a779g3-sparrow-hawk-camera-j1-imx462-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-camera-j1-imx462.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j1-imx462.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j2-imx219.dtbo
r8a779g3-sparrow-hawk-camera-j2-imx219-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-camera-j2-imx219.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j2-imx219.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j2-imx462.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:107`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
r8a779g3-sparrow-hawk-camera-j1-imx462-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-camera-j1-imx462.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j1-imx462.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j2-imx219.dtbo
r8a779g3-sparrow-hawk-camera-j2-imx219-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-camera-j2-imx219.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j2-imx219.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j2-imx462.dtbo
r8a779g3-sparrow-hawk-camera-j2-imx462-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-camera-j2-imx462.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:109`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j2-imx219.dtbo
r8a779g3-sparrow-hawk-camera-j2-imx219-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-camera-j2-imx219.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j2-imx219.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j2-imx462.dtbo
r8a779g3-sparrow-hawk-camera-j2-imx462-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-camera-j2-imx462.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j2-imx462.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-fan-argon40.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:110`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
r8a779g3-sparrow-hawk-camera-j2-imx219-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-camera-j2-imx219.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j2-imx219.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j2-imx462.dtbo
r8a779g3-sparrow-hawk-camera-j2-imx462-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-camera-j2-imx462.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j2-imx462.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-fan-argon40.dtbo
r8a779g3-sparrow-hawk-fan-argon40-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-fan-argon40.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:112`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j2-imx462.dtbo
r8a779g3-sparrow-hawk-camera-j2-imx462-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-camera-j2-imx462.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j2-imx462.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-fan-argon40.dtbo
r8a779g3-sparrow-hawk-fan-argon40-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-fan-argon40.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-fan-argon40.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-fan-pwm.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:113`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
r8a779g3-sparrow-hawk-camera-j2-imx462-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-camera-j2-imx462.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-camera-j2-imx462.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-fan-argon40.dtbo
r8a779g3-sparrow-hawk-fan-argon40-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-fan-argon40.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-fan-argon40.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-fan-pwm.dtbo
r8a779g3-sparrow-hawk-fan-pwm-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-fan-pwm.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:115`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-fan-argon40.dtbo
r8a779g3-sparrow-hawk-fan-argon40-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-fan-argon40.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-fan-argon40.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-fan-pwm.dtbo
r8a779g3-sparrow-hawk-fan-pwm-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-fan-pwm.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-fan-pwm.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-olimex-dsi-hdmi.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:116`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
r8a779g3-sparrow-hawk-fan-argon40-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-fan-argon40.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-fan-argon40.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-fan-pwm.dtbo
r8a779g3-sparrow-hawk-fan-pwm-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-fan-pwm.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-fan-pwm.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-olimex-dsi-hdmi.dtbo
r8a779g3-sparrow-hawk-olimex-dsi-hdmi-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-olimex-dsi-hdmi.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:118`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-fan-pwm.dtbo
r8a779g3-sparrow-hawk-fan-pwm-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-fan-pwm.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-fan-pwm.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-olimex-dsi-hdmi.dtbo
r8a779g3-sparrow-hawk-olimex-dsi-hdmi-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-olimex-dsi-hdmi.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-olimex-dsi-hdmi.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-rpi-display-2-5in.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:119`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
r8a779g3-sparrow-hawk-fan-pwm-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-fan-pwm.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-fan-pwm.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-olimex-dsi-hdmi.dtbo
r8a779g3-sparrow-hawk-olimex-dsi-hdmi-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-olimex-dsi-hdmi.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-olimex-dsi-hdmi.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-rpi-display-2-5in.dtbo
r8a779g3-sparrow-hawk-rpi-display-2-5in-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-rpi-display-2-5in.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:121`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-olimex-dsi-hdmi.dtbo
r8a779g3-sparrow-hawk-olimex-dsi-hdmi-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-olimex-dsi-hdmi.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-olimex-dsi-hdmi.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-rpi-display-2-5in.dtbo
r8a779g3-sparrow-hawk-rpi-display-2-5in-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-rpi-display-2-5in.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-rpi-display-2-5in.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-rpi-display-2-7in.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:122`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
r8a779g3-sparrow-hawk-olimex-dsi-hdmi-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-olimex-dsi-hdmi.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-olimex-dsi-hdmi.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-rpi-display-2-5in.dtbo
r8a779g3-sparrow-hawk-rpi-display-2-5in-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-rpi-display-2-5in.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-rpi-display-2-5in.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-rpi-display-2-7in.dtbo
r8a779g3-sparrow-hawk-rpi-display-2-7in-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-rpi-display-2-7in.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:124`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-rpi-display-2-5in.dtbo
r8a779g3-sparrow-hawk-rpi-display-2-5in-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-rpi-display-2-5in.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-rpi-display-2-5in.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-rpi-display-2-7in.dtbo
r8a779g3-sparrow-hawk-rpi-display-2-7in-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-rpi-display-2-7in.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-rpi-display-2-7in.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-ws-display-13in.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:125`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
r8a779g3-sparrow-hawk-rpi-display-2-5in-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-rpi-display-2-5in.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-rpi-display-2-5in.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-rpi-display-2-7in.dtbo
r8a779g3-sparrow-hawk-rpi-display-2-7in-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-rpi-display-2-7in.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-rpi-display-2-7in.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-ws-display-13in.dtbo
r8a779g3-sparrow-hawk-ws-display-13in-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-ws-display-13in.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:127`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-rpi-display-2-7in.dtbo
r8a779g3-sparrow-hawk-rpi-display-2-7in-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-rpi-display-2-7in.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-rpi-display-2-7in.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-ws-display-13in.dtbo
r8a779g3-sparrow-hawk-ws-display-13in-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-ws-display-13in.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-ws-display-13in.dtb

```

### `arch/arm64/boot/dts/renesas/Makefile:128`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
r8a779g3-sparrow-hawk-rpi-display-2-7in-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-rpi-display-2-7in.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-rpi-display-2-7in.dtb
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-ws-display-13in.dtbo
r8a779g3-sparrow-hawk-ws-display-13in-dtbs := r8a779g3-sparrow-hawk.dtb r8a779g3-sparrow-hawk-ws-display-13in.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-ws-display-13in.dtb

dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-white-hawk-single.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:132`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-sparrow-hawk-ws-display-13in.dtb

dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-white-hawk-single.dtb
r8a779g3-white-hawk-single-ard-audio-da7212-dtbs := r8a779g3-white-hawk-single.dtb white-hawk-ard-audio-da7212.dtbo
dtb-$(CONFIG_ARCH_R8A779G0) += r8a779g3-white-hawk-single-ard-audio-da7212.dtb

dtb-$(CONFIG_ARCH_R8A779H0) += r8a779h0-gray-hawk-single.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:140`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A779H0) += r8a779h2-gray-hawk-single.dtb

dtb-$(CONFIG_ARCH_R8A77951) += r8a779m1-salvator-xs.dtb
r8a779m1-salvator-xs-panel-aa104xd12-dtbs := r8a779m1-salvator-xs.dtb salvator-panel-aa104xd12.dtbo
dtb-$(CONFIG_ARCH_R8A77951) += r8a779m1-salvator-xs-panel-aa104xd12.dtb
dtb-$(CONFIG_ARCH_R8A77951) += r8a779m1-ulcb.dtb
dtb-$(CONFIG_ARCH_R8A77951) += r8a779m1-ulcb-kf.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:146`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A77951) += r8a779m1-ulcb-kf.dtb

dtb-$(CONFIG_ARCH_R8A77961) += r8a779m3-salvator-xs.dtb
r8a779m3-salvator-xs-panel-aa104xd12-dtbs := r8a779m3-salvator-xs.dtb salvator-panel-aa104xd12.dtbo
dtb-$(CONFIG_ARCH_R8A77961) += r8a779m3-salvator-xs-panel-aa104xd12.dtb
dtb-$(CONFIG_ARCH_R8A77961) += r8a779m3-ulcb.dtb
dtb-$(CONFIG_ARCH_R8A77961) += r8a779m3-ulcb-kf.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:152`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A77961) += r8a779m3-ulcb-kf.dtb

dtb-$(CONFIG_ARCH_R8A77965) += r8a779m5-salvator-xs.dtb
r8a779m5-salvator-xs-panel-aa104xd12-dtbs := r8a779m5-salvator-xs.dtb salvator-panel-aa104xd12.dtbo
dtb-$(CONFIG_ARCH_R8A77965) += r8a779m5-salvator-xs-panel-aa104xd12.dtb

dtb-$(CONFIG_ARCH_R8A78000) += r8a78000-ironhide.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:158`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R8A78000) += r8a78000-ironhide.dtb

dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc.dtb
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc-cru-csi-ov5645.dtbo
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc-du-adv7513.dtbo
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043-smarc-pmod.dtbo
r9a07g043u11-smarc-cru-csi-ov5645-dtbs := r9a07g043u11-smarc.dtb r9a07g043u11-smarc-cru-csi-ov5645.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:159`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc.dtb
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc-cru-csi-ov5645.dtbo
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc-du-adv7513.dtbo
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043-smarc-pmod.dtbo
r9a07g043u11-smarc-cru-csi-ov5645-dtbs := r9a07g043u11-smarc.dtb r9a07g043u11-smarc-cru-csi-ov5645.dtbo
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc-cru-csi-ov5645.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:160`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc.dtb
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc-cru-csi-ov5645.dtbo
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc-du-adv7513.dtbo
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043-smarc-pmod.dtbo
r9a07g043u11-smarc-cru-csi-ov5645-dtbs := r9a07g043u11-smarc.dtb r9a07g043u11-smarc-cru-csi-ov5645.dtbo
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc-cru-csi-ov5645.dtb
r9a07g043u11-smarc-du-adv7513-dtbs := r9a07g043u11-smarc.dtb r9a07g043u11-smarc-du-adv7513.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:161`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc-cru-csi-ov5645.dtbo
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc-du-adv7513.dtbo
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043-smarc-pmod.dtbo
r9a07g043u11-smarc-cru-csi-ov5645-dtbs := r9a07g043u11-smarc.dtb r9a07g043u11-smarc-cru-csi-ov5645.dtbo
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc-cru-csi-ov5645.dtb
r9a07g043u11-smarc-du-adv7513-dtbs := r9a07g043u11-smarc.dtb r9a07g043u11-smarc-du-adv7513.dtbo
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc-du-adv7513.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:163`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043-smarc-pmod.dtbo
r9a07g043u11-smarc-cru-csi-ov5645-dtbs := r9a07g043u11-smarc.dtb r9a07g043u11-smarc-cru-csi-ov5645.dtbo
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc-cru-csi-ov5645.dtb
r9a07g043u11-smarc-du-adv7513-dtbs := r9a07g043u11-smarc.dtb r9a07g043u11-smarc-du-adv7513.dtbo
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc-du-adv7513.dtb
r9a07g043u11-smarc-pmod-dtbs := r9a07g043u11-smarc.dtb r9a07g043-smarc-pmod.dtbo
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc-pmod.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:165`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc-cru-csi-ov5645.dtb
r9a07g043u11-smarc-du-adv7513-dtbs := r9a07g043u11-smarc.dtb r9a07g043u11-smarc-du-adv7513.dtbo
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc-du-adv7513.dtb
r9a07g043u11-smarc-pmod-dtbs := r9a07g043u11-smarc.dtb r9a07g043-smarc-pmod.dtbo
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc-pmod.dtb

dtb-$(CONFIG_ARCH_R9A07G044) += r9a07g044c2-smarc.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:169`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R9A07G043) += r9a07g043u11-smarc-pmod.dtb

dtb-$(CONFIG_ARCH_R9A07G044) += r9a07g044c2-smarc.dtb
dtb-$(CONFIG_ARCH_R9A07G044) += r9a07g044c2-smarc-cru-csi-ov5645.dtbo
r9a07g044c2-smarc-cru-csi-ov5645-dtbs := r9a07g044c2-smarc.dtb r9a07g044c2-smarc-cru-csi-ov5645.dtbo
dtb-$(CONFIG_ARCH_R9A07G044) += r9a07g044c2-smarc-cru-csi-ov5645.dtb

```

### `arch/arm64/boot/dts/renesas/Makefile:170`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_R9A07G044) += r9a07g044c2-smarc.dtb
dtb-$(CONFIG_ARCH_R9A07G044) += r9a07g044c2-smarc-cru-csi-ov5645.dtbo
r9a07g044c2-smarc-cru-csi-ov5645-dtbs := r9a07g044c2-smarc.dtb r9a07g044c2-smarc-cru-csi-ov5645.dtbo
dtb-$(CONFIG_ARCH_R9A07G044) += r9a07g044c2-smarc-cru-csi-ov5645.dtb

dtb-$(CONFIG_ARCH_R9A07G044) += r9a07g044l2-remi-pi.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:175`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_R9A07G044) += r9a07g044l2-remi-pi.dtb
dtb-$(CONFIG_ARCH_R9A07G044) += r9a07g044l2-smarc.dtb
dtb-$(CONFIG_ARCH_R9A07G044) += r9a07g044l2-smarc-cru-csi-ov5645.dtbo
r9a07g044l2-smarc-cru-csi-ov5645-dtbs := r9a07g044l2-smarc.dtb r9a07g044l2-smarc-cru-csi-ov5645.dtbo
dtb-$(CONFIG_ARCH_R9A07G044) += r9a07g044l2-smarc-cru-csi-ov5645.dtb

```

### `arch/arm64/boot/dts/renesas/Makefile:176`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R9A07G044) += r9a07g044l2-remi-pi.dtb
dtb-$(CONFIG_ARCH_R9A07G044) += r9a07g044l2-smarc.dtb
dtb-$(CONFIG_ARCH_R9A07G044) += r9a07g044l2-smarc-cru-csi-ov5645.dtbo
r9a07g044l2-smarc-cru-csi-ov5645-dtbs := r9a07g044l2-smarc.dtb r9a07g044l2-smarc-cru-csi-ov5645.dtbo
dtb-$(CONFIG_ARCH_R9A07G044) += r9a07g044l2-smarc-cru-csi-ov5645.dtb

dtb-$(CONFIG_ARCH_R9A07G054) += r9a07g054l2-smarc.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:180`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R9A07G044) += r9a07g044l2-smarc-cru-csi-ov5645.dtb

dtb-$(CONFIG_ARCH_R9A07G054) += r9a07g054l2-smarc.dtb
dtb-$(CONFIG_ARCH_R9A07G054) += r9a07g054l2-smarc-cru-csi-ov5645.dtbo
r9a07g054l2-smarc-cru-csi-ov5645-dtbs := r9a07g054l2-smarc.dtb r9a07g054l2-smarc-cru-csi-ov5645.dtbo
dtb-$(CONFIG_ARCH_R9A07G054) += r9a07g054l2-smarc-cru-csi-ov5645.dtb

```

### `arch/arm64/boot/dts/renesas/Makefile:181`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_R9A07G054) += r9a07g054l2-smarc.dtb
dtb-$(CONFIG_ARCH_R9A07G054) += r9a07g054l2-smarc-cru-csi-ov5645.dtbo
r9a07g054l2-smarc-cru-csi-ov5645-dtbs := r9a07g054l2-smarc.dtb r9a07g054l2-smarc-cru-csi-ov5645.dtbo
dtb-$(CONFIG_ARCH_R9A07G054) += r9a07g054l2-smarc-cru-csi-ov5645.dtb

dtb-$(CONFIG_ARCH_R9A08G045) += r9a08g045s33-smarc.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:185`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R9A07G054) += r9a07g054l2-smarc-cru-csi-ov5645.dtb

dtb-$(CONFIG_ARCH_R9A08G045) += r9a08g045s33-smarc.dtb
dtb-$(CONFIG_ARCH_R9A08G045) += r9a08g045s33-smarc-pmod1-type-3a.dtbo
r9a08g045s33-smarc-pmod1-type-3a-dtbs := r9a08g045s33-smarc.dtb r9a08g045s33-smarc-pmod1-type-3a.dtbo
dtb-$(CONFIG_ARCH_R9A08G045) += r9a08g045s33-smarc-pmod1-type-3a.dtb

```

### `arch/arm64/boot/dts/renesas/Makefile:186`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_R9A08G045) += r9a08g045s33-smarc.dtb
dtb-$(CONFIG_ARCH_R9A08G045) += r9a08g045s33-smarc-pmod1-type-3a.dtbo
r9a08g045s33-smarc-pmod1-type-3a-dtbs := r9a08g045s33-smarc.dtb r9a08g045s33-smarc-pmod1-type-3a.dtbo
dtb-$(CONFIG_ARCH_R9A08G045) += r9a08g045s33-smarc-pmod1-type-3a.dtb

dtb-$(CONFIG_ARCH_R9A08G046) += r9a08g046l48-smarc.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:194`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R9A09G011) += r9a09g011-v2mevk2.dtb

dtb-$(CONFIG_ARCH_R9A09G047) += r9a09g047e57-smarc.dtb
dtb-$(CONFIG_ARCH_R9A09G047) += r9a09g047e57-smarc-cru-csi-ov5645.dtbo
r9a09g047e57-smarc-cru-csi-ov5645-dtbs := r9a09g047e57-smarc.dtb r9a09g047e57-smarc-cru-csi-ov5645.dtbo
dtb-$(CONFIG_ARCH_R9A09G047) += r9a09g047e57-smarc-cru-csi-ov5645.dtb

```

### `arch/arm64/boot/dts/renesas/Makefile:195`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_R9A09G047) += r9a09g047e57-smarc.dtb
dtb-$(CONFIG_ARCH_R9A09G047) += r9a09g047e57-smarc-cru-csi-ov5645.dtbo
r9a09g047e57-smarc-cru-csi-ov5645-dtbs := r9a09g047e57-smarc.dtb r9a09g047e57-smarc-cru-csi-ov5645.dtbo
dtb-$(CONFIG_ARCH_R9A09G047) += r9a09g047e57-smarc-cru-csi-ov5645.dtb

dtb-$(CONFIG_ARCH_R9A09G056) += r9a09g056n48-rzv2n-evk.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:199`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R9A09G047) += r9a09g047e57-smarc-cru-csi-ov5645.dtb

dtb-$(CONFIG_ARCH_R9A09G056) += r9a09g056n48-rzv2n-evk.dtb
dtb-$(CONFIG_ARCH_R9A09G056) += rzv2-evk-cn15-emmc.dtbo
r9a09g056n48-rzv2n-evk-cn15-emmc-dtbs := r9a09g056n48-rzv2n-evk.dtb rzv2-evk-cn15-emmc.dtbo
dtb-$(CONFIG_ARCH_R9A09G056) += r9a09g056n48-rzv2n-evk-cn15-emmc.dtb
dtb-$(CONFIG_ARCH_R9A09G056) += rzv2-evk-cn15-sd.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:200`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_R9A09G056) += r9a09g056n48-rzv2n-evk.dtb
dtb-$(CONFIG_ARCH_R9A09G056) += rzv2-evk-cn15-emmc.dtbo
r9a09g056n48-rzv2n-evk-cn15-emmc-dtbs := r9a09g056n48-rzv2n-evk.dtb rzv2-evk-cn15-emmc.dtbo
dtb-$(CONFIG_ARCH_R9A09G056) += r9a09g056n48-rzv2n-evk-cn15-emmc.dtb
dtb-$(CONFIG_ARCH_R9A09G056) += rzv2-evk-cn15-sd.dtbo
r9a09g056n48-rzv2n-evk-cn15-sd-dtbs := r9a09g056n48-rzv2n-evk.dtb rzv2-evk-cn15-sd.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:202`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R9A09G056) += rzv2-evk-cn15-emmc.dtbo
r9a09g056n48-rzv2n-evk-cn15-emmc-dtbs := r9a09g056n48-rzv2n-evk.dtb rzv2-evk-cn15-emmc.dtbo
dtb-$(CONFIG_ARCH_R9A09G056) += r9a09g056n48-rzv2n-evk-cn15-emmc.dtb
dtb-$(CONFIG_ARCH_R9A09G056) += rzv2-evk-cn15-sd.dtbo
r9a09g056n48-rzv2n-evk-cn15-sd-dtbs := r9a09g056n48-rzv2n-evk.dtb rzv2-evk-cn15-sd.dtbo
dtb-$(CONFIG_ARCH_R9A09G056) += r9a09g056n48-rzv2n-evk-cn15-sd.dtb

```

### `arch/arm64/boot/dts/renesas/Makefile:203`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
r9a09g056n48-rzv2n-evk-cn15-emmc-dtbs := r9a09g056n48-rzv2n-evk.dtb rzv2-evk-cn15-emmc.dtbo
dtb-$(CONFIG_ARCH_R9A09G056) += r9a09g056n48-rzv2n-evk-cn15-emmc.dtb
dtb-$(CONFIG_ARCH_R9A09G056) += rzv2-evk-cn15-sd.dtbo
r9a09g056n48-rzv2n-evk-cn15-sd-dtbs := r9a09g056n48-rzv2n-evk.dtb rzv2-evk-cn15-sd.dtbo
dtb-$(CONFIG_ARCH_R9A09G056) += r9a09g056n48-rzv2n-evk-cn15-sd.dtb

dtb-$(CONFIG_ARCH_R9A09G057) += r9a09g057h44-rzv2h-evk.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:207`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R9A09G056) += r9a09g056n48-rzv2n-evk-cn15-sd.dtb

dtb-$(CONFIG_ARCH_R9A09G057) += r9a09g057h44-rzv2h-evk.dtb
dtb-$(CONFIG_ARCH_R9A09G057) += rzv2-evk-cn15-emmc.dtbo
r9a09g057h44-rzv2h-evk-cn15-emmc-dtbs := r9a09g057h44-rzv2h-evk.dtb rzv2-evk-cn15-emmc.dtbo
dtb-$(CONFIG_ARCH_R9A09G057) += r9a09g057h44-rzv2h-evk-cn15-emmc.dtb
dtb-$(CONFIG_ARCH_R9A09G057) += rzv2-evk-cn15-sd.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:208`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_R9A09G057) += r9a09g057h44-rzv2h-evk.dtb
dtb-$(CONFIG_ARCH_R9A09G057) += rzv2-evk-cn15-emmc.dtbo
r9a09g057h44-rzv2h-evk-cn15-emmc-dtbs := r9a09g057h44-rzv2h-evk.dtb rzv2-evk-cn15-emmc.dtbo
dtb-$(CONFIG_ARCH_R9A09G057) += r9a09g057h44-rzv2h-evk-cn15-emmc.dtb
dtb-$(CONFIG_ARCH_R9A09G057) += rzv2-evk-cn15-sd.dtbo
r9a09g057h44-rzv2h-evk-cn15-sd-dtbs := r9a09g057h44-rzv2h-evk.dtb rzv2-evk-cn15-sd.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:210`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R9A09G057) += rzv2-evk-cn15-emmc.dtbo
r9a09g057h44-rzv2h-evk-cn15-emmc-dtbs := r9a09g057h44-rzv2h-evk.dtb rzv2-evk-cn15-emmc.dtbo
dtb-$(CONFIG_ARCH_R9A09G057) += r9a09g057h44-rzv2h-evk-cn15-emmc.dtb
dtb-$(CONFIG_ARCH_R9A09G057) += rzv2-evk-cn15-sd.dtbo
r9a09g057h44-rzv2h-evk-cn15-sd-dtbs := r9a09g057h44-rzv2h-evk.dtb rzv2-evk-cn15-sd.dtbo
dtb-$(CONFIG_ARCH_R9A09G057) += r9a09g057h44-rzv2h-evk-cn15-sd.dtb
dtb-$(CONFIG_ARCH_R9A09G057) += r9a09g057h48-kakip.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:211`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
r9a09g057h44-rzv2h-evk-cn15-emmc-dtbs := r9a09g057h44-rzv2h-evk.dtb rzv2-evk-cn15-emmc.dtbo
dtb-$(CONFIG_ARCH_R9A09G057) += r9a09g057h44-rzv2h-evk-cn15-emmc.dtb
dtb-$(CONFIG_ARCH_R9A09G057) += rzv2-evk-cn15-sd.dtbo
r9a09g057h44-rzv2h-evk-cn15-sd-dtbs := r9a09g057h44-rzv2h-evk.dtb rzv2-evk-cn15-sd.dtbo
dtb-$(CONFIG_ARCH_R9A09G057) += r9a09g057h44-rzv2h-evk-cn15-sd.dtb
dtb-$(CONFIG_ARCH_R9A09G057) += r9a09g057h48-kakip.dtb
dtb-$(CONFIG_ARCH_R9A09G057) += r9a09g057h48-kakip-pixpaper.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:214`

Tags: `DTBO_BUILD`

```make
r9a09g057h44-rzv2h-evk-cn15-sd-dtbs := r9a09g057h44-rzv2h-evk.dtb rzv2-evk-cn15-sd.dtbo
dtb-$(CONFIG_ARCH_R9A09G057) += r9a09g057h44-rzv2h-evk-cn15-sd.dtb
dtb-$(CONFIG_ARCH_R9A09G057) += r9a09g057h48-kakip.dtb
dtb-$(CONFIG_ARCH_R9A09G057) += r9a09g057h48-kakip-pixpaper.dtbo
r9a09g057h48-kakip-pixpaper-dtbs := r9a09g057h48-kakip.dtb r9a09g057h48-kakip-pixpaper.dtbo
dtb-$(CONFIG_ARCH_R9A09G057) += r9a09g057h48-kakip-pixpaper.dtb

```

### `arch/arm64/boot/dts/renesas/Makefile:215`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R9A09G057) += r9a09g057h44-rzv2h-evk-cn15-sd.dtb
dtb-$(CONFIG_ARCH_R9A09G057) += r9a09g057h48-kakip.dtb
dtb-$(CONFIG_ARCH_R9A09G057) += r9a09g057h48-kakip-pixpaper.dtbo
r9a09g057h48-kakip-pixpaper-dtbs := r9a09g057h48-kakip.dtb r9a09g057h48-kakip-pixpaper.dtbo
dtb-$(CONFIG_ARCH_R9A09G057) += r9a09g057h48-kakip-pixpaper.dtb

dtb-$(CONFIG_ARCH_R9A09G077) += r9a09g077m44-rzt2h-evk.dtb
```

### `arch/arm64/boot/dts/renesas/Makefile:222`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk.dtb

dtb-$(CONFIG_ARCH_RCAR_GEN3) += draak-ebisu-panel-aa104xd12.dtbo
dtb-$(CONFIG_ARCH_RCAR_GEN3) += salvator-panel-aa104xd12.dtbo
```

### `arch/arm64/boot/dts/renesas/Makefile:223`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_R9A09G087) += r9a09g087m44-rzn2h-evk.dtb

dtb-$(CONFIG_ARCH_RCAR_GEN3) += draak-ebisu-panel-aa104xd12.dtbo
dtb-$(CONFIG_ARCH_RCAR_GEN3) += salvator-panel-aa104xd12.dtbo

```

### `arch/arm64/boot/dts/ti/Makefile:12`

Tags: `DTB_BUILD`

```make
# alphabetically.

# Boards with AM62x SoC
k3-am625-verdin-nonwifi-dahlia-dsi-to-hdmi-dtbs := k3-am625-verdin-nonwifi-dahlia.dtb \
	k3-am625-verdin-dsi-to-hdmi.dtbo
k3-am625-verdin-nonwifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := \
	k3-am625-verdin-nonwifi-dahlia.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:13`

Tags: `DTBO_BUILD`

```make

# Boards with AM62x SoC
k3-am625-verdin-nonwifi-dahlia-dsi-to-hdmi-dtbs := k3-am625-verdin-nonwifi-dahlia.dtb \
	k3-am625-verdin-dsi-to-hdmi.dtbo
k3-am625-verdin-nonwifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := \
	k3-am625-verdin-nonwifi-dahlia.dtb \
	k3-am625-verdin-panel-cap-touch-10inch-dsi.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:14`

Tags: `DTB_BUILD`

```make
# Boards with AM62x SoC
k3-am625-verdin-nonwifi-dahlia-dsi-to-hdmi-dtbs := k3-am625-verdin-nonwifi-dahlia.dtb \
	k3-am625-verdin-dsi-to-hdmi.dtbo
k3-am625-verdin-nonwifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := \
	k3-am625-verdin-nonwifi-dahlia.dtb \
	k3-am625-verdin-panel-cap-touch-10inch-dsi.dtbo
k3-am625-verdin-nonwifi-dev-dsi-to-hdmi-dtbs := k3-am625-verdin-nonwifi-dev.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:16`

Tags: `DTBO_BUILD`

```make
	k3-am625-verdin-dsi-to-hdmi.dtbo
k3-am625-verdin-nonwifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := \
	k3-am625-verdin-nonwifi-dahlia.dtb \
	k3-am625-verdin-panel-cap-touch-10inch-dsi.dtbo
k3-am625-verdin-nonwifi-dev-dsi-to-hdmi-dtbs := k3-am625-verdin-nonwifi-dev.dtb \
	k3-am625-verdin-dsi-to-hdmi.dtbo
k3-am625-verdin-wifi-dahlia-dsi-to-hdmi-dtbs := k3-am625-verdin-wifi-dahlia.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:17`

Tags: `DTB_BUILD`

```make
k3-am625-verdin-nonwifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := \
	k3-am625-verdin-nonwifi-dahlia.dtb \
	k3-am625-verdin-panel-cap-touch-10inch-dsi.dtbo
k3-am625-verdin-nonwifi-dev-dsi-to-hdmi-dtbs := k3-am625-verdin-nonwifi-dev.dtb \
	k3-am625-verdin-dsi-to-hdmi.dtbo
k3-am625-verdin-wifi-dahlia-dsi-to-hdmi-dtbs := k3-am625-verdin-wifi-dahlia.dtb \
	k3-am625-verdin-dsi-to-hdmi.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:18`

Tags: `DTBO_BUILD`

```make
	k3-am625-verdin-nonwifi-dahlia.dtb \
	k3-am625-verdin-panel-cap-touch-10inch-dsi.dtbo
k3-am625-verdin-nonwifi-dev-dsi-to-hdmi-dtbs := k3-am625-verdin-nonwifi-dev.dtb \
	k3-am625-verdin-dsi-to-hdmi.dtbo
k3-am625-verdin-wifi-dahlia-dsi-to-hdmi-dtbs := k3-am625-verdin-wifi-dahlia.dtb \
	k3-am625-verdin-dsi-to-hdmi.dtbo
k3-am625-verdin-wifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:19`

Tags: `DTB_BUILD`

```make
	k3-am625-verdin-panel-cap-touch-10inch-dsi.dtbo
k3-am625-verdin-nonwifi-dev-dsi-to-hdmi-dtbs := k3-am625-verdin-nonwifi-dev.dtb \
	k3-am625-verdin-dsi-to-hdmi.dtbo
k3-am625-verdin-wifi-dahlia-dsi-to-hdmi-dtbs := k3-am625-verdin-wifi-dahlia.dtb \
	k3-am625-verdin-dsi-to-hdmi.dtbo
k3-am625-verdin-wifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := \
	k3-am625-verdin-wifi-dahlia.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:20`

Tags: `DTBO_BUILD`

```make
k3-am625-verdin-nonwifi-dev-dsi-to-hdmi-dtbs := k3-am625-verdin-nonwifi-dev.dtb \
	k3-am625-verdin-dsi-to-hdmi.dtbo
k3-am625-verdin-wifi-dahlia-dsi-to-hdmi-dtbs := k3-am625-verdin-wifi-dahlia.dtb \
	k3-am625-verdin-dsi-to-hdmi.dtbo
k3-am625-verdin-wifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := \
	k3-am625-verdin-wifi-dahlia.dtb \
	k3-am625-verdin-panel-cap-touch-10inch-dsi.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:21`

Tags: `DTB_BUILD`

```make
	k3-am625-verdin-dsi-to-hdmi.dtbo
k3-am625-verdin-wifi-dahlia-dsi-to-hdmi-dtbs := k3-am625-verdin-wifi-dahlia.dtb \
	k3-am625-verdin-dsi-to-hdmi.dtbo
k3-am625-verdin-wifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := \
	k3-am625-verdin-wifi-dahlia.dtb \
	k3-am625-verdin-panel-cap-touch-10inch-dsi.dtbo
k3-am625-verdin-wifi-dev-dsi-to-hdmi-dtbs := k3-am625-verdin-wifi-dev.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:23`

Tags: `DTBO_BUILD`

```make
	k3-am625-verdin-dsi-to-hdmi.dtbo
k3-am625-verdin-wifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := \
	k3-am625-verdin-wifi-dahlia.dtb \
	k3-am625-verdin-panel-cap-touch-10inch-dsi.dtbo
k3-am625-verdin-wifi-dev-dsi-to-hdmi-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-beagleplay.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:24`

Tags: `DTB_BUILD`

```make
k3-am625-verdin-wifi-dahlia-panel-cap-touch-10inch-dsi-dtbs := \
	k3-am625-verdin-wifi-dahlia.dtb \
	k3-am625-verdin-panel-cap-touch-10inch-dsi.dtbo
k3-am625-verdin-wifi-dev-dsi-to-hdmi-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-beagleplay.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-beagleplay-csi2-ov5640.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:25`

Tags: `DTBO_BUILD`

```make
	k3-am625-verdin-wifi-dahlia.dtb \
	k3-am625-verdin-panel-cap-touch-10inch-dsi.dtbo
k3-am625-verdin-wifi-dev-dsi-to-hdmi-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-beagleplay.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-beagleplay-csi2-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-beagleplay-csi2-tevi-ov5640.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:27`

Tags: `DTBO_BUILD`

```make
k3-am625-verdin-wifi-dev-dsi-to-hdmi-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-beagleplay.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-beagleplay-csi2-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-beagleplay-csi2-tevi-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-beagleplay-lincolntech-lcd185-panel.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-phyboard-lyra-rdk.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:28`

Tags: `DTBO_BUILD`

```make
	k3-am625-verdin-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-beagleplay.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-beagleplay-csi2-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-beagleplay-csi2-tevi-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-beagleplay-lincolntech-lcd185-panel.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-phyboard-lyra-rdk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-sk.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:29`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am625-beagleplay.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-beagleplay-csi2-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-beagleplay-csi2-tevi-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-beagleplay-lincolntech-lcd185-panel.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-phyboard-lyra-rdk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-sk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-sk-microtips-mf101hie-panel.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:32`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am625-beagleplay-lincolntech-lcd185-panel.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-phyboard-lyra-rdk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-sk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-sk-microtips-mf101hie-panel.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-tqma62xx-mba62xx.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-var-som-symphony.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-mezzanine-can.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:35`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am625-sk-microtips-mf101hie-panel.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-tqma62xx-mba62xx.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-var-som-symphony.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-mezzanine-can.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds-v2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-nau8822-btl.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:36`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am625-tqma62xx-mba62xx.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-var-som-symphony.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-mezzanine-can.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds-v2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-nau8822-btl.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dsi-to-hdmi.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:37`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am625-var-som-symphony.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-mezzanine-can.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds-v2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-nau8822-btl.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dsi-to-lvds-panel-cap-touch-10inch.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:38`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-mezzanine-can.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds-v2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-nau8822-btl.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dsi-to-lvds-panel-cap-touch-10inch.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dsi-to-lvds-v2-panel-cap-touch-10inch.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:39`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds-v2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-nau8822-btl.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dsi-to-lvds-panel-cap-touch-10inch.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dsi-to-lvds-v2-panel-cap-touch-10inch.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-nonwifi-dahlia-dsi-to-hdmi.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:40`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds-v2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-nau8822-btl.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dsi-to-lvds-panel-cap-touch-10inch.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dsi-to-lvds-v2-panel-cap-touch-10inch.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-nonwifi-dahlia-dsi-to-hdmi.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-nonwifi-dahlia-panel-cap-touch-10inch-dsi.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:41`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dev-nau8822-btl.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dsi-to-lvds-panel-cap-touch-10inch.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-dsi-to-lvds-v2-panel-cap-touch-10inch.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-nonwifi-dahlia-dsi-to-hdmi.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-nonwifi-dahlia-panel-cap-touch-10inch-dsi.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-nonwifi-dahlia.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:51`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-nonwifi-mallow.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-nonwifi-yavia.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-nonwifi-zinnia.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-ov5640-24mhz.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-10inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-10inch-lvds.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:52`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-nonwifi-yavia.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-nonwifi-zinnia.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-ov5640-24mhz.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-10inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-10inch-lvds.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-10inch-lvds-v2.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:53`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-nonwifi-zinnia.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-ov5640-24mhz.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-10inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-10inch-lvds.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-10inch-lvds-v2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-7inch-dsi.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:54`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-ov5640-24mhz.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-10inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-10inch-lvds.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-10inch-lvds-v2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-7inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-rpi-display-2-7in.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:55`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-10inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-10inch-lvds.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-10inch-lvds-v2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-7inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-rpi-display-2-7in.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-wifi-dahlia-dsi-to-hdmi.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:56`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-10inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-10inch-lvds.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-10inch-lvds-v2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-7inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-rpi-display-2-7in.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-wifi-dahlia-dsi-to-hdmi.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-wifi-dahlia-panel-cap-touch-10inch-dsi.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:57`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-10inch-lvds.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-10inch-lvds-v2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-panel-cap-touch-7inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-rpi-display-2-7in.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-wifi-dahlia-dsi-to-hdmi.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-wifi-dahlia-panel-cap-touch-10inch-dsi.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-wifi-dahlia.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:67`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-wifi-mallow.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-wifi-yavia.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-wifi-zinnia.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am62x-phyboard-lyra-gpio-fan.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62-lp-sk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am62-lp-sk-nand.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62-phyboard-lyra-oldi-lcd185.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:69`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am625-verdin-wifi-zinnia.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am62x-phyboard-lyra-gpio-fan.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62-lp-sk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am62-lp-sk-nand.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62-phyboard-lyra-oldi-lcd185.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62-pocketbeagle2.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am6254atl-sk.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:70`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am62x-phyboard-lyra-gpio-fan.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62-lp-sk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am62-lp-sk-nand.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62-phyboard-lyra-oldi-lcd185.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62-pocketbeagle2.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am6254atl-sk.dtb

```

### `arch/arm64/boot/dts/ti/Makefile:88`

Tags: `DTBO_BUILD`

```make
# Boards with AM62Px SoC
dtb-$(CONFIG_ARCH_K3) += k3-am62p5-sk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am62p5-var-som-symphony.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am62p5-verdin-dev-nau8822-btl.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62p5-verdin-nonwifi-dahlia.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am62p5-verdin-nonwifi-dev.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am62p5-verdin-nonwifi-ivy.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:94`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am62p5-verdin-nonwifi-ivy.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am62p5-verdin-nonwifi-mallow.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am62p5-verdin-nonwifi-yavia.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am62p5-verdin-ov5640-24mhz.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62p5-verdin-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62p5-verdin-wifi-dahlia.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am62p5-verdin-wifi-dev.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:95`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am62p5-verdin-nonwifi-mallow.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am62p5-verdin-nonwifi-yavia.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am62p5-verdin-ov5640-24mhz.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62p5-verdin-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62p5-verdin-wifi-dahlia.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am62p5-verdin-wifi-dev.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am62p5-verdin-wifi-ivy.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:103`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am62p5-verdin-wifi-yavia.dtb

# Common overlays for SK-AM62* family of boards
dtb-$(CONFIG_ARCH_K3) += k3-am62x-sk-csi2-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62x-sk-csi2-tevi-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62x-sk-csi2-imx219.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62x-sk-hdmi-audio.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:104`

Tags: `DTBO_BUILD`

```make

# Common overlays for SK-AM62* family of boards
dtb-$(CONFIG_ARCH_K3) += k3-am62x-sk-csi2-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62x-sk-csi2-tevi-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62x-sk-csi2-imx219.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62x-sk-hdmi-audio.dtbo

```

### `arch/arm64/boot/dts/ti/Makefile:105`

Tags: `DTBO_BUILD`

```make
# Common overlays for SK-AM62* family of boards
dtb-$(CONFIG_ARCH_K3) += k3-am62x-sk-csi2-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62x-sk-csi2-tevi-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62x-sk-csi2-imx219.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62x-sk-hdmi-audio.dtbo

# Common overlays for Verdin AM62 and AM62P family of boards
```

### `arch/arm64/boot/dts/ti/Makefile:106`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am62x-sk-csi2-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62x-sk-csi2-tevi-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62x-sk-csi2-imx219.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am62x-sk-hdmi-audio.dtbo

# Common overlays for Verdin AM62 and AM62P family of boards
dtb-$(CONFIG_ARCH_K3) += k3-am62x-verdin-uart4-mcu.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:109`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am62x-sk-hdmi-audio.dtbo

# Common overlays for Verdin AM62 and AM62P family of boards
dtb-$(CONFIG_ARCH_K3) += k3-am62x-verdin-uart4-mcu.dtbo

# Boards with AM64x SoC
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:113`

Tags: `DTBO_BUILD`

```make

# Boards with AM64x SoC
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm-icssg0.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm-icssg1-dualemac.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm-icssg1-dualemac-mii.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm-pcie0-ep.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:114`

Tags: `DTBO_BUILD`

```make
# Boards with AM64x SoC
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm-icssg0.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm-icssg1-dualemac.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm-icssg1-dualemac-mii.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-hummingboard-t.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:115`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm-icssg0.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm-icssg1-dualemac.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm-icssg1-dualemac-mii.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-hummingboard-t.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am642-hummingboard-t-pcie.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:116`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm-icssg0.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm-icssg1-dualemac.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm-icssg1-dualemac-mii.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-hummingboard-t.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am642-hummingboard-t-pcie.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am642-hummingboard-t-usb3.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:120`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am642-hummingboard-t.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am642-hummingboard-t-pcie.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am642-hummingboard-t-usb3.dtb
k3-am642-evm-nand-dtbs := k3-am642-evm.dtb k3-am642-evm-nand.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm-nand.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-rdk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-gpio-fan.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:123`

Tags: `DTBO_BUILD`

```make
k3-am642-evm-nand-dtbs := k3-am642-evm.dtb k3-am642-evm-nand.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm-nand.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-rdk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-gpio-fan.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-pcie-usb2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-x27-gpio1-spi1-uart3.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-peb-c-010.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:124`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am642-evm-nand.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-rdk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-gpio-fan.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-pcie-usb2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-x27-gpio1-spi1-uart3.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-peb-c-010.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-sk.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:125`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-rdk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-gpio-fan.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-pcie-usb2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-x27-gpio1-spi1-uart3.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-peb-c-010.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-sk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am642-tqma64xxl-mbax4xxl.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:126`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-gpio-fan.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-pcie-usb2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-x27-gpio1-spi1-uart3.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-peb-c-010.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-sk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am642-tqma64xxl-mbax4xxl.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am64-tqma64xxl-mbax4xxl-sdcard.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:129`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am642-phyboard-electra-peb-c-010.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am642-sk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am642-tqma64xxl-mbax4xxl.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am64-tqma64xxl-mbax4xxl-sdcard.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am64-tqma64xxl-mbax4xxl-wlan.dtbo

# Common overlays for the phyCORE-AM6* family of boards
```

### `arch/arm64/boot/dts/ti/Makefile:130`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am642-sk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am642-tqma64xxl-mbax4xxl.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am64-tqma64xxl-mbax4xxl-sdcard.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am64-tqma64xxl-mbax4xxl-wlan.dtbo

# Common overlays for the phyCORE-AM6* family of boards
dtb-$(CONFIG_ARCH_K3) += k3-am6xx-phycore-disable-eth-phy.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:133`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am64-tqma64xxl-mbax4xxl-wlan.dtbo

# Common overlays for the phyCORE-AM6* family of boards
dtb-$(CONFIG_ARCH_K3) += k3-am6xx-phycore-disable-eth-phy.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am6xx-phycore-disable-rtc.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am6xx-phycore-disable-spi-nor.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am6xx-phycore-qspi-nor.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:134`

Tags: `DTBO_BUILD`

```make

# Common overlays for the phyCORE-AM6* family of boards
dtb-$(CONFIG_ARCH_K3) += k3-am6xx-phycore-disable-eth-phy.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am6xx-phycore-disable-rtc.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am6xx-phycore-disable-spi-nor.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am6xx-phycore-qspi-nor.dtbo

```

### `arch/arm64/boot/dts/ti/Makefile:135`

Tags: `DTBO_BUILD`

```make
# Common overlays for the phyCORE-AM6* family of boards
dtb-$(CONFIG_ARCH_K3) += k3-am6xx-phycore-disable-eth-phy.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am6xx-phycore-disable-rtc.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am6xx-phycore-disable-spi-nor.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am6xx-phycore-qspi-nor.dtbo

# Boards with AM65x SoC
```

### `arch/arm64/boot/dts/ti/Makefile:136`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am6xx-phycore-disable-eth-phy.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am6xx-phycore-disable-rtc.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am6xx-phycore-disable-spi-nor.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am6xx-phycore-qspi-nor.dtbo

# Boards with AM65x SoC
k3-am654-gp-evm-dtbs := k3-am654-base-board.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:139`

Tags: `DTB_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am6xx-phycore-qspi-nor.dtbo

# Boards with AM65x SoC
k3-am654-gp-evm-dtbs := k3-am654-base-board.dtb \
	k3-am654-base-board-rocktech-rk101-panel.dtbo \
	k3-am654-pcie-usb3.dtbo
k3-am654-evm-dtbs := k3-am654-base-board.dtb k3-am654-icssg2.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:140`

Tags: `DTBO_BUILD`

```make

# Boards with AM65x SoC
k3-am654-gp-evm-dtbs := k3-am654-base-board.dtb \
	k3-am654-base-board-rocktech-rk101-panel.dtbo \
	k3-am654-pcie-usb3.dtbo
k3-am654-evm-dtbs := k3-am654-base-board.dtb k3-am654-icssg2.dtbo
k3-am654-idk-dtbs := k3-am654-evm.dtb k3-am654-idk.dtbo k3-am654-pcie-usb2.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:141`

Tags: `DTBO_BUILD`

```make
# Boards with AM65x SoC
k3-am654-gp-evm-dtbs := k3-am654-base-board.dtb \
	k3-am654-base-board-rocktech-rk101-panel.dtbo \
	k3-am654-pcie-usb3.dtbo
k3-am654-evm-dtbs := k3-am654-base-board.dtb k3-am654-icssg2.dtbo
k3-am654-idk-dtbs := k3-am654-evm.dtb k3-am654-idk.dtbo k3-am654-pcie-usb2.dtbo
k3-am6548-iot2050-advanced-m2-bkey-ekey-pcie-dtbs := k3-am6548-iot2050-advanced-m2.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:142`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
k3-am654-gp-evm-dtbs := k3-am654-base-board.dtb \
	k3-am654-base-board-rocktech-rk101-panel.dtbo \
	k3-am654-pcie-usb3.dtbo
k3-am654-evm-dtbs := k3-am654-base-board.dtb k3-am654-icssg2.dtbo
k3-am654-idk-dtbs := k3-am654-evm.dtb k3-am654-idk.dtbo k3-am654-pcie-usb2.dtbo
k3-am6548-iot2050-advanced-m2-bkey-ekey-pcie-dtbs := k3-am6548-iot2050-advanced-m2.dtb \
	k3-am6548-iot2050-advanced-m2-bkey-ekey-pcie.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:143`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
	k3-am654-base-board-rocktech-rk101-panel.dtbo \
	k3-am654-pcie-usb3.dtbo
k3-am654-evm-dtbs := k3-am654-base-board.dtb k3-am654-icssg2.dtbo
k3-am654-idk-dtbs := k3-am654-evm.dtb k3-am654-idk.dtbo k3-am654-pcie-usb2.dtbo
k3-am6548-iot2050-advanced-m2-bkey-ekey-pcie-dtbs := k3-am6548-iot2050-advanced-m2.dtb \
	k3-am6548-iot2050-advanced-m2-bkey-ekey-pcie.dtbo
k3-am6548-iot2050-advanced-m2-bkey-usb3-dtbs := k3-am6548-iot2050-advanced-m2.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:144`

Tags: `DTB_BUILD`

```make
	k3-am654-pcie-usb3.dtbo
k3-am654-evm-dtbs := k3-am654-base-board.dtb k3-am654-icssg2.dtbo
k3-am654-idk-dtbs := k3-am654-evm.dtb k3-am654-idk.dtbo k3-am654-pcie-usb2.dtbo
k3-am6548-iot2050-advanced-m2-bkey-ekey-pcie-dtbs := k3-am6548-iot2050-advanced-m2.dtb \
	k3-am6548-iot2050-advanced-m2-bkey-ekey-pcie.dtbo
k3-am6548-iot2050-advanced-m2-bkey-usb3-dtbs := k3-am6548-iot2050-advanced-m2.dtb \
	k3-am6548-iot2050-advanced-m2-bkey-usb3.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:145`

Tags: `DTBO_BUILD`

```make
k3-am654-evm-dtbs := k3-am654-base-board.dtb k3-am654-icssg2.dtbo
k3-am654-idk-dtbs := k3-am654-evm.dtb k3-am654-idk.dtbo k3-am654-pcie-usb2.dtbo
k3-am6548-iot2050-advanced-m2-bkey-ekey-pcie-dtbs := k3-am6548-iot2050-advanced-m2.dtb \
	k3-am6548-iot2050-advanced-m2-bkey-ekey-pcie.dtbo
k3-am6548-iot2050-advanced-m2-bkey-usb3-dtbs := k3-am6548-iot2050-advanced-m2.dtb \
	k3-am6548-iot2050-advanced-m2-bkey-usb3.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am6528-iot2050-basic.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:146`

Tags: `DTB_BUILD`

```make
k3-am654-idk-dtbs := k3-am654-evm.dtb k3-am654-idk.dtbo k3-am654-pcie-usb2.dtbo
k3-am6548-iot2050-advanced-m2-bkey-ekey-pcie-dtbs := k3-am6548-iot2050-advanced-m2.dtb \
	k3-am6548-iot2050-advanced-m2-bkey-ekey-pcie.dtbo
k3-am6548-iot2050-advanced-m2-bkey-usb3-dtbs := k3-am6548-iot2050-advanced-m2.dtb \
	k3-am6548-iot2050-advanced-m2-bkey-usb3.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am6528-iot2050-basic.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am6528-iot2050-basic-pg2.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:147`

Tags: `DTBO_BUILD`

```make
k3-am6548-iot2050-advanced-m2-bkey-ekey-pcie-dtbs := k3-am6548-iot2050-advanced-m2.dtb \
	k3-am6548-iot2050-advanced-m2-bkey-ekey-pcie.dtbo
k3-am6548-iot2050-advanced-m2-bkey-usb3-dtbs := k3-am6548-iot2050-advanced-m2.dtb \
	k3-am6548-iot2050-advanced-m2-bkey-usb3.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am6528-iot2050-basic.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am6528-iot2050-basic-pg2.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am6548-iot2050-advanced.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:160`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am654-gp-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am654-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am654-idk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am654-base-board-rocktech-rk101-panel.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am654-pcie-usb2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am654-pcie-usb3.dtbo

```

### `arch/arm64/boot/dts/ti/Makefile:161`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am654-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am654-idk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am654-base-board-rocktech-rk101-panel.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am654-pcie-usb2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am654-pcie-usb3.dtbo

# Boards with J7200 SoC
```

### `arch/arm64/boot/dts/ti/Makefile:162`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am654-idk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am654-base-board-rocktech-rk101-panel.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am654-pcie-usb2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am654-pcie-usb3.dtbo

# Boards with J7200 SoC
k3-j7200-evm-dtbs := k3-j7200-common-proc-board.dtb k3-j7200-evm-quad-port-eth-exp.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:165`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am654-pcie-usb3.dtbo

# Boards with J7200 SoC
k3-j7200-evm-dtbs := k3-j7200-common-proc-board.dtb k3-j7200-evm-quad-port-eth-exp.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j7200-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j7200-evm-pcie1-ep.dtbo

```

### `arch/arm64/boot/dts/ti/Makefile:167`

Tags: `DTBO_BUILD`

```make
# Boards with J7200 SoC
k3-j7200-evm-dtbs := k3-j7200-common-proc-board.dtb k3-j7200-evm-quad-port-eth-exp.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j7200-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j7200-evm-pcie1-ep.dtbo

# Boards with J721e SoC
k3-j721e-evm-dtbs := k3-j721e-common-proc-board.dtb k3-j721e-evm-quad-port-eth-exp.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:170`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-j7200-evm-pcie1-ep.dtbo

# Boards with J721e SoC
k3-j721e-evm-dtbs := k3-j721e-common-proc-board.dtb k3-j721e-evm-quad-port-eth-exp.dtbo
k3-j721e-evm-gesi-dtbs := k3-j721e-common-proc-board.dtb k3-j721e-evm-gesi-exp-board.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721e-beagleboneai64.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j721e-common-proc-board-infotainment.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:171`

Tags: `DTB_BUILD,DTBO_BUILD`

```make

# Boards with J721e SoC
k3-j721e-evm-dtbs := k3-j721e-common-proc-board.dtb k3-j721e-evm-quad-port-eth-exp.dtbo
k3-j721e-evm-gesi-dtbs := k3-j721e-common-proc-board.dtb k3-j721e-evm-gesi-exp-board.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721e-beagleboneai64.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j721e-common-proc-board-infotainment.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:173`

Tags: `DTBO_BUILD`

```make
k3-j721e-evm-dtbs := k3-j721e-common-proc-board.dtb k3-j721e-evm-quad-port-eth-exp.dtbo
k3-j721e-evm-gesi-dtbs := k3-j721e-common-proc-board.dtb k3-j721e-evm-gesi-exp-board.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721e-beagleboneai64.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j721e-common-proc-board-infotainment.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-gesi.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-gesi-exp-board.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:176`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-j721e-common-proc-board-infotainment.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-gesi.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-gesi-exp-board.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721e-sk.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:177`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-gesi.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-gesi-exp-board.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721e-sk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j721e-sk-csi2-dual-imx219.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:178`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-gesi.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-gesi-exp-board.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721e-sk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j721e-sk-csi2-dual-imx219.dtbo

```

### `arch/arm64/boot/dts/ti/Makefile:180`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721e-evm-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721e-sk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j721e-sk-csi2-dual-imx219.dtbo

# Boards with J721s2 SoC
dtb-$(CONFIG_ARCH_K3) += k3-am68-phyboard-izar.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:185`

Tags: `DTB_BUILD`

```make
# Boards with J721s2 SoC
dtb-$(CONFIG_ARCH_K3) += k3-am68-phyboard-izar.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am68-phyboard-izar-lvds-ph128800t006.dtb
k3-am68-phyboard-izar-lvds-ph128800t006-dtbs := k3-am68-phyboard-izar.dtb \
	k3-am68-phyboard-izar-lvds-ph128800t006.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am68-phyboard-izar-peb-av-15.dtb
k3-am68-phyboard-izar-peb-av-15-dtbs := k3-am68-phyboard-izar.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:186`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am68-phyboard-izar.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am68-phyboard-izar-lvds-ph128800t006.dtb
k3-am68-phyboard-izar-lvds-ph128800t006-dtbs := k3-am68-phyboard-izar.dtb \
	k3-am68-phyboard-izar-lvds-ph128800t006.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am68-phyboard-izar-peb-av-15.dtb
k3-am68-phyboard-izar-peb-av-15-dtbs := k3-am68-phyboard-izar.dtb \
	k3-am68-phyboard-izar-peb-av-15.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:188`

Tags: `DTB_BUILD`

```make
k3-am68-phyboard-izar-lvds-ph128800t006-dtbs := k3-am68-phyboard-izar.dtb \
	k3-am68-phyboard-izar-lvds-ph128800t006.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am68-phyboard-izar-peb-av-15.dtb
k3-am68-phyboard-izar-peb-av-15-dtbs := k3-am68-phyboard-izar.dtb \
	k3-am68-phyboard-izar-peb-av-15.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am68-phyboard-izar-pwm-fan.dtb
k3-am68-phyboard-izar-pwm-fan-dtbs := k3-am68-phyboard-izar.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:189`

Tags: `DTBO_BUILD`

```make
	k3-am68-phyboard-izar-lvds-ph128800t006.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am68-phyboard-izar-peb-av-15.dtb
k3-am68-phyboard-izar-peb-av-15-dtbs := k3-am68-phyboard-izar.dtb \
	k3-am68-phyboard-izar-peb-av-15.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am68-phyboard-izar-pwm-fan.dtb
k3-am68-phyboard-izar-pwm-fan-dtbs := k3-am68-phyboard-izar.dtb \
	k3-am68-phyboard-izar-pwm-fan.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:191`

Tags: `DTB_BUILD`

```make
k3-am68-phyboard-izar-peb-av-15-dtbs := k3-am68-phyboard-izar.dtb \
	k3-am68-phyboard-izar-peb-av-15.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am68-phyboard-izar-pwm-fan.dtb
k3-am68-phyboard-izar-pwm-fan-dtbs := k3-am68-phyboard-izar.dtb \
	k3-am68-phyboard-izar-pwm-fan.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am68-sk-base-board.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am68-sk-base-board-pcie1-ep.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:192`

Tags: `DTBO_BUILD`

```make
	k3-am68-phyboard-izar-peb-av-15.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am68-phyboard-izar-pwm-fan.dtb
k3-am68-phyboard-izar-pwm-fan-dtbs := k3-am68-phyboard-izar.dtb \
	k3-am68-phyboard-izar-pwm-fan.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am68-sk-base-board.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am68-sk-base-board-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721s2-common-proc-board.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:194`

Tags: `DTBO_BUILD`

```make
k3-am68-phyboard-izar-pwm-fan-dtbs := k3-am68-phyboard-izar.dtb \
	k3-am68-phyboard-izar-pwm-fan.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am68-sk-base-board.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am68-sk-base-board-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721s2-common-proc-board.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm-gesi-exp-board.dtbo
k3-j721s2-evm-dtbs := k3-j721s2-common-proc-board.dtb k3-j721s2-evm-gesi-exp-board.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:196`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am68-sk-base-board.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am68-sk-base-board-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721s2-common-proc-board.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm-gesi-exp-board.dtbo
k3-j721s2-evm-dtbs := k3-j721s2-common-proc-board.dtb k3-j721s2-evm-gesi-exp-board.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm-pcie1-ep.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:197`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am68-sk-base-board-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721s2-common-proc-board.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm-gesi-exp-board.dtbo
k3-j721s2-evm-dtbs := k3-j721s2-common-proc-board.dtb k3-j721s2-evm-gesi-exp-board.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm-usb0-type-a.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:199`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm-gesi-exp-board.dtbo
k3-j721s2-evm-dtbs := k3-j721s2-common-proc-board.dtb k3-j721s2-evm-gesi-exp-board.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm-usb0-type-a.dtbo

# Boards with J722s SoC
```

### `arch/arm64/boot/dts/ti/Makefile:200`

Tags: `DTBO_BUILD`

```make
k3-j721s2-evm-dtbs := k3-j721s2-common-proc-board.dtb k3-j721s2-evm-gesi-exp-board.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j721s2-evm-usb0-type-a.dtbo

# Boards with J722s SoC
dtb-$(CONFIG_ARCH_K3) += k3-am67a-beagley-ai.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:204`

Tags: `DTBO_BUILD`

```make

# Boards with J722s SoC
dtb-$(CONFIG_ARCH_K3) += k3-am67a-beagley-ai.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am67a-beagley-ai-csi0-imx219.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am67a-beagley-ai-csi1-imx219.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:205`

Tags: `DTBO_BUILD`

```make
# Boards with J722s SoC
dtb-$(CONFIG_ARCH_K3) += k3-am67a-beagley-ai.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am67a-beagley-ai-csi0-imx219.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am67a-beagley-ai-csi1-imx219.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm-csi2-quad-tevi-ov5640.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:207`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am67a-beagley-ai-csi0-imx219.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am67a-beagley-ai-csi1-imx219.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm-csi2-quad-tevi-ov5640.dtbo

# Boards with J784s4 SoC
```

### `arch/arm64/boot/dts/ti/Makefile:208`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am67a-beagley-ai-csi1-imx219.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm-csi2-quad-tevi-ov5640.dtbo

# Boards with J784s4 SoC
k3-am69-aquila-clover-panel-cap-touch-10inch-dsi-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:211`

Tags: `DTB_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-j722s-evm-csi2-quad-tevi-ov5640.dtbo

# Boards with J784s4 SoC
k3-am69-aquila-clover-panel-cap-touch-10inch-dsi-dtbs := \
	k3-am69-aquila-clover.dtb \
	k3-am69-aquila-panel-cap-touch-10inch-dsi.dtbo
k3-am69-aquila-dev-dsi-to-hdmi-dtbs := k3-am69-aquila-dev.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:213`

Tags: `DTBO_BUILD`

```make
# Boards with J784s4 SoC
k3-am69-aquila-clover-panel-cap-touch-10inch-dsi-dtbs := \
	k3-am69-aquila-clover.dtb \
	k3-am69-aquila-panel-cap-touch-10inch-dsi.dtbo
k3-am69-aquila-dev-dsi-to-hdmi-dtbs := k3-am69-aquila-dev.dtb \
	k3-am69-aquila-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-adapter-panel-cap-touch-10inch-dsi.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:214`

Tags: `DTB_BUILD`

```make
k3-am69-aquila-clover-panel-cap-touch-10inch-dsi-dtbs := \
	k3-am69-aquila-clover.dtb \
	k3-am69-aquila-panel-cap-touch-10inch-dsi.dtbo
k3-am69-aquila-dev-dsi-to-hdmi-dtbs := k3-am69-aquila-dev.dtb \
	k3-am69-aquila-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-adapter-panel-cap-touch-10inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-adapter-panel-cap-touch-7inch-dsi.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:215`

Tags: `DTBO_BUILD`

```make
	k3-am69-aquila-clover.dtb \
	k3-am69-aquila-panel-cap-touch-10inch-dsi.dtbo
k3-am69-aquila-dev-dsi-to-hdmi-dtbs := k3-am69-aquila-dev.dtb \
	k3-am69-aquila-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-adapter-panel-cap-touch-10inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-adapter-panel-cap-touch-7inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-clover-panel-cap-touch-10inch-dsi.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:216`

Tags: `DTBO_BUILD`

```make
	k3-am69-aquila-panel-cap-touch-10inch-dsi.dtbo
k3-am69-aquila-dev-dsi-to-hdmi-dtbs := k3-am69-aquila-dev.dtb \
	k3-am69-aquila-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-adapter-panel-cap-touch-10inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-adapter-panel-cap-touch-7inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-clover-panel-cap-touch-10inch-dsi.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-clover.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:217`

Tags: `DTBO_BUILD`

```make
k3-am69-aquila-dev-dsi-to-hdmi-dtbs := k3-am69-aquila-dev.dtb \
	k3-am69-aquila-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-adapter-panel-cap-touch-10inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-adapter-panel-cap-touch-7inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-clover-panel-cap-touch-10inch-dsi.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-clover.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-csi1-ov5640-24mhz.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:220`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-adapter-panel-cap-touch-7inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-clover-panel-cap-touch-10inch-dsi.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-clover.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-csi1-ov5640-24mhz.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-csi1-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-csi2-ov5640-24mhz.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-csi2-ov5640.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:221`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-clover-panel-cap-touch-10inch-dsi.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-clover.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-csi1-ov5640-24mhz.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-csi1-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-csi2-ov5640-24mhz.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-csi2-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dev.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:222`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-clover.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-csi1-ov5640-24mhz.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-csi1-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-csi2-ov5640-24mhz.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-csi2-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dev.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dev-dsi-to-hdmi.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:223`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-csi1-ov5640-24mhz.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-csi1-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-csi2-ov5640-24mhz.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-csi2-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dev.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dev-dsi-to-hdmi.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dsi-to-hdmi.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:226`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-csi2-ov5640.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dev.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dev-dsi-to-hdmi.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dsi-to-lvds-panel-cap-touch-10inch.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-panel-cap-touch-10inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-panel-cap-touch-7inch-dsi.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:227`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dev.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dev-dsi-to-hdmi.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dsi-to-lvds-panel-cap-touch-10inch.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-panel-cap-touch-10inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-panel-cap-touch-7inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-sk.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:228`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dev-dsi-to-hdmi.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dsi-to-lvds-panel-cap-touch-10inch.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-panel-cap-touch-10inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-panel-cap-touch-7inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-sk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am69-sk-pcie0-ep.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:229`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dsi-to-hdmi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-dsi-to-lvds-panel-cap-touch-10inch.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-panel-cap-touch-10inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-panel-cap-touch-7inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-sk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am69-sk-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:231`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-panel-cap-touch-10inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-aquila-panel-cap-touch-7inch-dsi.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-am69-sk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am69-sk-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm-pcie0-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm-quad-port-eth-exp1.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:233`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am69-sk.dtb
dtb-$(CONFIG_ARCH_K3) += k3-am69-sk-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm-pcie0-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm-quad-port-eth-exp1.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm-usxgmii-exp1-exp2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-j742s2-evm-usb0-type-a.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:234`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-am69-sk-pcie0-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm-pcie0-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm-quad-port-eth-exp1.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm-usxgmii-exp1-exp2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-j742s2-evm-usb0-type-a.dtbo

```

### `arch/arm64/boot/dts/ti/Makefile:235`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm.dtb
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm-pcie0-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm-quad-port-eth-exp1.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm-usxgmii-exp1-exp2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-j742s2-evm-usb0-type-a.dtbo

# Boards with J742S2 SoC
```

### `arch/arm64/boot/dts/ti/Makefile:236`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm-pcie0-pcie1-ep.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm-quad-port-eth-exp1.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-evm-usxgmii-exp1-exp2.dtbo
dtb-$(CONFIG_ARCH_K3) += k3-j784s4-j742s2-evm-usb0-type-a.dtbo

# Boards with J742S2 SoC
dtb-$(CONFIG_ARCH_K3) += k3-j742s2-evm.dtb
```

### `arch/arm64/boot/dts/ti/Makefile:242`

Tags: `DTB_BUILD`

```make
dtb-$(CONFIG_ARCH_K3) += k3-j742s2-evm.dtb

# Build time test only, enabled by CONFIG_OF_ALL_DTBS
k3-am625-beagleplay-csi2-ov5640-dtbs := k3-am625-beagleplay.dtb \
	k3-am625-beagleplay-csi2-ov5640.dtbo
k3-am625-beagleplay-csi2-tevi-ov5640-dtbs := k3-am625-beagleplay.dtb \
	k3-am625-beagleplay-csi2-tevi-ov5640.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:243`

Tags: `DTBO_BUILD`

```make

# Build time test only, enabled by CONFIG_OF_ALL_DTBS
k3-am625-beagleplay-csi2-ov5640-dtbs := k3-am625-beagleplay.dtb \
	k3-am625-beagleplay-csi2-ov5640.dtbo
k3-am625-beagleplay-csi2-tevi-ov5640-dtbs := k3-am625-beagleplay.dtb \
	k3-am625-beagleplay-csi2-tevi-ov5640.dtbo
k3-am625-beagleplay-lincolntech-lcd185-panel-dtbs := k3-am625-beagleplay.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:244`

Tags: `DTB_BUILD`

```make
# Build time test only, enabled by CONFIG_OF_ALL_DTBS
k3-am625-beagleplay-csi2-ov5640-dtbs := k3-am625-beagleplay.dtb \
	k3-am625-beagleplay-csi2-ov5640.dtbo
k3-am625-beagleplay-csi2-tevi-ov5640-dtbs := k3-am625-beagleplay.dtb \
	k3-am625-beagleplay-csi2-tevi-ov5640.dtbo
k3-am625-beagleplay-lincolntech-lcd185-panel-dtbs := k3-am625-beagleplay.dtb \
	k3-am625-beagleplay-lincolntech-lcd185-panel.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:245`

Tags: `DTBO_BUILD`

```make
k3-am625-beagleplay-csi2-ov5640-dtbs := k3-am625-beagleplay.dtb \
	k3-am625-beagleplay-csi2-ov5640.dtbo
k3-am625-beagleplay-csi2-tevi-ov5640-dtbs := k3-am625-beagleplay.dtb \
	k3-am625-beagleplay-csi2-tevi-ov5640.dtbo
k3-am625-beagleplay-lincolntech-lcd185-panel-dtbs := k3-am625-beagleplay.dtb \
	k3-am625-beagleplay-lincolntech-lcd185-panel.dtbo
k3-am625-phyboard-lyra-disable-eth-phy-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:246`

Tags: `DTB_BUILD`

```make
	k3-am625-beagleplay-csi2-ov5640.dtbo
k3-am625-beagleplay-csi2-tevi-ov5640-dtbs := k3-am625-beagleplay.dtb \
	k3-am625-beagleplay-csi2-tevi-ov5640.dtbo
k3-am625-beagleplay-lincolntech-lcd185-panel-dtbs := k3-am625-beagleplay.dtb \
	k3-am625-beagleplay-lincolntech-lcd185-panel.dtbo
k3-am625-phyboard-lyra-disable-eth-phy-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-eth-phy.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:247`

Tags: `DTBO_BUILD`

```make
k3-am625-beagleplay-csi2-tevi-ov5640-dtbs := k3-am625-beagleplay.dtb \
	k3-am625-beagleplay-csi2-tevi-ov5640.dtbo
k3-am625-beagleplay-lincolntech-lcd185-panel-dtbs := k3-am625-beagleplay.dtb \
	k3-am625-beagleplay-lincolntech-lcd185-panel.dtbo
k3-am625-phyboard-lyra-disable-eth-phy-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-eth-phy.dtbo
k3-am625-phyboard-lyra-disable-rtc-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:248`

Tags: `DTB_BUILD`

```make
	k3-am625-beagleplay-csi2-tevi-ov5640.dtbo
k3-am625-beagleplay-lincolntech-lcd185-panel-dtbs := k3-am625-beagleplay.dtb \
	k3-am625-beagleplay-lincolntech-lcd185-panel.dtbo
k3-am625-phyboard-lyra-disable-eth-phy-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-eth-phy.dtbo
k3-am625-phyboard-lyra-disable-rtc-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-rtc.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:249`

Tags: `DTBO_BUILD`

```make
k3-am625-beagleplay-lincolntech-lcd185-panel-dtbs := k3-am625-beagleplay.dtb \
	k3-am625-beagleplay-lincolntech-lcd185-panel.dtbo
k3-am625-phyboard-lyra-disable-eth-phy-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-eth-phy.dtbo
k3-am625-phyboard-lyra-disable-rtc-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-rtc.dtbo
k3-am625-phyboard-lyra-disable-spi-nor-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:250`

Tags: `DTB_BUILD`

```make
	k3-am625-beagleplay-lincolntech-lcd185-panel.dtbo
k3-am625-phyboard-lyra-disable-eth-phy-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-eth-phy.dtbo
k3-am625-phyboard-lyra-disable-rtc-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-rtc.dtbo
k3-am625-phyboard-lyra-disable-spi-nor-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-spi-nor.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:251`

Tags: `DTBO_BUILD`

```make
k3-am625-phyboard-lyra-disable-eth-phy-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-eth-phy.dtbo
k3-am625-phyboard-lyra-disable-rtc-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-rtc.dtbo
k3-am625-phyboard-lyra-disable-spi-nor-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-spi-nor.dtbo
k3-am625-phyboard-lyra-gpio-fan-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:252`

Tags: `DTB_BUILD`

```make
	k3-am6xx-phycore-disable-eth-phy.dtbo
k3-am625-phyboard-lyra-disable-rtc-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-rtc.dtbo
k3-am625-phyboard-lyra-disable-spi-nor-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-spi-nor.dtbo
k3-am625-phyboard-lyra-gpio-fan-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am62x-phyboard-lyra-gpio-fan.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:253`

Tags: `DTBO_BUILD`

```make
k3-am625-phyboard-lyra-disable-rtc-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-rtc.dtbo
k3-am625-phyboard-lyra-disable-spi-nor-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-spi-nor.dtbo
k3-am625-phyboard-lyra-gpio-fan-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am62x-phyboard-lyra-gpio-fan.dtbo
k3-am625-phyboard-lyra-oldi-lcd185-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:254`

Tags: `DTB_BUILD`

```make
	k3-am6xx-phycore-disable-rtc.dtbo
k3-am625-phyboard-lyra-disable-spi-nor-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-spi-nor.dtbo
k3-am625-phyboard-lyra-gpio-fan-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am62x-phyboard-lyra-gpio-fan.dtbo
k3-am625-phyboard-lyra-oldi-lcd185-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am62-phyboard-lyra-oldi-lcd185.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:255`

Tags: `DTBO_BUILD`

```make
k3-am625-phyboard-lyra-disable-spi-nor-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-spi-nor.dtbo
k3-am625-phyboard-lyra-gpio-fan-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am62x-phyboard-lyra-gpio-fan.dtbo
k3-am625-phyboard-lyra-oldi-lcd185-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am62-phyboard-lyra-oldi-lcd185.dtbo
k3-am625-phyboard-lyra-qspi-nor-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:256`

Tags: `DTB_BUILD`

```make
	k3-am6xx-phycore-disable-spi-nor.dtbo
k3-am625-phyboard-lyra-gpio-fan-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am62x-phyboard-lyra-gpio-fan.dtbo
k3-am625-phyboard-lyra-oldi-lcd185-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am62-phyboard-lyra-oldi-lcd185.dtbo
k3-am625-phyboard-lyra-qspi-nor-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-qspi-nor.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:257`

Tags: `DTBO_BUILD`

```make
k3-am625-phyboard-lyra-gpio-fan-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am62x-phyboard-lyra-gpio-fan.dtbo
k3-am625-phyboard-lyra-oldi-lcd185-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am62-phyboard-lyra-oldi-lcd185.dtbo
k3-am625-phyboard-lyra-qspi-nor-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-qspi-nor.dtbo
k3-am625-sk-csi2-imx219-dtbs := k3-am625-sk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:258`

Tags: `DTB_BUILD`

```make
	k3-am62x-phyboard-lyra-gpio-fan.dtbo
k3-am625-phyboard-lyra-oldi-lcd185-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am62-phyboard-lyra-oldi-lcd185.dtbo
k3-am625-phyboard-lyra-qspi-nor-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-qspi-nor.dtbo
k3-am625-sk-csi2-imx219-dtbs := k3-am625-sk.dtb \
	k3-am62x-sk-csi2-imx219.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:259`

Tags: `DTBO_BUILD`

```make
k3-am625-phyboard-lyra-oldi-lcd185-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am62-phyboard-lyra-oldi-lcd185.dtbo
k3-am625-phyboard-lyra-qspi-nor-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-qspi-nor.dtbo
k3-am625-sk-csi2-imx219-dtbs := k3-am625-sk.dtb \
	k3-am62x-sk-csi2-imx219.dtbo
k3-am625-sk-csi2-ov5640-dtbs := k3-am625-sk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:260`

Tags: `DTB_BUILD`

```make
	k3-am62-phyboard-lyra-oldi-lcd185.dtbo
k3-am625-phyboard-lyra-qspi-nor-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-qspi-nor.dtbo
k3-am625-sk-csi2-imx219-dtbs := k3-am625-sk.dtb \
	k3-am62x-sk-csi2-imx219.dtbo
k3-am625-sk-csi2-ov5640-dtbs := k3-am625-sk.dtb \
	k3-am62x-sk-csi2-ov5640.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:261`

Tags: `DTBO_BUILD`

```make
k3-am625-phyboard-lyra-qspi-nor-dtbs := k3-am625-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-qspi-nor.dtbo
k3-am625-sk-csi2-imx219-dtbs := k3-am625-sk.dtb \
	k3-am62x-sk-csi2-imx219.dtbo
k3-am625-sk-csi2-ov5640-dtbs := k3-am625-sk.dtb \
	k3-am62x-sk-csi2-ov5640.dtbo
k3-am625-sk-csi2-tevi-ov5640-dtbs := k3-am625-sk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:262`

Tags: `DTB_BUILD`

```make
	k3-am6xx-phycore-qspi-nor.dtbo
k3-am625-sk-csi2-imx219-dtbs := k3-am625-sk.dtb \
	k3-am62x-sk-csi2-imx219.dtbo
k3-am625-sk-csi2-ov5640-dtbs := k3-am625-sk.dtb \
	k3-am62x-sk-csi2-ov5640.dtbo
k3-am625-sk-csi2-tevi-ov5640-dtbs := k3-am625-sk.dtb \
	k3-am62x-sk-csi2-tevi-ov5640.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:263`

Tags: `DTBO_BUILD`

```make
k3-am625-sk-csi2-imx219-dtbs := k3-am625-sk.dtb \
	k3-am62x-sk-csi2-imx219.dtbo
k3-am625-sk-csi2-ov5640-dtbs := k3-am625-sk.dtb \
	k3-am62x-sk-csi2-ov5640.dtbo
k3-am625-sk-csi2-tevi-ov5640-dtbs := k3-am625-sk.dtb \
	k3-am62x-sk-csi2-tevi-ov5640.dtbo
k3-am625-sk-hdmi-audio-dtbs := k3-am625-sk.dtb k3-am62x-sk-hdmi-audio.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:264`

Tags: `DTB_BUILD`

```make
	k3-am62x-sk-csi2-imx219.dtbo
k3-am625-sk-csi2-ov5640-dtbs := k3-am625-sk.dtb \
	k3-am62x-sk-csi2-ov5640.dtbo
k3-am625-sk-csi2-tevi-ov5640-dtbs := k3-am625-sk.dtb \
	k3-am62x-sk-csi2-tevi-ov5640.dtbo
k3-am625-sk-hdmi-audio-dtbs := k3-am625-sk.dtb k3-am62x-sk-hdmi-audio.dtbo
k3-am625-sk-microtips-mf101hie-panel-dtbs := k3-am625-sk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:265`

Tags: `DTBO_BUILD`

```make
k3-am625-sk-csi2-ov5640-dtbs := k3-am625-sk.dtb \
	k3-am62x-sk-csi2-ov5640.dtbo
k3-am625-sk-csi2-tevi-ov5640-dtbs := k3-am625-sk.dtb \
	k3-am62x-sk-csi2-tevi-ov5640.dtbo
k3-am625-sk-hdmi-audio-dtbs := k3-am625-sk.dtb k3-am62x-sk-hdmi-audio.dtbo
k3-am625-sk-microtips-mf101hie-panel-dtbs := k3-am625-sk.dtb \
	k3-am625-sk-microtips-mf101hie-panel.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:266`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
	k3-am62x-sk-csi2-ov5640.dtbo
k3-am625-sk-csi2-tevi-ov5640-dtbs := k3-am625-sk.dtb \
	k3-am62x-sk-csi2-tevi-ov5640.dtbo
k3-am625-sk-hdmi-audio-dtbs := k3-am625-sk.dtb k3-am62x-sk-hdmi-audio.dtbo
k3-am625-sk-microtips-mf101hie-panel-dtbs := k3-am625-sk.dtb \
	k3-am625-sk-microtips-mf101hie-panel.dtbo
k3-am625-verdin-wifi-dev-dsi-to-lvds-panel-cap-touch-10inch-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:267`

Tags: `DTB_BUILD`

```make
k3-am625-sk-csi2-tevi-ov5640-dtbs := k3-am625-sk.dtb \
	k3-am62x-sk-csi2-tevi-ov5640.dtbo
k3-am625-sk-hdmi-audio-dtbs := k3-am625-sk.dtb k3-am62x-sk-hdmi-audio.dtbo
k3-am625-sk-microtips-mf101hie-panel-dtbs := k3-am625-sk.dtb \
	k3-am625-sk-microtips-mf101hie-panel.dtbo
k3-am625-verdin-wifi-dev-dsi-to-lvds-panel-cap-touch-10inch-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:268`

Tags: `DTBO_BUILD`

```make
	k3-am62x-sk-csi2-tevi-ov5640.dtbo
k3-am625-sk-hdmi-audio-dtbs := k3-am625-sk.dtb k3-am62x-sk-hdmi-audio.dtbo
k3-am625-sk-microtips-mf101hie-panel-dtbs := k3-am625-sk.dtb \
	k3-am625-sk-microtips-mf101hie-panel.dtbo
k3-am625-verdin-wifi-dev-dsi-to-lvds-panel-cap-touch-10inch-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dsi-to-lvds-panel-cap-touch-10inch.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:269`

Tags: `DTB_BUILD`

```make
k3-am625-sk-hdmi-audio-dtbs := k3-am625-sk.dtb k3-am62x-sk-hdmi-audio.dtbo
k3-am625-sk-microtips-mf101hie-panel-dtbs := k3-am625-sk.dtb \
	k3-am625-sk-microtips-mf101hie-panel.dtbo
k3-am625-verdin-wifi-dev-dsi-to-lvds-panel-cap-touch-10inch-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dsi-to-lvds-panel-cap-touch-10inch.dtbo
k3-am625-verdin-wifi-dev-dsi-to-lvds-v2-panel-cap-touch-10inch-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:271`

Tags: `DTBO_BUILD`

```make
	k3-am625-sk-microtips-mf101hie-panel.dtbo
k3-am625-verdin-wifi-dev-dsi-to-lvds-panel-cap-touch-10inch-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dsi-to-lvds-panel-cap-touch-10inch.dtbo
k3-am625-verdin-wifi-dev-dsi-to-lvds-v2-panel-cap-touch-10inch-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dsi-to-lvds-v2-panel-cap-touch-10inch.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:272`

Tags: `DTB_BUILD`

```make
k3-am625-verdin-wifi-dev-dsi-to-lvds-panel-cap-touch-10inch-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dsi-to-lvds-panel-cap-touch-10inch.dtbo
k3-am625-verdin-wifi-dev-dsi-to-lvds-v2-panel-cap-touch-10inch-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dsi-to-lvds-v2-panel-cap-touch-10inch.dtbo
k3-am625-verdin-wifi-dev-mezzanine-can-dtbs := k3-am625-verdin-wifi-dev.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:274`

Tags: `DTBO_BUILD`

```make
	k3-am625-verdin-dsi-to-lvds-panel-cap-touch-10inch.dtbo
k3-am625-verdin-wifi-dev-dsi-to-lvds-v2-panel-cap-touch-10inch-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dsi-to-lvds-v2-panel-cap-touch-10inch.dtbo
k3-am625-verdin-wifi-dev-mezzanine-can-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dev-mezzanine-can.dtbo
k3-am625-verdin-wifi-dev-mezzanine-panel-cap-touch-10inch-lvds-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:275`

Tags: `DTB_BUILD`

```make
k3-am625-verdin-wifi-dev-dsi-to-lvds-v2-panel-cap-touch-10inch-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dsi-to-lvds-v2-panel-cap-touch-10inch.dtbo
k3-am625-verdin-wifi-dev-mezzanine-can-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dev-mezzanine-can.dtbo
k3-am625-verdin-wifi-dev-mezzanine-panel-cap-touch-10inch-lvds-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:276`

Tags: `DTBO_BUILD`

```make
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dsi-to-lvds-v2-panel-cap-touch-10inch.dtbo
k3-am625-verdin-wifi-dev-mezzanine-can-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dev-mezzanine-can.dtbo
k3-am625-verdin-wifi-dev-mezzanine-panel-cap-touch-10inch-lvds-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:277`

Tags: `DTB_BUILD`

```make
	k3-am625-verdin-dsi-to-lvds-v2-panel-cap-touch-10inch.dtbo
k3-am625-verdin-wifi-dev-mezzanine-can-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dev-mezzanine-can.dtbo
k3-am625-verdin-wifi-dev-mezzanine-panel-cap-touch-10inch-lvds-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds.dtbo
k3-am625-verdin-wifi-dev-mezzanine-panel-cap-touch-10inch-lvds-v2-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:279`

Tags: `DTBO_BUILD`

```make
	k3-am625-verdin-dev-mezzanine-can.dtbo
k3-am625-verdin-wifi-dev-mezzanine-panel-cap-touch-10inch-lvds-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds.dtbo
k3-am625-verdin-wifi-dev-mezzanine-panel-cap-touch-10inch-lvds-v2-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds-v2.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:280`

Tags: `DTB_BUILD`

```make
k3-am625-verdin-wifi-dev-mezzanine-panel-cap-touch-10inch-lvds-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds.dtbo
k3-am625-verdin-wifi-dev-mezzanine-panel-cap-touch-10inch-lvds-v2-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds-v2.dtbo
k3-am625-verdin-wifi-dev-nau8822-btl-dtbs := k3-am625-verdin-wifi-dev.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:282`

Tags: `DTBO_BUILD`

```make
	k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds.dtbo
k3-am625-verdin-wifi-dev-mezzanine-panel-cap-touch-10inch-lvds-v2-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds-v2.dtbo
k3-am625-verdin-wifi-dev-nau8822-btl-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dev-nau8822-btl.dtbo
k3-am625-verdin-wifi-dev-ov5640-24mhz-dtbs := k3-am625-verdin-wifi-dev.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:283`

Tags: `DTB_BUILD`

```make
k3-am625-verdin-wifi-dev-mezzanine-panel-cap-touch-10inch-lvds-v2-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds-v2.dtbo
k3-am625-verdin-wifi-dev-nau8822-btl-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dev-nau8822-btl.dtbo
k3-am625-verdin-wifi-dev-ov5640-24mhz-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-ov5640-24mhz.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:284`

Tags: `DTBO_BUILD`

```make
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds-v2.dtbo
k3-am625-verdin-wifi-dev-nau8822-btl-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dev-nau8822-btl.dtbo
k3-am625-verdin-wifi-dev-ov5640-24mhz-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-ov5640-24mhz.dtbo
k3-am625-verdin-wifi-dev-ov5640-dtbs := k3-am625-verdin-wifi-dev.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:285`

Tags: `DTB_BUILD`

```make
	k3-am625-verdin-dev-mezzanine-panel-cap-touch-10inch-lvds-v2.dtbo
k3-am625-verdin-wifi-dev-nau8822-btl-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dev-nau8822-btl.dtbo
k3-am625-verdin-wifi-dev-ov5640-24mhz-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-ov5640-24mhz.dtbo
k3-am625-verdin-wifi-dev-ov5640-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-ov5640.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:286`

Tags: `DTBO_BUILD`

```make
k3-am625-verdin-wifi-dev-nau8822-btl-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-dev-nau8822-btl.dtbo
k3-am625-verdin-wifi-dev-ov5640-24mhz-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-ov5640-24mhz.dtbo
k3-am625-verdin-wifi-dev-ov5640-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-ov5640.dtbo
k3-am625-verdin-wifi-dev-panel-cap-touch-7inch-dsi-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:287`

Tags: `DTB_BUILD`

```make
	k3-am625-verdin-dev-nau8822-btl.dtbo
k3-am625-verdin-wifi-dev-ov5640-24mhz-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-ov5640-24mhz.dtbo
k3-am625-verdin-wifi-dev-ov5640-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-ov5640.dtbo
k3-am625-verdin-wifi-dev-panel-cap-touch-7inch-dsi-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:288`

Tags: `DTBO_BUILD`

```make
k3-am625-verdin-wifi-dev-ov5640-24mhz-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-ov5640-24mhz.dtbo
k3-am625-verdin-wifi-dev-ov5640-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-ov5640.dtbo
k3-am625-verdin-wifi-dev-panel-cap-touch-7inch-dsi-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-panel-cap-touch-7inch-dsi.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:289`

Tags: `DTB_BUILD`

```make
	k3-am625-verdin-ov5640-24mhz.dtbo
k3-am625-verdin-wifi-dev-ov5640-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-ov5640.dtbo
k3-am625-verdin-wifi-dev-panel-cap-touch-7inch-dsi-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-panel-cap-touch-7inch-dsi.dtbo
k3-am625-verdin-wifi-dev-rpi-display-2-7in-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:291`

Tags: `DTBO_BUILD`

```make
	k3-am625-verdin-ov5640.dtbo
k3-am625-verdin-wifi-dev-panel-cap-touch-7inch-dsi-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-panel-cap-touch-7inch-dsi.dtbo
k3-am625-verdin-wifi-dev-rpi-display-2-7in-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-rpi-display-2-7in.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:292`

Tags: `DTB_BUILD`

```make
k3-am625-verdin-wifi-dev-panel-cap-touch-7inch-dsi-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-panel-cap-touch-7inch-dsi.dtbo
k3-am625-verdin-wifi-dev-rpi-display-2-7in-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-rpi-display-2-7in.dtbo
k3-am625-verdin-wifi-dev-uart4-mcu-dtbs := k3-am625-verdin-wifi-dev.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:294`

Tags: `DTBO_BUILD`

```make
	k3-am625-verdin-panel-cap-touch-7inch-dsi.dtbo
k3-am625-verdin-wifi-dev-rpi-display-2-7in-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-rpi-display-2-7in.dtbo
k3-am625-verdin-wifi-dev-uart4-mcu-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am62x-verdin-uart4-mcu.dtbo
k3-am625-verdin-wifi-mallow-panel-cap-touch-10inch-lvds-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:295`

Tags: `DTB_BUILD`

```make
k3-am625-verdin-wifi-dev-rpi-display-2-7in-dtbs := \
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-rpi-display-2-7in.dtbo
k3-am625-verdin-wifi-dev-uart4-mcu-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am62x-verdin-uart4-mcu.dtbo
k3-am625-verdin-wifi-mallow-panel-cap-touch-10inch-lvds-dtbs := \
	k3-am625-verdin-wifi-mallow.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:296`

Tags: `DTBO_BUILD`

```make
	k3-am625-verdin-wifi-dev.dtb \
	k3-am625-verdin-rpi-display-2-7in.dtbo
k3-am625-verdin-wifi-dev-uart4-mcu-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am62x-verdin-uart4-mcu.dtbo
k3-am625-verdin-wifi-mallow-panel-cap-touch-10inch-lvds-dtbs := \
	k3-am625-verdin-wifi-mallow.dtb \
	k3-am625-verdin-panel-cap-touch-10inch-lvds.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:297`

Tags: `DTB_BUILD`

```make
	k3-am625-verdin-rpi-display-2-7in.dtbo
k3-am625-verdin-wifi-dev-uart4-mcu-dtbs := k3-am625-verdin-wifi-dev.dtb \
	k3-am62x-verdin-uart4-mcu.dtbo
k3-am625-verdin-wifi-mallow-panel-cap-touch-10inch-lvds-dtbs := \
	k3-am625-verdin-wifi-mallow.dtb \
	k3-am625-verdin-panel-cap-touch-10inch-lvds.dtbo
k3-am625-verdin-wifi-mallow-panel-cap-touch-10inch-lvds-v2-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:299`

Tags: `DTBO_BUILD`

```make
	k3-am62x-verdin-uart4-mcu.dtbo
k3-am625-verdin-wifi-mallow-panel-cap-touch-10inch-lvds-dtbs := \
	k3-am625-verdin-wifi-mallow.dtb \
	k3-am625-verdin-panel-cap-touch-10inch-lvds.dtbo
k3-am625-verdin-wifi-mallow-panel-cap-touch-10inch-lvds-v2-dtbs := \
	k3-am625-verdin-wifi-mallow.dtb \
	k3-am625-verdin-panel-cap-touch-10inch-lvds-v2.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:300`

Tags: `DTB_BUILD`

```make
k3-am625-verdin-wifi-mallow-panel-cap-touch-10inch-lvds-dtbs := \
	k3-am625-verdin-wifi-mallow.dtb \
	k3-am625-verdin-panel-cap-touch-10inch-lvds.dtbo
k3-am625-verdin-wifi-mallow-panel-cap-touch-10inch-lvds-v2-dtbs := \
	k3-am625-verdin-wifi-mallow.dtb \
	k3-am625-verdin-panel-cap-touch-10inch-lvds-v2.dtbo
k3-am62-lp-sk-hdmi-audio-dtbs := k3-am62-lp-sk.dtb k3-am62x-sk-hdmi-audio.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:302`

Tags: `DTBO_BUILD`

```make
	k3-am625-verdin-panel-cap-touch-10inch-lvds.dtbo
k3-am625-verdin-wifi-mallow-panel-cap-touch-10inch-lvds-v2-dtbs := \
	k3-am625-verdin-wifi-mallow.dtb \
	k3-am625-verdin-panel-cap-touch-10inch-lvds-v2.dtbo
k3-am62-lp-sk-hdmi-audio-dtbs := k3-am62-lp-sk.dtb k3-am62x-sk-hdmi-audio.dtbo
k3-am62-lp-sk-nand-dtbs := k3-am62-lp-sk.dtb k3-am62-lp-sk-nand.dtbo
k3-am62a7-phyboard-lyra-disable-eth-phy-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:303`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
k3-am625-verdin-wifi-mallow-panel-cap-touch-10inch-lvds-v2-dtbs := \
	k3-am625-verdin-wifi-mallow.dtb \
	k3-am625-verdin-panel-cap-touch-10inch-lvds-v2.dtbo
k3-am62-lp-sk-hdmi-audio-dtbs := k3-am62-lp-sk.dtb k3-am62x-sk-hdmi-audio.dtbo
k3-am62-lp-sk-nand-dtbs := k3-am62-lp-sk.dtb k3-am62-lp-sk-nand.dtbo
k3-am62a7-phyboard-lyra-disable-eth-phy-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-eth-phy.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:304`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
	k3-am625-verdin-wifi-mallow.dtb \
	k3-am625-verdin-panel-cap-touch-10inch-lvds-v2.dtbo
k3-am62-lp-sk-hdmi-audio-dtbs := k3-am62-lp-sk.dtb k3-am62x-sk-hdmi-audio.dtbo
k3-am62-lp-sk-nand-dtbs := k3-am62-lp-sk.dtb k3-am62-lp-sk-nand.dtbo
k3-am62a7-phyboard-lyra-disable-eth-phy-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-eth-phy.dtbo
k3-am62a7-phyboard-lyra-disable-rtc-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:305`

Tags: `DTB_BUILD`

```make
	k3-am625-verdin-panel-cap-touch-10inch-lvds-v2.dtbo
k3-am62-lp-sk-hdmi-audio-dtbs := k3-am62-lp-sk.dtb k3-am62x-sk-hdmi-audio.dtbo
k3-am62-lp-sk-nand-dtbs := k3-am62-lp-sk.dtb k3-am62-lp-sk-nand.dtbo
k3-am62a7-phyboard-lyra-disable-eth-phy-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-eth-phy.dtbo
k3-am62a7-phyboard-lyra-disable-rtc-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-rtc.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:306`

Tags: `DTBO_BUILD`

```make
k3-am62-lp-sk-hdmi-audio-dtbs := k3-am62-lp-sk.dtb k3-am62x-sk-hdmi-audio.dtbo
k3-am62-lp-sk-nand-dtbs := k3-am62-lp-sk.dtb k3-am62-lp-sk-nand.dtbo
k3-am62a7-phyboard-lyra-disable-eth-phy-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-eth-phy.dtbo
k3-am62a7-phyboard-lyra-disable-rtc-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-rtc.dtbo
k3-am62a7-phyboard-lyra-disable-spi-nor-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:307`

Tags: `DTB_BUILD`

```make
k3-am62-lp-sk-nand-dtbs := k3-am62-lp-sk.dtb k3-am62-lp-sk-nand.dtbo
k3-am62a7-phyboard-lyra-disable-eth-phy-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-eth-phy.dtbo
k3-am62a7-phyboard-lyra-disable-rtc-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-rtc.dtbo
k3-am62a7-phyboard-lyra-disable-spi-nor-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-spi-nor.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:308`

Tags: `DTBO_BUILD`

```make
k3-am62a7-phyboard-lyra-disable-eth-phy-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-eth-phy.dtbo
k3-am62a7-phyboard-lyra-disable-rtc-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-rtc.dtbo
k3-am62a7-phyboard-lyra-disable-spi-nor-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-spi-nor.dtbo
k3-am62a7-phyboard-lyra-gpio-fan-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:309`

Tags: `DTB_BUILD`

```make
	k3-am6xx-phycore-disable-eth-phy.dtbo
k3-am62a7-phyboard-lyra-disable-rtc-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-rtc.dtbo
k3-am62a7-phyboard-lyra-disable-spi-nor-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-spi-nor.dtbo
k3-am62a7-phyboard-lyra-gpio-fan-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am62x-phyboard-lyra-gpio-fan.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:310`

Tags: `DTBO_BUILD`

```make
k3-am62a7-phyboard-lyra-disable-rtc-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-rtc.dtbo
k3-am62a7-phyboard-lyra-disable-spi-nor-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-spi-nor.dtbo
k3-am62a7-phyboard-lyra-gpio-fan-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am62x-phyboard-lyra-gpio-fan.dtbo
k3-am62a7-phyboard-lyra-qspi-nor-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:311`

Tags: `DTB_BUILD`

```make
	k3-am6xx-phycore-disable-rtc.dtbo
k3-am62a7-phyboard-lyra-disable-spi-nor-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-spi-nor.dtbo
k3-am62a7-phyboard-lyra-gpio-fan-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am62x-phyboard-lyra-gpio-fan.dtbo
k3-am62a7-phyboard-lyra-qspi-nor-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-qspi-nor.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:312`

Tags: `DTBO_BUILD`

```make
k3-am62a7-phyboard-lyra-disable-spi-nor-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-disable-spi-nor.dtbo
k3-am62a7-phyboard-lyra-gpio-fan-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am62x-phyboard-lyra-gpio-fan.dtbo
k3-am62a7-phyboard-lyra-qspi-nor-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-qspi-nor.dtbo
k3-am62a7-sk-csi2-imx219-dtbs := k3-am62a7-sk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:313`

Tags: `DTB_BUILD`

```make
	k3-am6xx-phycore-disable-spi-nor.dtbo
k3-am62a7-phyboard-lyra-gpio-fan-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am62x-phyboard-lyra-gpio-fan.dtbo
k3-am62a7-phyboard-lyra-qspi-nor-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-qspi-nor.dtbo
k3-am62a7-sk-csi2-imx219-dtbs := k3-am62a7-sk.dtb \
	k3-am62x-sk-csi2-imx219.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:314`

Tags: `DTBO_BUILD`

```make
k3-am62a7-phyboard-lyra-gpio-fan-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am62x-phyboard-lyra-gpio-fan.dtbo
k3-am62a7-phyboard-lyra-qspi-nor-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-qspi-nor.dtbo
k3-am62a7-sk-csi2-imx219-dtbs := k3-am62a7-sk.dtb \
	k3-am62x-sk-csi2-imx219.dtbo
k3-am62a7-sk-csi2-ov5640-dtbs := k3-am62a7-sk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:315`

Tags: `DTB_BUILD`

```make
	k3-am62x-phyboard-lyra-gpio-fan.dtbo
k3-am62a7-phyboard-lyra-qspi-nor-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-qspi-nor.dtbo
k3-am62a7-sk-csi2-imx219-dtbs := k3-am62a7-sk.dtb \
	k3-am62x-sk-csi2-imx219.dtbo
k3-am62a7-sk-csi2-ov5640-dtbs := k3-am62a7-sk.dtb \
	k3-am62x-sk-csi2-ov5640.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:316`

Tags: `DTBO_BUILD`

```make
k3-am62a7-phyboard-lyra-qspi-nor-dtbs := k3-am62a7-phyboard-lyra-rdk.dtb \
	k3-am6xx-phycore-qspi-nor.dtbo
k3-am62a7-sk-csi2-imx219-dtbs := k3-am62a7-sk.dtb \
	k3-am62x-sk-csi2-imx219.dtbo
k3-am62a7-sk-csi2-ov5640-dtbs := k3-am62a7-sk.dtb \
	k3-am62x-sk-csi2-ov5640.dtbo
k3-am62a7-sk-csi2-tevi-ov5640-dtbs := k3-am62a7-sk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:317`

Tags: `DTB_BUILD`

```make
	k3-am6xx-phycore-qspi-nor.dtbo
k3-am62a7-sk-csi2-imx219-dtbs := k3-am62a7-sk.dtb \
	k3-am62x-sk-csi2-imx219.dtbo
k3-am62a7-sk-csi2-ov5640-dtbs := k3-am62a7-sk.dtb \
	k3-am62x-sk-csi2-ov5640.dtbo
k3-am62a7-sk-csi2-tevi-ov5640-dtbs := k3-am62a7-sk.dtb \
	k3-am62x-sk-csi2-tevi-ov5640.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:318`

Tags: `DTBO_BUILD`

```make
k3-am62a7-sk-csi2-imx219-dtbs := k3-am62a7-sk.dtb \
	k3-am62x-sk-csi2-imx219.dtbo
k3-am62a7-sk-csi2-ov5640-dtbs := k3-am62a7-sk.dtb \
	k3-am62x-sk-csi2-ov5640.dtbo
k3-am62a7-sk-csi2-tevi-ov5640-dtbs := k3-am62a7-sk.dtb \
	k3-am62x-sk-csi2-tevi-ov5640.dtbo
k3-am62a7-sk-hdmi-audio-dtbs := k3-am62a7-sk.dtb k3-am62x-sk-hdmi-audio.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:319`

Tags: `DTB_BUILD`

```make
	k3-am62x-sk-csi2-imx219.dtbo
k3-am62a7-sk-csi2-ov5640-dtbs := k3-am62a7-sk.dtb \
	k3-am62x-sk-csi2-ov5640.dtbo
k3-am62a7-sk-csi2-tevi-ov5640-dtbs := k3-am62a7-sk.dtb \
	k3-am62x-sk-csi2-tevi-ov5640.dtbo
k3-am62a7-sk-hdmi-audio-dtbs := k3-am62a7-sk.dtb k3-am62x-sk-hdmi-audio.dtbo
k3-am62p5-sk-csi2-imx219-dtbs := k3-am62p5-sk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:320`

Tags: `DTBO_BUILD`

```make
k3-am62a7-sk-csi2-ov5640-dtbs := k3-am62a7-sk.dtb \
	k3-am62x-sk-csi2-ov5640.dtbo
k3-am62a7-sk-csi2-tevi-ov5640-dtbs := k3-am62a7-sk.dtb \
	k3-am62x-sk-csi2-tevi-ov5640.dtbo
k3-am62a7-sk-hdmi-audio-dtbs := k3-am62a7-sk.dtb k3-am62x-sk-hdmi-audio.dtbo
k3-am62p5-sk-csi2-imx219-dtbs := k3-am62p5-sk.dtb \
	k3-am62x-sk-csi2-imx219.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:321`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
	k3-am62x-sk-csi2-ov5640.dtbo
k3-am62a7-sk-csi2-tevi-ov5640-dtbs := k3-am62a7-sk.dtb \
	k3-am62x-sk-csi2-tevi-ov5640.dtbo
k3-am62a7-sk-hdmi-audio-dtbs := k3-am62a7-sk.dtb k3-am62x-sk-hdmi-audio.dtbo
k3-am62p5-sk-csi2-imx219-dtbs := k3-am62p5-sk.dtb \
	k3-am62x-sk-csi2-imx219.dtbo
k3-am62p5-sk-csi2-ov5640-dtbs := k3-am62p5-sk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:322`

Tags: `DTB_BUILD`

```make
k3-am62a7-sk-csi2-tevi-ov5640-dtbs := k3-am62a7-sk.dtb \
	k3-am62x-sk-csi2-tevi-ov5640.dtbo
k3-am62a7-sk-hdmi-audio-dtbs := k3-am62a7-sk.dtb k3-am62x-sk-hdmi-audio.dtbo
k3-am62p5-sk-csi2-imx219-dtbs := k3-am62p5-sk.dtb \
	k3-am62x-sk-csi2-imx219.dtbo
k3-am62p5-sk-csi2-ov5640-dtbs := k3-am62p5-sk.dtb \
	k3-am62x-sk-csi2-ov5640.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:323`

Tags: `DTBO_BUILD`

```make
	k3-am62x-sk-csi2-tevi-ov5640.dtbo
k3-am62a7-sk-hdmi-audio-dtbs := k3-am62a7-sk.dtb k3-am62x-sk-hdmi-audio.dtbo
k3-am62p5-sk-csi2-imx219-dtbs := k3-am62p5-sk.dtb \
	k3-am62x-sk-csi2-imx219.dtbo
k3-am62p5-sk-csi2-ov5640-dtbs := k3-am62p5-sk.dtb \
	k3-am62x-sk-csi2-ov5640.dtbo
k3-am62p5-sk-csi2-tevi-ov5640-dtbs := k3-am62p5-sk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:324`

Tags: `DTB_BUILD`

```make
k3-am62a7-sk-hdmi-audio-dtbs := k3-am62a7-sk.dtb k3-am62x-sk-hdmi-audio.dtbo
k3-am62p5-sk-csi2-imx219-dtbs := k3-am62p5-sk.dtb \
	k3-am62x-sk-csi2-imx219.dtbo
k3-am62p5-sk-csi2-ov5640-dtbs := k3-am62p5-sk.dtb \
	k3-am62x-sk-csi2-ov5640.dtbo
k3-am62p5-sk-csi2-tevi-ov5640-dtbs := k3-am62p5-sk.dtb \
	k3-am62x-sk-csi2-tevi-ov5640.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:325`

Tags: `DTBO_BUILD`

```make
k3-am62p5-sk-csi2-imx219-dtbs := k3-am62p5-sk.dtb \
	k3-am62x-sk-csi2-imx219.dtbo
k3-am62p5-sk-csi2-ov5640-dtbs := k3-am62p5-sk.dtb \
	k3-am62x-sk-csi2-ov5640.dtbo
k3-am62p5-sk-csi2-tevi-ov5640-dtbs := k3-am62p5-sk.dtb \
	k3-am62x-sk-csi2-tevi-ov5640.dtbo
k3-am62p5-verdin-wifi-dev-nau8822-btl-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:326`

Tags: `DTB_BUILD`

```make
	k3-am62x-sk-csi2-imx219.dtbo
k3-am62p5-sk-csi2-ov5640-dtbs := k3-am62p5-sk.dtb \
	k3-am62x-sk-csi2-ov5640.dtbo
k3-am62p5-sk-csi2-tevi-ov5640-dtbs := k3-am62p5-sk.dtb \
	k3-am62x-sk-csi2-tevi-ov5640.dtbo
k3-am62p5-verdin-wifi-dev-nau8822-btl-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62p5-verdin-dev-nau8822-btl.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:327`

Tags: `DTBO_BUILD`

```make
k3-am62p5-sk-csi2-ov5640-dtbs := k3-am62p5-sk.dtb \
	k3-am62x-sk-csi2-ov5640.dtbo
k3-am62p5-sk-csi2-tevi-ov5640-dtbs := k3-am62p5-sk.dtb \
	k3-am62x-sk-csi2-tevi-ov5640.dtbo
k3-am62p5-verdin-wifi-dev-nau8822-btl-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62p5-verdin-dev-nau8822-btl.dtbo
k3-am62p5-verdin-wifi-dev-ov5640-24mhz-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:328`

Tags: `DTB_BUILD`

```make
	k3-am62x-sk-csi2-ov5640.dtbo
k3-am62p5-sk-csi2-tevi-ov5640-dtbs := k3-am62p5-sk.dtb \
	k3-am62x-sk-csi2-tevi-ov5640.dtbo
k3-am62p5-verdin-wifi-dev-nau8822-btl-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62p5-verdin-dev-nau8822-btl.dtbo
k3-am62p5-verdin-wifi-dev-ov5640-24mhz-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62p5-verdin-ov5640-24mhz.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:329`

Tags: `DTBO_BUILD`

```make
k3-am62p5-sk-csi2-tevi-ov5640-dtbs := k3-am62p5-sk.dtb \
	k3-am62x-sk-csi2-tevi-ov5640.dtbo
k3-am62p5-verdin-wifi-dev-nau8822-btl-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62p5-verdin-dev-nau8822-btl.dtbo
k3-am62p5-verdin-wifi-dev-ov5640-24mhz-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62p5-verdin-ov5640-24mhz.dtbo
k3-am62p5-verdin-wifi-dev-ov5640-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:330`

Tags: `DTB_BUILD`

```make
	k3-am62x-sk-csi2-tevi-ov5640.dtbo
k3-am62p5-verdin-wifi-dev-nau8822-btl-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62p5-verdin-dev-nau8822-btl.dtbo
k3-am62p5-verdin-wifi-dev-ov5640-24mhz-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62p5-verdin-ov5640-24mhz.dtbo
k3-am62p5-verdin-wifi-dev-ov5640-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62p5-verdin-ov5640.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:331`

Tags: `DTBO_BUILD`

```make
k3-am62p5-verdin-wifi-dev-nau8822-btl-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62p5-verdin-dev-nau8822-btl.dtbo
k3-am62p5-verdin-wifi-dev-ov5640-24mhz-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62p5-verdin-ov5640-24mhz.dtbo
k3-am62p5-verdin-wifi-dev-ov5640-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62p5-verdin-ov5640.dtbo
k3-am62p5-verdin-wifi-dev-uart4-mcu-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:332`

Tags: `DTB_BUILD`

```make
	k3-am62p5-verdin-dev-nau8822-btl.dtbo
k3-am62p5-verdin-wifi-dev-ov5640-24mhz-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62p5-verdin-ov5640-24mhz.dtbo
k3-am62p5-verdin-wifi-dev-ov5640-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62p5-verdin-ov5640.dtbo
k3-am62p5-verdin-wifi-dev-uart4-mcu-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62x-verdin-uart4-mcu.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:333`

Tags: `DTBO_BUILD`

```make
k3-am62p5-verdin-wifi-dev-ov5640-24mhz-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62p5-verdin-ov5640-24mhz.dtbo
k3-am62p5-verdin-wifi-dev-ov5640-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62p5-verdin-ov5640.dtbo
k3-am62p5-verdin-wifi-dev-uart4-mcu-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62x-verdin-uart4-mcu.dtbo
k3-am642-evm-icssg0-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:334`

Tags: `DTB_BUILD`

```make
	k3-am62p5-verdin-ov5640-24mhz.dtbo
k3-am62p5-verdin-wifi-dev-ov5640-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62p5-verdin-ov5640.dtbo
k3-am62p5-verdin-wifi-dev-uart4-mcu-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62x-verdin-uart4-mcu.dtbo
k3-am642-evm-icssg0-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-icssg0.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:335`

Tags: `DTBO_BUILD`

```make
k3-am62p5-verdin-wifi-dev-ov5640-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62p5-verdin-ov5640.dtbo
k3-am62p5-verdin-wifi-dev-uart4-mcu-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62x-verdin-uart4-mcu.dtbo
k3-am642-evm-icssg0-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-icssg0.dtbo
k3-am642-evm-icssg1-dualemac-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:336`

Tags: `DTB_BUILD`

```make
	k3-am62p5-verdin-ov5640.dtbo
k3-am62p5-verdin-wifi-dev-uart4-mcu-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62x-verdin-uart4-mcu.dtbo
k3-am642-evm-icssg0-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-icssg0.dtbo
k3-am642-evm-icssg1-dualemac-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-icssg1-dualemac.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:337`

Tags: `DTBO_BUILD`

```make
k3-am62p5-verdin-wifi-dev-uart4-mcu-dtbs := k3-am62p5-verdin-wifi-dev.dtb \
	k3-am62x-verdin-uart4-mcu.dtbo
k3-am642-evm-icssg0-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-icssg0.dtbo
k3-am642-evm-icssg1-dualemac-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-icssg1-dualemac.dtbo
k3-am642-evm-icssg1-dualemac-mii-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:338`

Tags: `DTB_BUILD`

```make
	k3-am62x-verdin-uart4-mcu.dtbo
k3-am642-evm-icssg0-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-icssg0.dtbo
k3-am642-evm-icssg1-dualemac-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-icssg1-dualemac.dtbo
k3-am642-evm-icssg1-dualemac-mii-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-icssg1-dualemac-mii.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:339`

Tags: `DTBO_BUILD`

```make
k3-am642-evm-icssg0-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-icssg0.dtbo
k3-am642-evm-icssg1-dualemac-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-icssg1-dualemac.dtbo
k3-am642-evm-icssg1-dualemac-mii-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-icssg1-dualemac-mii.dtbo
k3-am642-evm-pcie0-ep-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:340`

Tags: `DTB_BUILD`

```make
	k3-am642-evm.dtb k3-am642-evm-icssg0.dtbo
k3-am642-evm-icssg1-dualemac-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-icssg1-dualemac.dtbo
k3-am642-evm-icssg1-dualemac-mii-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-icssg1-dualemac-mii.dtbo
k3-am642-evm-pcie0-ep-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-pcie0-ep.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:341`

Tags: `DTBO_BUILD`

```make
k3-am642-evm-icssg1-dualemac-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-icssg1-dualemac.dtbo
k3-am642-evm-icssg1-dualemac-mii-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-icssg1-dualemac-mii.dtbo
k3-am642-evm-pcie0-ep-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-pcie0-ep.dtbo
k3-am642-phyboard-electra-disable-eth-phy-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:342`

Tags: `DTB_BUILD`

```make
	k3-am642-evm.dtb k3-am642-evm-icssg1-dualemac.dtbo
k3-am642-evm-icssg1-dualemac-mii-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-icssg1-dualemac-mii.dtbo
k3-am642-evm-pcie0-ep-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-pcie0-ep.dtbo
k3-am642-phyboard-electra-disable-eth-phy-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-disable-eth-phy.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:343`

Tags: `DTBO_BUILD`

```make
k3-am642-evm-icssg1-dualemac-mii-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-icssg1-dualemac-mii.dtbo
k3-am642-evm-pcie0-ep-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-pcie0-ep.dtbo
k3-am642-phyboard-electra-disable-eth-phy-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-disable-eth-phy.dtbo
k3-am642-phyboard-electra-disable-rtc-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:344`

Tags: `DTB_BUILD`

```make
	k3-am642-evm.dtb k3-am642-evm-icssg1-dualemac-mii.dtbo
k3-am642-evm-pcie0-ep-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-pcie0-ep.dtbo
k3-am642-phyboard-electra-disable-eth-phy-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-disable-eth-phy.dtbo
k3-am642-phyboard-electra-disable-rtc-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-disable-rtc.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:345`

Tags: `DTBO_BUILD`

```make
k3-am642-evm-pcie0-ep-dtbs := \
	k3-am642-evm.dtb k3-am642-evm-pcie0-ep.dtbo
k3-am642-phyboard-electra-disable-eth-phy-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-disable-eth-phy.dtbo
k3-am642-phyboard-electra-disable-rtc-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-disable-rtc.dtbo
k3-am642-phyboard-electra-disable-spi-nor-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:346`

Tags: `DTB_BUILD`

```make
	k3-am642-evm.dtb k3-am642-evm-pcie0-ep.dtbo
k3-am642-phyboard-electra-disable-eth-phy-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-disable-eth-phy.dtbo
k3-am642-phyboard-electra-disable-rtc-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-disable-rtc.dtbo
k3-am642-phyboard-electra-disable-spi-nor-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-disable-spi-nor.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:347`

Tags: `DTBO_BUILD`

```make
k3-am642-phyboard-electra-disable-eth-phy-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-disable-eth-phy.dtbo
k3-am642-phyboard-electra-disable-rtc-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-disable-rtc.dtbo
k3-am642-phyboard-electra-disable-spi-nor-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-disable-spi-nor.dtbo
k3-am642-phyboard-electra-qspi-nor-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:348`

Tags: `DTB_BUILD`

```make
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-disable-eth-phy.dtbo
k3-am642-phyboard-electra-disable-rtc-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-disable-rtc.dtbo
k3-am642-phyboard-electra-disable-spi-nor-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-disable-spi-nor.dtbo
k3-am642-phyboard-electra-qspi-nor-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-qspi-nor.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:349`

Tags: `DTBO_BUILD`

```make
k3-am642-phyboard-electra-disable-rtc-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-disable-rtc.dtbo
k3-am642-phyboard-electra-disable-spi-nor-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-disable-spi-nor.dtbo
k3-am642-phyboard-electra-qspi-nor-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-qspi-nor.dtbo
k3-am642-phyboard-electra-gpio-fan-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:350`

Tags: `DTB_BUILD`

```make
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-disable-rtc.dtbo
k3-am642-phyboard-electra-disable-spi-nor-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-disable-spi-nor.dtbo
k3-am642-phyboard-electra-qspi-nor-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-qspi-nor.dtbo
k3-am642-phyboard-electra-gpio-fan-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-gpio-fan.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:351`

Tags: `DTBO_BUILD`

```make
k3-am642-phyboard-electra-disable-spi-nor-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-disable-spi-nor.dtbo
k3-am642-phyboard-electra-qspi-nor-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-qspi-nor.dtbo
k3-am642-phyboard-electra-gpio-fan-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-gpio-fan.dtbo
k3-am642-phyboard-electra-pcie-usb2-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:352`

Tags: `DTB_BUILD`

```make
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-disable-spi-nor.dtbo
k3-am642-phyboard-electra-qspi-nor-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-qspi-nor.dtbo
k3-am642-phyboard-electra-gpio-fan-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-gpio-fan.dtbo
k3-am642-phyboard-electra-pcie-usb2-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-pcie-usb2.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:353`

Tags: `DTBO_BUILD`

```make
k3-am642-phyboard-electra-qspi-nor-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-qspi-nor.dtbo
k3-am642-phyboard-electra-gpio-fan-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-gpio-fan.dtbo
k3-am642-phyboard-electra-pcie-usb2-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-pcie-usb2.dtbo
k3-am642-phyboard-electra-x27-gpio1-spi1-uart3-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:354`

Tags: `DTB_BUILD`

```make
	k3-am642-phyboard-electra-rdk.dtb k3-am6xx-phycore-qspi-nor.dtbo
k3-am642-phyboard-electra-gpio-fan-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-gpio-fan.dtbo
k3-am642-phyboard-electra-pcie-usb2-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-pcie-usb2.dtbo
k3-am642-phyboard-electra-x27-gpio1-spi1-uart3-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-x27-gpio1-spi1-uart3.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:355`

Tags: `DTBO_BUILD`

```make
k3-am642-phyboard-electra-gpio-fan-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-gpio-fan.dtbo
k3-am642-phyboard-electra-pcie-usb2-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-pcie-usb2.dtbo
k3-am642-phyboard-electra-x27-gpio1-spi1-uart3-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-x27-gpio1-spi1-uart3.dtbo
k3-am642-phyboard-electra-peb-c-010-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:356`

Tags: `DTB_BUILD`

```make
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-gpio-fan.dtbo
k3-am642-phyboard-electra-pcie-usb2-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-pcie-usb2.dtbo
k3-am642-phyboard-electra-x27-gpio1-spi1-uart3-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-x27-gpio1-spi1-uart3.dtbo
k3-am642-phyboard-electra-peb-c-010-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-peb-c-010.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:357`

Tags: `DTBO_BUILD`

```make
k3-am642-phyboard-electra-pcie-usb2-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-pcie-usb2.dtbo
k3-am642-phyboard-electra-x27-gpio1-spi1-uart3-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-x27-gpio1-spi1-uart3.dtbo
k3-am642-phyboard-electra-peb-c-010-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-peb-c-010.dtbo
k3-am642-tqma64xxl-mbax4xxl-sdcard-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:358`

Tags: `DTB_BUILD`

```make
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-pcie-usb2.dtbo
k3-am642-phyboard-electra-x27-gpio1-spi1-uart3-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-x27-gpio1-spi1-uart3.dtbo
k3-am642-phyboard-electra-peb-c-010-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-peb-c-010.dtbo
k3-am642-tqma64xxl-mbax4xxl-sdcard-dtbs := \
	k3-am642-tqma64xxl-mbax4xxl.dtb k3-am64-tqma64xxl-mbax4xxl-sdcard.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:359`

Tags: `DTBO_BUILD`

```make
k3-am642-phyboard-electra-x27-gpio1-spi1-uart3-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-x27-gpio1-spi1-uart3.dtbo
k3-am642-phyboard-electra-peb-c-010-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-peb-c-010.dtbo
k3-am642-tqma64xxl-mbax4xxl-sdcard-dtbs := \
	k3-am642-tqma64xxl-mbax4xxl.dtb k3-am64-tqma64xxl-mbax4xxl-sdcard.dtbo
k3-am642-tqma64xxl-mbax4xxl-wlan-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:360`

Tags: `DTB_BUILD`

```make
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-x27-gpio1-spi1-uart3.dtbo
k3-am642-phyboard-electra-peb-c-010-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-peb-c-010.dtbo
k3-am642-tqma64xxl-mbax4xxl-sdcard-dtbs := \
	k3-am642-tqma64xxl-mbax4xxl.dtb k3-am64-tqma64xxl-mbax4xxl-sdcard.dtbo
k3-am642-tqma64xxl-mbax4xxl-wlan-dtbs := \
	k3-am642-tqma64xxl-mbax4xxl.dtb k3-am64-tqma64xxl-mbax4xxl-wlan.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:361`

Tags: `DTBO_BUILD`

```make
k3-am642-phyboard-electra-peb-c-010-dtbs := \
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-peb-c-010.dtbo
k3-am642-tqma64xxl-mbax4xxl-sdcard-dtbs := \
	k3-am642-tqma64xxl-mbax4xxl.dtb k3-am64-tqma64xxl-mbax4xxl-sdcard.dtbo
k3-am642-tqma64xxl-mbax4xxl-wlan-dtbs := \
	k3-am642-tqma64xxl-mbax4xxl.dtb k3-am64-tqma64xxl-mbax4xxl-wlan.dtbo
k3-am67a-beagley-ai-csi0-imx219-dtbs := k3-am67a-beagley-ai.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:362`

Tags: `DTB_BUILD`

```make
	k3-am642-phyboard-electra-rdk.dtb k3-am642-phyboard-electra-peb-c-010.dtbo
k3-am642-tqma64xxl-mbax4xxl-sdcard-dtbs := \
	k3-am642-tqma64xxl-mbax4xxl.dtb k3-am64-tqma64xxl-mbax4xxl-sdcard.dtbo
k3-am642-tqma64xxl-mbax4xxl-wlan-dtbs := \
	k3-am642-tqma64xxl-mbax4xxl.dtb k3-am64-tqma64xxl-mbax4xxl-wlan.dtbo
k3-am67a-beagley-ai-csi0-imx219-dtbs := k3-am67a-beagley-ai.dtb \
	k3-am67a-beagley-ai-csi0-imx219.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:363`

Tags: `DTBO_BUILD`

```make
k3-am642-tqma64xxl-mbax4xxl-sdcard-dtbs := \
	k3-am642-tqma64xxl-mbax4xxl.dtb k3-am64-tqma64xxl-mbax4xxl-sdcard.dtbo
k3-am642-tqma64xxl-mbax4xxl-wlan-dtbs := \
	k3-am642-tqma64xxl-mbax4xxl.dtb k3-am64-tqma64xxl-mbax4xxl-wlan.dtbo
k3-am67a-beagley-ai-csi0-imx219-dtbs := k3-am67a-beagley-ai.dtb \
	k3-am67a-beagley-ai-csi0-imx219.dtbo
k3-am67a-beagley-ai-csi1-imx219-dtbs := k3-am67a-beagley-ai.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:364`

Tags: `DTB_BUILD`

```make
	k3-am642-tqma64xxl-mbax4xxl.dtb k3-am64-tqma64xxl-mbax4xxl-sdcard.dtbo
k3-am642-tqma64xxl-mbax4xxl-wlan-dtbs := \
	k3-am642-tqma64xxl-mbax4xxl.dtb k3-am64-tqma64xxl-mbax4xxl-wlan.dtbo
k3-am67a-beagley-ai-csi0-imx219-dtbs := k3-am67a-beagley-ai.dtb \
	k3-am67a-beagley-ai-csi0-imx219.dtbo
k3-am67a-beagley-ai-csi1-imx219-dtbs := k3-am67a-beagley-ai.dtb \
	k3-am67a-beagley-ai-csi1-imx219.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:365`

Tags: `DTBO_BUILD`

```make
k3-am642-tqma64xxl-mbax4xxl-wlan-dtbs := \
	k3-am642-tqma64xxl-mbax4xxl.dtb k3-am64-tqma64xxl-mbax4xxl-wlan.dtbo
k3-am67a-beagley-ai-csi0-imx219-dtbs := k3-am67a-beagley-ai.dtb \
	k3-am67a-beagley-ai-csi0-imx219.dtbo
k3-am67a-beagley-ai-csi1-imx219-dtbs := k3-am67a-beagley-ai.dtb \
	k3-am67a-beagley-ai-csi1-imx219.dtbo
k3-am68-sk-base-board-csi2-dual-imx219-dtbs := k3-am68-sk-base-board.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:366`

Tags: `DTB_BUILD`

```make
	k3-am642-tqma64xxl-mbax4xxl.dtb k3-am64-tqma64xxl-mbax4xxl-wlan.dtbo
k3-am67a-beagley-ai-csi0-imx219-dtbs := k3-am67a-beagley-ai.dtb \
	k3-am67a-beagley-ai-csi0-imx219.dtbo
k3-am67a-beagley-ai-csi1-imx219-dtbs := k3-am67a-beagley-ai.dtb \
	k3-am67a-beagley-ai-csi1-imx219.dtbo
k3-am68-sk-base-board-csi2-dual-imx219-dtbs := k3-am68-sk-base-board.dtb \
	k3-j721e-sk-csi2-dual-imx219.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:367`

Tags: `DTBO_BUILD`

```make
k3-am67a-beagley-ai-csi0-imx219-dtbs := k3-am67a-beagley-ai.dtb \
	k3-am67a-beagley-ai-csi0-imx219.dtbo
k3-am67a-beagley-ai-csi1-imx219-dtbs := k3-am67a-beagley-ai.dtb \
	k3-am67a-beagley-ai-csi1-imx219.dtbo
k3-am68-sk-base-board-csi2-dual-imx219-dtbs := k3-am68-sk-base-board.dtb \
	k3-j721e-sk-csi2-dual-imx219.dtbo
k3-am68-sk-base-board-pcie1-ep-dtbs := k3-am68-sk-base-board.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:368`

Tags: `DTB_BUILD`

```make
	k3-am67a-beagley-ai-csi0-imx219.dtbo
k3-am67a-beagley-ai-csi1-imx219-dtbs := k3-am67a-beagley-ai.dtb \
	k3-am67a-beagley-ai-csi1-imx219.dtbo
k3-am68-sk-base-board-csi2-dual-imx219-dtbs := k3-am68-sk-base-board.dtb \
	k3-j721e-sk-csi2-dual-imx219.dtbo
k3-am68-sk-base-board-pcie1-ep-dtbs := k3-am68-sk-base-board.dtb \
	k3-am68-sk-base-board-pcie1-ep.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:369`

Tags: `DTBO_BUILD`

```make
k3-am67a-beagley-ai-csi1-imx219-dtbs := k3-am67a-beagley-ai.dtb \
	k3-am67a-beagley-ai-csi1-imx219.dtbo
k3-am68-sk-base-board-csi2-dual-imx219-dtbs := k3-am68-sk-base-board.dtb \
	k3-j721e-sk-csi2-dual-imx219.dtbo
k3-am68-sk-base-board-pcie1-ep-dtbs := k3-am68-sk-base-board.dtb \
	k3-am68-sk-base-board-pcie1-ep.dtbo
k3-am69-aquila-clover-panel-cap-touch-7inch-dsi-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:370`

Tags: `DTB_BUILD`

```make
	k3-am67a-beagley-ai-csi1-imx219.dtbo
k3-am68-sk-base-board-csi2-dual-imx219-dtbs := k3-am68-sk-base-board.dtb \
	k3-j721e-sk-csi2-dual-imx219.dtbo
k3-am68-sk-base-board-pcie1-ep-dtbs := k3-am68-sk-base-board.dtb \
	k3-am68-sk-base-board-pcie1-ep.dtbo
k3-am69-aquila-clover-panel-cap-touch-7inch-dsi-dtbs := \
	k3-am69-aquila-clover.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:371`

Tags: `DTBO_BUILD`

```make
k3-am68-sk-base-board-csi2-dual-imx219-dtbs := k3-am68-sk-base-board.dtb \
	k3-j721e-sk-csi2-dual-imx219.dtbo
k3-am68-sk-base-board-pcie1-ep-dtbs := k3-am68-sk-base-board.dtb \
	k3-am68-sk-base-board-pcie1-ep.dtbo
k3-am69-aquila-clover-panel-cap-touch-7inch-dsi-dtbs := \
	k3-am69-aquila-clover.dtb \
	k3-am69-aquila-panel-cap-touch-7inch-dsi.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:372`

Tags: `DTB_BUILD`

```make
	k3-j721e-sk-csi2-dual-imx219.dtbo
k3-am68-sk-base-board-pcie1-ep-dtbs := k3-am68-sk-base-board.dtb \
	k3-am68-sk-base-board-pcie1-ep.dtbo
k3-am69-aquila-clover-panel-cap-touch-7inch-dsi-dtbs := \
	k3-am69-aquila-clover.dtb \
	k3-am69-aquila-panel-cap-touch-7inch-dsi.dtbo
k3-am69-aquila-dev-adapter-panel-cap-touch-10inch-dsi-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:374`

Tags: `DTBO_BUILD`

```make
	k3-am68-sk-base-board-pcie1-ep.dtbo
k3-am69-aquila-clover-panel-cap-touch-7inch-dsi-dtbs := \
	k3-am69-aquila-clover.dtb \
	k3-am69-aquila-panel-cap-touch-7inch-dsi.dtbo
k3-am69-aquila-dev-adapter-panel-cap-touch-10inch-dsi-dtbs := \
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-adapter-panel-cap-touch-10inch-dsi.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:375`

Tags: `DTB_BUILD`

```make
k3-am69-aquila-clover-panel-cap-touch-7inch-dsi-dtbs := \
	k3-am69-aquila-clover.dtb \
	k3-am69-aquila-panel-cap-touch-7inch-dsi.dtbo
k3-am69-aquila-dev-adapter-panel-cap-touch-10inch-dsi-dtbs := \
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-adapter-panel-cap-touch-10inch-dsi.dtbo
k3-am69-aquila-dev-adapter-panel-cap-touch-7inch-dsi-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:377`

Tags: `DTBO_BUILD`

```make
	k3-am69-aquila-panel-cap-touch-7inch-dsi.dtbo
k3-am69-aquila-dev-adapter-panel-cap-touch-10inch-dsi-dtbs := \
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-adapter-panel-cap-touch-10inch-dsi.dtbo
k3-am69-aquila-dev-adapter-panel-cap-touch-7inch-dsi-dtbs := \
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-adapter-panel-cap-touch-7inch-dsi.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:378`

Tags: `DTB_BUILD`

```make
k3-am69-aquila-dev-adapter-panel-cap-touch-10inch-dsi-dtbs := \
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-adapter-panel-cap-touch-10inch-dsi.dtbo
k3-am69-aquila-dev-adapter-panel-cap-touch-7inch-dsi-dtbs := \
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-adapter-panel-cap-touch-7inch-dsi.dtbo
k3-am69-aquila-dev-csi-ov5640-24mhz-dtbs := \
```

### `arch/arm64/boot/dts/ti/Makefile:380`

Tags: `DTBO_BUILD`

```make
	k3-am69-aquila-adapter-panel-cap-touch-10inch-dsi.dtbo
k3-am69-aquila-dev-adapter-panel-cap-touch-7inch-dsi-dtbs := \
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-adapter-panel-cap-touch-7inch-dsi.dtbo
k3-am69-aquila-dev-csi-ov5640-24mhz-dtbs := \
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-csi1-ov5640-24mhz.dtbo \
```

### `arch/arm64/boot/dts/ti/Makefile:381`

Tags: `DTB_BUILD`

```make
k3-am69-aquila-dev-adapter-panel-cap-touch-7inch-dsi-dtbs := \
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-adapter-panel-cap-touch-7inch-dsi.dtbo
k3-am69-aquila-dev-csi-ov5640-24mhz-dtbs := \
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-csi1-ov5640-24mhz.dtbo \
	k3-am69-aquila-csi2-ov5640-24mhz.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:383`

Tags: `DTBO_BUILD`

```make
	k3-am69-aquila-adapter-panel-cap-touch-7inch-dsi.dtbo
k3-am69-aquila-dev-csi-ov5640-24mhz-dtbs := \
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-csi1-ov5640-24mhz.dtbo \
	k3-am69-aquila-csi2-ov5640-24mhz.dtbo
k3-am69-aquila-dev-csi-ov5640-dtbs := \
	k3-am69-aquila-dev.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:384`

Tags: `DTBO_BUILD`

```make
k3-am69-aquila-dev-csi-ov5640-24mhz-dtbs := \
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-csi1-ov5640-24mhz.dtbo \
	k3-am69-aquila-csi2-ov5640-24mhz.dtbo
k3-am69-aquila-dev-csi-ov5640-dtbs := \
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-csi1-ov5640.dtbo \
```

### `arch/arm64/boot/dts/ti/Makefile:385`

Tags: `DTB_BUILD`

```make
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-csi1-ov5640-24mhz.dtbo \
	k3-am69-aquila-csi2-ov5640-24mhz.dtbo
k3-am69-aquila-dev-csi-ov5640-dtbs := \
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-csi1-ov5640.dtbo \
	k3-am69-aquila-csi2-ov5640.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:387`

Tags: `DTBO_BUILD`

```make
	k3-am69-aquila-csi2-ov5640-24mhz.dtbo
k3-am69-aquila-dev-csi-ov5640-dtbs := \
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-csi1-ov5640.dtbo \
	k3-am69-aquila-csi2-ov5640.dtbo
k3-am69-aquila-dev-dsi-to-lvds-panel-cap-touch-10inch-dtbs := \
	k3-am69-aquila-dev.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:388`

Tags: `DTBO_BUILD`

```make
k3-am69-aquila-dev-csi-ov5640-dtbs := \
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-csi1-ov5640.dtbo \
	k3-am69-aquila-csi2-ov5640.dtbo
k3-am69-aquila-dev-dsi-to-lvds-panel-cap-touch-10inch-dtbs := \
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-dsi-to-lvds-panel-cap-touch-10inch.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:389`

Tags: `DTB_BUILD`

```make
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-csi1-ov5640.dtbo \
	k3-am69-aquila-csi2-ov5640.dtbo
k3-am69-aquila-dev-dsi-to-lvds-panel-cap-touch-10inch-dtbs := \
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-dsi-to-lvds-panel-cap-touch-10inch.dtbo
k3-am69-sk-csi2-dual-imx219-dtbs := k3-am69-sk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:391`

Tags: `DTBO_BUILD`

```make
	k3-am69-aquila-csi2-ov5640.dtbo
k3-am69-aquila-dev-dsi-to-lvds-panel-cap-touch-10inch-dtbs := \
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-dsi-to-lvds-panel-cap-touch-10inch.dtbo
k3-am69-sk-csi2-dual-imx219-dtbs := k3-am69-sk.dtb \
	k3-j721e-sk-csi2-dual-imx219.dtbo
k3-am69-sk-pcie0-ep-dtbs := k3-am69-sk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:392`

Tags: `DTB_BUILD`

```make
k3-am69-aquila-dev-dsi-to-lvds-panel-cap-touch-10inch-dtbs := \
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-dsi-to-lvds-panel-cap-touch-10inch.dtbo
k3-am69-sk-csi2-dual-imx219-dtbs := k3-am69-sk.dtb \
	k3-j721e-sk-csi2-dual-imx219.dtbo
k3-am69-sk-pcie0-ep-dtbs := k3-am69-sk.dtb \
	k3-am69-sk-pcie0-ep.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:393`

Tags: `DTBO_BUILD`

```make
	k3-am69-aquila-dev.dtb \
	k3-am69-aquila-dsi-to-lvds-panel-cap-touch-10inch.dtbo
k3-am69-sk-csi2-dual-imx219-dtbs := k3-am69-sk.dtb \
	k3-j721e-sk-csi2-dual-imx219.dtbo
k3-am69-sk-pcie0-ep-dtbs := k3-am69-sk.dtb \
	k3-am69-sk-pcie0-ep.dtbo
k3-j7200-evm-pcie1-ep-dtbs := k3-j7200-common-proc-board.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:394`

Tags: `DTB_BUILD`

```make
	k3-am69-aquila-dsi-to-lvds-panel-cap-touch-10inch.dtbo
k3-am69-sk-csi2-dual-imx219-dtbs := k3-am69-sk.dtb \
	k3-j721e-sk-csi2-dual-imx219.dtbo
k3-am69-sk-pcie0-ep-dtbs := k3-am69-sk.dtb \
	k3-am69-sk-pcie0-ep.dtbo
k3-j7200-evm-pcie1-ep-dtbs := k3-j7200-common-proc-board.dtb \
	k3-j7200-evm-pcie1-ep.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:395`

Tags: `DTBO_BUILD`

```make
k3-am69-sk-csi2-dual-imx219-dtbs := k3-am69-sk.dtb \
	k3-j721e-sk-csi2-dual-imx219.dtbo
k3-am69-sk-pcie0-ep-dtbs := k3-am69-sk.dtb \
	k3-am69-sk-pcie0-ep.dtbo
k3-j7200-evm-pcie1-ep-dtbs := k3-j7200-common-proc-board.dtb \
	k3-j7200-evm-pcie1-ep.dtbo
k3-j721e-common-proc-board-infotainment-dtbs := k3-j721e-common-proc-board.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:396`

Tags: `DTB_BUILD`

```make
	k3-j721e-sk-csi2-dual-imx219.dtbo
k3-am69-sk-pcie0-ep-dtbs := k3-am69-sk.dtb \
	k3-am69-sk-pcie0-ep.dtbo
k3-j7200-evm-pcie1-ep-dtbs := k3-j7200-common-proc-board.dtb \
	k3-j7200-evm-pcie1-ep.dtbo
k3-j721e-common-proc-board-infotainment-dtbs := k3-j721e-common-proc-board.dtb \
	k3-j721e-common-proc-board-infotainment.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:397`

Tags: `DTBO_BUILD`

```make
k3-am69-sk-pcie0-ep-dtbs := k3-am69-sk.dtb \
	k3-am69-sk-pcie0-ep.dtbo
k3-j7200-evm-pcie1-ep-dtbs := k3-j7200-common-proc-board.dtb \
	k3-j7200-evm-pcie1-ep.dtbo
k3-j721e-common-proc-board-infotainment-dtbs := k3-j721e-common-proc-board.dtb \
	k3-j721e-common-proc-board-infotainment.dtbo
k3-j721e-evm-pcie0-ep-dtbs := k3-j721e-common-proc-board.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:398`

Tags: `DTB_BUILD`

```make
	k3-am69-sk-pcie0-ep.dtbo
k3-j7200-evm-pcie1-ep-dtbs := k3-j7200-common-proc-board.dtb \
	k3-j7200-evm-pcie1-ep.dtbo
k3-j721e-common-proc-board-infotainment-dtbs := k3-j721e-common-proc-board.dtb \
	k3-j721e-common-proc-board-infotainment.dtbo
k3-j721e-evm-pcie0-ep-dtbs := k3-j721e-common-proc-board.dtb \
	k3-j721e-evm-pcie0-ep.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:399`

Tags: `DTBO_BUILD`

```make
k3-j7200-evm-pcie1-ep-dtbs := k3-j7200-common-proc-board.dtb \
	k3-j7200-evm-pcie1-ep.dtbo
k3-j721e-common-proc-board-infotainment-dtbs := k3-j721e-common-proc-board.dtb \
	k3-j721e-common-proc-board-infotainment.dtbo
k3-j721e-evm-pcie0-ep-dtbs := k3-j721e-common-proc-board.dtb \
	k3-j721e-evm-pcie0-ep.dtbo
k3-j721e-evm-pcie1-ep-dtbs := k3-j721e-common-proc-board.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:400`

Tags: `DTB_BUILD`

```make
	k3-j7200-evm-pcie1-ep.dtbo
k3-j721e-common-proc-board-infotainment-dtbs := k3-j721e-common-proc-board.dtb \
	k3-j721e-common-proc-board-infotainment.dtbo
k3-j721e-evm-pcie0-ep-dtbs := k3-j721e-common-proc-board.dtb \
	k3-j721e-evm-pcie0-ep.dtbo
k3-j721e-evm-pcie1-ep-dtbs := k3-j721e-common-proc-board.dtb \
	k3-j721e-evm-pcie1-ep.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:401`

Tags: `DTBO_BUILD`

```make
k3-j721e-common-proc-board-infotainment-dtbs := k3-j721e-common-proc-board.dtb \
	k3-j721e-common-proc-board-infotainment.dtbo
k3-j721e-evm-pcie0-ep-dtbs := k3-j721e-common-proc-board.dtb \
	k3-j721e-evm-pcie0-ep.dtbo
k3-j721e-evm-pcie1-ep-dtbs := k3-j721e-common-proc-board.dtb \
	k3-j721e-evm-pcie1-ep.dtbo
k3-j721e-sk-csi2-dual-imx219-dtbs := k3-j721e-sk.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:402`

Tags: `DTB_BUILD`

```make
	k3-j721e-common-proc-board-infotainment.dtbo
k3-j721e-evm-pcie0-ep-dtbs := k3-j721e-common-proc-board.dtb \
	k3-j721e-evm-pcie0-ep.dtbo
k3-j721e-evm-pcie1-ep-dtbs := k3-j721e-common-proc-board.dtb \
	k3-j721e-evm-pcie1-ep.dtbo
k3-j721e-sk-csi2-dual-imx219-dtbs := k3-j721e-sk.dtb \
	k3-j721e-sk-csi2-dual-imx219.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:403`

Tags: `DTBO_BUILD`

```make
k3-j721e-evm-pcie0-ep-dtbs := k3-j721e-common-proc-board.dtb \
	k3-j721e-evm-pcie0-ep.dtbo
k3-j721e-evm-pcie1-ep-dtbs := k3-j721e-common-proc-board.dtb \
	k3-j721e-evm-pcie1-ep.dtbo
k3-j721e-sk-csi2-dual-imx219-dtbs := k3-j721e-sk.dtb \
	k3-j721e-sk-csi2-dual-imx219.dtbo
k3-j721s2-evm-pcie1-ep-dtbs := k3-j721s2-common-proc-board.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:404`

Tags: `DTB_BUILD`

```make
	k3-j721e-evm-pcie0-ep.dtbo
k3-j721e-evm-pcie1-ep-dtbs := k3-j721e-common-proc-board.dtb \
	k3-j721e-evm-pcie1-ep.dtbo
k3-j721e-sk-csi2-dual-imx219-dtbs := k3-j721e-sk.dtb \
	k3-j721e-sk-csi2-dual-imx219.dtbo
k3-j721s2-evm-pcie1-ep-dtbs := k3-j721s2-common-proc-board.dtb \
	k3-j721s2-evm-pcie1-ep.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:405`

Tags: `DTBO_BUILD`

```make
k3-j721e-evm-pcie1-ep-dtbs := k3-j721e-common-proc-board.dtb \
	k3-j721e-evm-pcie1-ep.dtbo
k3-j721e-sk-csi2-dual-imx219-dtbs := k3-j721e-sk.dtb \
	k3-j721e-sk-csi2-dual-imx219.dtbo
k3-j721s2-evm-pcie1-ep-dtbs := k3-j721s2-common-proc-board.dtb \
	k3-j721s2-evm-pcie1-ep.dtbo
k3-j721s2-evm-usb0-type-a-dtbs := k3-j721s2-common-proc-board.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:406`

Tags: `DTB_BUILD`

```make
	k3-j721e-evm-pcie1-ep.dtbo
k3-j721e-sk-csi2-dual-imx219-dtbs := k3-j721e-sk.dtb \
	k3-j721e-sk-csi2-dual-imx219.dtbo
k3-j721s2-evm-pcie1-ep-dtbs := k3-j721s2-common-proc-board.dtb \
	k3-j721s2-evm-pcie1-ep.dtbo
k3-j721s2-evm-usb0-type-a-dtbs := k3-j721s2-common-proc-board.dtb \
	k3-j721s2-evm-usb0-type-a.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:407`

Tags: `DTBO_BUILD`

```make
k3-j721e-sk-csi2-dual-imx219-dtbs := k3-j721e-sk.dtb \
	k3-j721e-sk-csi2-dual-imx219.dtbo
k3-j721s2-evm-pcie1-ep-dtbs := k3-j721s2-common-proc-board.dtb \
	k3-j721s2-evm-pcie1-ep.dtbo
k3-j721s2-evm-usb0-type-a-dtbs := k3-j721s2-common-proc-board.dtb \
	k3-j721s2-evm-usb0-type-a.dtbo
k3-j722s-evm-csi2-quad-rpi-cam-imx219-dtbs := k3-j722s-evm.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:408`

Tags: `DTB_BUILD`

```make
	k3-j721e-sk-csi2-dual-imx219.dtbo
k3-j721s2-evm-pcie1-ep-dtbs := k3-j721s2-common-proc-board.dtb \
	k3-j721s2-evm-pcie1-ep.dtbo
k3-j721s2-evm-usb0-type-a-dtbs := k3-j721s2-common-proc-board.dtb \
	k3-j721s2-evm-usb0-type-a.dtbo
k3-j722s-evm-csi2-quad-rpi-cam-imx219-dtbs := k3-j722s-evm.dtb \
	k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:409`

Tags: `DTBO_BUILD`

```make
k3-j721s2-evm-pcie1-ep-dtbs := k3-j721s2-common-proc-board.dtb \
	k3-j721s2-evm-pcie1-ep.dtbo
k3-j721s2-evm-usb0-type-a-dtbs := k3-j721s2-common-proc-board.dtb \
	k3-j721s2-evm-usb0-type-a.dtbo
k3-j722s-evm-csi2-quad-rpi-cam-imx219-dtbs := k3-j722s-evm.dtb \
	k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtbo
k3-j722s-evm-csi2-quad-tevi-ov5640-dtbs := k3-j722s-evm.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:410`

Tags: `DTB_BUILD`

```make
	k3-j721s2-evm-pcie1-ep.dtbo
k3-j721s2-evm-usb0-type-a-dtbs := k3-j721s2-common-proc-board.dtb \
	k3-j721s2-evm-usb0-type-a.dtbo
k3-j722s-evm-csi2-quad-rpi-cam-imx219-dtbs := k3-j722s-evm.dtb \
	k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtbo
k3-j722s-evm-csi2-quad-tevi-ov5640-dtbs := k3-j722s-evm.dtb \
	k3-j722s-evm-csi2-quad-tevi-ov5640.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:411`

Tags: `DTBO_BUILD`

```make
k3-j721s2-evm-usb0-type-a-dtbs := k3-j721s2-common-proc-board.dtb \
	k3-j721s2-evm-usb0-type-a.dtbo
k3-j722s-evm-csi2-quad-rpi-cam-imx219-dtbs := k3-j722s-evm.dtb \
	k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtbo
k3-j722s-evm-csi2-quad-tevi-ov5640-dtbs := k3-j722s-evm.dtb \
	k3-j722s-evm-csi2-quad-tevi-ov5640.dtbo
k3-j742s2-evm-usb0-type-a-dtbs := k3-j742s2-evm.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:412`

Tags: `DTB_BUILD`

```make
	k3-j721s2-evm-usb0-type-a.dtbo
k3-j722s-evm-csi2-quad-rpi-cam-imx219-dtbs := k3-j722s-evm.dtb \
	k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtbo
k3-j722s-evm-csi2-quad-tevi-ov5640-dtbs := k3-j722s-evm.dtb \
	k3-j722s-evm-csi2-quad-tevi-ov5640.dtbo
k3-j742s2-evm-usb0-type-a-dtbs := k3-j742s2-evm.dtb \
	k3-j784s4-j742s2-evm-usb0-type-a.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:413`

Tags: `DTBO_BUILD`

```make
k3-j722s-evm-csi2-quad-rpi-cam-imx219-dtbs := k3-j722s-evm.dtb \
	k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtbo
k3-j722s-evm-csi2-quad-tevi-ov5640-dtbs := k3-j722s-evm.dtb \
	k3-j722s-evm-csi2-quad-tevi-ov5640.dtbo
k3-j742s2-evm-usb0-type-a-dtbs := k3-j742s2-evm.dtb \
	k3-j784s4-j742s2-evm-usb0-type-a.dtbo
k3-j784s4-evm-pcie0-pcie1-ep-dtbs := k3-j784s4-evm.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:414`

Tags: `DTB_BUILD`

```make
	k3-j722s-evm-csi2-quad-rpi-cam-imx219.dtbo
k3-j722s-evm-csi2-quad-tevi-ov5640-dtbs := k3-j722s-evm.dtb \
	k3-j722s-evm-csi2-quad-tevi-ov5640.dtbo
k3-j742s2-evm-usb0-type-a-dtbs := k3-j742s2-evm.dtb \
	k3-j784s4-j742s2-evm-usb0-type-a.dtbo
k3-j784s4-evm-pcie0-pcie1-ep-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-evm-pcie0-pcie1-ep.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:415`

Tags: `DTBO_BUILD`

```make
k3-j722s-evm-csi2-quad-tevi-ov5640-dtbs := k3-j722s-evm.dtb \
	k3-j722s-evm-csi2-quad-tevi-ov5640.dtbo
k3-j742s2-evm-usb0-type-a-dtbs := k3-j742s2-evm.dtb \
	k3-j784s4-j742s2-evm-usb0-type-a.dtbo
k3-j784s4-evm-pcie0-pcie1-ep-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-evm-pcie0-pcie1-ep.dtbo
k3-j784s4-evm-quad-port-eth-exp1-dtbs := k3-j784s4-evm.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:416`

Tags: `DTB_BUILD`

```make
	k3-j722s-evm-csi2-quad-tevi-ov5640.dtbo
k3-j742s2-evm-usb0-type-a-dtbs := k3-j742s2-evm.dtb \
	k3-j784s4-j742s2-evm-usb0-type-a.dtbo
k3-j784s4-evm-pcie0-pcie1-ep-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-evm-pcie0-pcie1-ep.dtbo
k3-j784s4-evm-quad-port-eth-exp1-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-evm-quad-port-eth-exp1.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:417`

Tags: `DTBO_BUILD`

```make
k3-j742s2-evm-usb0-type-a-dtbs := k3-j742s2-evm.dtb \
	k3-j784s4-j742s2-evm-usb0-type-a.dtbo
k3-j784s4-evm-pcie0-pcie1-ep-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-evm-pcie0-pcie1-ep.dtbo
k3-j784s4-evm-quad-port-eth-exp1-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-evm-quad-port-eth-exp1.dtbo
k3-j784s4-evm-usb0-type-a-dtbs := k3-j784s4-evm.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:418`

Tags: `DTB_BUILD`

```make
	k3-j784s4-j742s2-evm-usb0-type-a.dtbo
k3-j784s4-evm-pcie0-pcie1-ep-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-evm-pcie0-pcie1-ep.dtbo
k3-j784s4-evm-quad-port-eth-exp1-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-evm-quad-port-eth-exp1.dtbo
k3-j784s4-evm-usb0-type-a-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-j742s2-evm-usb0-type-a.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:419`

Tags: `DTBO_BUILD`

```make
k3-j784s4-evm-pcie0-pcie1-ep-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-evm-pcie0-pcie1-ep.dtbo
k3-j784s4-evm-quad-port-eth-exp1-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-evm-quad-port-eth-exp1.dtbo
k3-j784s4-evm-usb0-type-a-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-j742s2-evm-usb0-type-a.dtbo
k3-j784s4-evm-usxgmii-exp1-exp2-dtbs := k3-j784s4-evm.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:420`

Tags: `DTB_BUILD`

```make
	k3-j784s4-evm-pcie0-pcie1-ep.dtbo
k3-j784s4-evm-quad-port-eth-exp1-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-evm-quad-port-eth-exp1.dtbo
k3-j784s4-evm-usb0-type-a-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-j742s2-evm-usb0-type-a.dtbo
k3-j784s4-evm-usxgmii-exp1-exp2-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-evm-usxgmii-exp1-exp2.dtbo
```

### `arch/arm64/boot/dts/ti/Makefile:421`

Tags: `DTBO_BUILD`

```make
k3-j784s4-evm-quad-port-eth-exp1-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-evm-quad-port-eth-exp1.dtbo
k3-j784s4-evm-usb0-type-a-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-j742s2-evm-usb0-type-a.dtbo
k3-j784s4-evm-usxgmii-exp1-exp2-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-evm-usxgmii-exp1-exp2.dtbo
dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:422`

Tags: `DTB_BUILD`

```make
	k3-j784s4-evm-quad-port-eth-exp1.dtbo
k3-j784s4-evm-usb0-type-a-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-j742s2-evm-usb0-type-a.dtbo
k3-j784s4-evm-usxgmii-exp1-exp2-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-evm-usxgmii-exp1-exp2.dtbo
dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
	k3-am625-beagleplay-csi2-tevi-ov5640.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:423`

Tags: `DTBO_BUILD`

```make
k3-j784s4-evm-usb0-type-a-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-j742s2-evm-usb0-type-a.dtbo
k3-j784s4-evm-usxgmii-exp1-exp2-dtbs := k3-j784s4-evm.dtb \
	k3-j784s4-evm-usxgmii-exp1-exp2.dtbo
dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
	k3-am625-beagleplay-csi2-tevi-ov5640.dtb \
	k3-am625-beagleplay-lincolntech-lcd185-panel.dtb \
```

### `arch/arm64/boot/dts/ti/Makefile:512`

Tags: `DTB_BUILD`

```make
	k3-j784s4-evm-usxgmii-exp1-exp2.dtb

# Enable support for device-tree overlays
DTC_FLAGS := -@

```

### `arch/arm64/boot/dts/rockchip/Makefile:14`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += px30-pp1516-ltk050h3146w-a2.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += px30-pp1516-ltk050h3148w.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += px30-ringneck-haikou.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += px30-ringneck-haikou-lvds-9904379.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += px30-ringneck-haikou-video-demo.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3308-bpi-p2-pro.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3308-evb.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:15`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += px30-pp1516-ltk050h3148w.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += px30-ringneck-haikou.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += px30-ringneck-haikou-lvds-9904379.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += px30-ringneck-haikou-video-demo.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3308-bpi-p2-pro.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3308-evb.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3308-roc-cc.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:45`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3368-geekbox.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3368-lba3368.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3368-lion-haikou.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3368-lion-haikou-video-demo.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3368-orion-r68-meta.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3368-px5-evb.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3368-r88.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:66`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-kobol-helios64.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-leez-p710.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-nanopc-t4.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-nanopc-t4-hd702e.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-nanopi-m4.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-nanopi-m4b.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-nanopi-neo4.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:76`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-pinebook-pro.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-pinephone-pro.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-puma-haikou.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-puma-haikou-video-demo.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-roc-pc.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-roc-pc-mezzanine.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-roc-pc-plus.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:90`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-rock960.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-rockpro64-v2.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-rockpro64.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-rockpro64-screen.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-sapphire.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-sapphire-excavator.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-vicharak-vaaman.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:123`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-powkiddy-rk2023.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-powkiddy-x55.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-qnap-ts133.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-qnap-ts133-pcb-13.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-quartz64-a.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-quartz64-b.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-radxa-cm3-io.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:160`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-odroid-m1.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-photonicat.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-qnap-ts233.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-qnap-ts233-pcb-12-11.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-qnap-ts433.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-qnap-ts433-pcb-12-10.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-radxa-cm3j-rpi-cm4.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:162`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-qnap-ts233.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-qnap-ts233-pcb-12-11.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-qnap-ts433.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-qnap-ts433-pcb-12-10.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-radxa-cm3j-rpi-cm4.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-radxa-e25.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-roc-pc.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:169`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-rock-3a.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-rock-3b.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-wolfvision-pf5.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-wolfvision-pf5-display-vz.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-wolfvision-pf5-io-expander.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-100ask-dshanpi-a1.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-anbernic-rg-vita-pro.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:170`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-rock-3b.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-wolfvision-pf5.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-wolfvision-pf5-display-vz.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-wolfvision-pf5-io-expander.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-100ask-dshanpi-a1.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-anbernic-rg-vita-pro.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-armsom-cm5-io.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:175`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-anbernic-rg-vita-pro.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-armsom-cm5-io.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-armsom-sige5.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-armsom-sige5-v1.2-wifibt.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-evb1-v10.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-evb1-v10-pcie1.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-evb2-v10.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:177`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-armsom-sige5.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-armsom-sige5-v1.2-wifibt.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-evb1-v10.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-evb1-v10-pcie1.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-evb2-v10.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-khadas-edge-2l.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-lckfb-tspi-3m.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:192`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-coolpi-cm5-evb.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-coolpi-cm5-genbook.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-edgeble-neu6a-io.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-edgeble-neu6a-wifi.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-edgeble-neu6b-io.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-evb1-v10.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-evb2-v10.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:200`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-friendlyelec-cm3588-nas.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-h96-max-v58.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar-ethernet-switch.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar-pre-ict-tester.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-mnt-reform2.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-nanopc-t6.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:201`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-h96-max-v58.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar-ethernet-switch.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar-pre-ict-tester.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-mnt-reform2.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-nanopc-t6.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-nanopc-t6-lts.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:213`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-roc-rt.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5-itx.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-pcie-ep.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-pcie-srns.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-plus.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-plus-radxa-cam4k-cam0.dtbo
```

### `arch/arm64/boot/dts/rockchip/Makefile:214`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5-itx.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-pcie-ep.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-pcie-srns.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-plus.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-plus-radxa-cam4k-cam0.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-plus-radxa-cam4k-cam1.dtbo
```

### `arch/arm64/boot/dts/rockchip/Makefile:216`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-pcie-ep.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-pcie-srns.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-plus.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-plus-radxa-cam4k-cam0.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-plus-radxa-cam4k-cam1.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5t.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-tiger-haikou.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:217`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-pcie-srns.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-plus.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-plus-radxa-cam4k-cam0.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-plus-radxa-cam4k-cam1.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5t.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-tiger-haikou.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-tiger-haikou-video-demo.dtbo
```

### `arch/arm64/boot/dts/rockchip/Makefile:220`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-plus-radxa-cam4k-cam1.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5t.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-tiger-haikou.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-tiger-haikou-video-demo.dtbo
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-toybrick-x0.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-turing-rk1.dtb
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-vicharak-axon.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:246`

Tags: `DTBO_BUILD`

```make

# Overlay application tests
#
# A .dtbo must have its own
#
#  dtb-$(CONFIG_ARCH_ROCKCHIP) += <overlay>.dtbo
#
```

### `arch/arm64/boot/dts/rockchip/Makefile:248`

Tags: `DTBO_BUILD`

```make
#
# A .dtbo must have its own
#
#  dtb-$(CONFIG_ARCH_ROCKCHIP) += <overlay>.dtbo
#
# entry, and at least one overlay application test reflecting a possible
# hardware combination in real life:
```

### `arch/arm64/boot/dts/rockchip/Makefile:254`

Tags: `DTB_BUILD,DTBO_BUILD`

```make
# hardware combination in real life:
#
#  dtb-$(CONFIG_ARCH_ROCKCHIP) += <overlay-application-test>.dtb
#  <overlay-application-test>-dtbs := <base>.dtb <overlay-1>.dtbo [<overlay-2>.dtbo ...]
#
# This will make the <base>.dtb have symbols (like when DTC_FLAGS has -@ passed)
# and generate a new DTB (<overlay-application-test>.dtb) which is the
```

### `arch/arm64/boot/dts/rockchip/Makefile:256`

Tags: `DTB_BUILD`

```make
#  dtb-$(CONFIG_ARCH_ROCKCHIP) += <overlay-application-test>.dtb
#  <overlay-application-test>-dtbs := <base>.dtb <overlay-1>.dtbo [<overlay-2>.dtbo ...]
#
# This will make the <base>.dtb have symbols (like when DTC_FLAGS has -@ passed)
# and generate a new DTB (<overlay-application-test>.dtb) which is the
# result of the application of <overlay-1>.dtbo and other listed overlays on top
# of <base>.dtb.
```

### `arch/arm64/boot/dts/rockchip/Makefile:258`

Tags: `DTBO_BUILD`

```make
#
# This will make the <base>.dtb have symbols (like when DTC_FLAGS has -@ passed)
# and generate a new DTB (<overlay-application-test>.dtb) which is the
# result of the application of <overlay-1>.dtbo and other listed overlays on top
# of <base>.dtb.

dtb-$(CONFIG_ARCH_ROCKCHIP) += px30-ringneck-haikou-haikou-lvds-9904379.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:262`

Tags: `DTB_BUILD`

```make
# of <base>.dtb.

dtb-$(CONFIG_ARCH_ROCKCHIP) += px30-ringneck-haikou-haikou-lvds-9904379.dtb
px30-ringneck-haikou-haikou-lvds-9904379-dtbs := px30-ringneck-haikou.dtb \
	px30-ringneck-haikou-lvds-9904379.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += px30-ringneck-haikou-haikou-video-demo.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:263`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_ROCKCHIP) += px30-ringneck-haikou-haikou-lvds-9904379.dtb
px30-ringneck-haikou-haikou-lvds-9904379-dtbs := px30-ringneck-haikou.dtb \
	px30-ringneck-haikou-lvds-9904379.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += px30-ringneck-haikou-haikou-video-demo.dtb
px30-ringneck-haikou-haikou-video-demo-dtbs := px30-ringneck-haikou.dtb \
```

### `arch/arm64/boot/dts/rockchip/Makefile:266`

Tags: `DTB_BUILD`

```make
	px30-ringneck-haikou-lvds-9904379.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += px30-ringneck-haikou-haikou-video-demo.dtb
px30-ringneck-haikou-haikou-video-demo-dtbs := px30-ringneck-haikou.dtb \
	px30-ringneck-haikou-video-demo.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-nanopc-t4-hd702e.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:267`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_ROCKCHIP) += px30-ringneck-haikou-haikou-video-demo.dtb
px30-ringneck-haikou-haikou-video-demo-dtbs := px30-ringneck-haikou.dtb \
	px30-ringneck-haikou-video-demo.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-nanopc-t4-hd702e.dtb
rk3399-nanopc-t4-hd702e-dtbs := rk3399-nanopc-t4.dtb \
```

### `arch/arm64/boot/dts/rockchip/Makefile:270`

Tags: `DTB_BUILD`

```make
	px30-ringneck-haikou-video-demo.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-nanopc-t4-hd702e.dtb
rk3399-nanopc-t4-hd702e-dtbs := rk3399-nanopc-t4.dtb \
	rk3399-nanopc-t4-hd702e.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3368-lion-haikou-haikou-video-demo.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:271`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-nanopc-t4-hd702e.dtb
rk3399-nanopc-t4-hd702e-dtbs := rk3399-nanopc-t4.dtb \
	rk3399-nanopc-t4-hd702e.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3368-lion-haikou-haikou-video-demo.dtb
rk3368-lion-haikou-haikou-video-demo-dtbs := rk3368-lion-haikou.dtb \
```

### `arch/arm64/boot/dts/rockchip/Makefile:274`

Tags: `DTB_BUILD`

```make
	rk3399-nanopc-t4-hd702e.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3368-lion-haikou-haikou-video-demo.dtb
rk3368-lion-haikou-haikou-video-demo-dtbs := rk3368-lion-haikou.dtb \
	rk3368-lion-haikou-video-demo.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-puma-haikou-haikou-video-demo.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:275`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3368-lion-haikou-haikou-video-demo.dtb
rk3368-lion-haikou-haikou-video-demo-dtbs := rk3368-lion-haikou.dtb \
	rk3368-lion-haikou-video-demo.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-puma-haikou-haikou-video-demo.dtb
rk3399-puma-haikou-haikou-video-demo-dtbs := rk3399-puma-haikou.dtb \
```

### `arch/arm64/boot/dts/rockchip/Makefile:278`

Tags: `DTB_BUILD`

```make
	rk3368-lion-haikou-video-demo.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-puma-haikou-haikou-video-demo.dtb
rk3399-puma-haikou-haikou-video-demo-dtbs := rk3399-puma-haikou.dtb \
	rk3399-puma-haikou-video-demo.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-rockpro64-screen.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:279`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-puma-haikou-haikou-video-demo.dtb
rk3399-puma-haikou-haikou-video-demo-dtbs := rk3399-puma-haikou.dtb \
	rk3399-puma-haikou-video-demo.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-rockpro64-screen.dtb
rk3399-rockpro64-screen-dtbs := rk3399-rockpro64.dtb \
```

### `arch/arm64/boot/dts/rockchip/Makefile:282`

Tags: `DTB_BUILD`

```make
	rk3399-puma-haikou-video-demo.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-rockpro64-screen.dtb
rk3399-rockpro64-screen-dtbs := rk3399-rockpro64.dtb \
	rk3399-rockpro64-screen.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-rockpro64-v2-screen.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:283`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-rockpro64-screen.dtb
rk3399-rockpro64-screen-dtbs := rk3399-rockpro64.dtb \
	rk3399-rockpro64-screen.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-rockpro64-v2-screen.dtb
rk3399-rockpro64-v2-screen-dtbs := rk3399-rockpro64-v2.dtb \
```

### `arch/arm64/boot/dts/rockchip/Makefile:286`

Tags: `DTB_BUILD`

```make
	rk3399-rockpro64-screen.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-rockpro64-v2-screen.dtb
rk3399-rockpro64-v2-screen-dtbs := rk3399-rockpro64-v2.dtb \
	rk3399-rockpro64-screen.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-qnap-ts133-pcb-13.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:287`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3399-rockpro64-v2-screen.dtb
rk3399-rockpro64-v2-screen-dtbs := rk3399-rockpro64-v2.dtb \
	rk3399-rockpro64-screen.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-qnap-ts133-pcb-13.dtb
rk3566-qnap-ts133-pcb-13-dtbs := rk3566-qnap-ts133.dtb \
```

### `arch/arm64/boot/dts/rockchip/Makefile:290`

Tags: `DTB_BUILD`

```make
	rk3399-rockpro64-screen.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-qnap-ts133-pcb-13.dtb
rk3566-qnap-ts133-pcb-13-dtbs := rk3566-qnap-ts133.dtb \
	rk3566-qnap-ts133-pcb-13.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-qnap-ts233-pcb-12-11.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:291`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3566-qnap-ts133-pcb-13.dtb
rk3566-qnap-ts133-pcb-13-dtbs := rk3566-qnap-ts133.dtb \
	rk3566-qnap-ts133-pcb-13.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-qnap-ts233-pcb-12-11.dtb
rk3568-qnap-ts233-pcb-12-11-dtbs := rk3568-qnap-ts233.dtb \
```

### `arch/arm64/boot/dts/rockchip/Makefile:294`

Tags: `DTB_BUILD`

```make
	rk3566-qnap-ts133-pcb-13.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-qnap-ts233-pcb-12-11.dtb
rk3568-qnap-ts233-pcb-12-11-dtbs := rk3568-qnap-ts233.dtb \
	rk3568-qnap-ts233-pcb-12-11.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-qnap-ts433-pcb-12-10.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:295`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-qnap-ts233-pcb-12-11.dtb
rk3568-qnap-ts233-pcb-12-11-dtbs := rk3568-qnap-ts233.dtb \
	rk3568-qnap-ts233-pcb-12-11.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-qnap-ts433-pcb-12-10.dtb
rk3568-qnap-ts433-pcb-12-10-dtbs := rk3568-qnap-ts433.dtb \
```

### `arch/arm64/boot/dts/rockchip/Makefile:298`

Tags: `DTB_BUILD`

```make
	rk3568-qnap-ts233-pcb-12-11.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-qnap-ts433-pcb-12-10.dtb
rk3568-qnap-ts433-pcb-12-10-dtbs := rk3568-qnap-ts433.dtb \
	rk3568-qnap-ts433-pcb-12-10.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-wolfvision-pf5-vz-2-uhd.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:299`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-qnap-ts433-pcb-12-10.dtb
rk3568-qnap-ts433-pcb-12-10-dtbs := rk3568-qnap-ts433.dtb \
	rk3568-qnap-ts433-pcb-12-10.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-wolfvision-pf5-vz-2-uhd.dtb
rk3568-wolfvision-pf5-vz-2-uhd-dtbs := rk3568-wolfvision-pf5.dtb \
```

### `arch/arm64/boot/dts/rockchip/Makefile:302`

Tags: `DTB_BUILD`

```make
	rk3568-qnap-ts433-pcb-12-10.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-wolfvision-pf5-vz-2-uhd.dtb
rk3568-wolfvision-pf5-vz-2-uhd-dtbs := rk3568-wolfvision-pf5.dtb \
	rk3568-wolfvision-pf5-display-vz.dtbo \
	rk3568-wolfvision-pf5-io-expander.dtbo

```

### `arch/arm64/boot/dts/rockchip/Makefile:303`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-wolfvision-pf5-vz-2-uhd.dtb
rk3568-wolfvision-pf5-vz-2-uhd-dtbs := rk3568-wolfvision-pf5.dtb \
	rk3568-wolfvision-pf5-display-vz.dtbo \
	rk3568-wolfvision-pf5-io-expander.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-armsom-sige5-v1.2-wifibt.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:304`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3568-wolfvision-pf5-vz-2-uhd.dtb
rk3568-wolfvision-pf5-vz-2-uhd-dtbs := rk3568-wolfvision-pf5.dtb \
	rk3568-wolfvision-pf5-display-vz.dtbo \
	rk3568-wolfvision-pf5-io-expander.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-armsom-sige5-v1.2-wifibt.dtb
rk3576-armsom-sige5-v1.2-wifibt-dtbs := rk3576-armsom-sige5.dtb \
```

### `arch/arm64/boot/dts/rockchip/Makefile:307`

Tags: `DTB_BUILD`

```make
	rk3568-wolfvision-pf5-io-expander.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-armsom-sige5-v1.2-wifibt.dtb
rk3576-armsom-sige5-v1.2-wifibt-dtbs := rk3576-armsom-sige5.dtb \
	rk3576-armsom-sige5-v1.2-wifibt.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-evb1-v10-pcie1.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:308`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-armsom-sige5-v1.2-wifibt.dtb
rk3576-armsom-sige5-v1.2-wifibt-dtbs := rk3576-armsom-sige5.dtb \
	rk3576-armsom-sige5-v1.2-wifibt.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-evb1-v10-pcie1.dtb
rk3576-evb1-v10-pcie1-dtbs := rk3576-evb1-v10.dtb \
```

### `arch/arm64/boot/dts/rockchip/Makefile:311`

Tags: `DTB_BUILD`

```make
	rk3576-armsom-sige5-v1.2-wifibt.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-evb1-v10-pcie1.dtb
rk3576-evb1-v10-pcie1-dtbs := rk3576-evb1-v10.dtb \
	rk3576-evb1-v10-pcie1.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-edgeble-neu6a-wifi.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:312`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3576-evb1-v10-pcie1.dtb
rk3576-evb1-v10-pcie1-dtbs := rk3576-evb1-v10.dtb \
	rk3576-evb1-v10-pcie1.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-edgeble-neu6a-wifi.dtb
rk3588-edgeble-neu6a-wifi-dtbs := rk3588-edgeble-neu6a-io.dtb \
```

### `arch/arm64/boot/dts/rockchip/Makefile:315`

Tags: `DTB_BUILD`

```make
	rk3576-evb1-v10-pcie1.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-edgeble-neu6a-wifi.dtb
rk3588-edgeble-neu6a-wifi-dtbs := rk3588-edgeble-neu6a-io.dtb \
	rk3588-edgeble-neu6a-wifi.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-edgeble-neu6b-wifi.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:316`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-edgeble-neu6a-wifi.dtb
rk3588-edgeble-neu6a-wifi-dtbs := rk3588-edgeble-neu6a-io.dtb \
	rk3588-edgeble-neu6a-wifi.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-edgeble-neu6b-wifi.dtb
rk3588-edgeble-neu6b-wifi-dtbs := rk3588-edgeble-neu6b-io.dtb \
```

### `arch/arm64/boot/dts/rockchip/Makefile:319`

Tags: `DTB_BUILD`

```make
	rk3588-edgeble-neu6a-wifi.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-edgeble-neu6b-wifi.dtb
rk3588-edgeble-neu6b-wifi-dtbs := rk3588-edgeble-neu6b-io.dtb \
	rk3588-edgeble-neu6a-wifi.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar-ethernet-switch.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:320`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-edgeble-neu6b-wifi.dtb
rk3588-edgeble-neu6b-wifi-dtbs := rk3588-edgeble-neu6b-io.dtb \
	rk3588-edgeble-neu6a-wifi.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar-ethernet-switch.dtb
rk3588-jaguar-ethernet-switch-dtbs := rk3588-jaguar.dtb \
```

### `arch/arm64/boot/dts/rockchip/Makefile:323`

Tags: `DTB_BUILD`

```make
	rk3588-edgeble-neu6a-wifi.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar-ethernet-switch.dtb
rk3588-jaguar-ethernet-switch-dtbs := rk3588-jaguar.dtb \
	rk3588-jaguar-ethernet-switch.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar-pre-ict-tester.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:324`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar-ethernet-switch.dtb
rk3588-jaguar-ethernet-switch-dtbs := rk3588-jaguar.dtb \
	rk3588-jaguar-ethernet-switch.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar-pre-ict-tester.dtb
rk3588-jaguar-pre-ict-tester-dtbs := rk3588-jaguar.dtb \
```

### `arch/arm64/boot/dts/rockchip/Makefile:327`

Tags: `DTB_BUILD`

```make
	rk3588-jaguar-ethernet-switch.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar-pre-ict-tester.dtb
rk3588-jaguar-pre-ict-tester-dtbs := rk3588-jaguar.dtb \
	rk3588-jaguar-pre-ict-tester.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-pcie-ep.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:328`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-jaguar-pre-ict-tester.dtb
rk3588-jaguar-pre-ict-tester-dtbs := rk3588-jaguar.dtb \
	rk3588-jaguar-pre-ict-tester.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-pcie-ep.dtb
rk3588-rock-5b-pcie-ep-dtbs := rk3588-rock-5b.dtb \
```

### `arch/arm64/boot/dts/rockchip/Makefile:331`

Tags: `DTB_BUILD`

```make
	rk3588-jaguar-pre-ict-tester.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-pcie-ep.dtb
rk3588-rock-5b-pcie-ep-dtbs := rk3588-rock-5b.dtb \
	rk3588-rock-5b-pcie-ep.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-pcie-srns.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:332`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-pcie-ep.dtb
rk3588-rock-5b-pcie-ep-dtbs := rk3588-rock-5b.dtb \
	rk3588-rock-5b-pcie-ep.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-pcie-srns.dtb
rk3588-rock-5b-pcie-srns-dtbs := rk3588-rock-5b.dtb \
```

### `arch/arm64/boot/dts/rockchip/Makefile:335`

Tags: `DTB_BUILD`

```make
	rk3588-rock-5b-pcie-ep.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-pcie-srns.dtb
rk3588-rock-5b-pcie-srns-dtbs := rk3588-rock-5b.dtb \
	rk3588-rock-5b-pcie-srns.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-plus-radxa-4k-cam.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:336`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-pcie-srns.dtb
rk3588-rock-5b-pcie-srns-dtbs := rk3588-rock-5b.dtb \
	rk3588-rock-5b-pcie-srns.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-plus-radxa-4k-cam.dtb
rk3588-rock-5b-plus-radxa-4k-cam-dtbs := rk3588-rock-5b-plus.dtb \
```

### `arch/arm64/boot/dts/rockchip/Makefile:339`

Tags: `DTB_BUILD`

```make
	rk3588-rock-5b-pcie-srns.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-plus-radxa-4k-cam.dtb
rk3588-rock-5b-plus-radxa-4k-cam-dtbs := rk3588-rock-5b-plus.dtb \
	rk3588-rock-5b-plus-radxa-cam4k-cam0.dtbo \
	rk3588-rock-5b-plus-radxa-cam4k-cam1.dtbo

```

### `arch/arm64/boot/dts/rockchip/Makefile:340`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-plus-radxa-4k-cam.dtb
rk3588-rock-5b-plus-radxa-4k-cam-dtbs := rk3588-rock-5b-plus.dtb \
	rk3588-rock-5b-plus-radxa-cam4k-cam0.dtbo \
	rk3588-rock-5b-plus-radxa-cam4k-cam1.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-tiger-haikou-haikou-video-demo.dtb
```

### `arch/arm64/boot/dts/rockchip/Makefile:341`

Tags: `DTBO_BUILD`

```make
dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-rock-5b-plus-radxa-4k-cam.dtb
rk3588-rock-5b-plus-radxa-4k-cam-dtbs := rk3588-rock-5b-plus.dtb \
	rk3588-rock-5b-plus-radxa-cam4k-cam0.dtbo \
	rk3588-rock-5b-plus-radxa-cam4k-cam1.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-tiger-haikou-haikou-video-demo.dtb
rk3588-tiger-haikou-haikou-video-demo-dtbs := rk3588-tiger-haikou.dtb \
```

### `arch/arm64/boot/dts/rockchip/Makefile:344`

Tags: `DTB_BUILD`

```make
	rk3588-rock-5b-plus-radxa-cam4k-cam1.dtbo

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-tiger-haikou-haikou-video-demo.dtb
rk3588-tiger-haikou-haikou-video-demo-dtbs := rk3588-tiger-haikou.dtb \
	rk3588-tiger-haikou-video-demo.dtbo
```

### `arch/arm64/boot/dts/rockchip/Makefile:345`

Tags: `DTBO_BUILD`

```make

dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3588-tiger-haikou-haikou-video-demo.dtb
rk3588-tiger-haikou-haikou-video-demo-dtbs := rk3588-tiger-haikou.dtb \
	rk3588-tiger-haikou-video-demo.dtbo

```

### `arch/arm64/boot/dts/exynos/google/Makefile:12`

Tags: `EXACT_HUSKY_DTB`

```make
	gs201-lynx.dtb \
	gs201-panther.dtb \
	zuma-akita.dtb \
	zuma-husky.dtb \
	zumapro-tegu.dtb

# ABL applies board overlays, so keep symbols for labels
```

### `arch/arm64/boot/dts/exynos/google/Makefile:24`

Tags: `EXACT_HUSKY_DTB`

```make
DTC_FLAGS_gs201-lynx += -@
DTC_FLAGS_gs201-panther += -@
DTC_FLAGS_zuma-akita += -@
DTC_FLAGS_zuma-husky += -@
DTC_FLAGS_zumapro-tegu += -@
```

## Omamobile build/configuration matches

### `device/husky/UFS-PLAN.md:158`

Tags: `EXACT_HUSKY_DTB`

```text
| U2b | `husky-test-20261026-u2b` (`…-g536865667062`) | U2 + #50 (`3ab64be4a`'s tree) + the HSI2UFS pin controller only |
| U2c, U3 | `husky-test-20261026-u2c` (`…-ge446d69d2ab2`) | #51 + #50 + the DT follow-up as published (`1888cb854`, `d84cce8c5` trees): both pin controllers and VCC on `gpp0-1` |
| K | `husky-test-20261026-k` (`b5c7b15ed`). `uname -r` still reads `…-ge446d69d2ab2`: the kernel and modules are U2c's build, and only the DTB is rebuilt | U2c with #53's device tree at `28670f326`: two comments moved, and the debug carve-out ends where ABL's `debug_kinfo_reserved` begins |
| U4 | `husky-u4-20261030` (`…-gfbbcac19d8ea`) | not test 32's kernel: `omamobile` at `fbbcac19d`, with #13 and #53 merged. Its `zuma-husky.dtb` is byte-identical to K's. New for husky since K: #62's write allowing C2 at the PMU's probe (husky's tree has no idle states, so C2 isn't entered) and the zumapro UFS changes (suspend and resume, and no CPU latency request on a host whose clocks stay on) |


| # | Test | Seen | Meaning |
```

### `device/husky/husky-m1-overlay.dts:5`

Tags: `DTBO_BUILD`

```text
/*
 * Empty board overlay for the Pixel 8 Pro bootloader (ABL).
 *
 * ABL picks a dtbo entry by board_id/board_rev and applies it on top of
 * our base DTB. The stock overlay references Google labels that do not
 * exist in the mainline DTB, so we ship one that changes nothing.
 * board_id/board_rev are the entry a retail Pixel 8 Pro boots
```

### `device/husky/husky-m1-overlay.dts:8`

Tags: `DTBO_BUILD`

```text
 * ABL picks a dtbo entry by board_id/board_rev and applies it on top of
 * our base DTB. The stock overlay references Google labels that do not
 * exist in the mainline DTB, so we ship one that changes nothing.
 * board_id/board_rev are the entry a retail Pixel 8 Pro boots
 * (androidboot.dtbo_idx = 8 in the stock dtbo.img; NOTES.md).
 */
/dts-v1/;
```

### `device/husky/husky-m1-overlay.dts:9`

Tags: `DTBO_BUILD`

```text
 * our base DTB. The stock overlay references Google labels that do not
 * exist in the mainline DTB, so we ship one that changes nothing.
 * board_id/board_rev are the entry a retail Pixel 8 Pro boots
 * (androidboot.dtbo_idx = 8 in the stock dtbo.img; NOTES.md).
 */
/dts-v1/;
/plugin/;
```

### `device/husky/husky-m1-overlay.dts:15`

Tags: `DTBO_BUILD`

```text
/plugin/;

/ {
	board_id = <0x40206>;
	board_rev = <0x10000>;

	fragment@0 {
```

### `device/husky/husky-m1-overlay.dts:16`

Tags: `DTBO_BUILD`

```text

/ {
	board_id = <0x40206>;
	board_rev = <0x10000>;

	fragment@0 {
		target-path = "/";
```

### `device/husky/GNSS-PLAN.md:23`

Tags: `EXACT_HUSKY_DTB`

```text
- The bus: `linux-omamobile#210` (merged) added the CMU_HSI0 USI3 clocks and a disabled `spi21` in
  `zuma.dtsi`. [I] the gate offsets are Google's and have not been exercised on hardware; a wrong one can hang the
  phone. The controller's probe in stage 2 and a first transfer settle it, not a clock listing: the published
  bootargs carry `clk_ignore_unused` and `pd_ignore_unused` [V: `zuma-husky.dts`, and `VENDOR_CMDLINE` in
  `device/husky/device.conf`], so the clocks can be on without the controller having enabled them.
- The rails: `linux-omamobile#211` (merged) added the S2MPG15 sub-PMIC as `pmic-2`, disabled, with the three
  GNSS rails (LDO9S core 725 to 1300 mV, LDO10S RF and LDO11S AUX 1600 to 1950 mV). [V] zuma-husky.dts on
```

### `device/husky/GNSS-PLAN.md:26`

Tags: `EXACT_HUSKY_DTB`

```text
  bootargs carry `clk_ignore_unused` and `pd_ignore_unused` [V: `zuma-husky.dts`, and `VENDOR_CMDLINE` in
  `device/husky/device.conf`], so the clocks can be on without the controller having enabled them.
- The rails: `linux-omamobile#211` (merged) added the S2MPG15 sub-PMIC as `pmic-2`, disabled, with the three
  GNSS rails (LDO9S core 725 to 1300 mV, LDO10S RF and LDO11S AUX 1600 to 1950 mV). [V] zuma-husky.dts on
  `omamobile` says that stock keeps them always on, so nothing sets a voltage at probe and the GNSS driver will
  switch them. [V] `sec_acpm` is built in: `kernel/configs/omamobile.config` has `CONFIG_MFD_SEC_ACPM=y` (since
  #227, for the 9a's USB PHY rails) and the kernel's defconfig has `CONFIG_REGULATOR_S2MPS11=y`. So once `pmic-2`
```

### `device/husky/GNSS-PLAN.md:89`

Tags: `EXACT_HUSKY_DTB`

```text
  configures the USB gadget in time, which is a reset and a spent retry) and `panic=5`, and it needs
  `DETECT_HUNG_TASK`, `WQ_WATCHDOG`, `PANIC_ON_OOPS` and `DYNAMIC_DEBUG` in the kernel.
- The watchdog, for stages 2, 3 and 4. The 190 s uptime rule below is a stop, not a reset: [V] the watchdog driver
  stops the bootloader's watchdogs (the comment over the bootargs in `zuma-husky.dts`, BRINGUP-M1 test 19), so a
  hang that does not panic lasts until the buttons. Two things reset the phone by themselves:
  - Panics. [V] the published bootargs have `panic=10 softlockup_panic=1 nmi_watchdog=panic
    sysctl.kernel.panic_on_rcu_stall=1`, and `device/husky/kernel.config` builds the soft and hard lockup
```

### `device/husky/GNSS-PLAN.md:185`

Tags: `DTBO_BUILD`

```text

### The overlays

Each is applied with `fdtoverlay` on top of the ones before it, in this order, one more per stage. None powers the
chip: they only set `status = "okay"`, and the driver powers the chip only when `/dev/ttyBCM` is opened, `nstandby`
is written or the debugfs `probe` file is read.

```

### `device/husky/GNSS-PLAN.md:195`

Tags: `EXACT_HUSKY_DTB`

```text
| `device/husky/overlays/gnss-pmic-test.dtso` | 3 | `pmic-2` (by path, it has no label) |
| `device/husky/overlays/gnss-test.dtso` | 4 | `gnss@0` on `spi21` (by path) |

[I] If `pmic-2` is enabled in the kernel's `zuma-husky.dts` before this runs (`linux-omamobile#313`, open), the rails
register on every boot from stage 1 on and `gnss-pmic-test` changes nothing: then stage 1's reference boot already
carries the rails, and the regulator count and the `vdd_gnss_*` reads move to it. That kernel has already booted on
an 8 Pro with `pmic-2` probing (the AoC sensor rails LDO5S/LDO7S on); the GNSS rails stayed unused.
```

### `device/husky/ROADMAP.md:36`

Tags: `DTBO_BUILD`

```text

| Subsystem | husky now | Who | Closest template | Needs / in the way | First safe step |
| --- | --- | --- | --- | --- | --- |
| Display (DRM driver) | works at 120 Hz on [kernel #160](https://github.com/derekross/linux-omamobile/pull/160) (merged 2026-11-10); simplefb with the panel size (kernel #154) before it | Brett | 9a: [#88](https://github.com/derekross/linux-omamobile/pull/88) 120 Hz and per-panel DSIM timers (merged), [#89](https://github.com/derekross/linux-omamobile/pull/89) panel `google,tg4c` (merged), [#90](https://github.com/derekross/linux-omamobile/pull/90) DECON0 and DSIM0 device tree; cheetah [DISPLAY-PLAN](../cheetah/DISPLAY-PLAN.md) | Kernel #160 has gs-decon, DSIM0 and an HK3 panel driver (the stock overlay names the panel `samsung,s6e3hc3` on DSIM0 [V: `dtbo.img` of the GrapheneOS husky 2026102101 package]; the bootloader passes `exynos_drm.panel_name=google-hk3...`). The device package's display start ([#228](https://github.com/derekross/omamobile/pull/228), merged) loads it hang-safe before the session, allows the panel's DSI commands only for that panel name, and restores brightness; on a kernel without DECON0 it is skipped. Open: the DRM master handover still shows a short black blink between the splash and the session [V: Lef's phone] | The black blink at the DRM master handover; the panel's reset and supplies (the driver runs the HK3 as the bootloader left it) |
| GPU | works on [kernel #157](https://github.com/derekross/linux-omamobile/pull/157) (landed with #158, 2026-11-13) | Brett | 9a: [#84](https://github.com/derekross/linux-omamobile/pull/84) `clk-acpm` with a paired GPU clock (merged), [#87](https://github.com/derekross/linux-omamobile/pull/87) CPU DVFS, thermal zones, GPU top levels; cheetah [GPU-PLAN](../cheetah/GPU-PLAN.md) | Kernel #157 adds zuma's CMU_G3D, the zuma `clk-acpm` variant, panthor on the Mali-G715 and a GPU thermal zone; the device package lets the ACPM clock go up to stock's 890 MHz (`omamobile-husky-clk-acpm.conf`, #228). On Lef's phone panthor binds and gives a render node, GL and Vulkan enumerate [V: test tree since 2026-11-01]; panthor logs `no regulator (mali)` for its OPPs, not cause-checked. Video is still decoded on the CPU: no codec driver (see Cameras/video below) | A GPU load with the thermal zone watched |
| Touch | works (kernel [#153](https://github.com/derekross/linux-omamobile/pull/153), merged 2026-10-31) | [Brett](https://github.com/greenbrettmichael) | done | W4HO's [#150](https://github.com/derekross/linux-omamobile/pull/150) fixes the SPI FIFO flush for every port (merged). Open: whether touch survives a long idle with the screen off (one 12 h idle on 2026-11-04 left only Power working on Lef's phone, not reproduced since; not cause-checked) | Leave the phone idle overnight, then one tap |
| Buttons | works (kernel [#148](https://github.com/derekross/linux-omamobile/pull/148), merged 2026-10-31) | Brett | done | A held volume key stutters the session on Lef's phone until the key repeat is slowed (Hyprland `repeat_rate` 8, `repeat_delay` 350, local change, not in a package); no stutter on Colin's phone (Omarchy's default repeat, `repeat_rate` 40 and `repeat_delay` 250; packages as in [NOTES](NOTES.md#2026-11-18-the-torch-tile-and-a-held-volume-key-the-third-phone), 2026-11-18) | Decide where a phone key-repeat default belongs |
```

### `device/husky/ROADMAP.md:43`

Tags: `EXACT_HUSKY_DTB`

```text
| USB net | testing | Brett (per his comments on #1) | done | USB host and Type-C are in Charging | none |
| Wi-Fi | partial: merged through [kernel #187](https://github.com/derekross/linux-omamobile/pull/187) (2026-11-09; #156 closed in its favour); no P2P | [Brett](https://github.com/greenbrettmichael) | done | #156: zuma's PCIe PHY and the BCM4398 (NCI backplane) in brcmfmac, stacked on #153 (merged) and #143 (landed); firmware from the owner's image with [#214](https://github.com/derekross/omamobile/pull/214) (merged). On Lef's phone it joins 5 GHz at boot and held a 40 min run at 221 to 502 Mbit/s ([#156 comment](https://github.com/derekross/linux-omamobile/pull/156#issuecomment-6562550631)). Open: P2P, recovery after a firmware crash, the `PKTID` log lines after a failed join (fixed by [kernel #235](https://github.com/derekross/linux-omamobile/pull/235)) ([NOTES](NOTES.md), the #156 thread) | P2P and recovery after a firmware crash ([NOTES](NOTES.md)) |
| Bluetooth | works ([kernel #199](https://github.com/derekross/linux-omamobile/pull/199), merged 2026-11-07) | Lef | 9a [#122](https://github.com/derekross/linux-omamobile/pull/122); cheetah [BLUETOOTH-PLAN](../cheetah/BLUETOOTH-PLAN.md) | The BCM4398D0, the Bluetooth half of the Wi-Fi combo, on the APM's USI1 UART; BT_REG_ON, the wake lines and the REG_ON latch clock are in #199, with the CMU_APM UART clocks. Firmware is the stock `BCM.hcd` from the owner's own vendor image, never in a repository. Pairing and A2DP to headphones work on Lef's phone [V: #199]. The board address from `/chosen` is set by `omamobile-bt-addr` since device-husky 0.1.13 ([#752](https://github.com/derekross/omamobile/pull/752)). Open: HFP, power | HFP, then the power cost |
| Battery | testing (gauge, PMIC and pack EEPROM on kernel #163 and #175, merged; hsi2c_11 on by default since kernel [#205](https://github.com/derekross/linux-omamobile/pull/205), merged 2026-11-07; hsi2c_9 and the gauge's model through overlays) | Lef | cheetah [POWER-PLAN](../cheetah/POWER-PLAN.md), [WIFI-BATTERY-PLAN](../cheetah/WIFI-BATTERY-PLAN.md); `gs201-cheetah.dts` has the same chip family. The 9a's [#119](https://github.com/derekross/linux-omamobile/pull/119) is the MAX77779 and does not apply as is | Stock overlay [V, same source as Display]: fuel gauge `maxim,max77759` @0x36, charger `max77759chrg` @0x69, Type-C `max77759tcpc` @0x25 and `max77729pmic` @0x66, all on `hsi2c_11`; also `nxp,pca9468` and the wireless charger `idt,p9412` (what we found: at 0x3c on `hsi2c_9`, the pack EEPROM bus, with its enable and boost lines on the PMIC GPIO expanders; no mainline driver, read from the stock tree, not tested). The gauge-model overlays are generated from Google's published `zuma-husky-battery-data.dtsi` ([#279](https://github.com/derekross/omamobile/pull/279), merged). Open: the model in the board file (or picked by the pack ID at runtime), and the charger stopping at 92 % with the bootloader's 4.35 V float ([#272](https://github.com/derekross/omamobile/issues/272), baseline in [#452](https://github.com/derekross/omamobile/pull/452)) | Done on one phone, see [BATTERY-NOTES](BATTERY-NOTES.md). Next: the model. **No hand writes to the PMIC or the gauge outside a reviewed tool** (AGENTS.md §1; the notes list the ones made, and why) |
| Charging, USB-C | testing (the MAX77759 charger and `tcpci_maxim` as a sink, both by hand in guarded runs) | Lef | cheetah [USB-C-PLAN](../cheetah/USB-C-PLAN.md); 9a: [#97](https://github.com/derekross/linux-omamobile/pull/97) is `tcpci_maxim` for the MAX77779 (merged) | Same I2C bus as Battery. With the Type-C driver loaded the port is a sink at the Type-C 3 A level and the charger input limit 0xc2 went 0x13 to 0x77 (the battery took +0.33 to +0.52 A, near full), and the driver closes the USB data switch on replug itself; in a separate run without the driver, a 30 W PD charger (no Type-C driver loaded, so no PD negotiation) gave +1.43 to +1.52 A into the battery (average +1.49 A) with 0xc2 unchanged at 0x13; 1.485 A is the device tree's cap, not a measurement ([REPORT-2026-11-01](https://github.com/derekross/omamobile/issues/1#issuecomment-6562547503)). Not run: PD/PPS, host mode with VBUS out (the connector has no VBUS regulator; the external boost needs a `regulator-fixed` on the MAX77759's GPIO5 plus the TCPC's EXTBST_CTRL), dongles, DP alt mode | The host-mode runbook and the `b5-host` tool are in draft [#282](https://github.com/derekross/omamobile/pull/282); nothing that sources power runs before the maintainer's review of it and a USB-C meter (his rule on #272). The replug rescue in the device package ([#250](https://github.com/derekross/omamobile/pull/250), merged) keeps the USB link until the Type-C driver is on by default |
| Haptics, Torch | works ([kernel #200](https://github.com/derekross/linux-omamobile/pull/200), merged 2026-11-07) | Lef | 9a [#96](https://github.com/derekross/linux-omamobile/pull/96) (CS40L26 and LM3644); cheetah [HAPTICS-TORCH-PLAN](../cheetah/HAPTICS-TORCH-PLAN.md) | CS40L26A at 0x43 on PERIC1 USI0 (`hsi2c_0`) and the LM3644 at 0x63 on PERIC0 USI14 (`hsi2c_14`); #200 adds CMU_PERIC0 and the HSI1 pin controller for them. Lef felt the buzz and saw the LED; the torch is capped at 50 mA per LED like the 7 Pro's bring-up. The shell's torch tile lights it on Colin's phone (2026-11-18). Open: a gentle strength for UI taps (feedbackd) | The UI-tap strength |
| GNSS | no (the bus clocks [#210](https://github.com/derekross/linux-omamobile/pull/210), the PMIC rails [#211](https://github.com/derekross/linux-omamobile/pull/211) and the disabled receiver node [#239](https://github.com/derekross/linux-omamobile/pull/239) are merged; the first-boot plan is [GNSS-PLAN.md](GNSS-PLAN.md); none of its stages has run on the phone, though `pmic-2` has probed on a test kernel for the AoC sensor rails) | Lef | cheetah [GNSS-PLAN](../cheetah/GNSS-PLAN.md); the 9a's is parked | What we found: a separate Broadcom BCM4775x on `spi_21` (HSI0 USI3, 26 MHz) with its own three S2MPG15 LDOs, as on the 7 Pro. The driver, the binding and the S2MPG15 regulators are already in the tree. The vendor image carries the Broadcom GNSS service, so this is the chip Android uses; the modem-GNSS channels in `cpif` are not the path. Missing: Google's `lhd` and `gpsd` in a chroot built from the owner's own factory image (the extract tool needs one line for husky); the regulator rule (`sec_acpm` is built in, so the rails register at boot and the regulator cleanup 30 s after late init turns off any the bootloader left on) | The stage overlays are in `overlays/gnss-*-test.dtso` and `gnss-test.dtso` (compile and apply checked, not booted); next is the first session of [GNSS-PLAN.md](GNSS-PLAN.md): the first boots only read, until the one manual driver load in the last stage |
```

### `device/husky/ROADMAP.md:53`

Tags: `EXACT_HUSKY_DTB`

```text
| NFC | testing (a test kernel with the node switched on by an overlay: the chip answers and reads tags through `nxp-nci`; kernel [#209](https://github.com/derekross/linux-omamobile/pull/209), merged 2026-11-10, carries #208's node; #208 closed) | Lef | 9a [#105](https://github.com/derekross/linux-omamobile/pull/105), [#104](https://github.com/derekross/linux-omamobile/pull/104) | What we found: an ST ST54L combo, its NCI controller at 0x08 on `hsi2c_0` (the haptics bus of #200) with its IRQ on gpa7, the chip's enable line on gph1-6 and a reference clock from the PMU's NFC pad (register 0x3e84); its secure element is on `spi_12` and is never to be touched. The driver is `nxp-nci` (as the 9a), not `st-nci`. On a test kernel the chip answered the NCI power-on, detected an ISO-DEP card, and read a Type 2 tag with one NDEF record; without the clock pad (#209) the same chip still powered on but found no tag in one run. Not tested: suspend, the secure element, the power cost of the pad clock, a second phone. The 9a's NFC must not poll through s2idle (AGENTS.md) | s2idle with the driver bound, and the clock's power cost |
| Cameras, video decode | no (read from the stock device tree, not tested) | unassigned | 9a [#103](https://github.com/derekross/linux-omamobile/pull/103); cheetah [CAMERA-PLAN](../cheetah/CAMERA-PLAN.md) | The sensors, the MIPI receiver and the rest of the pipeline; large. What we found for video: the SoC's codecs are Samsung's MFC (HEVC, VP9; firmware loaded behind the S2MPU through the GSA image loader) and Google's BigWave for AV1; neither has a driver in any tree we use, so there is no `/dev/video*` and Chromium decodes YouTube on the CPU, which heats the phone [V: Lef's phone] | After the rest; for video, a read of Google's MFC and BigWave trees first |
| Suspend | testing (s2idle by hand and through `systemctl suspend` on Lef's phone, on a local kernel: 8 successes, 0 failures on 2026-11-10, woken by Power; and two critical-battery suspends that didn't come back, one in `deep` before #656 and #244 ([SUSPEND-PLAN](SUSPEND-PLAN.md) §4)) | Colin (the runbook and its stages), with Lef's first runs | 9a [SLEEP-PLAN](../tegu/SLEEP-PLAN.md) (s2idle works, drain high); cheetah [SUSPEND-PLAN](../cheetah/SUSPEND-PLAN.md) | UFS hibern8 and system suspend ([UFS-PLAN](UFS-PLAN.md) U5 and U6); the "UFS at `spm_lvl` 5", "only s2idle" and "regulators late" gotchas. `/sys/power/mem_sleep` read `s2idle [deep]` on kernels before [kernel #244](https://github.com/derekross/linux-omamobile/pull/244) [V: Lef's phone, and Colin's on `husky-test-20261109-t1`]; the published kernel reads `[s2idle] deep` [V: Colin's phone, `82f31d3a7`]; omamobile-device-husky 0.1.10 makes systemd's Suspend use `s2idle`, but a test that writes `/sys/power/state` itself must still set `s2idle` first. Idle with the screen off draws about 0.5 A on Lef's phone, cause unknown; a CPU idle-state overlay and a power-domain overlay both reboot-looped the phone (recovered over fastboot), so neither is a safe next step [V: Lef's phone, test tree] | [SUSPEND-PLAN](SUSPEND-PLAN.md): H1 (`pm_test`) to H4 (ten cycles), attended and on the cable; UFS-PLAN U5 on the guarded initramfs boot |
| Thermal, CPU DVFS | works on [kernel #158](https://github.com/derekross/linux-omamobile/pull/158) (merged 2026-11-13) | Brett | 9a [#87](https://github.com/derekross/linux-omamobile/pull/87) | #158 adds the CPU levels from the ECT and the CPU thermal zones; before it every core ran at the bootloader's rate. The turbo-mode marks are the 8 Pro's battery limiter caps, so only `zuma-husky.dts` points its CPUs at the tables (the 8a's caps are lower). On Lef's test tree cpufreq-dt runs three policies and the four ACPM TMU zones report; software video decode took the SoC to 86 C, so his phone runs lowered passive trips and CPU caps as a stopgap (local, not in a package) | A skin temperature source (the S2MPG15 ADC) and cpuidle, which needs the MCT timer first |
| USB host, Type-C | testing (role switch to host without VBUS, once) | Lef (with Charging) | cheetah [USB-C-PLAN](../cheetah/USB-C-PLAN.md); 9a [#124](https://github.com/derekross/linux-omamobile/pull/124) | The Type-C controller is the MAX77759 TCPC above. dwc3 switches to xHCI host and back with no VBUS ([issue #1](https://github.com/derekross/omamobile/issues/1#issuecomment-6562547503)); VBUS out is the gated part (draft [#282](https://github.com/derekross/omamobile/pull/282)) | As Charging |
| Time, persistent storage | partly | unassigned | none yet | The S2MPG14's RTC is `rtc0` and sets the clock at boot, with a wake alarm, since [kernel #243](https://github.com/derekross/linux-omamobile/pull/243) [V: Colin's phone, `82f31d3a7`; the alarm seen awake only, [SUSPEND-PLAN](SUSPEND-PLAN.md) §1]; `systemd-timesyncd` corrects it once Wi-Fi is up, and the first-boot release-key problem is fixed (omamobile #188, closed). Root is on `userdata` behind the read-only guard; marking slot B successful is a manual, attended step decided on [#252](https://github.com/derekross/omamobile/issues/252); from 2026-11-01 to 2026-11-07 a local unit marked slot B on this phone; stopped pending #252, and nothing marks it on the 8 Pro until the boot-LUN guard change and the marking tool ([#483](https://github.com/derekross/omamobile/pull/483)) are in | Write a short plan |
| Fingerprint | no (read from the stock device tree, not tested) | unassigned | cheetah [FINGERPRINT-PLAN](../cheetah/FINGERPRINT-PLAN.md); 9a [FINGERPRINT-PLAN](../tegu/FINGERPRINT-PLAN.md) | What we found: a Goodix under-display sensor as a platform node (the secure world owns its SPI, as on the 7 Pro), IRQ on gpa7, reset on gpp1, its rail always on. Trusty, `persist` and RPMB writes are irreversible and need the human's explicit go | Last, as a proposal |
```

### `device/husky/device.conf:19`

Tags: `DEVICE_CONFIG`

```text
# the U3 test image (UFS-PLAN.md), built by device/husky/build-u3-root.

# --- Identity ---
CODENAME=husky
NAME="Pixel 8 Pro"
SOC=zuma
# Stock's root compatible is "google,ZUMA HUSKY", "google,ZUMA"; ours
```

### `device/husky/device.conf:21`

Tags: `DEVICE_CONFIG`

```text
# --- Identity ---
CODENAME=husky
NAME="Pixel 8 Pro"
SOC=zuma
# Stock's root compatible is "google,ZUMA HUSKY", "google,ZUMA"; ours
# follows the upstream gs101 style, and the init's board check matches it
# (BRINGUP-M1 test 21).
```

### `device/husky/device.conf:25`

Tags: `EXACT_HUSKY_DTB`

```text
# Stock's root compatible is "google,ZUMA HUSKY", "google,ZUMA"; ours
# follows the upstream gs101 style, and the init's board check matches it
# (BRINGUP-M1 test 21).
COMPATIBLE="google,zuma-husky"
PACKAGE=omamobile-device-husky

# --- Kernel and device tree ---
```

### `device/husky/device.conf:29`

Tags: `DEVICE_CONFIG,EXACT_HUSKY_DTB`

```text
PACKAGE=omamobile-device-husky

# --- Kernel and device tree ---
DTB=exynos/google/zuma-husky.dtb
# zuma's ABL does not match base DTBs on /soc_id: stock's four base DTBs
# (in vendor_kernel_boot) have none. Each carries a /soc_compatible node
# instead, one child per silicon revision and package with product_id,
```

### `device/husky/device.conf:30`

Tags: `DTB_BUILD`

```text

# --- Kernel and device tree ---
DTB=exynos/google/zuma-husky.dtb
# zuma's ABL does not match base DTBs on /soc_id: stock's four base DTBs
# (in vendor_kernel_boot) have none. Each carries a /soc_compatible node
# instead, one child per silicon revision and package with product_id,
# major, minor and pkg_mode; this phone boots the B0/B1 FOPLP one
```

### `device/husky/device.conf:46`

Tags: `DTBO_BUILD`

```text
AVB_SECURITY_PATCH=2026-10-05

# --- Bootloader glue ---
# Stock dtbo.img has 19 entries; a retail MP1.0 husky boots entry 8,
# 0x40206/0x10000 (androidboot.dtbo_idx = 8 on Android 16 and 17).
DTBO_SOURCE=husky-m1-overlay.dts
DTBO_BOARD_ID=0x40206
```

### `device/husky/device.conf:48`

Tags: `HUSKY_OVERLAY,DEVICE_CONFIG`

```text
# --- Bootloader glue ---
# Stock dtbo.img has 19 entries; a retail MP1.0 husky boots entry 8,
# 0x40206/0x10000 (androidboot.dtbo_idx = 8 on Android 16 and 17).
DTBO_SOURCE=husky-m1-overlay.dts
DTBO_BOARD_ID=0x40206
DTBO_BOARD_REV=0x10000
# The live DT's uart0 alias is /uart@10870000 (samsung,exynos-uart); stock
```

### `device/husky/device.conf:49`

Tags: `DEVICE_CONFIG`

```text
# Stock dtbo.img has 19 entries; a retail MP1.0 husky boots entry 8,
# 0x40206/0x10000 (androidboot.dtbo_idx = 8 on Android 16 and 17).
DTBO_SOURCE=husky-m1-overlay.dts
DTBO_BOARD_ID=0x40206
DTBO_BOARD_REV=0x10000
# The live DT's uart0 alias is /uart@10870000 (samsung,exynos-uart); stock
# boots console=ttynull. The rest is cheetah's line, unchanged [I], plus the
```

### `device/husky/device.conf:50`

Tags: `DEVICE_CONFIG`

```text
# 0x40206/0x10000 (androidboot.dtbo_idx = 8 on Android 16 and 17).
DTBO_SOURCE=husky-m1-overlay.dts
DTBO_BOARD_ID=0x40206
DTBO_BOARD_REV=0x10000
# The live DT's uart0 alias is /uart@10870000 (samsung,exynos-uart); stock
# boots console=ttynull. The rest is cheetah's line, unchanged [I], plus the
# splash and Plymouth words from raven's line (no quiet: remove splash to
```

### `device/husky/device.conf:65`

Tags: `DTBO_BUILD`

```text

# --- Storage guard ---
# The same five slotted boot images as cheetah (fastboot getvar all).
BOOT_IMAGES="boot init_boot vendor_boot vendor_kernel_boot dtbo"
UFS_RW="boot_b init_boot_b vendor_boot_b vendor_kernel_boot_b dtbo_b userdata"

# --- Initramfs ---
```

### `device/husky/NOTES.md:105`

Tags: `DTBO_BUILD`

```text
- **Starting state** [V] (R3/): GrapheneOS `2026110201`, the security preview of `2026110200` (`CP3A.261005.005`, security patch 2026-11-01), bootloader locked with its own verified boot key (`verifiedbootstate` yellow). Current slot a with `slot-successful:a:yes`, and `slot-unbootable:b:yes`, `slot-fastboot-ok:b:no`, retry count 2 on both: the second phone's starting state with the slots swapped. That is probably what GrapheneOS's 2026-11-06 update left behind (Virtual A/B, once the update merged) [I]. Its updater reported "Device is up-to-date" before the reboot to the bootloader.
- **Patch level** [V] (R3/, `device.conf`): GrapheneOS's security patch, 2026-11-01, is newer than the 2026-10-05 our husky images carry (`AVB_SECURITY_PATCH=2026-10-05`, `OS_PATCH_LEVEL=2026-10`). The second phone started at 2026-10-05, the same as our images, so it didn't meet this. Whether booting the older patch level on slot B matters to the bootloader or Trusty once unlocked is not known [I].
- **Bootloader and modem** [V] (R3/ getvar): `ripcurrent-17.0-15681527` and baseband `g5300i-260604-260807-B-16036236`, both as on the second phone; anti-rollback `ap-ar-ns`, `ap-ar-s`, `gsa-bl1-ar` and `gsa-fw-ar` all 3; `unlocked:no`, `off-mode-charge:1`.
- **Partitions** [V] (R3/ getvar): `boot`, `vendor_boot` and `vendor_kernel_boot` 64 MiB, `init_boot` 8 MiB, `dtbo` 16 MiB, `modem` 200 MiB, `efs` 64 MiB, `persist` 128 MiB, `super` 7.95 GiB and `userdata` 117,744,685,056 bytes, all as on the first phone.
- **OEM unlocking** [V]: allowed in Developer options (switched on, not greyed out). No SIM (`gsm.sim.state` `ABSENT`).
- **GrapheneOS cuts USB data while the phone is locked** [V]: after `fastboot reboot`, no USB device showed up on the host until the phone was unlocked with its PIN; adb was back at once after that. Expect to unlock it after each reboot into GrapheneOS. Which of its USB-C port settings does this was not checked [I].
- **fastbootd** [V]: `fastboot reboot fastboot` on the locked phone reached fastbootd (`is-userspace:yes`), and `fastboot reboot` from there went back to GrapheneOS on slot a.
```

### `device/husky/NOTES.md:116`

Tags: `DTBO_BUILD`

```text

- **Kernels** [V]: `g65c974eb3063` (`power-c2-test`: the three `idle-states` from stock's DT switched on for all nine CPUs, `cpu-idle-states` on each), `g4ce060268fea` (plus `power-pd-test`: 13 power domains enabled for genpd), `g1f109674c767` (plus status-only nodes for g3d, embedded_g3d, dpub, dpuf0/1, aoc and hsi0/1).
- **Not established** [unknown]: which of the two overlays (or the PMU regmap range additions) caused the resets. Turning C2 off on all nine cores at runtime about 7 s after boot did not stop them. `pm_genpd_summary` readings are not usable here: the status bit the gs101 driver reads does not mean "powered" on zuma.
- **Recovery** [V]: I did not write to any partition while it was resetting. I held Volume Down + Power to reach fastboot (slot B current, successful yes, retry 2 left at that point, A unbootable), and `bin/omamobile flash` wrote boot, init_boot, vendor_boot, vendor_kernel_boot and dtbo to slot B with the original overlay set (without `power-c2-test` and `power-pd-test`; kernel `g1f109674c767`). It booted and stayed up.
- **Lessons**: wait at least 3 minutes and read `/proc/uptime` after every flash before trusting a boot; no more power-domain overlays without a plan (gs101 needs the DTZPC handling, as Derek said on [#472](https://github.com/derekross/omamobile/pull/472)).

## 2026-10-31: Wi-Fi
```

### `device/husky/NOTES.md:121`

Tags: `EXACT_HUSKY_DTB`

```text

## 2026-10-31: Wi-Fi

Wi-Fi works on a test kernel, [kernel #156](https://github.com/derekross/linux-omamobile/pull/156) (it was a draft, stacked on #153, #143 and #56; closed on 2026-11-09 because its commits landed through [#187](https://github.com/derekross/linux-omamobile/pull/187), and the open gaps below stay in these notes), at `f47c5bd34` on greenbrettmichael/linux-omarchy-mobile `omamobile-zuma-husky-wifi`, with the repository's husky config (`CONFIG_PHY_ZUMA_PCIE=m` is in #214), `modules-push` and the firmware from [#214](https://github.com/derekross/omamobile/pull/214). The phone joins its network at boot through NetworkManager. #156 has since been rebased to `717fba4f`; the only change is #143's join-parameter struct (`chanspec_list[1]` to `chanspec_list[]`). The phone joined at boot on that head too, as part of the display test kernel (tag `husky-test-20261031-d3`, which contains `717fba4f`), on 2026-10-31.

- **The chip** [V]: a BCM4398 D0 (chip `0x4398` rev 3, PCI `14e4:4444`) on pcie_1, one Gen3 lane, as on stock.
  - Its backplane is Broadcom's newer NCI interconnect (socitype 6), not AI. #156 ports enough of Google's `nciutils.c` to brcmfmac to find the cores and run the ARM.
```

### `device/husky/NOTES.md:156`

Tags: `DTBO_BUILD`

```text
- **The U2 probe passes on it** [V] (UFS-PLAN U2: `omamobile.ufs-probe` and `omamobile.initramfs` on the command line, no hand-over to Arch, nothing written to UFS). The existing driver brings the link up 0.28 s into boot (`exynos-ufshc 13200000.ufs: Power mode changed to : FAST series_B G_4 L_2`); SCSI sees `KIOXIA THGJFJT1E45BATPC 0300` on three well-known LUNs and four disks, 62 partitions: `sda` has 34 (`persist` is `sda1`, `userdata` is `sda34`), `sdb` and `sdc` are the boot LUNs with 12 each (`bl1`, `pbl`, `bl2`, `dram_train`, `abl`, `bl31`, `tzsw`, `gsa`, `gsa_bl1`, `ldfw`, `dpm`, `gcf`), `sdd` has `devinfo`, `pinfo`, `blenv` and `mfg_data`. The storage guard held: the allowlist was `boot_b init_boot_b vendor_boot_b vendor_kernel_boot_b dtbo_b userdata`, the whole-disk node `/dev/sda` was removed, and only those six partitions were writable. Both watchdogs said "watchdog inactive, reset disabled" and the phone stayed up.
- **dmesg lines seen** [V]: `exynos-clkout … probe … failed with error -22` and the `vdd-hba`/`vccq`/`vccq2` supply lines from `ufshcd_populate_vreg` ("assuming enabled"), also present on the first phone, per its owner: zuma's PMU is not in `clk-exynos-clkout`'s match table, and the device tree does not describe UFS's rails yet.
- **Revision** [I]: the fastboot screen reads `Product revision: husky MP1.0 B1`, which may be the silicon revision. The live `/proc/device-tree/soc_compatible` holds both `B0_FOPLP` and `B1_FOPLP` (product_id 0x9865, major 1, minor 0 and 1, pkg_mode 0), exactly as on the first phone, so it cannot tell them apart (it is the property our own DTB carries); the chip-ID block would, and no zuma chip-ID driver is bound yet.
- **Starting state** [V] (R2/): GrapheneOS `2026102101` (`CP3A.261005.005`, security patch 2026-10-05), bootloader locked with its own verified boot key, current slot b and `slot-unbootable:a:yes`: what a GrapheneOS update leaves behind, as on raven. Bootloader `ripcurrent-17.0-15681527` and baseband `g5300i-260604-260807-B-16036236` (the first phone had `…250605-250630…`), anti-rollback `ap-ar-ns`, `ap-ar-s`, `gsa-bl1-ar` and `gsa-fw-ar` all 3, `hw-revision` `MP1.0`, `ro.boot.dtbo_idx` 8, `boot`, `init_boot`, `vendor_boot`, `vendor_kernel_boot` and `dtbo` the same sizes as the first phone, `userdata` 0x3935215000 bytes. GrapheneOS's own signed `flash-all.sh` for the same version (read, not guessed: it flashes the same bootloader to both slots, forces slot A, radio to slot A, erases `userdata`) put it back on slot A, which then booted and showed `slot-successful:a:yes`, `slot-unbootable:a:no`, with slot B free. It needs an unlocked bootloader, and the bootloader was not locked again.
- **U4 on it** [V]: the signed development channel (39 packages, `omamobile-device-husky` 0.1.1) and Omarchy 4.0.6 stable, `tools/install-phone` with `--bootloader-slots-match ripcurrent-17.0-15681527`: boots, SDDM logs in, Hyprland and the Omarchy shell run, the lock screen shows. First boot hit #188: the clock started at 2026-10-18 and gpg skipped the release key (`key 8632C8075EB94673 was created 8 days in the future`); setting the clock over ssh and `pacman-key --populate omamobile` fixed it. `tools/phone-smoke` passes every required check (boot, storage guard, root, kernel health, USB gadget, session).
- **The display goes off about 43 s into the session; it is the lock screen's idle blank, and Power wakes it** [V]: Omarchy's lock service (`plugins/lock/Service.qml`) has an `idleBlankTimer` that runs `omarchy-brightness-display off` while the session is locked and idle, whose `off` branch is `hyprctl dispatch 'hl.dsp.dpms({ action = "disable" })'`. Caught with kernel audit watch rules on `omarchy-brightness-display` and `hyprctl`: the script ran at uptime 1100.657 s, `hyprctl` 26 ms later, and the DRM connector read `disabled`/`Off` by 1101.4 s (43.2 s after `systemctl restart sddm`). By hand the same dispatch with `action = "enable"` brings the display back at once and it stays on. On the test tag below, pressing Power wakes the blanked screen, and so does a tap on it (both reported by the phone's owner), and the key reaches the system (`KEY_POWER`); the lock screen then took a swipe up and the on-screen PIN pad by touch and unlocked (`unlocked` in the lock service's log). The `omamobile` head (`1c5ba1aa2`) has no `gpio-keys` node in `zuma-husky.dts` (the test tag has one, from #148), so on the head kernel no key can wake a blanked screen and there is no touch either [V: the device trees]; that is probably why the first boots looked like a dead panel [I]. Hyprland's log has `CDRMRenderer(drm): Can't create renderer, no matching devices found` and `drm: Failed to update renderer state … on applyCommit` from start-up on (the DRM device is `simple-framebuffer`, `/dev/dri` has only `card0`); the first DPMS enable after a disable worked regardless, so these lines are not what blanks it. Why the blank fires at about 43 s and not 5 s after the lock is not known [I].
- **Test tag `husky-test-20261031-c6`** (greenbrettmichael/linux-omarchy-mobile, kernel `7.3.0-rc6-omamobile-push1-gc7a0b2ef2f66`, the repository's husky config unchanged, then `modules-push` and a reboot) [V]: `dmesg | grep salixp` shows `sysinfo fw 0083 cxver ffff`, `afe cfg 03 cx 03 panel 03`, `sense echo yes events 2` and an input device `SALIXP Touchscreen`; the raw events of two rounds of hand taps (top-left, top-right, bottom-left, bottom-right, centre) decode to corners at x 57 to 1255 of 0..1343 and y 37 to 2962 of 0..2991, axes not swapped or flipped; `gpio-keys` gives `KEY_VOLUMEUP`, `KEY_VOLUMEDOWN` and `KEY_POWER`. If the modules are brought up by hand before a reboot, `acpm-protocol` can probe before `exynos-mailbox` (`no mailbox channel (-EPROBE_DEFER), skipped`, `16 channels, 0 usable`) and `salixp` then fails with `-ENODEV: enabling vdd`; after a reboot with the modules installed it says `16 channels, 16 usable` and the touch driver binds at about 3.7 s.
```

### `device/husky/NOTES.md:158`

Tags: `EXACT_HUSKY_DTB`

```text
- **Revision** [I]: the fastboot screen reads `Product revision: husky MP1.0 B1`, which may be the silicon revision. The live `/proc/device-tree/soc_compatible` holds both `B0_FOPLP` and `B1_FOPLP` (product_id 0x9865, major 1, minor 0 and 1, pkg_mode 0), exactly as on the first phone, so it cannot tell them apart (it is the property our own DTB carries); the chip-ID block would, and no zuma chip-ID driver is bound yet.
- **Starting state** [V] (R2/): GrapheneOS `2026102101` (`CP3A.261005.005`, security patch 2026-10-05), bootloader locked with its own verified boot key, current slot b and `slot-unbootable:a:yes`: what a GrapheneOS update leaves behind, as on raven. Bootloader `ripcurrent-17.0-15681527` and baseband `g5300i-260604-260807-B-16036236` (the first phone had `…250605-250630…`), anti-rollback `ap-ar-ns`, `ap-ar-s`, `gsa-bl1-ar` and `gsa-fw-ar` all 3, `hw-revision` `MP1.0`, `ro.boot.dtbo_idx` 8, `boot`, `init_boot`, `vendor_boot`, `vendor_kernel_boot` and `dtbo` the same sizes as the first phone, `userdata` 0x3935215000 bytes. GrapheneOS's own signed `flash-all.sh` for the same version (read, not guessed: it flashes the same bootloader to both slots, forces slot A, radio to slot A, erases `userdata`) put it back on slot A, which then booted and showed `slot-successful:a:yes`, `slot-unbootable:a:no`, with slot B free. It needs an unlocked bootloader, and the bootloader was not locked again.
- **U4 on it** [V]: the signed development channel (39 packages, `omamobile-device-husky` 0.1.1) and Omarchy 4.0.6 stable, `tools/install-phone` with `--bootloader-slots-match ripcurrent-17.0-15681527`: boots, SDDM logs in, Hyprland and the Omarchy shell run, the lock screen shows. First boot hit #188: the clock started at 2026-10-18 and gpg skipped the release key (`key 8632C8075EB94673 was created 8 days in the future`); setting the clock over ssh and `pacman-key --populate omamobile` fixed it. `tools/phone-smoke` passes every required check (boot, storage guard, root, kernel health, USB gadget, session).
- **The display goes off about 43 s into the session; it is the lock screen's idle blank, and Power wakes it** [V]: Omarchy's lock service (`plugins/lock/Service.qml`) has an `idleBlankTimer` that runs `omarchy-brightness-display off` while the session is locked and idle, whose `off` branch is `hyprctl dispatch 'hl.dsp.dpms({ action = "disable" })'`. Caught with kernel audit watch rules on `omarchy-brightness-display` and `hyprctl`: the script ran at uptime 1100.657 s, `hyprctl` 26 ms later, and the DRM connector read `disabled`/`Off` by 1101.4 s (43.2 s after `systemctl restart sddm`). By hand the same dispatch with `action = "enable"` brings the display back at once and it stays on. On the test tag below, pressing Power wakes the blanked screen, and so does a tap on it (both reported by the phone's owner), and the key reaches the system (`KEY_POWER`); the lock screen then took a swipe up and the on-screen PIN pad by touch and unlocked (`unlocked` in the lock service's log). The `omamobile` head (`1c5ba1aa2`) has no `gpio-keys` node in `zuma-husky.dts` (the test tag has one, from #148), so on the head kernel no key can wake a blanked screen and there is no touch either [V: the device trees]; that is probably why the first boots looked like a dead panel [I]. Hyprland's log has `CDRMRenderer(drm): Can't create renderer, no matching devices found` and `drm: Failed to update renderer state … on applyCommit` from start-up on (the DRM device is `simple-framebuffer`, `/dev/dri` has only `card0`); the first DPMS enable after a disable worked regardless, so these lines are not what blanks it. Why the blank fires at about 43 s and not 5 s after the lock is not known [I].
- **Test tag `husky-test-20261031-c6`** (greenbrettmichael/linux-omarchy-mobile, kernel `7.3.0-rc6-omamobile-push1-gc7a0b2ef2f66`, the repository's husky config unchanged, then `modules-push` and a reboot) [V]: `dmesg | grep salixp` shows `sysinfo fw 0083 cxver ffff`, `afe cfg 03 cx 03 panel 03`, `sense echo yes events 2` and an input device `SALIXP Touchscreen`; the raw events of two rounds of hand taps (top-left, top-right, bottom-left, bottom-right, centre) decode to corners at x 57 to 1255 of 0..1343 and y 37 to 2962 of 0..2991, axes not swapped or flipped; `gpio-keys` gives `KEY_VOLUMEUP`, `KEY_VOLUMEDOWN` and `KEY_POWER`. If the modules are brought up by hand before a reboot, `acpm-protocol` can probe before `exynos-mailbox` (`no mailbox channel (-EPROBE_DEFER), skipped`, `16 channels, 0 usable`) and `salixp` then fails with `-ENODEV: enabling vdd`; after a reboot with the modules installed it says `16 channels, 16 usable` and the touch driver binds at about 3.7 s.

## 2026-10-31: the touchscreen
```

### `device/husky/NOTES.md:204`

Tags: `DTB_BUILD`

```text
Root for the capture: the stock `init_boot` from the CP3A.261005.005 OTA, extracted with `payload-dumper-go` 2.1.0 (hashes checked against the signed payload) and patched with Magisk v31.0, the first release with Android 17 support. It was flashed to **`init_boot_b` only**, with slot B booted. Slot A was not written. The capture and backup were read-only (`su -c cat`), into `~/android/reference/husky-root-*` (never the repository).

- **Backup** [V]: all 60 partitions except `userdata`, `super` and the whole LUNs, about 1.5 GB. Each was hashed on the phone before and after the copy and on the laptop, and all three matched for every partition, at full size. Calibration first: `efs`, `efs_backup`, `persist`, `modem_userdata`, `devinfo`, `pinfo`, `mfg_data`, `trusty_persist`, `trusty_userdata`, `fips`, `frp`, `misc`, `blenv`.
- **Base DTB selection: not `/soc_id`** [V]. The four base DTBs in `vendor_kernel_boot` (none in `vendor_boot`; no `dt_table` header) have no `/soc_id` property, unlike gs201's. Instead each has a `/soc_compatible` node whose children carry `product_id = <0x9865>`, `major`, `minor` and `pkg_mode`: DTB 0 A0 FOPLP, DTB 1 A0 IPOP (`pkg_mode` 1), DTB 2 B0 + B1 FOPLP, DTB 3 B0 IPOP. ABL passes DTB 2 to this phone (live DT `/soc_compatible`: B0 and B1 FOPLP). So `bin/omamobile`'s `SOC_IDS` (one copy per `/soc_id` rewrite) doesn't fit zuma. It needs a `/soc_compatible`-based key (for example `SOC_COMPATIBLE="b0-foplp:0x9865:1:0:0 b1-foplp:0x9865:1:1:0"`). The phone's exact revision (B0 or B1) is [I].
- **Board dtbo: entry 8 of 19, `board_id 0x40206`, `board_rev 0x10000`** [V] (factory `dtbo.img` parsed; `androidboot.dtbo_idx = "8"` on Android 17).
- **Root `#address-cells = <2>`, `#size-cells = <1>`** [V], as on gs201 and gs101: 12-byte `reg` entries.
- **RAM banks** [V]: `0x80000000`, `0x880000000`, `0x900000000`, `0x980000000`, `0xa00000000`, `0xa80000000`, 2 GiB each (12 GiB). `reserved-memory` has 51 children: **30 fixed with `no-map`** (among them `gsa@90200000`, `tpu_fw@93000000`, `aoc@94000000`, `xhci_dma_dram@97000000`, `abl@f8800000`, `bldr_log_reserved@fd800000`), **7 fixed without `no-map`** (`ect_binary`, `ramoops_mem@fd3ff000`, the three `cp_rmem` regions, `cp_aoc_rmem`, `seclog_mem`) and **14 dynamic pools** placed by `size`/`alloc-ranges` (camera, faceauth, video codec, TUI). **The fixed DRAM ones must be copied from the live DT into the board DTS**; BRINGUP-M1 says which made it.
```

### `device/husky/NOTES.md:205`

Tags: `DTBO_BUILD`

```text

- **Backup** [V]: all 60 partitions except `userdata`, `super` and the whole LUNs, about 1.5 GB. Each was hashed on the phone before and after the copy and on the laptop, and all three matched for every partition, at full size. Calibration first: `efs`, `efs_backup`, `persist`, `modem_userdata`, `devinfo`, `pinfo`, `mfg_data`, `trusty_persist`, `trusty_userdata`, `fips`, `frp`, `misc`, `blenv`.
- **Base DTB selection: not `/soc_id`** [V]. The four base DTBs in `vendor_kernel_boot` (none in `vendor_boot`; no `dt_table` header) have no `/soc_id` property, unlike gs201's. Instead each has a `/soc_compatible` node whose children carry `product_id = <0x9865>`, `major`, `minor` and `pkg_mode`: DTB 0 A0 FOPLP, DTB 1 A0 IPOP (`pkg_mode` 1), DTB 2 B0 + B1 FOPLP, DTB 3 B0 IPOP. ABL passes DTB 2 to this phone (live DT `/soc_compatible`: B0 and B1 FOPLP). So `bin/omamobile`'s `SOC_IDS` (one copy per `/soc_id` rewrite) doesn't fit zuma. It needs a `/soc_compatible`-based key (for example `SOC_COMPATIBLE="b0-foplp:0x9865:1:0:0 b1-foplp:0x9865:1:1:0"`). The phone's exact revision (B0 or B1) is [I].
- **Board dtbo: entry 8 of 19, `board_id 0x40206`, `board_rev 0x10000`** [V] (factory `dtbo.img` parsed; `androidboot.dtbo_idx = "8"` on Android 17).
- **Root `#address-cells = <2>`, `#size-cells = <1>`** [V], as on gs201 and gs101: 12-byte `reg` entries.
- **RAM banks** [V]: `0x80000000`, `0x880000000`, `0x900000000`, `0x980000000`, `0xa00000000`, `0xa80000000`, 2 GiB each (12 GiB). `reserved-memory` has 51 children: **30 fixed with `no-map`** (among them `gsa@90200000`, `tpu_fw@93000000`, `aoc@94000000`, `xhci_dma_dram@97000000`, `abl@f8800000`, `bldr_log_reserved@fd800000`), **7 fixed without `no-map`** (`ect_binary`, `ramoops_mem@fd3ff000`, the three `cp_rmem` regions, `cp_aoc_rmem`, `seclog_mem`) and **14 dynamic pools** placed by `size`/`alloc-ranges` (camera, faceauth, video codec, TUI). **The fixed DRAM ones must be copied from the live DT into the board DTS**; BRINGUP-M1 says which made it.
- **`/ect`** [V]: `parameter_address = <0x90000000>`, `parameter_size = <0x14000>` in the live tree, as on gs201. Stock's four base DTBs carry `parameter_size = <0x53000>`, which ABL rewrites at boot; our base DTB carries the base value.
```

### `device/husky/NOTES.md:208`

Tags: `DTB_BUILD`

```text
- **Board dtbo: entry 8 of 19, `board_id 0x40206`, `board_rev 0x10000`** [V] (factory `dtbo.img` parsed; `androidboot.dtbo_idx = "8"` on Android 17).
- **Root `#address-cells = <2>`, `#size-cells = <1>`** [V], as on gs201 and gs101: 12-byte `reg` entries.
- **RAM banks** [V]: `0x80000000`, `0x880000000`, `0x900000000`, `0x980000000`, `0xa00000000`, `0xa80000000`, 2 GiB each (12 GiB). `reserved-memory` has 51 children: **30 fixed with `no-map`** (among them `gsa@90200000`, `tpu_fw@93000000`, `aoc@94000000`, `xhci_dma_dram@97000000`, `abl@f8800000`, `bldr_log_reserved@fd800000`), **7 fixed without `no-map`** (`ect_binary`, `ramoops_mem@fd3ff000`, the three `cp_rmem` regions, `cp_aoc_rmem`, `seclog_mem`) and **14 dynamic pools** placed by `size`/`alloc-ranges` (camera, faceauth, video codec, TUI). **The fixed DRAM ones must be copied from the live DT into the board DTS**; BRINGUP-M1 says which made it.
- **`/ect`** [V]: `parameter_address = <0x90000000>`, `parameter_size = <0x14000>` in the live tree, as on gs201. Stock's four base DTBs carry `parameter_size = <0x53000>`, which ABL rewrites at boot; our base DTB carries the base value.
- **Console** [V]: `uart0 = "/uart@10870000"`. Stock boots `console=ttynull`. The earlycon address for `VENDOR_CMDLINE` is `0x10870000` [I, from the alias; check the node's compatible].
- **Stock command line** [V]: `clk_ignore_unused`, `kvm-arm.mode=protected`, `bootconfig`, `androidboot.hardware.cpu.pagesize = "4096"`.
- `debugfs` summaries (clk, regulator, pinmux) are empty on the user build [V].
```

### `device/husky/NOTES.md:230`

Tags: `DTBO_BUILD`

```text
- **Only the current slot's bootloader is reported**: `current-slot:b`, `version-bootloader:ripcurrent-16.3-13642541`, with no per-slot `version-bootloader-a/b` [V]. Both slots are marked `slot-successful:yes`, `slot-unbootable:no`, retry count 2 [V]. So slot A holds a bootable build, but which bootloader is on it is unknown. This is the case `tools/install-phone` handles with `--bootloader-slots-match` after the other slot has been checked.
- **Anti-rollback counters 3** (`ap-ar-ns`, `ap-ar-s`, `gsa-bl1-ar`, `gsa-fw-ar`) [V]. Flashing a factory image with a lower rollback index than these is what bricks; only this build or newer.
- **Baseband `g5300i-250605-250630-B-13713258`** [V]: the S5300 modem family, like cheetah's [I].
- **Partition sizes** [V]: `boot`, `vendor_boot` and `vendor_kernel_boot` 64 MiB each, `init_boot` 8 MiB, `dtbo` 16 MiB, `vbmeta` 64 KiB, `pvmfw` 1 MiB, `modem` 200 MiB; `super` 7.95 GiB; `userdata` 117,744,685,056 bytes (109.7 GiB). `persist` 128 MiB f2fs; `efs` and `efs_backup` 64 MiB f2fs; `modem_userdata`, `trusty_persist` and `metadata` 64 MiB; `trusty_userdata` 128 MiB. The dynamic partitions are listed for slot B only (`system_b`, `system_dlkm_b`, `system_ext_b`, `product_b`, `vendor_b`, `vendor_dlkm_b`) [V], consistent with stock running from B.
- **UFS**: Samsung, UFS 3.1, 2 lanes, HS-G4 Series B [V] (`storage-*`).

## 2026-10-21: stage 0, part 1: a retail Pixel 8 Pro (stock, bootloader unlocked)
```

### `device/husky/NOTES.md:246`

Tags: `DTBO_BUILD`

```text
- **Stock build BP3A.250905.014** (Android 16, security patch 2025-09-05), **bootloader `ripcurrent-16.3-13642541`** [V] (R/). `ripcurrent` is zuma's bootloader family name [I]. The matching factory image is `husky-bp3a.250905.014` [I]: check its `android-info.txt` against this bootloader before relying on it.
- **Unlocked** [V] (R/ `ro.boot.flash.locked` 0, `vbmeta.device_state` unlocked, `verifiedbootstate` orange).
- **Stock is running from slot B** [V] (R/ `ro.boot.slot_suffix` `_b`). That conflicts with the project's model (stock on slot A, ours on slot B; CONTRIBUTING §3.1). Before any write, stock has to be on slot A, with the same bootloader version on both slots (`tools/install-phone` refuses otherwise). Which slot holds what, and whether slot A carries the same bootloader, needs `fastboot getvar all` (next step).
- `ro.boot.dtbo_idx` is 8 [V] (R/). The `board_id`/`board_rev` of that entry need the factory `dtbo.img` [I].

### Partitions

```

### `device/husky/NOTES.md:252`

Tags: `DTBO_BUILD`

```text

[V] (R/ `/dev/block/by-name`), four LUNs `sda`–`sdd`:

- **Slotted boot images: `boot`, `init_boot`, `vendor_boot`, `vendor_kernel_boot`, `dtbo`**, the same five as cheetah. So `BOOT_IMAGES="boot init_boot vendor_boot vendor_kernel_boot dtbo"`.
- **Other slotted partitions**: `abl`, `bl1`, `bl2`, `bl31`, `pbl`, `gsa`, `gsa_bl1` (new against gs201 [I]), `gcf`, `ldfw`, `tzsw`, `dram_train`, `dpm`, `modem`, `pvmfw`, `vbmeta`, `vbmeta_system`, `vbmeta_vendor`.
- **Not slotted**: `persist`, `efs`, `efs_backup`, `modem_userdata`, `devinfo`, `mfg_data`, `pinfo`, `fips`, `frp`, `klog`, `blenv`, `misc`, `metadata`, `trusty_persist`, `trusty_userdata`, `ufs_internal`, `super`, `userdata`. The backup set for CONTRIBUTING §3.3 adds `pinfo`, `trusty_persist` and `trusty_userdata` to cheetah's list [I].

```

### `device/husky/NOTES.md:260`

Tags: `EXACT_HUSKY_DTB`

```text

- **Upstream has no zuma** [V] (U/ `arch/arm64/boot/dts/exynos/google/`: only `gs101*`). Our kernel (`linux-omamobile`) has no zuma branch either [V] (`omamobile`, `omamobile-int` only).
- **No postmarketOS port** for shiba, husky or akita [V] (P/: the Google devices are blueline, flame, oriole, raven, bluejay and the Chromebooks, plus `soc-google-gs101`).
- So zuma starts from gs201 as the pattern and G/ as the register reference (CONTRIBUTING §5.2; derekross's guidance in #1: SoC dtsi, clocks and pinctrl, then a minimal `zuma-husky.dts` aimed at first light).

### Still needs a phone

```

### `device/husky/NOTES.md:265`

Tags: `DTBO_BUILD`

```text
### Still needs a phone

1. ~~`fastboot getvar all`~~ (part 2) and ~~stock on slot A with matching bootloaders~~ (part 3).
2. ~~Root capture and backup~~ and ~~the dtbo entry~~ (part 4).
3. The exact silicon revision (B0 or B1), from a kernel log line or Google's GPL kernel's `soc_compatible` handling.
```

### `device/husky/BRINGUP-M1.md:4`

Tags: `EXACT_HUSKY_DTB`

```text
<!-- SPDX-License-Identifier: MIT -->
# husky M1: first light on zuma

**Status (2026-10-21):** stage 0 done ([NOTES.md](NOTES.md)). Kernel branch `omamobile-zuma-husky-dts` (binding, then DTS; not yet pushed) builds with the distro LLVM 21 toolchain. `dt_binding_check` passes, and `dtbs_check` leaves only the two stock-style `description` labels in `/soc_compatible`. With `SOC_COMPATIBLE` support in `bin/omamobile` (proposed in #1), `DEVICE=husky bin/omamobile images` builds all five images (results below). Nothing had been flashed or booted when this was written; the first boots came later that day (Results).

**Status (2026-10-22):** slot B boots our kernel to the init with USB, ssh and a console on the panel (gates a and b passed; Results). The images were built with an unpublished `SOC_COMPATIBLE` patch to `bin/omamobile` and AVB hash footers added by hand; #27 brings both (`SOC_COMPATIBLE`, `AVB_FOOTERS`) and reproduces those images. The kernel was built natively with the distro LLVM 21, not in the container, from a slim config (defconfig with most other SoCs off) plus bring-up debugging; the shipped path is `kernel/configs/omamobile.config` plus [kernel.config](kernel.config).

```

### `device/husky/BRINGUP-M1.md:61`

Tags: `EXACT_HUSKY_DTB`

```text
`bin/omamobile images` learns `SOC_COMPATIBLE` (separate PR, after derekross agrees in #1). Then the descriptor gains it in place of the missing `SOC_IDS`. **Pass:** `DEVICE=husky bin/omamobile images` builds all five images, and `tests/images-layout` covers zuma. **Risk:** none.

### M1.2 Kernel build (laptop only)
`bin/omamobile kernel` on `omamobile-zuma-husky-dts`, with `CONFIG_USB_DWC3_GADGET`, `CONFIG_USB_CONFIGFS_NCM`, `CONFIG_BOOT_CONFIG`, `CONFIG_DRM_SIMPLEDRM` and `CONFIG_FRAMEBUFFER_CONSOLE` (all in `kernel/configs/omamobile.config` already), plus husky's [kernel.config](kernel.config): defconfig builds the eUSB2 PHY as a module, which the initramfs can't load before USB, and has no lockup detectors. **Pass:** `zuma-husky.dtb` is built, and `dtbs_check` reports nothing for the new files. **Risk:** none.

### M1.3 First boot, slot B (gate a: USB)
`DEVICE=husky bin/omamobile flash`: the five `*_b` images, `--set-active=b`, reboot.
```

### `device/husky/BRINGUP-M1.md:67`

Tags: `EXACT_HUSKY_DTB`

```text
`DEVICE=husky bin/omamobile flash`: the five `*_b` images, `--set-active=b`, reboot.
- **Expect:** the bootloader's orange-state warning, then a USB gadget appearing on the laptop (`lsusb`, then a new `usb0`/`enx…` interface) within about 30 s.
- **Pass:** `ping 172.16.42.1`, then `ssh root@172.16.42.1`. `dmesg` is saved to R/.
- **Stop if:** nothing on USB after 2 minutes. The watchdog driver stops ABL's watchdogs (test 19), so without a panic the phone stays in our kernel until someone holds Power + Volume Up for 15-30 s (test 23; then Power + Volume Down for fastboot). Power alone does nothing. The shipped `bootargs` (`zuma-husky.dts`, derekross/linux-omamobile#13) carry `panic=10 reboot=warm` and turn soft and hard lockups and RCU stalls into panics (`softlockup_panic=1 nmi_watchdog=panic sysctl.kernel.panic_on_rcu_stall=1`, with the detectors from [kernel.config](kernel.config)); the init's own crash after the UDC wait makes one too. Wait for slot B's three retries to run out and ABL boots stock slot A, then `adb reboot bootloader`. A hang that stops every CPU at once, as a DWC3 rebind did before derekross/linux-omamobile#42 (tests 23-28), escapes the detectors and lasts until the buttons reset the phone; arming and feeding the watchdog instead would catch that too, and is a later step. With ssh up, `reboot-to bootloader` reaches fastboot directly (test 22). One change per boot from there: PHY driver, then repeater. (Tests 12-17 also used `omamobile.deadman`, an init hang marker that is not on main: it comes in a later PR, with the init changes from bring-up.)
- **Watchdog:** until the kernel has a zuma watchdog driver, ABL's cluster watchdogs reset the phone about 80 s into each boot (test 18), so the ssh window is about a minute after USB comes up: enough for `dmesg` and single reads, not for long sessions. With the driver (test 19) the window is unlimited.
- **Rollback:** `fastboot --set-active=a`. Slot A is untouched.
- **Risk:** medium (unknown hangs), with writes only to `*_b`.
```

### `device/husky/BRINGUP-M1.md:73`

Tags: `EXACT_HUSKY_DTB`

```text
- **Risk:** medium (unknown hangs), with writes only to `*_b`.

### M1.4 Framebuffer address (gate b)
From the SSH shell, read DPP0's `RDMA_BASEADDR_P0` (0x19900040) and DECON0's `GLOBAL_CON` (0x19470020) and `TRIG_CON` (0x19470030) **once each, read only, one register per call** (AGENTS.md: read only blocks known to be powered and clocked), as `/usr/local/bin/devmem <address>`. `devmem` takes no width argument: a second argument is a value to **write**, so a read never has one (dropbear's PATH also omits `/usr/local/bin`). Add `simple-framebuffer` and its `no-map` carve-out to `zuma-husky.dts`, and `SIMPLEFB_TRIG_CON` to the descriptor if `TRIG_CON` shows the trigger masked.
- **Expect:** the Google logo still on the panel while our kernel runs (the evidence that the display block is powered), and a framebuffer address in DRAM.
- **Pass:** a kernel console on the panel.
- **Stop if:** the logo is gone before the reads (the block may be powered down; skip them), or a read hangs or panics.
```

### `device/husky/BRINGUP-M1.md:84`

Tags: `EXACT_HUSKY_DTB`

```text

### 2026-10-21: images built, not flashed

- Kernel `7.3.0-rc6` from `omamobile-zuma-husky-dts` (arm64 `defconfig` + `kernel/configs/omamobile.config`, `LLVM=1` with Ubuntu clang 21, natively, not in the container). `CONFIG_USB_DWC3_DUAL_ROLE`, `USB_CONFIGFS_NCM`/`ACM`, `BOOT_CONFIG`, `DRM_SIMPLEDRM`, `PSTORE_RAM` and `S3C2410_WATCHDOG` are built in [V].
- The initramfs packs husky's `UFS_RW` and the USB product string "Pixel 8 Pro", and no `SIMPLEFB_TRIG_CON`, compatible or probe marker: it writes no display register [V].
- Headers against stock CP3A.261005.005 [V] (`unpack_bootimg`): header v4 and page size 0x800 for both vendor images; `init_boot` carries 17.0.0 / 2026-10 with an empty ramdisk; `vendor_boot` has no DTB; `vendor_kernel_boot` carries the DTB (one copy, 5.3 KiB) and our initramfs. `boot.img` is 18 MiB (partition 64 MiB).
- ramoops uses stock's layout (0xfd3ff000, 4 MiB, 2 MiB console + 2 MiB pmsg). So after a warm reset from a failed boot, stock Android on slot A may keep our console as its last kmsg (`adb shell dumpsys dropbox --print SYSTEM_LAST_KMSG`) [I]. That is the observation channel for a gate (a) with no USB. (Test 11 closed it: ABL does not keep ramoops.)
```

### `device/husky/BRINGUP-M1.md:98`

Tags: `DTBO_BUILD`

```text
| 1 | all five ours | one orange screen, then stock | ABL rejects B **before** the orange-state screen (retries 3 → 0 in about 20 s) |
| 2 | ours + `/memory`, ECT location, no ABL-inserted reservations | the same | not the DTB layout |
| 3 | all five stock (control) | stock boots on `_b` | slot B and the flashing are fine |
| 4 | stock + our `dtbo` | orange, then a frozen logo (stock kernel without its board overlay) | our `dtbo` is accepted |
| 5 | stock + our `vendor_kernel_boot` + our `dtbo` | orange, logo, black, repeating | our DTB, `/soc_compatible` match and vendor_kernel_boot packing are accepted |
| 6 | stock `init_boot`/`vendor_boot` + our `boot` + our `vendor_kernel_boot`/`dtbo` | one orange screen, then stock | **our `boot` is rejected** |
| 7 | as 1 with a slim kernel (non-Exynos `ARCH_*` off; `image_size` 25.7 MiB, against 41.8 MiB and stock's 34.6 MiB) | one orange screen, then stock | not the kernel's size |
```

### `device/husky/BRINGUP-M1.md:99`

Tags: `DTBO_BUILD`

```text
| 2 | ours + `/memory`, ECT location, no ABL-inserted reservations | the same | not the DTB layout |
| 3 | all five stock (control) | stock boots on `_b` | slot B and the flashing are fine |
| 4 | stock + our `dtbo` | orange, then a frozen logo (stock kernel without its board overlay) | our `dtbo` is accepted |
| 5 | stock + our `vendor_kernel_boot` + our `dtbo` | orange, logo, black, repeating | our DTB, `/soc_compatible` match and vendor_kernel_boot packing are accepted |
| 6 | stock `init_boot`/`vendor_boot` + our `boot` + our `vendor_kernel_boot`/`dtbo` | one orange screen, then stock | **our `boot` is rejected** |
| 7 | as 1 with a slim kernel (non-Exynos `ARCH_*` off; `image_size` 25.7 MiB, against 41.8 MiB and stock's 34.6 MiB) | one orange screen, then stock | not the kernel's size |
| 8 | as 7, plus **AVB hash footers** on `boot` and `init_boot` | orange, then a **frozen logo**, no reboot for minutes, no USB | **accepted: ABL boots our kernel** |
```

### `device/husky/BRINGUP-M1.md:100`

Tags: `DTBO_BUILD`

```text
| 3 | all five stock (control) | stock boots on `_b` | slot B and the flashing are fine |
| 4 | stock + our `dtbo` | orange, then a frozen logo (stock kernel without its board overlay) | our `dtbo` is accepted |
| 5 | stock + our `vendor_kernel_boot` + our `dtbo` | orange, logo, black, repeating | our DTB, `/soc_compatible` match and vendor_kernel_boot packing are accepted |
| 6 | stock `init_boot`/`vendor_boot` + our `boot` + our `vendor_kernel_boot`/`dtbo` | one orange screen, then stock | **our `boot` is rejected** |
| 7 | as 1 with a slim kernel (non-Exynos `ARCH_*` off; `image_size` 25.7 MiB, against 41.8 MiB and stock's 34.6 MiB) | one orange screen, then stock | not the kernel's size |
| 8 | as 7, plus **AVB hash footers** on `boot` and `init_boot` | orange, then a **frozen logo**, no reboot for minutes, no USB | **accepted: ABL boots our kernel** |
| 9 | as 8 without `earlycon` in `VENDOR_CMDLINE` | the same | (ABL ignores the vendor cmdline anyway; kernel arguments are DTB `bootargs`) |
```

### `device/husky/BRINGUP-M1.md:108`

Tags: `DTBO_BUILD`

```text

Findings:

- **zuma's `vbmeta` chains `boot` and `init_boot`** (rollback locations 2 and 4, each with its own signed AVB footer). `vendor_boot`, `vendor_kernel_boot` and `dtbo` are plain hash descriptors. With the bootloader unlocked, ABL tolerates a wrong hash or key but **rejects a chained partition with no footer**, before the orange-state screen [V, tests 6-8]. The fix used: `avbtool add_hash_footer` on both images (AOSP test key, stock's rollback index 1791158400, `os_version` 17 and `security_patch` 2026-10-05 props, padded to 64 MiB and 8 MiB). `bin/omamobile images` needs to do this for zuma (an `AVB_FOOTERS="boot init_boot"` descriptor key, proposed).
- **The kernel boots on the minimal zuma DTB** far enough to exec init from the initramfs [V, test 10]: CPUs, GIC, timer, memory and the reservations are good enough.
- **With the real init, the phone hangs without rebooting** [V, tests 8-9]. The shared init's USB self-recovery (crash 45 s after `ready` if the gadget is never configured) never fires, so the init stops before `ready`. At 20 s it is still waiting for a USB device controller to appear (2026-10-22, tests 13-15 below).

```

### `device/husky/BRINGUP-M1.md:178`

Tags: `EXACT_HUSKY_DTB`

```text
| --- | --- | --- | --- |
| 30 | #13 (`953a356a1`) + #42 (`10a49efe3`'s tree) + #49 (its first head, `0c98c7b60`'s tree): tag `husky-test-20261026-p`, `…-g64ecc04a3ebf`. Boot, then one detached DWC3 unbind and bind (3 s apart) with the 150 s `sysrq` fallback, then `reboot-to bootloader` | no `SMC failed`, no regmap error; both watchdogs probe ("inactive, reset disabled"); the cycle re-enumerated 3 s after the unbind and a fresh ssh login cancelled the fallback, with no PHY or DWC3 lines after the unbind; fastboot in 18 s | **#49's tables serve every PMU user** (USB isolation set and cleared, watchdogs, reboot mode). **#42 stands without #33** [V] |
| 31 | test 30 + `zuma: drop the timer's clock-frequency` (`8316600ac`'s tree): tag `husky-test-20261026-t`, `…-g86d443ac6529` | no `clock-frequency` under `/timer`; `arch_timer: cp15 timer running at 24.57MHz`; `CNTFRQ_EL0` 24576000; the uptime advanced 30.11 s while the laptop's clock advanced 30.11 s | the firmware programs CNTFRQ; the property can go [V] |
| 32 | test 31 + `zuma-husky: drop the soc_compatible descriptions` (`850638fe4`'s tree): tag `husky-test-20261026-s`, `…-g4e88be3f7d9c` | ABL picks the DTB and boots it; `/soc_compatible`'s children hold only `product_id`, `major`, `minor`, `pkg_mode`; USB configured, no `SMC failed` | ABL matches without the labels [V] |

The UFS boots that followed (U2, U3 and test K) are in husky's [UFS plan](UFS-PLAN.md).

```

### `device/husky/BATTERY-NOTES.md:28`

Tags: `EXACT_HUSKY_DTB`

```text

## 2. Hardware, as found

All of this is from Google's GPL kernel source and reads on the phone. The gauge model nodes come from Google's public, GPL-2.0-only `dts/zuma-husky-battery-data.dtsi` in the shusky device tree repository (`kernel/devices/google/shusky`, branch `android-gs-shusky-6.1-android16`, [source](https://android.googlesource.com/kernel/devices/google/shusky/+/refs/heads/android-gs-shusky-6.1-android16/dts/zuma-husky-battery-data.dtsi)). It is the husky file: the Pixel 8 has a smaller pack and its own model nodes, do not use those for husky. The clocks are from `android-gs-shusky-6.1-android16`, the gauge and charger drivers from the shusky `bms` repository. The bus, interrupt and pin facts below were read from the stock device tree (the husky `ov8` overlay, the retail MP one with the 4950 mAh pack) when this work was done; the gauge overlays no longer depend on it, they regenerate from the public file above (section 5.7).

- **Bus:** hsi2c_11 at 0x10CB0000, GIC SPI 659, on USI11 at 0x10cb00c0. USI11 needs CMU_PERIC1 at 0x10c00000 and the PERIC1 sysreg at 0x10c21000 (SW_CONF at offset 0xc). Pins gpp21-0 and gpp21-1.
- **Devices on the bus:** fuel gauge 0x36 (`maxim,max77759-fg`, interrupt gpa7-7), PMIC 0x66 (`maxim,max77759`, interrupt gpa8-0), the charger's registers at 0x69 (a dummy I2C client created by the PMIC driver), the Type-C controller 0x25 (interrupt gpa8-3), and a PCA9468 direct charger at 0x57 with no driver.
```

### `device/husky/BATTERY-NOTES.md:99`

Tags: `EXACT_HUSKY_DTB`

```text

Done on husky:

1. `device/husky/overlays/gauge-model.dtso` adds `maxim,fg-model` (48 u16) and `maxim,fg-params` (27 u16) to `fuel-gauge@36`. It is generated from Google's `maxim,default-a1-0k` node by `tools/gen-gauge-overlay.py` (today straight from the public `zuma-husky-battery-data.dtsi`, section 2, whose values are already u16 words; the first version read a decompiled stock overlay, where the table is u32 cells split into two u16, high half first, and the parameters a byte list read as big-endian u16 in the order of `struct max77759_fg_params`), so no number is typed by hand. Regenerated from the public file on 2026-11-01, the overlay came out the same apart from its header comment (section 5.7).
2. Model chosen: Google's `default-a1-0k`. In Google's driver the unknown-pack path sets the battery ID to 0 (`DEFAULT_BATTERY_ID`) and matches the node with `maxim,batt-id-kohm = 0`. The other nodes in husky's decompiled stock overlay (`ov8`) are `default-fake-batt` (ID 170, Google's dummy), `atl-a1-1k` and `cos-a1-2k`; `lsn-a1-3k` (ID 3) appears only in other entries of the stock dtbo image (`ov9` to `ov18`, other boards), and the public dtsi has the three real husky models only (5.7). (Replaced by the ATL model once the pack ID was read, section 5.6.)
3. Flashed through the images workflow (`DTB_OVERLAYS`), no kernel rebuild.

```

### `device/husky/BATTERY-NOTES.md:100`

Tags: `DTBO_BUILD`

```text
Done on husky:

1. `device/husky/overlays/gauge-model.dtso` adds `maxim,fg-model` (48 u16) and `maxim,fg-params` (27 u16) to `fuel-gauge@36`. It is generated from Google's `maxim,default-a1-0k` node by `tools/gen-gauge-overlay.py` (today straight from the public `zuma-husky-battery-data.dtsi`, section 2, whose values are already u16 words; the first version read a decompiled stock overlay, where the table is u32 cells split into two u16, high half first, and the parameters a byte list read as big-endian u16 in the order of `struct max77759_fg_params`), so no number is typed by hand. Regenerated from the public file on 2026-11-01, the overlay came out the same apart from its header comment (section 5.7).
2. Model chosen: Google's `default-a1-0k`. In Google's driver the unknown-pack path sets the battery ID to 0 (`DEFAULT_BATTERY_ID`) and matches the node with `maxim,batt-id-kohm = 0`. The other nodes in husky's decompiled stock overlay (`ov8`) are `default-fake-batt` (ID 170, Google's dummy), `atl-a1-1k` and `cos-a1-2k`; `lsn-a1-3k` (ID 3) appears only in other entries of the stock dtbo image (`ov9` to `ov18`, other boards), and the public dtsi has the three real husky models only (5.7). (Replaced by the ATL model once the pack ID was read, section 5.6.)
3. Flashed through the images workflow (`DTB_OVERLAYS`), no kernel rebuild.

Result, verified: dmesg `max17042 0-0036: battery model loaded (DesignCap 0x994, TaskPeriod 0x2d00)`; `Status` 0x0000 (power-on bit cleared); `Config`, `TGAIN`, `TOFF` at 0x4217, 0xed51, 0x1eba; **TEMP 34.4 C**, drifting down slowly as a freshly booted phone cools, matching the hand (a hair above room temperature). The model survives reboots (no reload, the power-on bit stays clear). The gauge interrupt bursts on every 1 % step with the stock module, as kernel #170 describes: a logger on the phone reads the gauge's line in `/proc/interrupts` (summed over the CPUs) and the battery level every 30 s, and with a CPU load forcing steps the count rose by 466 for 75 to 74 % (803 to 1,269) and by 402 for 74 to 73 % (1,269 to 1,671). With #170's patch (applied cleanly to this tree, only `max17042_battery.ko` rebuilt with the release name pinned, swapped on the running phone with `rmmod` and `insmod`, the model staying loaded) the 73 to 72 % and 72 to 71 % steps each added 1 interrupt (1,671 to 1,672 and 1,672 to 1,673). The log is kept locally. Not tested: another pack or model, more than two patched steps.
```

### `device/husky/BATTERY-NOTES.md:116`

Tags: `DTBO_BUILD`

```text

**Reading the ID.** Google's pack EEPROM is an `at,24c08` at 0x50 on hsi2c_9 (USI9, on CMU_PERIC1 like the battery bus, base 0x10c90000, GIC SPI 657, pins gpp19-4 and gpp19-5). Four kernel commits describe it: the USI9 clock ids, the USI9 path in `clk-zuma.c` (mux 0x690, divider 0x1824 and gates 0x2070, 0x2074, 0x20a0 in CMU_PERIC1, each checked against Google's cmucal tables and next to the USI11 set that already works), the `usi9` and `hsi2c_9` nodes with their pins, and a read-only `atmel,24c08` node in the board file (stock calls it `at,24c08`). `CONFIG_EEPROM_AT24=m` was already on. A bring-up overlay (`pack-eeprom-test.dtso`) switches the bus on. At boot the log shows `at24 0-0050: 1024 byte 24c08 EEPROM, read-only` and the three extra addresses (0x51 to 0x53) of the 24c08 appear. With the new bus the I2C adapter numbers move (the EEPROM bus became `i2c-0` and the battery chips `i2c-1`): look the bus up by its device path, as the tools here do.

Google's driver reads one byte at offset 0x17 (the battery ID, no checksum) and matches it exactly against `maxim,batt-id-kohm` of the model nodes: 170 is Google's dummy model, 0 `default-a1-0k`, 1 `atl-a1-1k`, 2 `cos-a1-2k`, 3 `lsn-a1-3k` (170 is in husky's `ov8` and ID 3 only in other boards' entries of the stock dtbo image, `ov9` to `ov18`; the public husky dtsi carries only IDs 0, 1 and 2, section 5.7). On this phone byte 0x17 is **1: an ATL pack** [verified: the byte read with `dd` from the nvmem file; the mapping is from Google's driver and the husky overlay]. An independent check: at the start of the day, before the gauge fell back to its power-on state, it reported a design capacity of 5,022,000 uAh, which is exactly the ATL model's 0x09cf times 2 mAh. The rest of the EEPROM holds the pack's part number, dates and history: only that one byte was ever read and printed, and nothing else of it is published.

**Switching the model.** The model is sticky (the driver loads it only while the gauge's Status bit 1, power-on reset, is set, and clears the bit), so replacing it needs a reset. Reviewed before doing it:

```

### `device/husky/BATTERY-NOTES.md:123`

Tags: `EXACT_HUSKY_DTB`

```text
1. Set the power-on bit by hand: write 0x0002 to Status. The bit does **not** stick (read back 0x0000); the hardware owns it. Nothing changed.
2. Unload `max17042_battery`, write 0x000F to the gauge's register 0x60 (the `max1720x_full_reset()` code of Google's driver, which Google sends to this gauge itself when the model version changes; on this gauge's register map 0x60 is also the extra-config unlock, so this is not a documented command here), wait 0.4 s, read back, reload the driver. Read back right after the reset: Status 0x0002 (power-on set), Config 0x2350, TGAIN 0xeb8d, TOFF 0x20aa, DesignCap 0x0bb8, TEMP 0x1600: exactly the power-on defaults. After the reload: `battery model loaded (DesignCap 0x9cf, TaskPeriod 0x2d00)`; Status 0x0000, Config 0x4217, Config2 0x0090 (load bit clear), TGAIN 0xed51, TOFF 0x1eba, DesignCap and FullCapNom 0x09cf, TEMP about 35.3 C and steady.

The overlay for this is `gauge-model-atl.dtso`, generated by `tools/gen-gauge-overlay.py` from Google's `maxim,atl-a1-1k` node (model version 5, DesignCap 0x09cf; from the public `zuma-husky-battery-data.dtsi`, section 2 and 5.7). It has to be in the booted device tree before the reset (the driver reads the model from it at probe), so the switch was: flash the images with the ATL overlay, boot, reset, reload.

**What changed for the user.** The wrong table had been overstating the charge. At the same moment and about 3.95 V, the fallback model reported 70 % and the ATL model reports 60 %. The percentage after the load can jump (the driver writes RepCap to 0, loads, waits for it to become non-zero), and then settles.

```

### `device/husky/BATTERY-NOTES.md:131`

Tags: `EXACT_HUSKY_DTB`

```text

### 5.7 The overlays regenerated from Google's public file, and the other model nodes

Derek's review of #249 asked for a source anyone can fetch. `tools/gen-gauge-overlay.py` now reads Google's `dts/zuma-husky-battery-data.dtsi` (section 2) directly; it still accepts a decompiled stock overlay. Run on 2026-11-01 against the file fetched from the branch `android-gs-shusky-6.1-android16`:

- `gen-gauge-overlay.py zuma-husky-battery-data.dtsi atl-a1-1k OUT` and `cmp` against `device/husky/overlays/gauge-model-atl.dtso` as committed in #249: identical, byte for byte. The same for `default-a1-0k` against `gauge-model.dtso` (`diff`): identical. Both overlays were then regenerated into the tree so their header comment names the public file; with comments stripped, the new and the old files are identical, so the properties the phone booted with did not change.
- `gen-gauge-overlay.py --compare zuma-husky-battery-data.dtsi gauge-model-atl.dtso gauge-model.dtso`: each model node of the file against each overlay in the tree, counting the table words (48) and the parameter words (27) that differ.
```

### `device/husky/BATTERY-NOTES.md:133`

Tags: `EXACT_HUSKY_DTB`

```text

Derek's review of #249 asked for a source anyone can fetch. `tools/gen-gauge-overlay.py` now reads Google's `dts/zuma-husky-battery-data.dtsi` (section 2) directly; it still accepts a decompiled stock overlay. Run on 2026-11-01 against the file fetched from the branch `android-gs-shusky-6.1-android16`:

- `gen-gauge-overlay.py zuma-husky-battery-data.dtsi atl-a1-1k OUT` and `cmp` against `device/husky/overlays/gauge-model-atl.dtso` as committed in #249: identical, byte for byte. The same for `default-a1-0k` against `gauge-model.dtso` (`diff`): identical. Both overlays were then regenerated into the tree so their header comment names the public file; with comments stripped, the new and the old files are identical, so the properties the phone booted with did not change.
- `gen-gauge-overlay.py --compare zuma-husky-battery-data.dtsi gauge-model-atl.dtso gauge-model.dtso`: each model node of the file against each overlay in the tree, counting the table words (48) and the parameter words (27) that differ.

The public file has three model nodes, `default-a1-0k`, `atl-a1-1k` and `cos-a1-2k`. It has no `default-fake-batt` (which husky's decompiled `ov8` has) and no `lsn-a1-3k` (which `ov8` does not have either; it is in other boards' entries of the stock dtbo image, `ov9` to `ov18`), so a pack with EEPROM ID 3 has no model in this source. The script's limits: it takes a node to end at the first line holding only `};`, and expects 48 table words and 27 or 28 parameters, else it stops with a message.
```

### `device/husky/BATTERY-NOTES.md:134`

Tags: `EXACT_HUSKY_DTB`

```text
Derek's review of #249 asked for a source anyone can fetch. `tools/gen-gauge-overlay.py` now reads Google's `dts/zuma-husky-battery-data.dtsi` (section 2) directly; it still accepts a decompiled stock overlay. Run on 2026-11-01 against the file fetched from the branch `android-gs-shusky-6.1-android16`:

- `gen-gauge-overlay.py zuma-husky-battery-data.dtsi atl-a1-1k OUT` and `cmp` against `device/husky/overlays/gauge-model-atl.dtso` as committed in #249: identical, byte for byte. The same for `default-a1-0k` against `gauge-model.dtso` (`diff`): identical. Both overlays were then regenerated into the tree so their header comment names the public file; with comments stripped, the new and the old files are identical, so the properties the phone booted with did not change.
- `gen-gauge-overlay.py --compare zuma-husky-battery-data.dtsi gauge-model-atl.dtso gauge-model.dtso`: each model node of the file against each overlay in the tree, counting the table words (48) and the parameter words (27) that differ.

The public file has three model nodes, `default-a1-0k`, `atl-a1-1k` and `cos-a1-2k`. It has no `default-fake-batt` (which husky's decompiled `ov8` has) and no `lsn-a1-3k` (which `ov8` does not have either; it is in other boards' entries of the stock dtbo image, `ov9` to `ov18`), so a pack with EEPROM ID 3 has no model in this source. The script's limits: it takes a node to end at the first line holding only `};`, and expects 48 table words and 27 or 28 parameters, else it stops with a message.

```

### `device/husky/BATTERY-NOTES.md:136`

Tags: `DTBO_BUILD`

```text
- `gen-gauge-overlay.py zuma-husky-battery-data.dtsi atl-a1-1k OUT` and `cmp` against `device/husky/overlays/gauge-model-atl.dtso` as committed in #249: identical, byte for byte. The same for `default-a1-0k` against `gauge-model.dtso` (`diff`): identical. Both overlays were then regenerated into the tree so their header comment names the public file; with comments stripped, the new and the old files are identical, so the properties the phone booted with did not change.
- `gen-gauge-overlay.py --compare zuma-husky-battery-data.dtsi gauge-model-atl.dtso gauge-model.dtso`: each model node of the file against each overlay in the tree, counting the table words (48) and the parameter words (27) that differ.

The public file has three model nodes, `default-a1-0k`, `atl-a1-1k` and `cos-a1-2k`. It has no `default-fake-batt` (which husky's decompiled `ov8` has) and no `lsn-a1-3k` (which `ov8` does not have either; it is in other boards' entries of the stock dtbo image, `ov9` to `ov18`), so a pack with EEPROM ID 3 has no model in this source. The script's limits: it takes a node to end at the first line holding only `};`, and expects 48 table words and 27 or 28 parameters, else it stops with a message.

| Node (`maxim,batt-id-kohm`) | vs `gauge-model-atl.dtso` | vs `gauge-model.dtso` |
| --- | --- | --- |
```

### `device/husky/BATTERY-NOTES.md:264`

Tags: `EXACT_HUSKY_DTB`

```text

## 12. Files

In this repository: `device/husky/overlays/battery-clk-test.dtso`, `battery-i2c-test.dtso`, `gauge-model.dtso`, `gauge-model-atl.dtso`, `pack-eeprom-test.dtso` (all under `device/husky/overlays/`), `tools/gen-gauge-overlay.py` (reads Google's public `zuma-husky-battery-data.dtsi`, section 5.7), `tools/husky-deadman`, `tools/husky-deadman-phone`, and the package changes (USB rescue, blocklist) in #250. Kernel side: kernel #163 (the bus) and #154 (panel size, which the on-screen keyboard needs).

Kept locally, available on request, no serials: the dead-man tool's per-run kernel logs, the gauge test logs (including the interrupt log for #170), the charge-watch logs, and the `tools/phone-smoke` report from this kernel.

```

### `device/husky/kernel.config:12`

Tags: `EXACT_HUSKY_DTB`

```text
# The watchdog driver stops the bootloader's watchdogs (BRINGUP-M1 test 19),
# so a hang that never panics lasts until someone holds Power + Volume Up
# (test 23). For the phone to reset by itself, a hang has to end in a panic
# and panic=10's reset. zuma-husky.dts's bootargs
# ask for panics on lockups and RCU stalls; these build the detectors (the
# buddy hard-lockup detector on arm64 without pseudo NMIs).
CONFIG_SOFTLOCKUP_DETECTOR=y
```

### `device/husky/SENSORS-PLAN.md:59`

Tags: `DTBO_BUILD`

```text

Power. Stock's AoC node takes two sensor rails from the S2MPG15 sub-PMIC: `sensor_1v8` = LDO7S `L7S_SENSORS`
(1.60 to 1.95 V) and `sensor_3v3` = LDO5S `L5S_PROX` (2.50 to 3.30 V). Both are boot-on, not always-on [V: stock
dtbo entry "ZUMA HUSKY MP", board_id 0x40206, the same in all eight husky board overlays]. On `omamobile`:

- The S2MPG15 regulator driver already has `ldo5s` and `ldo7s`, added for the 9a [V: kernel 8b8235ec3]. Its
  ranges are wider than stock's (ldo5s 1.8 to 3.375 V, ldo7s 0.7 to 2.275 V), so a husky node must carry stock's
```

### `device/husky/SENSORS-PLAN.md:64`

Tags: `EXACT_HUSKY_DTB`

```text
- The S2MPG15 regulator driver already has `ldo5s` and `ldo7s`, added for the 9a [V: kernel 8b8235ec3]. Its
  ranges are wider than stock's (ldo5s 1.8 to 3.375 V, ldo7s 0.7 to 2.275 V), so a husky node must carry stock's
  limits [V].
- `zuma-husky.dts` has `pmic-2` (from `linux-omamobile#211`) disabled, and it describes only the three GNSS
  rails, not ldo5s or ldo7s [V].
- The AoC driver's ordered sensor-supply path (`aoc_sensor_power.c`: 1.8 V on before 3.3 V, off in reverse) is
  matched only for `google,zumapro-aoc` [V]. There is no zuma AoC node, binding or match in the published tree
```

### `device/husky/SENSORS-PLAN.md:138`

Tags: `DTBO_BUILD`

```text
## 5. Stages

- **S0, offline (done 2026-11-18).** The registry, `hals.conf`, `device_cal_info` and the AoC's `.rc` files read
  from the owner's factory image on the PC; the stock rails read from its dtbo. Results are in section 1.
- **S1, read-only on the published kernel (done 2026-11-18).** `/chosen/plat` reads CDT 0x26100. Nothing else
  can be read before an AoC kernel.
- **S2, rails, read-only.** After `pmic-2` is enabled for GNSS (GNSS-PLAN stage 3) or by an overlay that enables
```

### `device/husky/AOC-PLAN.md:13`

Tags: `EXACT_HUSKY_DTB`

```text
From Google's GPL tree (`android-gs-shusky-6.1-android16`; `kernel/devices/google/zuma` and `shusky` `dts/`, and `kernel/google-modules/aoc`).

- [V] `zuma-aoc.dtsi`: `aoc@17000000`, compatible `google,aoc`; regs `blk_aoc` 0x17000000 (32 MiB), `aoc_req` 0x154B0000, `aoc_s2mpu` 0x190C0000, `ssmt_aoc` 0x19060000; watchdog interrupt; `iommus = <&sysmmu_aoc>`; `memory-region = <&aoc_reserve>` (aoc@94000000, the carve-out we already have); `gsa-enabled`, `gsa-device = <&gsa>`; 48 mailbox channels over three `google,mailbox-whitechapel` mailboxes at 0x15200000 (a32), 0x15220000 (f1), 0x15240000 (p6); `acpm-ipc-channel = <13>`; `pcu-base` 0x1400000, `gpio-base` 0x1C00000, `pcu-db-set-offset` 0x1F004, `pcu-db-clr-offset` 0x1F008, cp aperture 0x7FDF80 to 0x7FFFFF, `clock-divider` 1, `force-vnom = <0>`.
- [V] husky only adds `aoc-board-cfg = "HK3"`, `aoc-board-id = <0x40202>`, `aoc-board-rev = <0x10000>` (`zuma-husky-audio.dtsi`). Amplifiers: two `cirrus,cs35l41` on `spi_19` (HSI0 USI1), chip selects the controller's own CS0 and gpn1-0 (`zuma-shusky-audio.dtsi`). The ALSA card is Google's AoC card; `zuma-audio.dtsi` includes `gs101-audio.dtsi`.
- [V] GSA: non-secure mailbox 0x16490000 (SPI 375), compatible `google,gs101-gsa-v1`; the AoC's System MMU is `samsung,sysmmu-v9` at 0x19090000, its S2MPU `google,s2mpu-v9`.
- [V] The AoC interface header for zuma differs from gs201's by about 120 lines (new commands, a speed config for the output decoder, a few ASP IDs).
- [V] Firmware, from the owner's own vendor image (never in a repo): `aoc.bin`, 29,076,160 bytes, release **16047897-polygon** (the 7 Pro's was 14022723): signed auth header v2, `fw_start` **0x94000000**, `fw_size` 0x1c00000, seven IOMMU windows (virtual to physical, size): 0x98000000 to 0x94000000 0x3000000; 0x9b000000 to 0x97000000 0x400000; 0x9e000000 to 0x15100000 0x200000; 0x9e200000 to 0x16400000 0x100000; 0x9e500000 to 0x11200000 0x100000; 0x9e300000 to 0x40000000 0x80000; 0x9e380000 to 0x40400000 0x80000. The 7 Pro's firmware has six windows.
```

### `device/husky/overlays/gauge-model-atl.dtso:7`

Tags: `EXACT_HUSKY_DTB`

```text
 * ModelGauge m5 model "atl-a1-1k" into the husky fuel gauge. The node is picked by the
 * pack's ID, byte 0x17 of its EEPROM: 0 default-a1-0k (what Google falls back to for
 * an unknown pack), 1 atl-a1-1k, 2 cos-a1-2k. Generated by tools/gen-gauge-overlay.py
 * from Google's public, GPL-2.0-only dts/zuma-husky-battery-data.dtsi (kernel/devices/
 * google/shusky, branch android-gs-shusky-6.1-android16,
 * https://android.googlesource.com/kernel/devices/google/shusky/+/refs/heads/android-gs-shusky-6.1-android16/dts/zuma-husky-battery-data.dtsi):
 * maxim,fg-model = that node's 48 u16 table words, maxim,fg-params = its parameter
```

### `device/husky/overlays/gauge-model-atl.dtso:9`

Tags: `EXACT_HUSKY_DTB`

```text
 * an unknown pack), 1 atl-a1-1k, 2 cos-a1-2k. Generated by tools/gen-gauge-overlay.py
 * from Google's public, GPL-2.0-only dts/zuma-husky-battery-data.dtsi (kernel/devices/
 * google/shusky, branch android-gs-shusky-6.1-android16,
 * https://android.googlesource.com/kernel/devices/google/shusky/+/refs/heads/android-gs-shusky-6.1-android16/dts/zuma-husky-battery-data.dtsi):
 * maxim,fg-model = that node's 48 u16 table words, maxim,fg-params = its parameter
 * words in the order of struct max77759_fg_params. The driver loads it only while the
 * gauge reports power-on reset (Status bit 1), then clears that bit.
```

### `device/husky/overlays/gauge-model.dtso:7`

Tags: `EXACT_HUSKY_DTB`

```text
 * ModelGauge m5 model "default-a1-0k" into the husky fuel gauge. The node is picked by the
 * pack's ID, byte 0x17 of its EEPROM: 0 default-a1-0k (what Google falls back to for
 * an unknown pack), 1 atl-a1-1k, 2 cos-a1-2k. Generated by tools/gen-gauge-overlay.py
 * from Google's public, GPL-2.0-only dts/zuma-husky-battery-data.dtsi (kernel/devices/
 * google/shusky, branch android-gs-shusky-6.1-android16,
 * https://android.googlesource.com/kernel/devices/google/shusky/+/refs/heads/android-gs-shusky-6.1-android16/dts/zuma-husky-battery-data.dtsi):
 * maxim,fg-model = that node's 48 u16 table words, maxim,fg-params = its parameter
```

### `device/husky/overlays/gauge-model.dtso:9`

Tags: `EXACT_HUSKY_DTB`

```text
 * an unknown pack), 1 atl-a1-1k, 2 cos-a1-2k. Generated by tools/gen-gauge-overlay.py
 * from Google's public, GPL-2.0-only dts/zuma-husky-battery-data.dtsi (kernel/devices/
 * google/shusky, branch android-gs-shusky-6.1-android16,
 * https://android.googlesource.com/kernel/devices/google/shusky/+/refs/heads/android-gs-shusky-6.1-android16/dts/zuma-husky-battery-data.dtsi):
 * maxim,fg-model = that node's 48 u16 table words, maxim,fg-params = its parameter
 * words in the order of struct max77759_fg_params. The driver loads it only while the
 * gauge reports power-on reset (Status bit 1), then clears that bit.
```

### `bin/omamobile:84`

Tags: `DTBO_BUILD`

```text
  modules-push     Stream that tarball to the running phone, unpack it into
                   /usr/lib/modules/<release> and run depmod (no reboot)
  images           Pack the device's boot images (BOOT_IMAGES: boot, vendor_boot and
                   dtbo, plus init_boot and vendor_kernel_boot where the device has
                   them) for the experiment slot into $KERNEL_OUT/images
  kexec            Send the freshly built kernel and initramfs to the running phone
                   and jump into them (no reboot or fastboot). Device tree changes
```

### `bin/omamobile:132`

Tags: `DEVICE_CONFIG`

```text
    android-v4|android-v0|qcom-abl|ram-only) ;;
    *) die "$file: unsupported BOOT_METHOD=$DEV_BOOT_METHOD; this command supports android-v4, android-v0, qcom-abl and ram-only" ;;
  esac
  [[ $DEV_CODENAME == "$DEVICE" ]] || die "$file: CODENAME=$DEV_CODENAME, expected $DEVICE"
  if [[ $DEV_BOOT_METHOD == ram-only ]]; then
    [[ ${DEV_BOOT_IMAGES+x} && -z $DEV_BOOT_IMAGES && ${DEV_UFS_RW+x} && -z $DEV_UFS_RW ]] \
      || die "$file: ram-only requires empty BOOT_IMAGES and UFS_RW"
```

### `bin/omamobile:162`

Tags: `DTBO_BUILD`

```text
  if [[ $DEV_BOOT_METHOD == android-v0 ]]; then
    # One header-v0 boot.img: a gzip kernel with the board DTB appended, the
    # shared initramfs and CMDLINE, at the load offsets the descriptor gives
    # (enchilada). No dtbo, no vendor_boot, no device package needed yet:
    # images makes it for `fastboot boot`; flash, push, fastboot and the
    # installer refuse it until a slot-B install has a CONTRIBUTING.md §3.1
    # entry.
```

### `bin/omamobile:192`

Tags: `HUSKY_OVERLAY`

```text
    [[ $seen == *" boot "* ]] || die "$file: BOOT_IMAGES must include boot"
    slot_b_allowed boot || die "$file: boot_b is not in UFS_RW"
  else
    for key in CODENAME SOC PACKAGE DTB DTBO_SOURCE DTBO_BOARD_ID DTBO_BOARD_REV VENDOR_CMDLINE \
        VENDOR_PAGESIZE OS_VERSION OS_PATCH_LEVEL BOOT_IMAGES UFS_RW INITRAMFS_INIT PANEL_SIZE; do
      p="DEV_$key"
      [[ -n ${!p:-} ]] || die "$file: $key is missing"
```

### `bin/omamobile:216`

Tags: `DTBO_BUILD`

```text
    # quietly pick the other one.
    local seen=" "
    for p in $DEV_BOOT_IMAGES; do
      [[ " boot init_boot vendor_boot vendor_kernel_boot dtbo " == *" $p "* ]] \
        || die "$file: BOOT_IMAGES may hold only boot, init_boot, vendor_boot, vendor_kernel_boot and dtbo, not $p"
      [[ $seen != *" $p "* ]] || die "$file: BOOT_IMAGES names $p twice"
      seen+="$p "
```

### `bin/omamobile:217`

Tags: `DTBO_BUILD`

```text
    local seen=" "
    for p in $DEV_BOOT_IMAGES; do
      [[ " boot init_boot vendor_boot vendor_kernel_boot dtbo " == *" $p "* ]] \
        || die "$file: BOOT_IMAGES may hold only boot, init_boot, vendor_boot, vendor_kernel_boot and dtbo, not $p"
      [[ $seen != *" $p "* ]] || die "$file: BOOT_IMAGES names $p twice"
      seen+="$p "
    done
```

### `bin/omamobile:221`

Tags: `DTBO_BUILD`

```text
      [[ $seen != *" $p "* ]] || die "$file: BOOT_IMAGES names $p twice"
      seen+="$p "
    done
    for p in boot vendor_boot dtbo; do
      [[ $seen == *" $p "* ]] || die "$file: BOOT_IMAGES must include $p"
    done
  fi
```

### `bin/omamobile:412`

Tags: `DTB_BUILD`

```text
    fi
    $localversion
    make ARCH=arm64 LLVM=1 O=$KERNEL_OUT olddefconfig
    make ARCH=arm64 LLVM=1 O=$KERNEL_OUT -j$JOBS Image.gz dtbs modules
    ls -lh $KERNEL_OUT/arch/arm64/boot/Image.gz
    ls $KERNEL_OUT/arch/arm64/boot/dts/exynos/google/
  "
```

### `bin/omamobile:926`

Tags: `DTB_BUILD`

```text
    tools="$ROOT/system/tools/mkbootimg"
    [[ -f $tools/mkbootimg.py ]] || tools="$SRC_DIR/system/tools/mkbootimg"
  fi
  local dtc="$KERNEL_OUT/scripts/dtc/dtc" boot="$KERNEL_OUT/arch/arm64/boot"
  local dtb="$boot/dts/$DEV_DTB"
  # qcom-abl needs the device's chainload dir before we touch a build.
  if [[ $DEV_BOOT_METHOD == qcom-abl ]]; then
```

### `bin/omamobile:927`

Tags: `DEVICE_CONFIG`

```text
    [[ -f $tools/mkbootimg.py ]] || tools="$SRC_DIR/system/tools/mkbootimg"
  fi
  local dtc="$KERNEL_OUT/scripts/dtc/dtc" boot="$KERNEL_OUT/arch/arm64/boot"
  local dtb="$boot/dts/$DEV_DTB"
  # qcom-abl needs the device's chainload dir before we touch a build.
  if [[ $DEV_BOOT_METHOD == qcom-abl ]]; then
    local chainload="$ROOT/device/$DEVICE/chainload"
```

### `bin/omamobile:964`

Tags: `DTB_BUILD,DTBO_BUILD`

```text
  # and applied onto the kernel's DTB, in order. The kernel's own DTB is left
  # as built; the images carry the overlaid copy.
  if [[ -n ${DEV_DTB_OVERLAYS:-} ]]; then
    local ov ovdir="$img/overlays" ovs=() fdtoverlay="$KERNEL_OUT/scripts/dtc/fdtoverlay"
    mkdir -p "$ovdir"
    say "DTB overlays: $DEV_DTB_OVERLAYS"
    for ov in $DEV_DTB_OVERLAYS; do
```

### `bin/omamobile:970`

Tags: `DTB_BUILD,DTBO_BUILD`

```text
    for ov in $DEV_DTB_OVERLAYS; do
      [[ $ov =~ ^[a-z0-9-]+$ ]] || die "DTB_OVERLAYS: bad overlay name '$ov'"
      [[ -f "$ROOT/device/$DEVICE/overlays/$ov.dtso" ]] || die "no overlay device/$DEVICE/overlays/$ov.dtso"
      "$dtc" -q -@ -I dts -O dtb -o "$ovdir/$ov.dtbo" "$ROOT/device/$DEVICE/overlays/$ov.dtso" || die "overlay $ov does not compile"
      ovs+=("$ovdir/$ov.dtbo")
    done
    "$fdtoverlay" -i "$dtb" -o "$img/$DEV_CODENAME-overlaid.dtb" "${ovs[@]}" || die "applying the overlays failed"
```

### `bin/omamobile:971`

Tags: `DTBO_BUILD`

```text
      [[ $ov =~ ^[a-z0-9-]+$ ]] || die "DTB_OVERLAYS: bad overlay name '$ov'"
      [[ -f "$ROOT/device/$DEVICE/overlays/$ov.dtso" ]] || die "no overlay device/$DEVICE/overlays/$ov.dtso"
      "$dtc" -q -@ -I dts -O dtb -o "$ovdir/$ov.dtbo" "$ROOT/device/$DEVICE/overlays/$ov.dtso" || die "overlay $ov does not compile"
      ovs+=("$ovdir/$ov.dtbo")
    done
    "$fdtoverlay" -i "$dtb" -o "$img/$DEV_CODENAME-overlaid.dtb" "${ovs[@]}" || die "applying the overlays failed"
    dtb="$img/$DEV_CODENAME-overlaid.dtb"
```

### `bin/omamobile:973`

Tags: `DTBO_BUILD`

```text
      "$dtc" -q -@ -I dts -O dtb -o "$ovdir/$ov.dtbo" "$ROOT/device/$DEVICE/overlays/$ov.dtso" || die "overlay $ov does not compile"
      ovs+=("$ovdir/$ov.dtbo")
    done
    "$fdtoverlay" -i "$dtb" -o "$img/$DEV_CODENAME-overlaid.dtb" "${ovs[@]}" || die "applying the overlays failed"
    dtb="$img/$DEV_CODENAME-overlaid.dtb"
  fi

```

### `bin/omamobile:974`

Tags: `DEVICE_CONFIG`

```text
      ovs+=("$ovdir/$ov.dtbo")
    done
    "$fdtoverlay" -i "$dtb" -o "$img/$DEV_CODENAME-overlaid.dtb" "${ovs[@]}" || die "applying the overlays failed"
    dtb="$img/$DEV_CODENAME-overlaid.dtb"
  fi

  if [[ $DEV_BOOT_METHOD == android-v0 ]]; then
```

### `bin/omamobile:1050`

Tags: `DTB_BUILD`

```text
    return 0
  fi

  local entry label id base="" out dtbs=()
  if [[ -n ${DEV_SOC_COMPATIBLE:-} ]]; then
    # ABL matches the base DTB on the children of /soc_compatible (product_id,
    # major, minor, pkg_mode), and one DTB can carry several: ship the DTB
```

### `bin/omamobile:1056`

Tags: `DTB_BUILD`

```text
    # major, minor, pkg_mode), and one DTB can carry several: ship the DTB
    # once, after checking it holds exactly the descriptor's entries.
    say "DTB: one copy, /soc_compatible $DEV_SOC_COMPATIBLE"
    "$dtc" -q -I dtb -O dts "$dtb" | python3 -I -c '
import re, sys
want = {}
for e in sys.argv[1].split():
```

### `bin/omamobile:1062`

Tags: `DTB_BUILD`

```text
for e in sys.argv[1].split():
    label, pid, major, minor, pkg = e.split(":")
    want[label.upper().replace("-", "_")] = (int(pid, 16), int(major), int(minor), int(pkg))
# dtc -@ restores labels from __symbols__: "a: b: name {"
lab = r"(?:[A-Za-z_][A-Za-z0-9_]*: )*"
lines = sys.stdin.read().split("\n")
start = [i for i, l in enumerate(lines) if re.fullmatch(r"\t" + lab + r"soc_compatible \{", l)]
```

### `bin/omamobile:1097`

Tags: `DTB_BUILD`

```text
    sys.exit("/soc_compatible holds %s, the descriptor wants %s" % (sorted(got.items()), sorted(want.items())))
' "$DEV_SOC_COMPATIBLE" || die "$DEV_DTB does not match SOC_COMPATIBLE"
    cp "$dtb" "$img/$DEV_CODENAME.dtb"
    dtbs+=("$img/$DEV_CODENAME.dtb")
  fi
  # ABL matches the base DTB on soc_id: ship one copy per SOC_IDS entry. The
  # first is the value the DTB was built with; the others are rewrites of it.
```

### `bin/omamobile:1101`

Tags: `DTB_BUILD`

```text
  fi
  # ABL matches the base DTB on soc_id: ship one copy per SOC_IDS entry. The
  # first is the value the DTB was built with; the others are rewrites of it.
  # grep -c, not -q: with pipefail, grep -q exiting early SIGPIPEs dtc on larger trees
  [[ -n ${DEV_SOC_IDS:-} ]] && say "DTB: one copy per soc_id ($DEV_SOC_IDS)"
  for entry in ${DEV_SOC_IDS:-}; do
    label=${entry%%:*} id=${entry#*:}
```

### `bin/omamobile:1108`

Tags: `DTB_BUILD`

```text
    out="$img/$DEV_CODENAME-$label.dtb"
    if [[ -z $base ]]; then
      base=$id
      "$dtc" -q -I dtb -O dts "$dtb" | grep -c "soc_id = <$base " >/dev/null || die "$DEV_DTB is not built with soc_id $base"
      cp "$dtb" "$out"
    else
      "$dtc" -q -I dtb -O dts "$dtb" | sed "s/soc_id = <$base /soc_id = <$id /" \
```

### `bin/omamobile:1111`

Tags: `DTB_BUILD`

```text
      "$dtc" -q -I dtb -O dts "$dtb" | grep -c "soc_id = <$base " >/dev/null || die "$DEV_DTB is not built with soc_id $base"
      cp "$dtb" "$out"
    else
      "$dtc" -q -I dtb -O dts "$dtb" | sed "s/soc_id = <$base /soc_id = <$id /" \
        | "$dtc" -q -I dts -O dtb -o "$out" -
      "$dtc" -q -I dtb -O dts "$out" | grep -c "soc_id = <$id " >/dev/null || die "soc_id rewrite to $id failed"
    fi
```

### `bin/omamobile:1112`

Tags: `DTB_BUILD`

```text
      cp "$dtb" "$out"
    else
      "$dtc" -q -I dtb -O dts "$dtb" | sed "s/soc_id = <$base /soc_id = <$id /" \
        | "$dtc" -q -I dts -O dtb -o "$out" -
      "$dtc" -q -I dtb -O dts "$out" | grep -c "soc_id = <$id " >/dev/null || die "soc_id rewrite to $id failed"
    fi
    dtbs+=("$out")
```

### `bin/omamobile:1113`

Tags: `DTB_BUILD`

```text
    else
      "$dtc" -q -I dtb -O dts "$dtb" | sed "s/soc_id = <$base /soc_id = <$id /" \
        | "$dtc" -q -I dts -O dtb -o "$out" -
      "$dtc" -q -I dtb -O dts "$out" | grep -c "soc_id = <$id " >/dev/null || die "soc_id rewrite to $id failed"
    fi
    dtbs+=("$out")
  done
```

### `bin/omamobile:1115`

Tags: `DTB_BUILD`

```text
        | "$dtc" -q -I dts -O dtb -o "$out" -
      "$dtc" -q -I dtb -O dts "$out" | grep -c "soc_id = <$id " >/dev/null || die "soc_id rewrite to $id failed"
    fi
    dtbs+=("$out")
  done
  cat "${dtbs[@]}" > "$img/dtb.img"

```

### `bin/omamobile:1117`

Tags: `DTB_BUILD`

```text
    fi
    dtbs+=("$out")
  done
  cat "${dtbs[@]}" > "$img/dtb.img"

  # ABL applies the dtbo entry matching board_id/board_rev; ours changes nothing
  local dtbo_src="$ROOT/device/$DEVICE/$DEV_DTBO_SOURCE" dtbo
```

### `bin/omamobile:1119`

Tags: `DTBO_BUILD`

```text
  done
  cat "${dtbs[@]}" > "$img/dtb.img"

  # ABL applies the dtbo entry matching board_id/board_rev; ours changes nothing
  local dtbo_src="$ROOT/device/$DEVICE/$DEV_DTBO_SOURCE" dtbo
  dtbo="$img/$(basename "$DEV_DTBO_SOURCE" .dts).dtbo"
  grep -c "board_id = <$DEV_DTBO_BOARD_ID>;" "$dtbo_src" >/dev/null || die "$dtbo_src: board_id is not $DEV_DTBO_BOARD_ID"
```

### `bin/omamobile:1120`

Tags: `HUSKY_OVERLAY,DTBO_BUILD`

```text
  cat "${dtbs[@]}" > "$img/dtb.img"

  # ABL applies the dtbo entry matching board_id/board_rev; ours changes nothing
  local dtbo_src="$ROOT/device/$DEVICE/$DEV_DTBO_SOURCE" dtbo
  dtbo="$img/$(basename "$DEV_DTBO_SOURCE" .dts).dtbo"
  grep -c "board_id = <$DEV_DTBO_BOARD_ID>;" "$dtbo_src" >/dev/null || die "$dtbo_src: board_id is not $DEV_DTBO_BOARD_ID"
  grep -c "board_rev = <$DEV_DTBO_BOARD_REV>;" "$dtbo_src" >/dev/null || die "$dtbo_src: board_rev is not $DEV_DTBO_BOARD_REV"
```

### `bin/omamobile:1121`

Tags: `HUSKY_OVERLAY,DTBO_BUILD`

```text

  # ABL applies the dtbo entry matching board_id/board_rev; ours changes nothing
  local dtbo_src="$ROOT/device/$DEVICE/$DEV_DTBO_SOURCE" dtbo
  dtbo="$img/$(basename "$DEV_DTBO_SOURCE" .dts).dtbo"
  grep -c "board_id = <$DEV_DTBO_BOARD_ID>;" "$dtbo_src" >/dev/null || die "$dtbo_src: board_id is not $DEV_DTBO_BOARD_ID"
  grep -c "board_rev = <$DEV_DTBO_BOARD_REV>;" "$dtbo_src" >/dev/null || die "$dtbo_src: board_rev is not $DEV_DTBO_BOARD_REV"
  say "dtbo: empty board overlay"
```

### `bin/omamobile:1122`

Tags: `DTBO_BUILD`

```text
  # ABL applies the dtbo entry matching board_id/board_rev; ours changes nothing
  local dtbo_src="$ROOT/device/$DEVICE/$DEV_DTBO_SOURCE" dtbo
  dtbo="$img/$(basename "$DEV_DTBO_SOURCE" .dts).dtbo"
  grep -c "board_id = <$DEV_DTBO_BOARD_ID>;" "$dtbo_src" >/dev/null || die "$dtbo_src: board_id is not $DEV_DTBO_BOARD_ID"
  grep -c "board_rev = <$DEV_DTBO_BOARD_REV>;" "$dtbo_src" >/dev/null || die "$dtbo_src: board_rev is not $DEV_DTBO_BOARD_REV"
  say "dtbo: empty board overlay"
  "$dtc" -q -@ -I dts -O dtb -o "$dtbo" "$dtbo_src"
```

### `bin/omamobile:1123`

Tags: `DTBO_BUILD`

```text
  local dtbo_src="$ROOT/device/$DEVICE/$DEV_DTBO_SOURCE" dtbo
  dtbo="$img/$(basename "$DEV_DTBO_SOURCE" .dts).dtbo"
  grep -c "board_id = <$DEV_DTBO_BOARD_ID>;" "$dtbo_src" >/dev/null || die "$dtbo_src: board_id is not $DEV_DTBO_BOARD_ID"
  grep -c "board_rev = <$DEV_DTBO_BOARD_REV>;" "$dtbo_src" >/dev/null || die "$dtbo_src: board_rev is not $DEV_DTBO_BOARD_REV"
  say "dtbo: empty board overlay"
  "$dtc" -q -@ -I dts -O dtb -o "$dtbo" "$dtbo_src"
  python3 -I "$MKDTBOIMG" create "$img/dtbo.img" \
```

### `bin/omamobile:1124`

Tags: `DTBO_BUILD`

```text
  dtbo="$img/$(basename "$DEV_DTBO_SOURCE" .dts).dtbo"
  grep -c "board_id = <$DEV_DTBO_BOARD_ID>;" "$dtbo_src" >/dev/null || die "$dtbo_src: board_id is not $DEV_DTBO_BOARD_ID"
  grep -c "board_rev = <$DEV_DTBO_BOARD_REV>;" "$dtbo_src" >/dev/null || die "$dtbo_src: board_rev is not $DEV_DTBO_BOARD_REV"
  say "dtbo: empty board overlay"
  "$dtc" -q -@ -I dts -O dtb -o "$dtbo" "$dtbo_src"
  python3 -I "$MKDTBOIMG" create "$img/dtbo.img" \
    --page_size=4096 --id="$DEV_DTBO_BOARD_ID" --rev="$DEV_DTBO_BOARD_REV" "$dtbo"
```

### `bin/omamobile:1125`

Tags: `DTB_BUILD,DTBO_BUILD`

```text
  grep -c "board_id = <$DEV_DTBO_BOARD_ID>;" "$dtbo_src" >/dev/null || die "$dtbo_src: board_id is not $DEV_DTBO_BOARD_ID"
  grep -c "board_rev = <$DEV_DTBO_BOARD_REV>;" "$dtbo_src" >/dev/null || die "$dtbo_src: board_rev is not $DEV_DTBO_BOARD_REV"
  say "dtbo: empty board overlay"
  "$dtc" -q -@ -I dts -O dtb -o "$dtbo" "$dtbo_src"
  python3 -I "$MKDTBOIMG" create "$img/dtbo.img" \
    --page_size=4096 --id="$DEV_DTBO_BOARD_ID" --rev="$DEV_DTBO_BOARD_REV" "$dtbo"

```

### `bin/omamobile:1126`

Tags: `DTBO_BUILD`

```text
  grep -c "board_rev = <$DEV_DTBO_BOARD_REV>;" "$dtbo_src" >/dev/null || die "$dtbo_src: board_rev is not $DEV_DTBO_BOARD_REV"
  say "dtbo: empty board overlay"
  "$dtc" -q -@ -I dts -O dtb -o "$dtbo" "$dtbo_src"
  python3 -I "$MKDTBOIMG" create "$img/dtbo.img" \
    --page_size=4096 --id="$DEV_DTBO_BOARD_ID" --rev="$DEV_DTBO_BOARD_REV" "$dtbo"

  # Two layouts, picked by BOOT_IMAGES. With vendor_kernel_boot (cheetah), it
```

### `bin/omamobile:1127`

Tags: `DTBO_BUILD`

```text
  say "dtbo: empty board overlay"
  "$dtc" -q -@ -I dts -O dtb -o "$dtbo" "$dtbo_src"
  python3 -I "$MKDTBOIMG" create "$img/dtbo.img" \
    --page_size=4096 --id="$DEV_DTBO_BOARD_ID" --rev="$DEV_DTBO_BOARD_REV" "$dtbo"

  # Two layouts, picked by BOOT_IMAGES. With vendor_kernel_boot (cheetah), it
  # carries the DTB and our initramfs, vendor_boot only the command line, and
```

### `bin/lineage-ref:110`

Tags: `DTBO_BUILD`

```text
    breakfast $DEVICE $VARIANT
    m -j$JOBS bacon
    echo
    ls -lh \$OUT/lineage-*.zip \$OUT/{boot,vendor_boot,dtbo,vendor_kernel_boot}.img 2>/dev/null || true
  "
}

```

### `tools/factory-index:260`

Tags: `DEVICE_CONFIG`

```text


def cmd_add(a):
    path, codename = index_path(a)
    idx = load(path, codename) if os.path.exists(path) else \
        {"format": FORMAT, "codename": codename, "updated": datetime.date.today().isoformat(), "builds": []}
    name = os.path.basename(a.zip)
```

### `tools/factory-index:296`

Tags: `DEVICE_CONFIG`

```text


def cmd_mark(a):
    path, codename = index_path(a)
    idx = load(path, codename)
    hit = [b for b in idx["builds"] if b["build"] == a.build]
    if not hit:
```

### `tools/factory-index:310`

Tags: `DEVICE_CONFIG`

```text


def cmd_check(a):
    path, codename = index_path(a)
    idx = load(path, codename)
    print("%s: %d builds, updated %s" % (path, len(idx["builds"]), idx["updated"]))
    name, lands_tested = newest(idx)
```

### `tools/factory-index:328`

Tags: `DEVICE_CONFIG`

```text


def cmd_info(a):
    path, codename = index_path(a)
    idx = load(path, codename)
    print("updated=%s\nbuilds=%d" % (idx["updated"], len(idx["builds"])))

```

### `tools/factory-index:354`

Tags: `DEVICE_CONFIG`

```text


def cmd_match(a):
    path, codename = index_path(a)
    idx = load(path, codename)
    found = match(idx, a.bootloader, a.baseband)
    print("match=" + ("exact" if found else "none"))
```

### `tools/factory-index:376`

Tags: `DEVICE_CONFIG`

```text


def cmd_entry(a):
    path, codename = index_path(a)
    idx = load(path, codename)
    hit = [b for b in idx["builds"] if b["build"] == a.build]
    if not hit:
```

### `tools/factory-index:385`

Tags: `DEVICE_CONFIG`

```text


def cmd_sign(a):
    path, codename = index_path(a)
    _, data = load_bytes(path, codename)
    out = a.out or os.path.join(ROOT, "out", "factory-index", codename)
    dest = os.path.join(out, "factory-builds.json")
```

### `tools/phone-provision:172`

Tags: `DTBO_BUILD`

```text

phone() { "$PHONE_SSH" "$@"; }

# board_id check|write: on the phone, find this phone's board id
# (androidboot.cdt_hwid in bootconfig; Android's init makes it
# ro.boot.cdt_hwid) and, for write, put it into props.conf there: root's,
# mode 600, through a temporary file renamed into place. A props.conf
```

### `tools/phone-provision:181`

Tags: `DTBO_BUILD`

```text
# phone, where only shell builtins get it as an argument, so nothing here
# can print or log it. Exit status 3: no androidboot.cdt_hwid, or an empty
# one; 5: a value other than 0x and hex digits.
board_id() {
  phone "BOOTCONFIG='$bootconfig' ACTION=$1 sh -s" <<'SH'
set -eu
v=$(sed -n 's/^androidboot\.cdt_hwid[[:space:]]*=[[:space:]]*"\([^"]*\)"[[:space:]]*$/\1/p' "$BOOTCONFIG" 2>/dev/null | sed -n 1p) || v=
```

### `tools/phone-provision:313`

Tags: `DTBO_BUILD`

```text
  note "user $user, kernel $(phone 'uname -r')"
  if ((first_install)); then
    rc=0
    board_id check || rc=$?
    ((rc != 3)) || die "no androidboot.cdt_hwid in the phone's $bootconfig, or an empty one: the modem needs this phone's board id (nothing was written)"
    ((rc != 5)) || die "androidboot.cdt_hwid in the phone's $bootconfig isn't 0x and hex digits (not shown): the modem needs this phone's board id (nothing was written)"
    ((rc == 0)) || die "couldn't read the phone's $bootconfig"
```

### `tools/phone-provision:500`

Tags: `DTBO_BUILD`

```text
    DID+=("would write $props_file")
  else
    rc=0
    board_id write || rc=$?
    ((rc != 3)) || die "no androidboot.cdt_hwid in the phone's $bootconfig, or an empty one: $props_file not written"
    ((rc != 5)) || die "androidboot.cdt_hwid in the phone's $bootconfig isn't 0x and hex digits (not shown): $props_file not written"
    ((rc == 0)) || die "writing $props_file on the phone failed"
```

### `tools/install-guided:343`

Tags: `DEVICE_CONFIG`

```text
    die "$conf:$n: not a KEY=value line"
  fi
done < "$conf"
CODENAME=${D[CODENAME]:-}
[[ $CODENAME =~ ^[a-z0-9]+$ ]] || die "$conf: no CODENAME"
NAME=${D[NAME]:-$CODENAME}
# Where the release installs, checked as bin/omamobile and tools/install-phone
```

### `tools/install-guided:344`

Tags: `DEVICE_CONFIG`

```text
  fi
done < "$conf"
CODENAME=${D[CODENAME]:-}
[[ $CODENAME =~ ^[a-z0-9]+$ ]] || die "$conf: no CODENAME"
NAME=${D[NAME]:-$CODENAME}
# Where the release installs, checked as bin/omamobile and tools/install-phone
# check it (tests/install-slot-descriptor): slot B (manifest format 1), or
```

### `tools/nv-backup:123`

Tags: `DEVICE_CONFIG`

```text
  [[ $line =~ $quoted || $line =~ $bare ]] || die "$conf:$n: not a KEY=value line"
  D[${BASH_REMATCH[1]}]=${BASH_REMATCH[2]}
done < "$conf"
codename=${D[CODENAME]:-}
[[ $codename =~ ^[a-z0-9]+$ ]] || die "$conf has no CODENAME"
[[ -z $device || $device == "$codename" ]] || die "$conf is for $codename, not $device"
nv_parts=${D[NV_PARTS]:-} extra_parts=${D[NV_BACKUP_EXTRA]:-}
```

### `tools/nv-backup:124`

Tags: `DEVICE_CONFIG`

```text
  D[${BASH_REMATCH[1]}]=${BASH_REMATCH[2]}
done < "$conf"
codename=${D[CODENAME]:-}
[[ $codename =~ ^[a-z0-9]+$ ]] || die "$conf has no CODENAME"
[[ -z $device || $device == "$codename" ]] || die "$conf is for $codename, not $device"
nv_parts=${D[NV_PARTS]:-} extra_parts=${D[NV_BACKUP_EXTRA]:-}
[[ -n $nv_parts ]] || die "$conf names no NV_PARTS: the radio partitions of $codename aren't known yet, so there is nothing to back up"
```

### `tools/phone-smoke:74`

Tags: `DEVICE_CONFIG`

```text
    [[ -f $conf ]] || continue   # the repository has no device.conf at its top
    want=$(sed -n 's/^COMPATIBLE="\{0,1\}\([^"]*\)"\{0,1\}$/\1/p' "$conf" | awk '{print $1}')
    [[ -n $want && $want == "$compat" ]] || continue
    device=$(sed -n 's/^CODENAME="\{0,1\}\([a-z0-9]*\)"\{0,1\}$/\1/p' "$conf")
  done
  rev=$(git -C "$repo" rev-parse --short HEAD 2>/dev/null || echo unknown)
  args="--here"; ((json)) && args+=" --json"
```

### `tools/phone-smoke:182`

Tags: `DTBO_BUILD`

```text
# ---------------------------------------------------------------- storage
# Keep the existing Pixel policy: allow userdata and the running slot's boot images.
allowed=" userdata "
[[ -z $slot ]] || allowed+="boot$slot init_boot$slot vendor_boot$slot vendor_kernel_boot$slot dtbo$slot "
descriptor="$sr/usr/share/omamobile/device.conf"
ram_only=0
if [[ -r $descriptor ]] && grep -Fxq 'UFS_RW=""' "$descriptor"; then
```

### `tools/make-bundle:10`

Tags: `DTBO_BUILD`

```text
#     install        tools/install-phone; "bash install --guided" runs the
#                    guided install, tools/install-guided below
#     device.conf    the descriptor the images were built from
#     images/        the BOOT_IMAGES (boot init_boot vendor_boot vendor_kernel_boot dtbo)
#     omamobile.gpg  the public key SHA256SUMS.sig is checked against
#     INSTALL.md     docs/INSTALL.md, the install guide
#     tools/         tools/phone-provision and what it runs (phone-ssh and the
```

### `tools/bundle-manifest:73`

Tags: `DTBO_BUILD`

```text
# The storage guard's marker (bin/omamobile initramfs packs it when the init
# maps the packed slot-B names to the running slot)
GUARD_MARKER = "/etc/omamobile-ufs-rw-slot"
IMAGES_ACTIVE = ["boot", "init_boot", "vendor_boot", "vendor_kernel_boot", "dtbo"]


def die(msg):
```

### `tools/bundle-manifest:252`

Tags: `DEVICE_CONFIG`

```text

    bundle = os.path.abspath(a.bundle)
    d = descriptor(os.path.join(bundle, "device.conf"))
    codename = d.get("CODENAME", "")
    if not re.match(r"^[a-z0-9]+$", codename):
        die("device.conf has no CODENAME")
    boot_images = d.get("BOOT_IMAGES", "").split()
```

### `tools/kernel-pr-check:363`

Tags: `DTB_BUILD`

```text
      else pass "W=1 builds of $(plural "$nbuilt" "touched C file")"; fi

      if [[ -n $dts ]]; then
        # The boards whose DTBs the touched files reach: every .dts in the
        # touched directories (a dtsi reaches its whole SoC family).
        dirs=$(xargs -n1 dirname <<<"$dts" | sort -u | sed 's|^arch/arm64/boot/dts/||')
        targets=$(for d in $dirs; do (cd "$src/arch/arm64/boot/dts" && ls "$d"/*.dts 2>/dev/null) | sed 's/\.dts$/.dtb/'; done | sort -u)
```

### `tools/kernel-pr-check:385`

Tags: `EXACT_HUSKY_DTB`

```text
          "${kb[@]}" olddefconfig >/dev/null 2>&1
          # Only the boards the base has. A board the pull request adds has
          # no rule there, and asking for it stopped the base build part-way,
          # wherever -j had got to: on CI's four cores zuma-husky was never
          # validated, so its known warnings read as new (kernel #108). -k
          # keeps a base that is broken for another reason (one a pull
          # request may be fixing) validating every board it can, and says
```

### `tools/kernel-pr-check:398`

Tags: `DTBO_BUILD`

```text
          # existing warning moves it without making it new. dt-validate's
          # messages ("x.dtb: /node: ...") say neither warning nor error,
          # and a filter on those words alone dropped every one of them.
          norm() { grep -E 'warning|Warning|error|\.dtbo?: ' | sed -E -e 's,^[^ ]*/arch/arm64/boot/dts/,,' -e 's,/[^ ]*/(src|src-base)/,,g' \
            -e 's/:[0-9]+(\.[0-9]+)?(-[0-9]+(\.[0-9]+)?)?:/:/' | sort -u; }
          # A message about one of the boards named in $1 (its own .dtb or
          # .dts leads the line) with that board's name, wherever it
```

### `tools/kernel-pr-check:471`

Tags: `DTBO_BUILD`

```text
          skip "overlay $d: no board in $dir whose name begins $stem"
          continue
        fi
        log=$("${k[@]}" W=1 "DTC_FLAGS_$board=-@" "$dir/$board.dtb" "$dir/$stem.dtbo" 2>&1) \
          || { fail "overlay $d doesn't build:
$(tail -8 <<<"$log" | sed 's/^/    /')"; continue; }
        dtbs=$out/build/arch/arm64/boot/dts/$dir
```

### `tools/kernel-pr-check:474`

Tags: `DTB_BUILD`

```text
        log=$("${k[@]}" W=1 "DTC_FLAGS_$board=-@" "$dir/$board.dtb" "$dir/$stem.dtbo" 2>&1) \
          || { fail "overlay $d doesn't build:
$(tail -8 <<<"$log" | sed 's/^/    /')"; continue; }
        dtbs=$out/build/arch/arm64/boot/dts/$dir
        log=$("$out/build/scripts/dtc/fdtoverlay" -i "$dtbs/$board.dtb" -o "$dtbs/$stem-applied.dtb" "$dtbs/$stem.dtbo" 2>&1) \
          || { fail "overlay $d doesn't apply to $board.dtb:
$(sed -e '/^$/d' -e 's/^/    /' <<<"$log")"; continue; }
```

### `tools/kernel-pr-check:475`

Tags: `DTB_BUILD,DTBO_BUILD`

```text
          || { fail "overlay $d doesn't build:
$(tail -8 <<<"$log" | sed 's/^/    /')"; continue; }
        dtbs=$out/build/arch/arm64/boot/dts/$dir
        log=$("$out/build/scripts/dtc/fdtoverlay" -i "$dtbs/$board.dtb" -o "$dtbs/$stem-applied.dtb" "$dtbs/$stem.dtbo" 2>&1) \
          || { fail "overlay $d doesn't apply to $board.dtb:
$(sed -e '/^$/d' -e 's/^/    /' <<<"$log")"; continue; }
        schema=$out/build/Documentation/devicetree/bindings/processed-schema.json
```

### `tools/kernel-pr-check:481`

Tags: `DTB_BUILD`

```text
        schema=$out/build/Documentation/devicetree/bindings/processed-schema.json
        if [[ -n $check && -f $schema ]]; then
          vnorm() { sed -E 's,^[^ ]*/,,; s,^[^:]*: ,,' | sort -u; }
          new=$(comm -13 <(dt-validate -s "$schema" "$dtbs/$board.dtb" 2>&1 | vnorm) \
                         <(dt-validate -s "$schema" "$dtbs/$stem-applied.dtb" 2>&1 | vnorm))
          if [[ -z $new ]]; then pass "overlay $d builds and applies to $board.dtb, no new dt-validate warnings"
          else fail "overlay $d on $board.dtb: new dt-validate warnings:
```

### `tools/kernel-pr-check:482`

Tags: `DTB_BUILD`

```text
        if [[ -n $check && -f $schema ]]; then
          vnorm() { sed -E 's,^[^ ]*/,,; s,^[^:]*: ,,' | sort -u; }
          new=$(comm -13 <(dt-validate -s "$schema" "$dtbs/$board.dtb" 2>&1 | vnorm) \
                         <(dt-validate -s "$schema" "$dtbs/$stem-applied.dtb" 2>&1 | vnorm))
          if [[ -z $new ]]; then pass "overlay $d builds and applies to $board.dtb, no new dt-validate warnings"
          else fail "overlay $d on $board.dtb: new dt-validate warnings:
$(head -15 <<<"$new" | sed 's/^/    /')"; fi
```

### `tools/stage-boot-files:14`

Tags: `DTBO_BUILD`

```text
# DEST (default packages/<PACKAGE>/boot-files, gitignored like other prebuilt
# files) receives, for the package to install as shown:
#   device.conf              -> /usr/share/omamobile/device.conf (verbatim)
#   dtbo.img                 -> /usr/lib/omamobile/<codename>/dtbo.img
#   initramfs.cpio.lz4       -> /usr/lib/omamobile/<codename>/initramfs.cpio.lz4
#   overlays/<name>.dtbo     -> /usr/lib/omamobile/<codename>/overlays/ (DTB_OVERLAYS)
#   SOURCES                  the sha256 of every tracked file they come from
```

### `tools/stage-boot-files:16`

Tags: `DTBO_BUILD`

```text
#   device.conf              -> /usr/share/omamobile/device.conf (verbatim)
#   dtbo.img                 -> /usr/lib/omamobile/<codename>/dtbo.img
#   initramfs.cpio.lz4       -> /usr/lib/omamobile/<codename>/initramfs.cpio.lz4
#   overlays/<name>.dtbo     -> /usr/lib/omamobile/<codename>/overlays/ (DTB_OVERLAYS)
#   SOURCES                  the sha256 of every tracked file they come from
#   SHA256SUMS
# The dtbo is built as bin/omamobile images builds it (dtc -@, then AOSP's
```

### `tools/stage-boot-files:19`

Tags: `DTB_BUILD,DTBO_BUILD`

```text
#   overlays/<name>.dtbo     -> /usr/lib/omamobile/<codename>/overlays/ (DTB_OVERLAYS)
#   SOURCES                  the sha256 of every tracked file they come from
#   SHA256SUMS
# The dtbo is built as bin/omamobile images builds it (dtc -@, then AOSP's
# mkdtboimg with the descriptor's board id and revision), the overlays are
# compiled with the kernel build's dtc, and the initramfs is KERNEL_OUT's,
# which must be a release one (`bin/omamobile initramfs --release`): no SSH
```

### `tools/stage-boot-files:21`

Tags: `DTB_BUILD`

```text
#   SHA256SUMS
# The dtbo is built as bin/omamobile images builds it (dtc -@, then AOSP's
# mkdtboimg with the descriptor's board id and revision), the overlays are
# compiled with the kernel build's dtc, and the initramfs is KERNEL_OUT's,
# which must be a release one (`bin/omamobile initramfs --release`): no SSH
# keys of the builder, no dropbear host keys, no development boot policy
# (no NFS root or root mode; USB recovery yes), and every packed
```

### `tools/stage-boot-files:33`

Tags: `DTBO_BUILD`

```text
# The device package refuses to build without these files (its version
# would otherwise mean two different packages), and tools/build-packages
# runs --check before it builds it: SOURCES must match the tree being
# built (the descriptor, the dtbo source, the overlays, initramfs/ and the
# package's src/ that the initramfs links), or the files are stale and must
# be staged again. tools/repo-publish --from-main carries boot-files/ into
# its clean tree with the other gitignored prebuilt files. --sources prints
```

### `tools/stage-boot-files:50`

Tags: `HUSKY_OVERLAY`

```text
# (the working tree's contents), sorted. Needs the descriptor loaded.
boot_sources() {
  local f files=()
  files=("device/$DEV_CODENAME/device.conf" "device/$DEV_CODENAME/$DEV_DTBO_SOURCE")
  for f in ${DEV_DTB_OVERLAYS:-}; do files+=("device/$DEV_CODENAME/overlays/$f.dtso"); done
  git -C "$ROOT" rev-parse --git-dir >/dev/null 2>&1 || die "$ROOT is not a git checkout"
  while IFS= read -r f; do files+=("$f"); done < <(git -C "$ROOT" ls-files -- initramfs "packages/$DEV_PACKAGE/src")
```

### `tools/stage-boot-files:69`

Tags: `DEVICE_CONFIG`

```text
    [[ -f $dir/SHA256SUMS && -f $dir/device.conf ]] || die "no boot files in $dir (DEVICE=<codename> KERNEL_OUT=<build> tools/stage-boot-files)"
    (cd "$dir" && sha256sum --quiet --strict -c SHA256SUMS) || die "$dir fails its checksums: stage it again"
    grep -cE '  SOURCES$' "$dir/SHA256SUMS" >/dev/null || die "$dir has no SOURCES (staged by an older tools/stage-boot-files): stage it again"
    code=$(sed -n 's/^CODENAME=\([a-z0-9]*\)$/\1/p' "$dir/device.conf")
    [[ -n $code && -f $ROOT/device/$code/device.conf ]] || die "$dir/device.conf names no known device"
    bu_load_descriptor "$ROOT/device/$code/device.conf"
    if ! diff -u "$dir/SOURCES" <(boot_sources) > /dev/null; then
```

### `tools/stage-boot-files:86`

Tags: `DEVICE_CONFIG`

```text
[[ -n ${KERNEL_OUT:-} ]] || die "set KERNEL_OUT to the kernel build (bin/omamobile initramfs --release ran there)"
conf=$ROOT/device/$DEVICE/device.conf
bu_load_descriptor "$conf"
[[ $DEV_CODENAME == "$DEVICE" ]] || die "$conf: CODENAME=$DEV_CODENAME, expected $DEVICE"
[[ -z ${DEV_INITRAMFS_MODULES:-} ]] \
  || die "$DEVICE's initramfs carries kernel modules (INITRAMFS_MODULES): it belongs to one kernel release, not to the device package"
# Refusals bin/omamobile initramfs --release makes beyond initramfs-config
```

### `tools/stage-boot-files:106`

Tags: `DTB_BUILD`

```text

dest=${1:-$ROOT/packages/$DEV_PACKAGE/boot-files}

dtc=${DTC:-$KERNEL_OUT/scripts/dtc/dtc}
[[ -x $dtc ]] || dtc=$(command -v dtc || true)
[[ -n $dtc && -x $dtc ]] || die "no dtc (the kernel build's scripts/dtc/dtc, or DTC)"
mkdtbo=${MKDTBOIMG:-}
```

### `tools/stage-boot-files:107`

Tags: `DTB_BUILD`

```text
dest=${1:-$ROOT/packages/$DEV_PACKAGE/boot-files}

dtc=${DTC:-$KERNEL_OUT/scripts/dtc/dtc}
[[ -x $dtc ]] || dtc=$(command -v dtc || true)
[[ -n $dtc && -x $dtc ]] || die "no dtc (the kernel build's scripts/dtc/dtc, or DTC)"
mkdtbo=${MKDTBOIMG:-}
if [[ -z $mkdtbo ]]; then
```

### `tools/stage-boot-files:108`

Tags: `DTB_BUILD`

```text

dtc=${DTC:-$KERNEL_OUT/scripts/dtc/dtc}
[[ -x $dtc ]] || dtc=$(command -v dtc || true)
[[ -n $dtc && -x $dtc ]] || die "no dtc (the kernel build's scripts/dtc/dtc, or DTC)"
mkdtbo=${MKDTBOIMG:-}
if [[ -z $mkdtbo ]]; then
  # As bin/omamobile picks it: the pinned copy tools/fetch-toolchain
```

### `tools/stage-boot-files:223`

Tags: `HUSKY_OVERLAY`

```text
lz4 -dc "$initramfs" | cpio -i --quiet --to-stdout init ./init 2>/dev/null | cmp -s - "$init_src" \
  || die "$initramfs's init is not this tree's ${init_src#"$ROOT"/}: build the initramfs from this checkout (DEVICE=$DEVICE KERNEL_OUT=$KERNEL_OUT bin/omamobile initramfs --release)"

src=$ROOT/device/$DEVICE/$DEV_DTBO_SOURCE
grep -c "board_id = <$DEV_DTBO_BOARD_ID>;" "$src" >/dev/null || die "$src: board_id is not $DEV_DTBO_BOARD_ID"
grep -c "board_rev = <$DEV_DTBO_BOARD_REV>;" "$src" >/dev/null || die "$src: board_rev is not $DEV_DTBO_BOARD_REV"

```

### `tools/stage-boot-files:224`

Tags: `DTBO_BUILD`

```text
  || die "$initramfs's init is not this tree's ${init_src#"$ROOT"/}: build the initramfs from this checkout (DEVICE=$DEVICE KERNEL_OUT=$KERNEL_OUT bin/omamobile initramfs --release)"

src=$ROOT/device/$DEVICE/$DEV_DTBO_SOURCE
grep -c "board_id = <$DEV_DTBO_BOARD_ID>;" "$src" >/dev/null || die "$src: board_id is not $DEV_DTBO_BOARD_ID"
grep -c "board_rev = <$DEV_DTBO_BOARD_REV>;" "$src" >/dev/null || die "$src: board_rev is not $DEV_DTBO_BOARD_REV"

rm -rf "$dest.new"
```

### `tools/stage-boot-files:225`

Tags: `DTBO_BUILD`

```text

src=$ROOT/device/$DEVICE/$DEV_DTBO_SOURCE
grep -c "board_id = <$DEV_DTBO_BOARD_ID>;" "$src" >/dev/null || die "$src: board_id is not $DEV_DTBO_BOARD_ID"
grep -c "board_rev = <$DEV_DTBO_BOARD_REV>;" "$src" >/dev/null || die "$src: board_rev is not $DEV_DTBO_BOARD_REV"

rm -rf "$dest.new"
mkdir -p "$dest.new"
```

### `tools/stage-boot-files:230`

Tags: `DTB_BUILD,DTBO_BUILD`

```text
rm -rf "$dest.new"
mkdir -p "$dest.new"
cp "$conf" "$dest.new/device.conf"
"$dtc" -q -@ -I dts -O dtb -o "$dest.new/board.dtbo" "$src"
# shellcheck disable=SC2086 # mkdtbo may be "python3 -I path"
$mkdtbo create "$dest.new/dtbo.img" --page_size=4096 --id="$DEV_DTBO_BOARD_ID" --rev="$DEV_DTBO_BOARD_REV" "$dest.new/board.dtbo"
rm "$dest.new/board.dtbo"
```

### `tools/stage-boot-files:232`

Tags: `DTBO_BUILD`

```text
cp "$conf" "$dest.new/device.conf"
"$dtc" -q -@ -I dts -O dtb -o "$dest.new/board.dtbo" "$src"
# shellcheck disable=SC2086 # mkdtbo may be "python3 -I path"
$mkdtbo create "$dest.new/dtbo.img" --page_size=4096 --id="$DEV_DTBO_BOARD_ID" --rev="$DEV_DTBO_BOARD_REV" "$dest.new/board.dtbo"
rm "$dest.new/board.dtbo"
for ov in ${DEV_DTB_OVERLAYS:-}; do
  [[ -f $ROOT/device/$DEVICE/overlays/$ov.dtso ]] || die "no overlay device/$DEVICE/overlays/$ov.dtso"
```

### `tools/stage-boot-files:233`

Tags: `DTBO_BUILD`

```text
"$dtc" -q -@ -I dts -O dtb -o "$dest.new/board.dtbo" "$src"
# shellcheck disable=SC2086 # mkdtbo may be "python3 -I path"
$mkdtbo create "$dest.new/dtbo.img" --page_size=4096 --id="$DEV_DTBO_BOARD_ID" --rev="$DEV_DTBO_BOARD_REV" "$dest.new/board.dtbo"
rm "$dest.new/board.dtbo"
for ov in ${DEV_DTB_OVERLAYS:-}; do
  [[ -f $ROOT/device/$DEVICE/overlays/$ov.dtso ]] || die "no overlay device/$DEVICE/overlays/$ov.dtso"
  mkdir -p "$dest.new/overlays"
```

### `tools/stage-boot-files:237`

Tags: `DTB_BUILD,DTBO_BUILD`

```text
for ov in ${DEV_DTB_OVERLAYS:-}; do
  [[ -f $ROOT/device/$DEVICE/overlays/$ov.dtso ]] || die "no overlay device/$DEVICE/overlays/$ov.dtso"
  mkdir -p "$dest.new/overlays"
  "$dtc" -q -@ -I dts -O dtb -o "$dest.new/overlays/$ov.dtbo" "$ROOT/device/$DEVICE/overlays/$ov.dtso" || die "overlay $ov does not compile"
done
cp "$initramfs" "$dest.new/initramfs.cpio.lz4"
boot_sources > "$dest.new/SOURCES"
```

### `tools/release:444`

Tags: `DTBO_BUILD`

```text
    die "the two image builds differ"
  }
  n=$(grep -c . "$rel/images.sha256.1")
  # The device package's dtbo is the bundle's, as its initramfs is
  if ((kept)) && ships_boot_files; then
    cmp -s "$bf/dtbo.img" "$RELEASE_KERNEL_OUT/images/dtbo.img" ||
      die "$bf/dtbo.img differs from the bundle's dtbo.img: the device package and the bundle would boot different dtbos (bump packages/$dpkg/version, then run this stage again)"
```

### `tools/release:446`

Tags: `DTBO_BUILD`

```text
  n=$(grep -c . "$rel/images.sha256.1")
  # The device package's dtbo is the bundle's, as its initramfs is
  if ((kept)) && ships_boot_files; then
    cmp -s "$bf/dtbo.img" "$RELEASE_KERNEL_OUT/images/dtbo.img" ||
      die "$bf/dtbo.img differs from the bundle's dtbo.img: the device package and the bundle would boot different dtbos (bump packages/$dpkg/version, then run this stage again)"
    note "the bundle's dtbo.img is the device package's ($bf)"
  fi
```

### `tools/release:447`

Tags: `DTBO_BUILD`

```text
  # The device package's dtbo is the bundle's, as its initramfs is
  if ((kept)) && ships_boot_files; then
    cmp -s "$bf/dtbo.img" "$RELEASE_KERNEL_OUT/images/dtbo.img" ||
      die "$bf/dtbo.img differs from the bundle's dtbo.img: the device package and the bundle would boot different dtbos (bump packages/$dpkg/version, then run this stage again)"
    note "the bundle's dtbo.img is the device package's ($bf)"
  fi
  # The release initramfs has no builder keys (make-bundle checks it again)
```

### `tools/release:448`

Tags: `DTBO_BUILD`

```text
  if ((kept)) && ships_boot_files; then
    cmp -s "$bf/dtbo.img" "$RELEASE_KERNEL_OUT/images/dtbo.img" ||
      die "$bf/dtbo.img differs from the bundle's dtbo.img: the device package and the bundle would boot different dtbos (bump packages/$dpkg/version, then run this stage again)"
    note "the bundle's dtbo.img is the device package's ($bf)"
  fi
  # The release initramfs has no builder keys (make-bundle checks it again)
  if lz4 -dc "$RELEASE_KERNEL_OUT/initramfs.cpio.lz4" | cpio -t --quiet 2>/dev/null |
```

### `tools/install-phone:227`

Tags: `DEVICE_CONFIG`

```text
    die "$conf:$n: not a KEY=value line"
  fi
done < "$conf"
CODENAME=${D[CODENAME]:-}
[[ $CODENAME =~ ^[a-z0-9]+$ ]] || die "$conf: no CODENAME"
BOOT_UPDATE_AUTO_WRITE=${D[BOOT_UPDATE_AUTO_WRITE]-yes}
[[ $BOOT_UPDATE_AUTO_WRITE == yes || $BOOT_UPDATE_AUTO_WRITE == no ]] ||\
```

### `tools/install-phone:228`

Tags: `DEVICE_CONFIG`

```text
  fi
done < "$conf"
CODENAME=${D[CODENAME]:-}
[[ $CODENAME =~ ^[a-z0-9]+$ ]] || die "$conf: no CODENAME"
BOOT_UPDATE_AUTO_WRITE=${D[BOOT_UPDATE_AUTO_WRITE]-yes}
[[ $BOOT_UPDATE_AUTO_WRITE == yes || $BOOT_UPDATE_AUTO_WRITE == no ]] ||\
  die "$conf: BOOT_UPDATE_AUTO_WRITE must be yes or no"
```

### `tools/install-phone:232`

Tags: `DEVICE_CONFIG`

```text
BOOT_UPDATE_AUTO_WRITE=${D[BOOT_UPDATE_AUTO_WRITE]-yes}
[[ $BOOT_UPDATE_AUTO_WRITE == yes || $BOOT_UPDATE_AUTO_WRITE == no ]] ||\
  die "$conf: BOOT_UPDATE_AUTO_WRITE must be yes or no"
[[ $mode == bundle || $CODENAME == "$device" ]] || die "$conf: CODENAME=$CODENAME, expected $device"
# Legacy descriptors omit BOOT_METHOD; only their Android v4 path is installable.
# Refuse before image preparation or any fastboot query/write.
BOOT_METHOD=${D[BOOT_METHOD]-android-v4}
```

### `tools/install-phone:295`

Tags: `DTBO_BUILD`

```text
# allowlist may hold (bin/omamobile's UFS_RW_ALLOWED): a descriptor that
# names anything else (vbmeta, abl, modem) is refused, in both formats,
# before the phone is contacted
IMAGES_ALLOWED="boot init_boot vendor_boot vendor_kernel_boot dtbo"
UFS_RW_ALLOWED="boot_b init_boot_b vendor_boot_b vendor_kernel_boot_b dtbo_b userdata"
for p in $UFS_RW; do
  [[ $p == *_b || $p == userdata ]] || die "$conf: UFS_RW may hold only *_b partitions and userdata, not $p"
```

### `tools/install-phone:406`

Tags: `DEVICE_CONFIG`

```text
out = ["format=%d" % n(m.get("format"), "format"),
       "version=" + s(m.get("version"), NAME, "version"),
       "label=" + s(m.get("label"), r"[A-Za-z0-9 ._-]+", "label"),
       "codename=" + s((m.get("device") or {}).get("codename"), r"[a-z0-9]+", "device.codename"),
       "kernel_release=" + s((m.get("kernel") or {}).get("release"), NAME, "kernel.release")]
r = m.get("root_image") or {}
out += ["root_name=" + s(r.get("name"), r"[A-Za-z0-9._-]+\.img\.zst", "root_image.name"),
```

### `tools/husky-deadman-phone:67`

Tags: `EXACT_HUSKY_DTB`

```text
# The boards this runs on: BOARD names the phone, I_TRIP its current guard,
# STEPS the steps it may run (any other step is refused before anything is
# applied, so a step for one phone's hardware can't run on the other).
#   google,zuma-husky  Pixel 8 Pro, DT charge current 1.485 A: 1.7 A
#   google,zuma-akita  Pixel 8a,    DT charge current 1.32 A:  1.5 A
board() {
  local c
```

### `tools/husky-deadman-phone:73`

Tags: `EXACT_HUSKY_DTB`

```text
  local c
  c=$(tr '\0' '\n' < /proc/device-tree/compatible 2>/dev/null | head -1)
  case $c in
    google,zuma-husky) BOARD="Pixel 8 Pro" I_TRIP=1700000 STEPS="noop wd-drill b3-charger" ;;
    google,zuma-akita) BOARD="Pixel 8a" I_TRIP=1500000 STEPS="noop wd-drill b3-charger" ;;
    *) BOARD= I_TRIP= STEPS= ;;
  esac
```

### `tools/husky-deadman-phone:150`

Tags: `EXACT_HUSKY_DTB`

```text
preflight() {   # preflight STEP
  local v t s
  [[ -n $BOARD && $I_TRIP =~ ^[0-9]+$ ]] ||
    { refuse "this is not a Pixel 8 Pro or a Pixel 8a (the device tree's first compatible is not google,zuma-husky or google,zuma-akita)"; return 1; }
  [[ " $STEPS " == *" $1 "* ]] ||
    { refuse "step $1 is not one the $BOARD may run ($STEPS)"; return 1; }
  [[ -n "$BUS" ]] || { refuse "no i2c bus for 10cb0000.i2c"; return 1; }
```

### `tools/husky-deadman-phone:169`

Tags: `DEVICE_CONFIG`

```text
  lsmod | grep -qE '^(tcpci_maxim|tcpci|tcpm) ' && { refuse "a Type-C driver is loaded (that is M6)"; return 1; }
  [[ -e $D/b3-done ]] && { refuse "b3-charger already ran in this boot: reboot first (the MFD register cache no longer matches the chip)"; return 1; }
  v=$(psy voltage_now); t=$(psy temp); s=$(psy capacity)
  [[ $v =~ ^[0-9]+$ && $t =~ ^-?[0-9]+$ && $s =~ ^[0-9]+$ ]] || { refuse "battery readings unreadable (v='$v' t='$t' soc='$s')"; return 1; }
  (( v >= V_MIN && v <= V_TRIP )) || { refuse "voltage_now $v uV is not sane"; return 1; }
  (( v <= START_V_MAX )) || { refuse "voltage_now $v uV is above $START_V_MAX uV: too full to start"; return 1; }
  (( t >= START_T_MIN && t <= START_T_MAX )) || { refuse "temp $t (0.1 C) outside $START_T_MIN..$START_T_MAX"; return 1; }
```

### `tools/husky-deadman-phone:341`

Tags: `DEVICE_CONFIG`

```text
  mkdir -p $D
  guard_kill
  rm -f $D/confirm $D/result $D/trip $D/guard.last
  log "=== step $step on the ${BOARD:-unknown board} (current guard ${I_TRIP:-none} uA): confirm ${confirm_s}s, grace ${grace_s}s, soak ${soak_s}s, watchdog $use_wd, ilim $ilim; udc $(udc_state); battery v=$(psy voltage_now) t=$(psy temp) soc=$(psy capacity)"
  preflight "$step" || return 1
  if ((use_wd)); then
    wd_arm || { refuse "cannot open $WD, held by: $(wd_holders) (stop that, or --no-watchdog)"; return 1; }
```

### `tools/husky-deadman-phone:406`

Tags: `DEVICE_CONFIG`

```text
dump() {
  local r
  echo "i2c bus ${BUS:-none}; udc $(udc_state); modules: $(lsmod | awk '/max77759|tcpci|tcpm|max17042/ {printf "%s ", $1}')"
  echo "battery: v=$(psy voltage_now) uV i=$(psy current_now) uA t=$(psy temp) (0.1 C) soc=$(psy capacity) % status=$(psy status)"
  [[ -f $D/guard.last ]] && echo "guard last: $(cat $D/guard.last)"
  if [[ -n "$BUS" ]]; then
    echo "charger 0x69 (read only):"
```

### `tools/build-flame-probe:19`

Tags: `DEVICE_CONFIG`

```text
# Boot this image from U-Boot's fastboot server, not Android's fastboot.
set -euo pipefail
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
kernel="" dtb="" watchdog="" key="" mkbootimg="" out=""
die() { echo "error: $*" >&2; exit 1; }
while (($#)); do
  case $1 in
```

### `tools/build-flame-probe:24`

Tags: `DEVICE_CONFIG`

```text
while (($#)); do
  case $1 in
    --kernel) kernel=${2:?}; shift ;;
    --dtb) dtb=${2:?}; shift ;;
    --watchdog-module) watchdog=${2:?}; shift ;;
    --ssh-key) key=${2:?}; shift ;;
    --mkbootimg) mkbootimg=${2:?}; shift ;;
```

### `tools/build-flame-probe:44`

Tags: `DEVICE_CONFIG`

```text
# Normalize paths portably (macOS readlink lacks -f on older releases), so
# relative paths and spaces survive Docker's bind mount parsing.
absolute() { python3 -c 'import os,sys; print(os.path.realpath(sys.argv[1]))' "$1"; }
kernel=$(absolute "$kernel") dtb=$(absolute "$dtb") key=$(absolute "$key")
watchdog=$(absolute "$watchdog")
mkbootimg=$(absolute "$mkbootimg") out=$(absolute "$out")
for path in "$ROOT" "$kernel" "$dtb" "$watchdog" "$key" "$mkbootimg" "$out"; do
```

### `tools/release-upload:104`

Tags: `DEVICE_CONFIG`

```text
name=$(basename -- "$bundle")
[[ $name =~ ^omamobile-([a-z0-9]+)-(20[0-9]{2}\.(0[1-9]|1[0-2])\.(0[1-9]|[12][0-9]|3[01])(\.[1-9][0-9]*)?)$ ]] ||
  die "$name is not a release bundle (omamobile-<codename>-<YYYY.MM.DD[.N]>, tools/make-bundle)"
codename=${BASH_REMATCH[1]} version=${BASH_REMATCH[2]}
base_url=$URL/releases/$codename/$version/

# --- 1. The bundle, locally --------------------------------------------------
```

### `tools/gen-gauge-overlay.py:8`

Tags: `EXACT_HUSKY_DTB`

```text
Usage: gen-gauge-overlay.py SOURCE NODE OUT.dtso
       gen-gauge-overlay.py --compare SOURCE OVERLAY.dtso...

  SOURCE   Google's public, GPL-2.0-only dts/zuma-husky-battery-data.dtsi (kernel/devices/
           google/shusky, branch android-gs-shusky-6.1-android16), the file with the
           "maxim,<NODE> { maxim,fg-model ... maxim,fg-params ... }" nodes. A decompiled
           stock overlay (dtc -I dtb -O dts of the factory dtbo, the husky ov8) still works:
```

### `tools/gen-gauge-overlay.py:11`

Tags: `DTB_BUILD,DTBO_BUILD`

```text
  SOURCE   Google's public, GPL-2.0-only dts/zuma-husky-battery-data.dtsi (kernel/devices/
           google/shusky, branch android-gs-shusky-6.1-android16), the file with the
           "maxim,<NODE> { maxim,fg-model ... maxim,fg-params ... }" nodes. A decompiled
           stock overlay (dtc -I dtb -O dts of the factory dtbo, the husky ov8) still works:
           there the table is 24 u32 cells and the parameters a byte list.
  NODE     the model node, e.g. default-a1-0k (Google's fallback for an unknown pack),
           atl-a1-1k, cos-a1-2k
```

### `tools/gen-gauge-overlay.py:109`

Tags: `EXACT_HUSKY_DTB`

```text
 * ModelGauge m5 model "{node}" into the husky fuel gauge. The node is picked by the
 * pack's ID, byte 0x17 of its EEPROM: 0 default-a1-0k (what Google falls back to for
 * an unknown pack), 1 atl-a1-1k, 2 cos-a1-2k. Generated by tools/gen-gauge-overlay.py
 * from Google's public, GPL-2.0-only dts/zuma-husky-battery-data.dtsi (kernel/devices/
 * google/shusky, branch android-gs-shusky-6.1-android16,
 * https://android.googlesource.com/kernel/devices/google/shusky/+/refs/heads/android-gs-shusky-6.1-android16/dts/zuma-husky-battery-data.dtsi):
 * maxim,fg-model = that node's 48 u16 table words, maxim,fg-params = its parameter
```

### `tools/gen-gauge-overlay.py:111`

Tags: `EXACT_HUSKY_DTB`

```text
 * an unknown pack), 1 atl-a1-1k, 2 cos-a1-2k. Generated by tools/gen-gauge-overlay.py
 * from Google's public, GPL-2.0-only dts/zuma-husky-battery-data.dtsi (kernel/devices/
 * google/shusky, branch android-gs-shusky-6.1-android16,
 * https://android.googlesource.com/kernel/devices/google/shusky/+/refs/heads/android-gs-shusky-6.1-android16/dts/zuma-husky-battery-data.dtsi):
 * maxim,fg-model = that node's 48 u16 table words, maxim,fg-params = its parameter
 * words in the order of struct max77759_fg_params. The driver loads it only while the
 * gauge reports power-on reset (Status bit 1), then clears that bit.
```

### `tools/extract-vendor-firmware:91`

Tags: `EXACT_HUSKY_DTB`

```text
# is in another format, device/tegu/AUDIO-PLAN.md). The modem's and GNSS's
# files are tools/extract-vendor-chroot's.
#
# The Pixel 8 Pro (-d husky; <board> is "google,zuma-husky"): Wi-Fi, Bluetooth
# and haptics:
#
#   vendor/firmware/fw_bcmdhd.bin_4398_d0     -> brcm/brcmfmac4398d0-pcie.<board>.bin         (brcmfmac)
```

### `tools/extract-vendor-firmware:272`

Tags: `EXACT_HUSKY_DTB`

```text
    # Pixel 8 Pro: Wi-Fi (BCM4398 D0) with the NVRAM for the SKU's region,
    # Bluetooth and the haptics files (the header). BT_CHIP is the module and
    # board string husky's BCM.hcd carries in place of a chip name.
    BOARD="google,zuma-husky"
    DEVICE="husky"
    FW_BASE="brcmfmac4398d0-pcie"
    WIFI_CHIP="4398d0"
```

### `tools/dodge-chain:99`

Tags: `DTB_BUILD`

```text
  python3 -I - "$LIVE_DTB" "$out" <<'PY'
import re, struct, subprocess, sys
live, out = sys.argv[1], sys.argv[2]
dts = subprocess.check_output(["dtc", "-q", "-I", "dtb", "-O", "dts", live], text=True)
# Prefer bare `memory {` (ABL), else first memory@…
m = re.search(r"\n\tmemory \{([\s\S]*?)\n\t\};", dts)
if not m:
```

### `tools/dipper/build:27`

Tags: `DEVICE_CONFIG`

```text

[[ -d $KERNEL_DIR && -d $KERNEL_OUT ]] || die "set KERNEL_DIR and KERNEL_OUT to the kernel source and build directories"
image=$KERNEL_OUT/arch/arm64/boot/Image.gz
dtb=$KERNEL_OUT/arch/arm64/boot/dts/qcom/sdm845-xiaomi-dipper.dtb
[[ -f $image ]] || die "no $image -- build the kernel first"
[[ -f $dtb ]] || die "no $dtb -- build qcom/sdm845-xiaomi-dipper.dtb first"
[[ -r $SSH_PUBKEY ]] || die "no SSH public key at $SSH_PUBKEY (set SSH_PUBKEY)"
```

### `packages/omamobile-device-husky/README.md:37`

Tags: `EXACT_HUSKY_DTB`

```text

Nothing here is in the package. Wi-Fi needs four files from Google's firmware for the BCM4398 D0, which `tools/extract-vendor-firmware -d husky -s SKU` takes from the owner's own factory image or OTA `vendor.img`. They're installed under `/usr/lib/firmware/updates/brcm`, with the board-suffixed names brcmfmac loads first:

- `brcmfmac4398d0-pcie.google,zuma-husky.bin`: the firmware;
- `.txt`: the NVRAM for the phone's region, which `-s` picks from the hardware SKU (`grep hardware.sku /proc/bootconfig`);
- `.clm_blob`: the regulatory data;
- `.txcap_blob`: the TX capabilities.
```

### `packages/omamobile-device-husky/README.md:44`

Tags: `EXACT_HUSKY_DTB`

```text

The kernel side merged on 2026-11-09 through [kernel #187](https://github.com/derekross/linux-omamobile/pull/187), which carried [#156](https://github.com/derekross/linux-omamobile/pull/156)'s commits. Nothing in this package starts Wi-Fi: NetworkManager finds `wlp1s0` on its own. The one setting it ships is Wi-Fi power save, in the table above.

The same run also stages the Bluetooth patch (`brcm/BCM.google,zuma-husky.hcd`, stock's `BCM.hcd`) and the five CS40L26 haptics files (`cs40l26.wmfw`, `cs40l26.bin` and the three tuning files) from the same image.

Since 0.1.13 the controller takes the phone's own address at boot (`omamobile-bt-addr`, above). Pairings made before 0.1.13, on the placeholder address, have to be made again once.
```

### `packages/omamobile-device-husky/device.conf:19`

Tags: `DEVICE_CONFIG`

```text
# the U3 test image (UFS-PLAN.md), built by device/husky/build-u3-root.

# --- Identity ---
CODENAME=husky
NAME="Pixel 8 Pro"
SOC=zuma
# Stock's root compatible is "google,ZUMA HUSKY", "google,ZUMA"; ours
```

### `packages/omamobile-device-husky/device.conf:21`

Tags: `DEVICE_CONFIG`

```text
# --- Identity ---
CODENAME=husky
NAME="Pixel 8 Pro"
SOC=zuma
# Stock's root compatible is "google,ZUMA HUSKY", "google,ZUMA"; ours
# follows the upstream gs101 style, and the init's board check matches it
# (BRINGUP-M1 test 21).
```

### `packages/omamobile-device-husky/device.conf:25`

Tags: `EXACT_HUSKY_DTB`

```text
# Stock's root compatible is "google,ZUMA HUSKY", "google,ZUMA"; ours
# follows the upstream gs101 style, and the init's board check matches it
# (BRINGUP-M1 test 21).
COMPATIBLE="google,zuma-husky"
PACKAGE=omamobile-device-husky

# --- Kernel and device tree ---
```

### `packages/omamobile-device-husky/device.conf:29`

Tags: `DEVICE_CONFIG,EXACT_HUSKY_DTB`

```text
PACKAGE=omamobile-device-husky

# --- Kernel and device tree ---
DTB=exynos/google/zuma-husky.dtb
# zuma's ABL does not match base DTBs on /soc_id: stock's four base DTBs
# (in vendor_kernel_boot) have none. Each carries a /soc_compatible node
# instead, one child per silicon revision and package with product_id,
```

### `packages/omamobile-device-husky/device.conf:30`

Tags: `DTB_BUILD`

```text

# --- Kernel and device tree ---
DTB=exynos/google/zuma-husky.dtb
# zuma's ABL does not match base DTBs on /soc_id: stock's four base DTBs
# (in vendor_kernel_boot) have none. Each carries a /soc_compatible node
# instead, one child per silicon revision and package with product_id,
# major, minor and pkg_mode; this phone boots the B0/B1 FOPLP one
```

### `packages/omamobile-device-husky/device.conf:46`

Tags: `DTBO_BUILD`

```text
AVB_SECURITY_PATCH=2026-10-05

# --- Bootloader glue ---
# Stock dtbo.img has 19 entries; a retail MP1.0 husky boots entry 8,
# 0x40206/0x10000 (androidboot.dtbo_idx = 8 on Android 16 and 17).
DTBO_SOURCE=husky-m1-overlay.dts
DTBO_BOARD_ID=0x40206
```

### `packages/omamobile-device-husky/device.conf:48`

Tags: `HUSKY_OVERLAY,DEVICE_CONFIG`

```text
# --- Bootloader glue ---
# Stock dtbo.img has 19 entries; a retail MP1.0 husky boots entry 8,
# 0x40206/0x10000 (androidboot.dtbo_idx = 8 on Android 16 and 17).
DTBO_SOURCE=husky-m1-overlay.dts
DTBO_BOARD_ID=0x40206
DTBO_BOARD_REV=0x10000
# The live DT's uart0 alias is /uart@10870000 (samsung,exynos-uart); stock
```

### `packages/omamobile-device-husky/device.conf:49`

Tags: `DEVICE_CONFIG`

```text
# Stock dtbo.img has 19 entries; a retail MP1.0 husky boots entry 8,
# 0x40206/0x10000 (androidboot.dtbo_idx = 8 on Android 16 and 17).
DTBO_SOURCE=husky-m1-overlay.dts
DTBO_BOARD_ID=0x40206
DTBO_BOARD_REV=0x10000
# The live DT's uart0 alias is /uart@10870000 (samsung,exynos-uart); stock
# boots console=ttynull. The rest is cheetah's line, unchanged [I], plus the
```

### `packages/omamobile-device-husky/device.conf:50`

Tags: `DEVICE_CONFIG`

```text
# 0x40206/0x10000 (androidboot.dtbo_idx = 8 on Android 16 and 17).
DTBO_SOURCE=husky-m1-overlay.dts
DTBO_BOARD_ID=0x40206
DTBO_BOARD_REV=0x10000
# The live DT's uart0 alias is /uart@10870000 (samsung,exynos-uart); stock
# boots console=ttynull. The rest is cheetah's line, unchanged [I], plus the
# splash and Plymouth words from raven's line (no quiet: remove splash to
```

### `packages/omamobile-device-husky/device.conf:65`

Tags: `DTBO_BUILD`

```text

# --- Storage guard ---
# The same five slotted boot images as cheetah (fastboot getvar all).
BOOT_IMAGES="boot init_boot vendor_boot vendor_kernel_boot dtbo"
UFS_RW="boot_b init_boot_b vendor_boot_b vendor_kernel_boot_b dtbo_b userdata"

# --- Initramfs ---
```

## Limitations

- Text search identifies candidate build rules, not executed build commands.
- Shell variables and sourced helper scripts may determine the final paths.
- A Makefile match does not prove that the target was selected in a particular build.
- No device-tree compilation or overlay application is performed.

## Output files

- `kernel-dts-build-rule-hits.csv`
- `omamobile-dtb-dtbo-build-hits.csv`
- `kernel-dts-makefile-inventory.txt`
- `summary.json`
- `REPORT.md`
