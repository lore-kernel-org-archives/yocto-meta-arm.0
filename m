Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13082.1797435466557845925
 for <meta-arm@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 07:37:46 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=s4WFl+KS;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: jon.mason@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4F45B169C
	for <meta-arm@lists.yoctoproject.org>; Wed, 16 Dec 2026 07:37:43 -0800 (PST)
Received: from H24V3P4C17.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id CAA1C3F632
	for <meta-arm@lists.yoctoproject.org>; Wed, 16 Dec 2026 07:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797435466; bh=xwWa4onebpLuxkvJYCGx/JsHoAh7JbN/9o7wRjXhq5M=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=s4WFl+KSKSPBGYyQWVWgj04O4LsSTIgctZGeJ4aJIZjTbx/XSMWCfhV/cnVj3h1gn
	 bvPrpEwJtWUvTCyGLgNUhhWXD6DtiIk/lgnDabVIf5VG4EjxzIkmmwj8o0odLqlIa1
	 ejktTWPe+KQuSo5AG5N3teO9ZhYTIRBDFuTOqkyY=
From: Jon Mason <jon.mason@arm.com>
To: meta-arm@lists.yoctoproject.org
Subject: [PATCH 3/5] arm-bsp/rdn2: use latest SCP sources with downstream patches
Date: Wed, 16 Dec 2026 10:37:42 -0500
Message-ID: <20261216153744.7328-3-jon.mason@arm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216153744.7328-1-jon.mason@arm.com>
References: <20261216153744.7328-1-jon.mason@arm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arm.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arm@lists.yoctoproject.org>; Wed, 16 Dec 2026 15:37:51 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arm/message/7242
Content-Type: text/plain; charset="utf-8"

Previously, the RDN2 SCP recipe used the Arm refinfra fork of the
SCP sources. Switch to the upstream 2.16.0 recipe source. The fork
has 89 commits absent from this release; 28 touch RDN2 or shared
code and could warrant a port. Carry 14 patches for the current
RDN2 boot and device path.

The selected patches retain the I/O block driver, dynamic PCIe
discovery and setup, and CXL integration with CMN-700. They also
keep the HN SAM register programming order used by the model.
Apply shared driver patches before the RDN2 platform patches.

Signed-off-by: Jon Mason <jon.mason@arm.com>
---
 ...overse-rd-module-add-io-block-driver.patch | 546 ++++++++++++
 ..._integ_ctrl-define-apis-with-io_bloc.patch | 260 ++++++
 ...y-Add-support-to-do-device-discovery.patch | 535 +++++++++++
 ..._setup-enable-io-virtualisation-bloc.patch | 827 ++++++++++++++++++
 ...-add-support-to-pass-pcie-configurat.patch | 273 ++++++
 ..._setup-add-additional-params-in-conf.patch | 121 +++
 ..._setup-notification-for-pcie-initial.patch | 120 +++
 ...rse-rd-rdn2-add-pcie-mmap-sds-region.patch | 103 +++
 ...se-rd-rdn2-enable-dynamic-pcie-setup.patch | 704 +++++++++++++++
 .../0010-module-cxl-add-support-for-CXL.patch | 775 ++++++++++++++++
 ...nfiguring-CCG-for-mapping-Host-addre.patch | 451 ++++++++++
 ...ion-add-api-for-detecting-cxl-device.patch |  94 ++
 ...ation-Enable-CXL-support-only-in-RD-.patch | 136 +++
 ...ram-hnf-sam-end-addr-before-start-ad.patch |  37 +
 .../scp-firmware/scp-firmware-rdn2.inc        |  22 +-
 15 files changed, 5000 insertions(+), 4 deletions(-)
 create mode 100644 meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0001=
-neoverse-rd-module-add-io-block-driver.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0002=
-neoverse-rd-pcie_integ_ctrl-define-apis-with-io_bloc.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0003=
-pcie_discovery-Add-support-to-do-device-discovery.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0004=
-neoverse-rd-pcie_setup-enable-io-virtualisation-bloc.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0005=
-neoverse-rd-rdv3-add-support-to-pass-pcie-configurat.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0006=
-neoverse-rd-pcie_setup-add-additional-params-in-conf.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0007=
-neoverse-rd-pcie_setup-notification-for-pcie-initial.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0008=
-neoverse-rd-rdn2-add-pcie-mmap-sds-region.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0009=
-neoverse-rd-rdn2-enable-dynamic-pcie-setup.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0010=
-module-cxl-add-support-for-CXL.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0011=
-module-cmn700-configuring-CCG-for-mapping-Host-addre.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0012=
-pcie_enumeration-add-api-for-detecting-cxl-device.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0013=
-Temp-pcie_enumeration-Enable-CXL-support-only-in-RD-.patch
 create mode 100644 meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0014=
-TEMP-cmn700-program-hnf-sam-end-addr-before-start-ad.patch

diff --git a/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0001-neover=
se-rd-module-add-io-block-driver.patch b/meta-arm-bsp/recipes-bsp/scp-fir=
mware/files/rdn2/0001-neoverse-rd-module-add-io-block-driver.patch
new file mode 100644
index 000000000000..b2b227221952
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0001-neoverse-rd-m=
odule-add-io-block-driver.patch
@@ -0,0 +1,546 @@
+From af7eb4044ad61b8b5daadc21677952d8d5174562 Mon Sep 17 00:00:00 2001
+From: Nishant Sharma <nishant.sharma@arm.com>
+Date: Fri, 5 Jan 2024 08:16:33 +0000
+Subject: [PATCH] neoverse-rd/module: add io block driver
+
+This driver acts as an abstraction layer between common IO Block
+programming logic and driver of the underlying hardware. On RD Platfomrs=
,
+IO Block contains NI-Tower, TCU, PCIe and Non PCIe blocks. The NOC S3
+is configurable network interconnect unit and connects rest of the block=
s
+to the CMN. This driver defines IO Block layout for RD platforms.
+The layout info is passed through the mapping config info and is used by
+the module to program a region in NoC.
+
+Enable the support to add static memory mappings in NoC and export APIs
+for runtime configuration.
+
+Signed-off-by: Nishant Sharma <nishant.sharma@arm.com>
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/referen=
ce-design/platsw/scp-firmware/-/commit/118ddda42ce8344a2186e0eb93f61392bb=
0a5bd8]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ .../module/io_block/CMakeLists.txt            |  17 +
+ .../neoverse-rd/module/io_block/Module.cmake  |  10 +
+ .../module/io_block/include/mod_io_block.h    |  97 +++++
+ .../module/io_block/src/mod_io_block.c        | 367 ++++++++++++++++++
+ 4 files changed, 491 insertions(+)
+ create mode 100644 product/neoverse-rd/module/io_block/CMakeLists.txt
+ create mode 100644 product/neoverse-rd/module/io_block/Module.cmake
+ create mode 100644 product/neoverse-rd/module/io_block/include/mod_io_b=
lock.h
+ create mode 100644 product/neoverse-rd/module/io_block/src/mod_io_block=
.c
+
+diff --git a/product/neoverse-rd/module/io_block/CMakeLists.txt b/produc=
t/neoverse-rd/module/io_block/CMakeLists.txt
+new file mode 100644
+index 000000000000..808b27db0ec9
+--- /dev/null
++++ b/product/neoverse-rd/module/io_block/CMakeLists.txt
+@@ -0,0 +1,17 @@
++#
++# Arm SCP/MCP Software
++# Copyright (c) 2024, Arm Limited and Contributors. All rights reserved=
.
++#
++# SPDX-License-Identifier: BSD-3-Clause
++#
++add_library(${SCP_MODULE_TARGET} SCP_MODULE)
++
++target_include_directories(${SCP_MODULE_TARGET}
++    PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/include"
++    PUBLIC "${CMAKE_SOURCE_DIR}/product/neoverse-rd/interface/io_block/=
"
++    PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/src")
++
++target_sources(${SCP_MODULE_TARGET}
++    PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/src/mod_io_block.c")
++
++target_link_libraries(${SCP_MODULE_TARGET} PRIVATE module-noc-s3 module=
-atu)
+diff --git a/product/neoverse-rd/module/io_block/Module.cmake b/product/=
neoverse-rd/module/io_block/Module.cmake
+new file mode 100644
+index 000000000000..18e14f8900cd
+--- /dev/null
++++ b/product/neoverse-rd/module/io_block/Module.cmake
+@@ -0,0 +1,10 @@
++#
++# Arm SCP/MCP Software
++# Copyright (c) 2024, Arm Limited and Contributors. All rights reserved=
.
++#
++# SPDX-License-Identifier: BSD-3-Clause
++#
++
++set(SCP_MODULE "io-block")
++
++set(SCP_MODULE_TARGET "module-io-block")
+diff --git a/product/neoverse-rd/module/io_block/include/mod_io_block.h =
b/product/neoverse-rd/module/io_block/include/mod_io_block.h
+new file mode 100644
+index 000000000000..4f964aaeda17
+--- /dev/null
++++ b/product/neoverse-rd/module/io_block/include/mod_io_block.h
+@@ -0,0 +1,97 @@
++/*
++ * Arm SCP/MCP Software
++ * Copyright (c) 2024, Arm Limited and Contributors. All rights reserve=
d.
++ *
++ * SPDX-License-Identifier: BSD-3-Clause
++ *
++ * Description:
++ *     IO Block driver module to define IO block configuration..
++ */
++
++#ifndef MOD_IO_BLOCK_H
++#define MOD_IO_BLOCK_H
++
++#include <interface_io_block.h>
++
++#include <fwk_id.h>
++
++#include <stddef.h>
++#include <stdint.h>
++
++/*!
++ * \addtogroup GroupModules Modules
++ * \{
++ */
++
++/*!
++ * \ingroup GroupModules Modules
++ * \defgroup GroupModuleIOBlock IO Block
++ *
++ * \brief IO Block module.
++ *
++ * \details This module implements IO Block layout for the platform.
++ * \{
++ */
++
++/*!
++ * \brief Module API indices
++ */
++enum mod_io_block_api_idx {
++    /*! Interface to configure a region in the target IO block */
++    MOD_IO_BLOCK_API_IDX_MAP_REGION,
++    /*! Total API count */
++    MOD_IO_BLOCK_API_IDX_MAX,
++};
++
++/*!
++ * \brief Info of each IO block and regions to be programmed in it.
++ */
++struct mod_io_block_element_config {
++    /*! Number of mapping for the IO Block */
++    uint32_t region_mem_maps_count;
++    /*! List of the mapping to be done for the IO Block */
++    struct interface_io_block_setup_mmap *region_mem_maps;
++};
++
++/*!
++ * \brief Used for capturing notification ID and source ID of the platf=
orm
++ *        module.
++ */
++struct mod_io_block_platform_notification {
++    /*! Identifier of the notification id */
++    const fwk_id_t notification_id;
++    /*! Identifier of the module sending the notification */
++    const fwk_id_t source_id;
++};
++
++/*!
++ * \brief IO Block module configuration data
++ */
++struct mod_io_block_config {
++    /*! NCI module ID */
++    fwk_id_t nci_id;
++    /*! NCI module address mapping API ID */
++    fwk_id_t nci_api_id;
++    /*! ATU module ID */
++    fwk_id_t atu_id;
++    /*! ATU module address mapping API ID */
++    fwk_id_t atu_api_id;
++    /*! Platform notification and source ID */
++    struct mod_io_block_platform_notification plat_notification;
++    /*!
++     * Logical address used to map 64 bit IO Block register address to =
a 32 bit
++     * window
++     */
++    uintptr_t logical_region_base;
++    /*! size of the region */
++    size_t logical_region_size;
++};
++
++/*!
++ * \}
++ */
++
++/*!
++ * \}
++ */
++#endif /* MOD_IO_BLOCK_H */
+diff --git a/product/neoverse-rd/module/io_block/src/mod_io_block.c b/pr=
oduct/neoverse-rd/module/io_block/src/mod_io_block.c
+new file mode 100644
+index 000000000000..273155066587
+--- /dev/null
++++ b/product/neoverse-rd/module/io_block/src/mod_io_block.c
+@@ -0,0 +1,367 @@
++/*
++ * Arm SCP/MCP Software
++ * Copyright (c) 2024, Arm Limited and Contributors. All rights reserve=
d.
++ *
++ * SPDX-License-Identifier: BSD-3-Clause
++ *
++ * Description:
++ *     IO Block module.
++ */
++
++#include <mod_atu.h>
++#include <mod_io_block.h>
++#include <mod_noc_s3.h>
++
++#include <interface_io_block.h>
++
++#include <fwk_assert.h>
++#include <fwk_event.h>
++#include <fwk_id.h>
++#include <fwk_log.h>
++#include <fwk_mm.h>
++#include <fwk_module.h>
++#include <fwk_module_idx.h>
++#include <fwk_notification.h>
++#include <fwk_status.h>
++
++#define MOD_NAME "[IO_BLOCK] "
++
++/* Module Context */
++struct io_block_context {
++    /*! IO block module config. */
++    const struct mod_io_block_config *config;
++    /*! IO block element config. */
++    const struct mod_io_block_element_config **element_config;
++    /*! NCI driver map/unmap APIs. */
++    struct mod_noc_s3_memmap_api *nci_memmap_api;
++    /*! ATU map/unmap APIs. */
++    struct mod_atu_api *atu_api;
++};
++
++static struct io_block_context ctx;
++
++static int map_region_in_nci(
++    uint64_t base,
++    uint32_t target_id,
++    uint32_t source_id,
++    uint64_t address,
++    uint64_t size,
++    uint8_t *region_idx)
++{
++    struct mod_noc_s3_psam_region psam_regions =3D {
++        .target_id =3D target_id,
++        .base_address =3D address,
++        .size =3D size,
++    };
++    struct mod_noc_s3_comp_config comp_config =3D {
++        .type =3D MOD_NOC_S3_NODE_TYPE_ASNI,
++        .id =3D source_id,
++        .psam_regions =3D &psam_regions,
++        .psam_region_count =3D 1,
++    };
++    struct mod_noc_s3_dev dev =3D {
++        .periphbase =3D base,
++    };
++
++    return ctx.nci_memmap_api->map_region_in_psam(
++        &dev, &comp_config, region_idx);
++}
++
++static int unmap_region_in_nci(
++    uint64_t base,
++    uint32_t source_id,
++    uint8_t region_idx)
++{
++    struct mod_noc_s3_dev dev =3D {
++        .periphbase =3D ctx.config->logical_region_base,
++    };
++    struct mod_noc_s3_comp_config comp_config =3D {
++        .type =3D MOD_NOC_S3_NODE_TYPE_ASNI,
++        .source_id =3D source_id,
++    };
++
++    return ctx.nci_memmap_api->unmap_region_in_psam(
++        &dev, &comp_config, region_idx);
++}
++
++static int map_region(struct interface_io_block_setup_mmap *mmap)
++{
++    struct atu_region_map atu_map =3D {
++        .region_owner_id =3D FWK_ID_MODULE(FWK_MODULE_IDX_IO_BLOCK),
++        .attributes =3D ATU_ENCODE_ATTRIBUTES_ROOT_PAS,
++        .log_addr_base =3D ctx.config->logical_region_base,
++        .region_size =3D ctx.config->logical_region_size,
++    };
++    uint8_t region_idx;
++    size_t idx;
++    int status;
++
++    if (mmap =3D=3D NULL) {
++        return FWK_E_PARAM;
++    }
++    atu_map.phy_addr_base =3D mmap->io_block_address;
++
++    status =3D ctx.atu_api->add_region(
++        &atu_map, FWK_ID_ELEMENT(FWK_MODULE_IDX_ATU, 0), &region_idx);
++    if (status !=3D FWK_SUCCESS) {
++        return status;
++    }
++
++    for (idx =3D 0; idx < mmap->region_count; idx++) {
++        status =3D map_region_in_nci(
++            atu_map.log_addr_base,
++            mmap->carveout_info[idx].target_id,
++            mmap->source_id,
++            mmap->carveout_info[idx].base,
++            mmap->carveout_info[idx].size,
++            &mmap->carveout_info[idx].region_id);
++        if (status !=3D FWK_SUCCESS) {
++            return status;
++        }
++    }
++
++    status =3D ctx.atu_api->remove_region(
++        region_idx,
++        FWK_ID_ELEMENT(FWK_MODULE_IDX_ATU, 0),
++        atu_map.region_owner_id);
++
++    return status;
++}
++
++static int unmap_region(struct interface_io_block_setup_mmap *mmap)
++{
++    struct atu_region_map atu_map =3D {
++        .region_owner_id =3D FWK_ID_MODULE(FWK_MODULE_IDX_IO_BLOCK),
++        .attributes =3D ATU_ENCODE_ATTRIBUTES_ROOT_PAS,
++        .log_addr_base =3D ctx.config->logical_region_base,
++        .region_size =3D ctx.config->logical_region_size,
++    };
++    uint8_t region_idx;
++    size_t idx;
++    int status;
++
++    if (mmap =3D=3D NULL) {
++        return FWK_E_PARAM;
++    }
++    atu_map.phy_addr_base =3D mmap->io_block_address;
++
++    status =3D ctx.atu_api->add_region(
++        &atu_map, FWK_ID_ELEMENT(FWK_MODULE_IDX_ATU, 0), &region_idx);
++    if (status !=3D FWK_SUCCESS) {
++        return status;
++    }
++
++    for (idx =3D 0; idx < mmap->region_count; idx++) {
++        status =3D unmap_region_in_nci(
++            atu_map.log_addr_base,
++            mmap->source_id,
++            mmap->carveout_info[idx].region_id);
++        if (status !=3D FWK_SUCCESS) {
++            return status;
++        }
++    }
++
++    status =3D ctx.atu_api->remove_region(
++        region_idx,
++        FWK_ID_ELEMENT(FWK_MODULE_IDX_ATU, 0),
++        atu_map.region_owner_id);
++
++    return status;
++}
++
++static struct interface_io_block_memmap_api memmap_api =3D {
++    .map_region =3D map_region,
++    .unmap_region =3D unmap_region,
++};
++
++static int map_static_mappings(unsigned int element_idx)
++{
++    const struct mod_io_block_element_config *element_config;
++    struct atu_region_map atu_map;
++    struct interface_io_block_setup_mmap *mapping;
++    uint32_t mapping_idx;
++    uint32_t region_idx;
++    uint8_t atu_region_idx;
++    uint8_t nci_region_idx;
++    int status;
++
++    atu_map.region_owner_id =3D FWK_ID_MODULE(FWK_MODULE_IDX_IO_BLOCK);
++    atu_map.attributes =3D ATU_ENCODE_ATTRIBUTES_ROOT_PAS;
++    atu_map.log_addr_base =3D ctx.config->logical_region_base;
++    atu_map.region_size =3D ctx.config->logical_region_size;
++
++    element_config =3D ctx.element_config[element_idx];
++
++    for (mapping_idx =3D 0; mapping_idx < element_config->region_mem_ma=
ps_count;
++         mapping_idx++) {
++        atu_map.phy_addr_base =3D
++            element_config->region_mem_maps[mapping_idx].io_block_addre=
ss;
++
++        status =3D ctx.atu_api->add_region(
++            &atu_map, FWK_ID_ELEMENT(FWK_MODULE_IDX_ATU, 0), &atu_regio=
n_idx);
++        if (status !=3D FWK_SUCCESS) {
++            return status;
++        }
++
++        mapping =3D &element_config->region_mem_maps[mapping_idx];
++        for (region_idx =3D 0; region_idx < mapping->region_count; regi=
on_idx++) {
++            status =3D map_region_in_nci(
++                atu_map.log_addr_base,
++                mapping->carveout_info[region_idx].target_id,
++                mapping->source_id,
++                mapping->carveout_info[region_idx].base,
++                mapping->carveout_info[region_idx].size,
++                &nci_region_idx);
++            if (status !=3D FWK_SUCCESS) {
++                return status;
++            }
++        }
++
++        status =3D ctx.atu_api->remove_region(
++            atu_region_idx,
++            FWK_ID_ELEMENT(FWK_MODULE_IDX_ATU, 0),
++            atu_map.region_owner_id);
++        if (status !=3D FWK_SUCCESS) {
++            return status;
++        }
++    }
++
++    return FWK_SUCCESS;
++}
++
++/*
++ * Framework Handlers.
++ */
++static int mod_io_block_init(
++    fwk_id_t module_id,
++    unsigned int element_count,
++    const void *config)
++{
++    if (element_count =3D=3D 0) {
++        return FWK_SUCCESS;
++    }
++
++    ctx.element_config =3D fwk_mm_calloc(
++        element_count, sizeof(struct mod_io_block_element_config));
++
++    ctx.config =3D config;
++    return FWK_SUCCESS;
++}
++
++static int mod_io_block_element_init(
++    fwk_id_t element_id,
++    unsigned int unused,
++    const void *data)
++{
++    const struct mod_io_block_element_config *element_config;
++
++    element_config =3D (struct mod_io_block_element_config *)data;
++    if ((element_config->region_mem_maps_count =3D=3D 0) ||
++        (element_config->region_mem_maps =3D=3D NULL)) {
++        fwk_unexpected();
++        return FWK_E_DATA;
++    }
++
++    ctx.element_config[fwk_id_get_element_idx(element_id)] =3D element_=
config;
++
++    return FWK_SUCCESS;
++}
++
++static int mod_io_block_bind(fwk_id_t id, unsigned int round)
++{
++    int status;
++
++    status =3D fwk_module_bind(
++        ctx.config->atu_id, ctx.config->atu_api_id, &ctx.atu_api);
++    if (status !=3D FWK_SUCCESS) {
++        return status;
++    }
++
++    return fwk_module_bind(
++        ctx.config->nci_id, ctx.config->nci_api_id, &ctx.nci_memmap_api=
);
++}
++
++static int mod_io_block_start(fwk_id_t id)
++{
++    /* Nothing to be done for module start call */
++    if (fwk_id_get_type(id) =3D=3D FWK_ID_TYPE_MODULE) {
++        return FWK_SUCCESS;
++    }
++
++    if (fwk_id_type_is_valid(ctx.config->plat_notification.source_id)) =
{
++        /*
++         * Bind to the platform notification that is needed to start mo=
dule
++         * configuration.
++         */
++        return fwk_notification_subscribe(
++            ctx.config->plat_notification.notification_id,
++            ctx.config->plat_notification.source_id,
++            id);
++    }
++
++    return map_static_mappings(fwk_id_get_element_idx(id));
++}
++
++static int mod_io_block_process_bind_request(
++    fwk_id_t requester_id,
++    fwk_id_t id,
++    fwk_id_t api_id,
++    const void **api)
++{
++    int status;
++    enum mod_io_block_api_idx api_idx;
++
++    status =3D FWK_SUCCESS;
++    api_idx =3D (enum mod_io_block_api_idx)fwk_id_get_api_idx(api_id);
++
++    switch (api_idx) {
++    case MOD_IO_BLOCK_API_IDX_MAP_REGION:
++        *api =3D &memmap_api;
++        break;
++    default:
++        status =3D FWK_E_PARAM;
++        break;
++    };
++
++    return status;
++}
++
++static int mod_io_block_process_notification(
++    const struct fwk_event *event,
++    struct fwk_event *resp_event)
++{
++    unsigned int element_idx;
++    int status;
++
++    if (fwk_id_is_type(event->target_id, FWK_ID_TYPE_MODULE)) {
++        return FWK_E_PARAM;
++    }
++
++    if (fwk_id_is_equal(
++            event->id, ctx.config->plat_notification.notification_id)) =
{
++        status =3D fwk_notification_unsubscribe(
++            event->id, event->source_id, event->target_id);
++        if (status !=3D FWK_SUCCESS) {
++            return status;
++        }
++
++        element_idx =3D fwk_id_get_element_idx(event->target_id);
++        status =3D map_static_mappings(element_idx);
++        if (status !=3D FWK_SUCCESS) {
++            return status;
++        }
++    }
++
++    return FWK_SUCCESS;
++}
++
++const struct fwk_module module_io_block =3D {
++    .type =3D FWK_MODULE_TYPE_HAL,
++    .init =3D mod_io_block_init,
++    .api_count =3D MOD_IO_BLOCK_API_IDX_MAX,
++    .element_init =3D mod_io_block_element_init,
++    .bind =3D mod_io_block_bind,
++    .start =3D mod_io_block_start,
++    .process_bind_request =3D mod_io_block_process_bind_request,
++    .process_notification =3D mod_io_block_process_notification,
++};
diff --git a/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0002-neover=
se-rd-pcie_integ_ctrl-define-apis-with-io_bloc.patch b/meta-arm-bsp/recip=
es-bsp/scp-firmware/files/rdn2/0002-neoverse-rd-pcie_integ_ctrl-define-ap=
is-with-io_bloc.patch
new file mode 100644
index 000000000000..8dd8edb4076a
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0002-neoverse-rd-p=
cie_integ_ctrl-define-apis-with-io_bloc.patch
@@ -0,0 +1,260 @@
+From c09e1ccd56ae14ba27f3abf1c09d20500f4ef83e Mon Sep 17 00:00:00 2001
+From: Nishant Sharma <nishant.sharma@arm.com>
+Date: Wed, 29 Nov 2023 16:37:14 +0000
+Subject: [PATCH] neoverse-rd/pcie_integ_ctrl: define apis with io_block
+ interface
+
+Use IO Block interface to define APIs used to configure the block during
+runtime. These APIs will be consumed by the generic PCIe setup module to
+discover the PCIe topology and allocate carveouts from ECAM, MMIOL and
+MMIOH regions.
+
+Signed-off-by: Nishant Sharma <nishant.sharma@arm.com>
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/referen=
ce-design/platsw/scp-firmware/-/commit/952910fba40f6ea03c6af183c1ff8767d3=
7a8d7f]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ .../module/pcie_integ_ctrl/CMakeLists.txt     |   8 +-
+ .../include/mod_pcie_integ_ctrl.h             |  25 +++-
+ .../pcie_integ_ctrl/src/mod_pcie_integ_ctrl.c | 137 +++++++++++++++++-
+ 3 files changed, 164 insertions(+), 6 deletions(-)
+
+diff --git a/product/neoverse-rd/rdn2/module/pcie_integ_ctrl/CMakeLists.=
txt b/product/neoverse-rd/rdn2/module/pcie_integ_ctrl/CMakeLists.txt
+index 367b456da394..11674bcc1d58 100644
+--- a/product/neoverse-rd/rdn2/module/pcie_integ_ctrl/CMakeLists.txt
++++ b/product/neoverse-rd/rdn2/module/pcie_integ_ctrl/CMakeLists.txt
+@@ -1,15 +1,15 @@
+ #
+ # Arm SCP/MCP Software
+-# Copyright (c) 2021, Arm Limited and Contributors. All rights reserved=
.
++# Copyright (c) 2021-2024, Arm Limited and Contributors. All rights res=
erved.
+ #
+ # SPDX-License-Identifier: BSD-3-Clause
+ #
+=20
+ add_library(${SCP_MODULE_TARGET} SCP_MODULE)
+=20
+-target_include_directories(
+-    ${SCP_MODULE_TARGET}
+-    PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/include")
++target_include_directories(${SCP_MODULE_TARGET}
++    PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/include"
++    PUBLIC "${CMAKE_SOURCE_DIR}/product/neoverse-rd/interface/io_block/=
")
+=20
+ target_sources(
+     ${SCP_MODULE_TARGET}
+diff --git a/product/neoverse-rd/rdn2/module/pcie_integ_ctrl/include/mod=
_pcie_integ_ctrl.h b/product/neoverse-rd/rdn2/module/pcie_integ_ctrl/incl=
ude/mod_pcie_integ_ctrl.h
+index 73aaa7207c0a..149e18b58867 100644
+--- a/product/neoverse-rd/rdn2/module/pcie_integ_ctrl/include/mod_pcie_i=
nteg_ctrl.h
++++ b/product/neoverse-rd/rdn2/module/pcie_integ_ctrl/include/mod_pcie_i=
nteg_ctrl.h
+@@ -1,6 +1,6 @@
+ /*
+  * Arm SCP/MCP Software
+- * Copyright (c) 2021, Arm Limited and Contributors. All rights reserve=
d.
++ * Copyright (c) 2021-2024, Arm Limited and Contributors. All rights re=
served.
+  *
+  * SPDX-License-Identifier: BSD-3-Clause
+  *
+@@ -33,6 +33,29 @@
+  * \{
+  */
+=20
++/*!
++ * \brief Module API indices
++ */
++enum mod_pcie_integ_ctrl_api_idx {
++    /*! Interface to configure a region in the target IO block */
++    MOD_PCIE_INTEG_CTRL_API_IDX_MAP_REGION,
++    /*! Total API count */
++    MOD_PCIE_INTEG_CTRL_API_IDX_MAX,
++};
++
++enum mod_pcie_integ_ctrl_target_node_id {
++    /*! RC Node type X4_0 */
++    MOD_PCIE_INTEG_CTRL_NODE_X4_0,
++    /*! RC Node type X4_1 */
++    MOD_PCIE_INTEG_CTRL_NODE_X4_1,
++    /*! RC Node type X8 */
++    MOD_PCIE_INTEG_CTRL_NODE_X8,
++    /*! RC Node type X16 */
++    MOD_PCIE_INTEG_CTRL_NODE_X16,
++    /*! Maximum numbers of node present on the block */
++    MOD_PCIE_INTEG_CTRL_NODE_MAX
++};
++
+ /*!
+  * \brief ECAM1, 32-bit and 64-bit MMIO space start and end address
+  */
+diff --git a/product/neoverse-rd/rdn2/module/pcie_integ_ctrl/src/mod_pci=
e_integ_ctrl.c b/product/neoverse-rd/rdn2/module/pcie_integ_ctrl/src/mod_=
pcie_integ_ctrl.c
+index 0f69029d97c2..8517a20a8534 100644
+--- a/product/neoverse-rd/rdn2/module/pcie_integ_ctrl/src/mod_pcie_integ=
_ctrl.c
++++ b/product/neoverse-rd/rdn2/module/pcie_integ_ctrl/src/mod_pcie_integ=
_ctrl.c
+@@ -1,6 +1,6 @@
+ /*
+  * Arm SCP/MCP Software
+- * Copyright (c) 2021-2023, Arm Limited and Contributors. All rights re=
served.
++ * Copyright (c) 2021-2024, Arm Limited and Contributors. All rights re=
served.
+  *
+  * SPDX-License-Identifier: BSD-3-Clause
+  *
+@@ -14,6 +14,8 @@
+ #include <mod_clock.h>
+ #include <mod_pcie_integ_ctrl.h>
+=20
++#include <interface_io_block.h>
++
+ #include <fwk_assert.h>
+ #include <fwk_event.h>
+ #include <fwk_id.h>
+@@ -166,6 +168,8 @@ static int pcie_integ_ctrl_start(fwk_id_t id)
+     config =3D ctx->config;
+=20
+     if (fwk_id_is_equal(config->clock_id, FWK_ID_NONE)) {
++        /* Configure the PCIe integration config registers */
++        configure_pcie_ecam_mmio_space(fwk_id_get_element_idx(id), conf=
ig);
+         return FWK_SUCCESS;
+     }
+=20
+@@ -210,11 +214,142 @@ static int pcie_integ_ctrl_process_notification(
+     return FWK_SUCCESS;
+ }
+=20
++static struct pcie_ctrl_reg_set *get_register_set(
++    uintptr_t block_address,
++    enum mod_pcie_integ_ctrl_target_node_id node_id)
++{
++    struct pcie_ctrl_reg *pcie_integ_ctrl_reg;
++    struct pcie_ctrl_reg_set *reg;
++
++    pcie_integ_ctrl_reg =3D (struct pcie_ctrl_reg *)(uintptr_t)(block_a=
ddress);
++    switch (node_id) {
++    case MOD_PCIE_INTEG_CTRL_NODE_X4_0:
++        reg =3D &pcie_integ_ctrl_reg->pcie_ctrl_x4_0;
++        break;
++    case MOD_PCIE_INTEG_CTRL_NODE_X4_1:
++        reg =3D &pcie_integ_ctrl_reg->pcie_ctrl_x4_1;
++        break;
++    case MOD_PCIE_INTEG_CTRL_NODE_X8:
++        reg =3D &pcie_integ_ctrl_reg->pcie_ctrl_x8;
++        break;
++    case MOD_PCIE_INTEG_CTRL_NODE_X16:
++        reg =3D &pcie_integ_ctrl_reg->pcie_ctrl_x16;
++        break;
++    default:
++        FWK_LOG_ERR("Invalid Target Node ID: %d", node_id);
++        fwk_unexpected();
++        reg =3D NULL;
++        break;
++    };
++
++    return reg;
++}
++
++static void program_node(
++    struct pcie_ctrl_reg_set *reg,
++    enum interface_io_block_carveout_type carveout_type,
++    uint64_t start,
++    uint64_t end,
++    bool allow_ns_access)
++{
++    switch (carveout_type) {
++    case INTERFACE_IO_BLOCK_CARVEOUT_TYPE_ECAM:
++        reg->ECAM1_START_ADDR =3D
++            PCIE_INTEG_CTRL_REG_START_ADDR_EN(start, allow_ns_access);
++        reg->ECAM1_END_ADDR =3D PCIE_INTEG_CTRL_REG_END_ADDR(end);
++        break;
++    case INTERFACE_IO_BLOCK_CARVEOUT_TYPE_MMIOL:
++        reg->MMIOL_START_ADDR =3D
++            PCIE_INTEG_CTRL_REG_START_ADDR_EN(start, allow_ns_access);
++        reg->MMIOL_END_ADDR =3D PCIE_INTEG_CTRL_REG_END_ADDR(end);
++        break;
++    case INTERFACE_IO_BLOCK_CARVEOUT_TYPE_MMIOH:
++        reg->MMIOH_START_ADDR =3D
++            PCIE_INTEG_CTRL_REG_START_ADDR_EN(start, allow_ns_access);
++        reg->MMIOH_END_ADDR =3D PCIE_INTEG_CTRL_REG_END_ADDR(end);
++        break;
++    default:
++        FWK_LOG_ERR("Invalid Carveout type: %d", carveout_type);
++        fwk_unexpected();
++        break;
++    };
++}
++
++static int map_region(struct interface_io_block_setup_mmap *mmap)
++{
++    struct pcie_ctrl_reg_set *reg;
++    unsigned int idx;
++    uint64_t start;
++    uint64_t end;
++    bool allow_ns_access;
++
++    if (mmap =3D=3D NULL) {
++        return FWK_E_PARAM;
++    }
++
++    apremap_cmn_atrans_api->disable();
++
++    /* The register base for PCIe Integ ctrl is within 32 bit address r=
ange. */
++    for (idx =3D 0; idx < mmap->region_count; idx++) {
++        reg =3D get_register_set(
++            mmap->io_block_address, mmap->carveout_info[idx].target_id)=
;
++
++        start =3D mmap->carveout_info[idx].base;
++        end =3D
++            (mmap->carveout_info[idx].base + mmap->carveout_info[idx].s=
ize) - 1;
++        allow_ns_access =3D mmap->carveout_info[idx].access_type =3D=3D
++            INTERFACE_IO_BLOCK_ACCESS_TYPE_NS;
++        program_node(
++            reg,
++            mmap->carveout_info[idx].carveout_type,
++            start,
++            end,
++            allow_ns_access);
++    }
++
++    apremap_cmn_atrans_api->enable();
++
++    return FWK_SUCCESS;
++}
++
++/*
++ * There are no regions in PCIe Integ Ctrl. Mapping always map the same=
 region.
++ */
++int unmap_region(struct interface_io_block_setup_mmap *mmap)
++{
++    return FWK_SUCCESS;
++}
++
++static struct interface_io_block_memmap_api memmap_api =3D {
++    .map_region =3D map_region,
++    .unmap_region =3D unmap_region,
++};
++
++static int pcie_integ_ctrl_process_bind_request(
++    fwk_id_t requester_id,
++    fwk_id_t id,
++    fwk_id_t api_id,
++    const void **api)
++{
++    enum mod_pcie_integ_ctrl_api_idx api_idx;
++
++    api_idx =3D (enum mod_pcie_integ_ctrl_api_idx)fwk_id_get_api_idx(ap=
i_id);
++    if (api_idx !=3D MOD_PCIE_INTEG_CTRL_API_IDX_MAP_REGION) {
++        return FWK_E_PARAM;
++    }
++
++    *api =3D &memmap_api;
++
++    return FWK_SUCCESS;
++}
++
+ const struct fwk_module module_pcie_integ_ctrl =3D {
+     .type =3D FWK_MODULE_TYPE_DRIVER,
+     .init =3D pcie_integ_ctrl_init,
++    .api_count =3D MOD_PCIE_INTEG_CTRL_API_IDX_MAX,
+     .element_init =3D pcie_integ_ctrl_element_init,
+     .bind =3D pcie_integ_ctrl_bind,
+     .start =3D pcie_integ_ctrl_start,
++    .process_bind_request =3D pcie_integ_ctrl_process_bind_request,
+     .process_notification =3D pcie_integ_ctrl_process_notification,
+ };
diff --git a/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0003-pcie_d=
iscovery-Add-support-to-do-device-discovery.patch b/meta-arm-bsp/recipes-=
bsp/scp-firmware/files/rdn2/0003-pcie_discovery-Add-support-to-do-device-=
discovery.patch
new file mode 100644
index 000000000000..2dce8c376dfc
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0003-pcie_discover=
y-Add-support-to-do-device-discovery.patch
@@ -0,0 +1,535 @@
+From cd94abfb0872ab90b89a32317aa69e33ea433f02 Mon Sep 17 00:00:00 2001
+From: Nishant Sharma <nishant.sharma@arm.com>
+Date: Thu, 9 Dec 2021 23:18:43 +0000
+Subject: [PATCH] pcie_discovery: Add support to do device discovery
+
+Currently, The ECAM and MMIO (L and H) regions available on platform
+are divided equally between all of root ports and their configuration
+values are hardcoded.
+
+This is the initial patch to enable dynamic calculation of PCIe ECAM
+and MMIO (L and H) regions and configuration of the same in CMN.
+This adds the support to enumerate and calculate the MMIO carveouts
+size requirement for all the devices present under a given root port.
+
+This can further reduce the number of devices that can be attached to
+the device tree and user may not be able to move the device from one
+RP to another RP.
+
+Signed-off-by: Nishant Sharma <nishant.sharma@arm.com>
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/referen=
ce-design/platsw/scp-firmware/-/commit/e5c99ba1211653387d76fa7137b7834a4d=
69c95d]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ module/pcie_discovery/CMakeLists.txt          |  16 +
+ module/pcie_discovery/Module.cmake            |   9 +
+ .../include/mod_pcie_discovery.h              | 112 ++++++
+ .../pcie_discovery/src/mod_pcie_discovery.c   | 341 ++++++++++++++++++
+ 4 files changed, 478 insertions(+)
+ create mode 100644 module/pcie_discovery/CMakeLists.txt
+ create mode 100644 module/pcie_discovery/Module.cmake
+ create mode 100644 module/pcie_discovery/include/mod_pcie_discovery.h
+ create mode 100644 module/pcie_discovery/src/mod_pcie_discovery.c
+
+diff --git a/module/pcie_discovery/CMakeLists.txt b/module/pcie_discover=
y/CMakeLists.txt
+new file mode 100644
+index 000000000000..b7ad3a93050d
+--- /dev/null
++++ b/module/pcie_discovery/CMakeLists.txt
+@@ -0,0 +1,16 @@
++#
++# Arm SCP/MCP Software
++# Copyright (c) 2024, Arm Limited and Contributors. All rights reserved=
.
++#
++# SPDX-License-Identifier: BSD-3-Clause
++#
++
++add_library(${SCP_MODULE_TARGET} SCP_MODULE)
++
++target_include_directories(
++    ${SCP_MODULE_TARGET}
++    PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/include")
++
++target_sources(
++    ${SCP_MODULE_TARGET}
++    PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/src/mod_pcie_discovery.c")
+diff --git a/module/pcie_discovery/Module.cmake b/module/pcie_discovery/=
Module.cmake
+new file mode 100644
+index 000000000000..e37e66bb20bf
+--- /dev/null
++++ b/module/pcie_discovery/Module.cmake
+@@ -0,0 +1,9 @@
++#
++# Arm SCP/MCP Software
++# Copyright (c) 2024, Arm Limited and Contributors. All rights reserved=
.
++#
++# SPDX-License-Identifier: BSD-3-Clause
++#
++
++set(SCP_MODULE "pcie_discovery")
++set(SCP_MODULE_TARGET "module-pcie_discovery")
+diff --git a/module/pcie_discovery/include/mod_pcie_discovery.h b/module=
/pcie_discovery/include/mod_pcie_discovery.h
+new file mode 100644
+index 000000000000..faf3987b0b5a
+--- /dev/null
++++ b/module/pcie_discovery/include/mod_pcie_discovery.h
+@@ -0,0 +1,112 @@
++/*
++ * Arm SCP/MCP Software
++ * Copyright (c) 2024, Arm Limited and Contributors. All rights reserve=
d.
++ *
++ * SPDX-License-Identifier: BSD-3-Clause
++ */
++
++#ifndef MOD_PCIE_DISCOVERY_H
++#define MOD_PCIE_DISCOVERY_H
++
++#include <fwk_macros.h>
++
++#include <stdbool.h>
++#include <stdint.h>
++
++/*!
++ * \brief Module API indices
++ */
++enum mod_pcie_discovery_api_idx {
++    /*!
++     * Interface to calculate ECAM, MMIOL and MMIOH resource size by do=
ing PCIe
++     * Bus Walk.
++     */
++    MOD_PCIE_DISCOVERY_API_IDX_CALCULATE_RESOURCES,
++    /*! Total API Count */
++    MOD_PCIE_DISCOVERY_API_IDX_MAP
++};
++
++/*!
++ * \brief APIs to perform memory read and write operations.
++ */
++struct pcie_discovery_rw_api {
++    /*!
++     * \brief Read a byte from the given memory address
++     *
++     * \param addr Memory address
++     *
++     * \return byte value read from the memory address
++     */
++    uint8_t (*read8)(uint64_t addr);
++
++    /*!
++     * \brief Write a byte to the given memory address
++     *
++     * \param addr Memory address.
++     * \param value Byte value to be written.
++     */
++    void (*write8)(uint64_t addr, uint8_t value);
++
++    /*!
++     * \brief Read a word from the given memory address
++     *
++     * \param addr Memory address
++     *
++     * \return word value read from the memory address
++     */
++    uint32_t (*read32)(uint64_t addr);
++
++    /*!
++     * \brief Write a word to the given memory address
++     *
++     * \param addr Memory address.
++     * \param value Word value to be written.
++     */
++    void (*write32)(uint64_t addr, uint32_t value);
++};
++
++/*!
++ * Datastructure to capture the size of memory required by all of the d=
evices
++ * present under the given host bridge.
++ */
++struct pcie_mmap_size {
++    /*! ECAM region size */
++    uint64_t ecam;
++
++    /*! 32-bit MMIO space start size */
++    uint64_t mmiol;
++
++    /*! 64-bit MMIO space size */
++    uint64_t mmioh;
++
++    /*! Range of bus numbers consumed by the Root port */
++    uint8_t bus;
++};
++
++struct mod_pcie_discovery_api {
++    /*!
++     * \brief Captures the size of memory required by the devices prese=
nt in the
++     *        tree.
++     *        This does a depth first search, identify the device and t=
hen
++     *        capture the memory required by the device in ECAM, MMIOL =
and MMIOH
++     *        regions.
++     *
++     * \param ecam_base_address Base address of RP's ECAM region
++     * \param mmap_size Placeholder for filling IO memory carveout size=
s
++     *                  required by all the endpoints under the given R=
P.
++     * \param primary_bus_number Starting bus number.
++     * \param rw_api Customised APIs use to do MMIO transactions in AP =
memory
++     *               region. NOTE: The default read/write
++     *               APIs are used this is NULL.
++     *
++     * \return FWK_E_PARAM If the ecam address and mmap_size are not va=
lid.
++     * \return FWK_SUCCESS On successful completion.
++     */
++    int (*calculate_resource)(
++        uint64_t ecam_base_address,
++        struct pcie_mmap_size *mmap_size,
++        uint8_t primary_bus_number,
++        struct pcie_discovery_rw_api *rw_api);
++};
++
++#endif /* MOD_PCIE_DISCOVERY_H */
+diff --git a/module/pcie_discovery/src/mod_pcie_discovery.c b/module/pci=
e_discovery/src/mod_pcie_discovery.c
+new file mode 100644
+index 000000000000..dda38ffdbd0f
+--- /dev/null
++++ b/module/pcie_discovery/src/mod_pcie_discovery.c
+@@ -0,0 +1,341 @@
++/*
++ * Arm SCP/MCP Software
++ * Copyright (c) 2024, Arm Limited and Contributors. All rights reserve=
d.
++ *
++ * SPDX-License-Identifier: BSD-3-Clause
++ */
++
++#include <mod_pcie_discovery.h>
++
++#include <fwk_assert.h>
++#include <fwk_attributes.h>
++#include <fwk_log.h>
++#include <fwk_macros.h>
++#include <fwk_module.h>
++
++#include <fmw_cmsis.h>
++
++#include <stdbool.h>
++#include <stddef.h>
++#include <stdint.h>
++
++/* PCIe configuration space offset definitions */
++#define PCIE_BAR_OFFSET 0x10
++
++#define PCIE_BAR_SIZE 0x4
++
++/*
++ * ECAM space per bus
++ * 32 devices * 8 functions * 4kB config space =3D 1MB
++ */
++#define MAX_ECAM_SPACE_PER_BUS (FWK_MIB)
++
++/*
++ * MAX ECAM space
++ * MAX ECAM space per bus * Max numbers of bus(256)
++ */
++#define MAX_ECAM_SPACE (256 * MAX_ECAM_SPACE_PER_BUS)
++
++/* PCIe configuration space offset definitions */
++#define PCIE_HEADER_TYPE_OFFSET         0xE
++#define PCIE_PRIMARY_BUS_NUM_OFFSET     0x18
++#define PCIE_SECONDARY_BUS_NUM_OFFSET   0x19
++#define PCIE_SUBORDINATE_BUS_NUM_OFFSET 0x1A
++
++#define PCIE_HEADER_TYPE_MASK     0x7F
++#define PCIE_HEADER_TYPE_ENDPOINT 0
++#define PCIE_HEADER_TYPE_BRIDGE   1
++
++/* BDF table offsets for PCIe & CCIX controllers */
++#define PCIE_BDF_TABLE_OFFSET 0
++
++/* PCIe standard definitions */
++#define PCIE_BUS_NUM_MAX         0xFF
++#define DEVICES_PER_BUS_MAX      32
++#define FUNCTIONS_PER_DEVICE_MAX 8
++#define BRIDGE_BAR_COUNT         2
++#define DEVICE_BAR_COUNT         6
++
++#define BDF_ADDR_SHIFT_BUS      20
++#define BDF_ADDR_SHIFT_DEVICE   15
++#define BDF_ADDR_SHIFT_FUNCTION 12
++
++#define PCIE_MEM_TYPE_MASK 0x06
++#define PCIE_MEM_TYPE_32   0x00 /* 32 bit address */
++#define PCIE_MEM_TYPE_64   0x04 /* 64 bit address */
++#define PCIE_MEM_MASK      ~(0xFULL)
++
++#define PCIE_GET_MMIO_SIZE64(BAR) (~(BAR & PCIE_MEM_MASK) + 1)
++#define PCIE_GET_MMIO_SIZE32(BAR) (~((uint32_t)(BAR & PCIE_MEM_MASK)) +=
 1)
++
++#define PCIE_BRIDGE_MEM_WINDOW_ALIGNMENT (1UL << 20)
++
++/* Default API to do 1 byte read */
++uint8_t read8(uint64_t addr)
++{
++    return *((volatile uint8_t *)(uint32_t)addr);
++}
++
++/* Default API to do 1 byte write */
++void write8(uint64_t addr, uint8_t value)
++{
++    *((volatile uint8_t *)(uint32_t)addr) =3D value;
++}
++
++/* Default API to do 4 byte read */
++uint32_t read32(uint64_t addr)
++{
++    return *((volatile uint32_t *)(uint32_t)addr);
++}
++
++/* Default API to do 4 byte write */
++void write32(uint64_t addr, uint32_t value)
++{
++    *((volatile uint32_t *)(uint32_t)addr) =3D value;
++}
++
++struct pcie_discovery_rw_api default_rw_api =3D {
++    .read8 =3D read8,
++    .write8 =3D write8,
++    .read32 =3D read32,
++    .write32 =3D write32,
++};
++
++/* The bridge expects the mmio window address to be 1M align */
++static void align_address_for_bridge_window(struct pcie_mmap_size *mmap=
_size)
++{
++    mmap_size->mmiol =3D
++        FWK_ALIGN_NEXT(mmap_size->mmiol, PCIE_BRIDGE_MEM_WINDOW_ALIGNME=
NT);
++    mmap_size->mmioh =3D
++        FWK_ALIGN_NEXT(mmap_size->mmioh, PCIE_BRIDGE_MEM_WINDOW_ALIGNME=
NT);
++}
++
++/* Program sequence to get the configuration size of a PCIe device */
++static void get_mmio_memory_size(
++    uint64_t ecam_addr,
++    struct pcie_mmap_size *mmap_size,
++    struct pcie_discovery_rw_api *rw_api,
++    uint8_t num_bar)
++{
++    uint8_t idx;
++    uint64_t pcie_bar_addr;
++    uint64_t mmio_size;
++
++    /*
++     * Write 0xFFFFFFFF to all the BARs sequentially to get the configu=
ration
++     * size.
++     */
++    pcie_bar_addr =3D ecam_addr + PCIE_BAR_OFFSET;
++    for (idx =3D 0; idx < num_bar; idx++) {
++        rw_api->write32(pcie_bar_addr, 0xFFFFFFFF);
++        pcie_bar_addr +=3D PCIE_BAR_SIZE;
++    }
++
++    /*
++     * This section treats IO and Memory address space as Memory addres=
s space.
++     */
++    pcie_bar_addr =3D ecam_addr + PCIE_BAR_OFFSET;
++    for (idx =3D 0; idx < num_bar; idx++) {
++        mmio_size =3D rw_api->read32(pcie_bar_addr);
++        if ((mmio_size !=3D 0) && (mmio_size !=3D 0xFFFFFFFF)) {
++            if ((mmio_size & PCIE_MEM_TYPE_MASK) =3D=3D PCIE_MEM_TYPE_6=
4) {
++                /*
++                 * Device supports 64 bit addressing. Increase the coun=
ter and
++                 * address and read the next 32 bits of 64 bit mmap siz=
e.
++                 */
++                idx++;
++                pcie_bar_addr +=3D PCIE_BAR_SIZE;
++                mmio_size |=3D ((uint64_t)(rw_api->read32(pcie_bar_addr=
))) << 32;
++                mmio_size =3D PCIE_GET_MMIO_SIZE64(mmio_size);
++                mmap_size->mmioh =3D FWK_ALIGN_NEXT(mmap_size->mmioh, m=
mio_size);
++                mmap_size->mmioh +=3D mmio_size;
++            } else {
++                /* Device supports 32 bit addressing. */
++                mmio_size =3D PCIE_GET_MMIO_SIZE32(mmio_size);
++                mmap_size->mmiol =3D FWK_ALIGN_NEXT(mmap_size->mmiol, m=
mio_size);
++                mmap_size->mmiol +=3D mmio_size;
++            }
++        }
++        pcie_bar_addr +=3D PCIE_BAR_SIZE;
++    }
++}
++
++/*
++ * Procedure to do PCIe bus walk. This will also calculate the total mm=
io region
++ * size required for each root port.
++ */
++static uint8_t pcie_bus_scan(
++    uint64_t ecam_addr,
++    uint8_t pri_bnum,
++    uint8_t sec_bnum,
++    struct pcie_mmap_size *mmap_size,
++    struct pcie_discovery_rw_api *rw_api)
++{
++    int dev_num;
++    int fn_num;
++    uint8_t bar_count;
++    uint8_t header_type;
++    uint8_t sub_bnum;
++    uint32_t df_addr;
++    uint32_t vid;
++    uint64_t config_addr;
++
++    sub_bnum =3D pri_bnum;
++    /* Loop over all devices on pri_bnum bus */
++    for (dev_num =3D 0; dev_num < DEVICES_PER_BUS_MAX; dev_num++) {
++        /* Loop over all functions on dev_num device */
++        for (fn_num =3D 0; fn_num < FUNCTIONS_PER_DEVICE_MAX; fn_num++)=
 {
++            df_addr =3D (dev_num << BDF_ADDR_SHIFT_DEVICE) |
++                (fn_num << BDF_ADDR_SHIFT_FUNCTION);
++            config_addr =3D ecam_addr + df_addr;
++
++            vid =3D rw_api->read32(config_addr);
++            /* If function 0 of any device has invalid VID break the lo=
op */
++            if ((vid & 0xFFFF) =3D=3D 0xFFFF) {
++                if (fn_num =3D=3D 0) {
++                    break;
++                } else {
++                    continue;
++                }
++            }
++
++            FWK_LOG_INFO(
++                "[PCIE]: Found device: %d:%d:%d\n", pri_bnum, dev_num, =
fn_num);
++
++            /*
++             * Read the header type to identify if the device
++             * is an endpoint or a PCI-PCI bridge.
++             */
++            header_type =3D rw_api->read8(config_addr + PCIE_HEADER_TYP=
E_OFFSET);
++            if ((header_type & PCIE_HEADER_TYPE_MASK) =3D=3D
++                PCIE_HEADER_TYPE_BRIDGE) {
++                /*
++                 * PCI-PCI bridge is identified. Set primary and second=
ary bus
++                 * numbers. Let subordinate bus number be max possible =
bus
++                 * number as we need to further identify devices downst=
ream.
++                 */
++                rw_api->write8(
++                    config_addr + PCIE_PRIMARY_BUS_NUM_OFFSET, pri_bnum=
);
++                rw_api->write8(
++                    config_addr + PCIE_SECONDARY_BUS_NUM_OFFSET, sec_bn=
um);
++                rw_api->write8(
++                    config_addr + PCIE_SUBORDINATE_BUS_NUM_OFFSET,
++                    PCIE_BUS_NUM_MAX);
++                /*
++                 * Recursively call the scan function with incremented
++                 * primary and secondary bus numbers.
++                 */
++                sub_bnum =3D pcie_bus_scan(
++                    ecam_addr + ((sec_bnum - pri_bnum) << BDF_ADDR_SHIF=
T_BUS),
++                    sec_bnum,
++                    sec_bnum + 1,
++                    mmap_size,
++                    rw_api);
++                /*
++                 * The recursive call has returned from an endpoint
++                 * identification so use the returned bus number as the
++                 * bridge's subordinate bus number.
++                 */
++                rw_api->write8(
++                    config_addr + PCIE_SUBORDINATE_BUS_NUM_OFFSET, sub_=
bnum);
++                sec_bnum =3D sub_bnum + 1;
++                bar_count =3D BRIDGE_BAR_COUNT;
++                /* Memory carveout under bridge should be 1 MB aligned.=
 */
++                align_address_for_bridge_window(mmap_size);
++            } else {
++                /*
++                 * Endpoint is identified. Proceed to other functions &
++                 * devices in this bus and return to previous recursive=
 call.
++                 */
++                sub_bnum =3D sec_bnum - 1;
++                bar_count =3D DEVICE_BAR_COUNT;
++            }
++            get_mmio_memory_size(config_addr, mmap_size, rw_api, bar_co=
unt);
++        }
++    }
++    /* Return the subordinate bus number to previous recursive call */
++    return sub_bnum;
++}
++
++static int calculate_resource(
++    uint64_t ecam_base_address,
++    struct pcie_mmap_size *mmap_size,
++    uint8_t primary_bus_number,
++    struct pcie_discovery_rw_api *rw_api)
++{
++    uint8_t pri_bnum;
++    uint8_t sec_bnum;
++    uint8_t sub_bnum;
++
++    if ((ecam_base_address =3D=3D 0) || (mmap_size =3D=3D NULL) ||
++        (primary_bus_number =3D=3D UINT8_MAX)) {
++        return FWK_E_PARAM;
++    }
++
++    if (rw_api =3D=3D NULL) {
++        if (ecam_base_address > UINT32_MAX) {
++            return FWK_E_PARAM;
++        }
++
++        rw_api =3D &default_rw_api;
++    }
++
++    pri_bnum =3D primary_bus_number;
++    sec_bnum =3D primary_bus_number + 1;
++
++    sub_bnum =3D
++        pcie_bus_scan(ecam_base_address, pri_bnum, sec_bnum, mmap_size,=
 rw_api);
++
++    mmap_size->bus =3D (sub_bnum - pri_bnum) + 1;
++    mmap_size->ecam =3D mmap_size->bus * MAX_ECAM_SPACE_PER_BUS;
++
++    /*
++     * Linux/EDK2 expects the mmiol size to be minumum size of
++     * (Number of bus * 1M)
++     */
++    mmap_size->mmiol =3D FWK_ALIGN_NEXT(
++        mmap_size->mmiol, mmap_size->bus * MAX_ECAM_SPACE_PER_BUS);
++
++    /* Align for host bridge */
++    align_address_for_bridge_window(mmap_size);
++
++    return FWK_SUCCESS;
++}
++
++static int pcie_discovery_init(
++    fwk_id_t module_id,
++    unsigned int unused,
++    const void *unused2)
++{
++    return FWK_SUCCESS;
++}
++
++static struct mod_pcie_discovery_api pcie_discovery_api =3D {
++    .calculate_resource =3D calculate_resource,
++};
++
++static int pcie_discovery_process_bind_request(
++    fwk_id_t requester_id,
++    fwk_id_t id,
++    fwk_id_t api_id,
++    const void **api)
++{
++    enum mod_pcie_discovery_api_idx api_idx;
++
++    api_idx =3D (enum mod_pcie_discovery_api_idx)fwk_id_get_api_idx(api=
_id);
++    if (api_idx !=3D MOD_PCIE_DISCOVERY_API_IDX_CALCULATE_RESOURCES) {
++        return FWK_E_PARAM;
++    }
++
++    *api =3D &pcie_discovery_api;
++    return FWK_SUCCESS;
++}
++
++const struct fwk_module module_pcie_discovery =3D {
++    .type =3D FWK_MODULE_TYPE_SERVICE,
++    .api_count =3D MOD_PCIE_DISCOVERY_API_IDX_MAP,
++    .init =3D pcie_discovery_init,
++    .process_bind_request =3D pcie_discovery_process_bind_request,
++};
++
++const struct fwk_module_config config_pcie_discovery =3D { 0 };
diff --git a/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0004-neover=
se-rd-pcie_setup-enable-io-virtualisation-bloc.patch b/meta-arm-bsp/recip=
es-bsp/scp-firmware/files/rdn2/0004-neoverse-rd-pcie_setup-enable-io-virt=
ualisation-bloc.patch
new file mode 100644
index 000000000000..04ff00b4927c
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0004-neoverse-rd-p=
cie_setup-enable-io-virtualisation-bloc.patch
@@ -0,0 +1,827 @@
+From 58ab8d60488f12ea851c84521c60d351d63a9485 Mon Sep 17 00:00:00 2001
+From: Nishant Sharma <nishant.sharma@arm.com>
+Date: Mon, 4 Dec 2023 11:44:17 +0000
+Subject: [PATCH] neoverse-rd/pcie_setup: enable io virtualisation block
+ programming
+
+The IO virtualisation block is made up of the SystemMemory Management
+Unit (SMMU), Tower NCI and Generic Interrupt Controller (GIC) IPs. It
+provides address translation support for IO devices.
+
+This driver enables the support to configure the block dynamically.
+The driver temporarily maps the entire memory carveout to a block and
+does PCIe buswalk. During PCIe buswalk, the pcie_enumeration module
+checks and cputures the resource requirement of each of the PCIe end
+point. The module then uses this data to calculate and allocate
+carveout regions for ECAM, MMIOL and MMIOH regions and program/update
+the same in NCI and CMN.
+
+Signed-off-by: Nishant Sharma <nishant.sharma@arm.com>
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/referen=
ce-design/platsw/scp-firmware/-/commit/8e0cf0dcfba7363f5648029c46c8d33d88=
a29c67]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ .../module/pcie_setup/CMakeLists.txt          |  19 +
+ .../module/pcie_setup/Module.cmake            |  10 +
+ .../pcie_setup/include/mod_pcie_setup.h       | 131 ++++
+ .../module/pcie_setup/src/mod_pcie_setup.c    | 610 ++++++++++++++++++
+ 4 files changed, 770 insertions(+)
+ create mode 100644 product/neoverse-rd/module/pcie_setup/CMakeLists.txt
+ create mode 100644 product/neoverse-rd/module/pcie_setup/Module.cmake
+ create mode 100644 product/neoverse-rd/module/pcie_setup/include/mod_pc=
ie_setup.h
+ create mode 100644 product/neoverse-rd/module/pcie_setup/src/mod_pcie_s=
etup.c
+
+diff --git a/product/neoverse-rd/module/pcie_setup/CMakeLists.txt b/prod=
uct/neoverse-rd/module/pcie_setup/CMakeLists.txt
+new file mode 100644
+index 000000000000..a284d205462d
+--- /dev/null
++++ b/product/neoverse-rd/module/pcie_setup/CMakeLists.txt
+@@ -0,0 +1,19 @@
++#
++# Arm SCP/MCP Software
++# Copyright (c) 2024, Arm Limited and Contributors. All rights reserved=
.
++#
++# SPDX-License-Identifier: BSD-3-Clause
++#
++add_library(${SCP_MODULE_TARGET} SCP_MODULE)
++
++target_include_directories(${SCP_MODULE_TARGET}
++    PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/include"
++    PUBLIC "${CMAKE_SOURCE_DIR}/interface/address_remapper/"
++    PUBLIC "${CMAKE_SOURCE_DIR}/interface/cmn"
++    PUBLIC "${CMAKE_SOURCE_DIR}/product/neoverse-rd/interface/io_block/=
")
++
++target_sources(${SCP_MODULE_TARGET}
++               PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/src/mod_pcie_setup.=
c")
++
++target_link_libraries(${SCP_MODULE_TARGET}
++    PRIVATE module-system-info module-pcie_discovery)
+diff --git a/product/neoverse-rd/module/pcie_setup/Module.cmake b/produc=
t/neoverse-rd/module/pcie_setup/Module.cmake
+new file mode 100644
+index 000000000000..c28f8e2b9e7a
+--- /dev/null
++++ b/product/neoverse-rd/module/pcie_setup/Module.cmake
+@@ -0,0 +1,10 @@
++#
++# Arm SCP/MCP Software
++# Copyright (c) 2024, Arm Limited and Contributors. All rights reserved=
.
++#
++# SPDX-License-Identifier: BSD-3-Clause
++#
++
++set(SCP_MODULE "pcie-setup")
++
++set(SCP_MODULE_TARGET "module-pcie-setup")
+diff --git a/product/neoverse-rd/module/pcie_setup/include/mod_pcie_setu=
p.h b/product/neoverse-rd/module/pcie_setup/include/mod_pcie_setup.h
+new file mode 100644
+index 000000000000..c387c442fced
+--- /dev/null
++++ b/product/neoverse-rd/module/pcie_setup/include/mod_pcie_setup.h
+@@ -0,0 +1,131 @@
++/*
++ * Arm SCP/MCP Software
++ * Copyright (c) 2024, Arm Limited and Contributors. All rights reserve=
d.
++ *
++ * SPDX-License-Identifier: BSD-3-Clause
++ *
++ * Description:
++ *     Module for configuring PCIe rootports and its memory map.
++ */
++
++#ifndef MOD_PCIE_SETUP_H
++#define MOD_PCIE_SETUP_H
++
++#include <fwk_id.h>
++#include <fwk_module_idx.h>
++
++#include <stdbool.h>
++#include <stddef.h>
++#include <stdint.h>
++
++/*!
++ * \brief Defines base address and size of carveout.
++ */
++
++struct mod_pcie_setup_carveout {
++    /*! Start of the carveout */
++    uint64_t start;
++    /*! Size of the carveout */
++    uint64_t size;
++};
++
++/*!
++ * \brief Defines regions for ECAM, MMIOL, MMIOH and Bus.
++ */
++struct mod_pcie_setup_mmap {
++    struct mod_pcie_setup_carveout ecam;
++    struct mod_pcie_setup_carveout mmiol;
++    struct mod_pcie_setup_carveout mmioh;
++    struct mod_pcie_setup_carveout bus;
++};
++
++/*!
++ * \brief configuration for a single end point and memory map for non i=
o macro.
++ */
++struct mod_pcie_setup_ep_config {
++    /*! Valid flag to indicate if the mapping is valid to program */
++    bool valid;
++    /*! Allow non-secure access
++     *
++     * By default only secure accesses are allowed. Set this to true to=
 allow
++     * non-secure access as well.
++     */
++    bool allow_ns_access;
++    /*! ID of the Root port node. */
++    uint8_t rp_node_id;
++};
++
++/*!
++ * \brief Configuration information used for programming IO virtualisat=
ion
++ *        block.
++ */
++struct mod_pcie_setup_config {
++    /*! NCI GVP base */
++    uint64_t reg_base;
++    /*! ID of the node in the CMN mesh configuration */
++    unsigned int cmn_node_id;
++    /*!* ID of the source node in NCI */
++    uint8_t nci_source_node_id;
++    /*!* ID of the Io Virtualization block. */
++    uint8_t block_id;
++    /*! End point config for RPs */
++    struct mod_pcie_setup_ep_config *ep_config;
++};
++
++/*!
++ * \brief Platform notification source and notification id
++ *
++ * \details On platforms that require platform configuration to access =
the SDS
++ *          memory regions, the platform notification can be subscribed=
. This is
++ *          optional for a platform and if provided as module configura=
tion
++ *          data, the configuration will be done only after this notifi=
cation is
++ *          processed.
++ */
++struct mod_pcie_setup_platform_notification {
++    /*! Identifier of the notification id */
++    const fwk_id_t notification_id;
++
++    /*! Identifier of the module sending the notification */
++    const fwk_id_t source_id;
++};
++
++/*!
++ * \brief Module configuration data used for per chip resource allocati=
on.
++ */
++struct mod_pcie_setup_resource_info {
++    /*! ID of concrete implementation of CMN interface. */
++    fwk_id_t cmn_id;
++    /*! ID of concrete implementation of IO Block interface. */
++    fwk_id_t io_block_id;
++    /*! ID of concrete implementation of Address Remapper. */
++    fwk_id_t address_remapper_id;
++    /*! ID of CMN map_io_region api. */
++    fwk_id_t cmn_api_id;
++    /*! ID of IO Block io_block_setup api. */
++    fwk_id_t io_block_api_id;
++    /*! ID of IO Block address remapper rw api. */
++    fwk_id_t address_remapper_api_id;
++    /*! Offset added to the address. */
++    uint64_t translation;
++    /*! Bank for allocating carveouts for ECAM, MMIOL and MMIOH. */
++    struct mod_pcie_setup_mmap mmap;
++    /*! Number of endpoints in each IO Block. */
++    uint8_t ep_count;
++    /*! Platform notification source and notification id */
++    struct mod_pcie_setup_platform_notification plat_notification;
++};
++
++/*!
++ * \brief Module configuration.
++ */
++struct mod_pcie_setup_module_config {
++    /*! Number of resource information configuration. One per chip. */
++    size_t resource_info_count;
++    /*!
++     * Resource configuration common for all the IO virtualsation block=
s in a
++     * chip.
++     */
++    struct mod_pcie_setup_resource_info *resource_info;
++};
++
++#endif /* MOD_PCIE_SETUP_H */
+diff --git a/product/neoverse-rd/module/pcie_setup/src/mod_pcie_setup.c =
b/product/neoverse-rd/module/pcie_setup/src/mod_pcie_setup.c
+new file mode 100644
+index 000000000000..e722119a0546
+--- /dev/null
++++ b/product/neoverse-rd/module/pcie_setup/src/mod_pcie_setup.c
+@@ -0,0 +1,610 @@
++/*
++ * Arm SCP/MCP Software
++ * Copyright (c) 2024, Arm Limited and Contributors. All rights reserve=
d.
++ *
++ * SPDX-License-Identifier: BSD-3-Clause
++ *
++ * Description:
++ *     Neoverse-RD PCIe Setup.
++ */
++
++#include <mod_pcie_discovery.h>
++#include <mod_pcie_setup.h>
++#include <mod_system_info.h>
++
++#include <interface_address_remapper.h>
++#include <interface_cmn.h>
++#include <interface_io_block.h>
++
++#include <fwk_assert.h>
++#include <fwk_event.h>
++#include <fwk_id.h>
++#include <fwk_log.h>
++#include <fwk_macros.h>
++#include <fwk_mm.h>
++#include <fwk_module.h>
++#include <fwk_module_idx.h>
++#include <fwk_notification.h>
++#include <fwk_status.h>
++
++#include <fmw_cmsis.h>
++
++#include <inttypes.h>
++#include <stdbool.h>
++#include <stdint.h>
++
++#define MOD_NAME "[PCIE_SETUP] "
++
++struct mod_pcie_setup_context {
++    /* Pointer to the element configuration pointers (table) */
++    struct mod_pcie_setup_config **config;
++
++    /* APIs required to do PCIe bus walk and resource discovery */
++    struct mod_pcie_discovery_api *pcie_discovery_api;
++
++    /* Pointer to the module config. */
++    const void *module_config;
++
++    /* Pointer to the chip specific module info. */
++    struct mod_pcie_setup_resource_info resource_info;
++
++    /* Pointer to system info APIs */
++    struct mod_system_info_get_info_api *system_info_api;
++
++    /* Pointer to system info configuration. */
++    const struct mod_system_info *system_info;
++
++    /* API to program PCIe memory region in GVP NCI. */
++    struct interface_io_block_memmap_api *io_block_memmap_api;
++
++    /* APIs to configure CMN moudle. */
++    struct interface_cmn_memmap_rnsam_api *cmn_memmap_rnsam_api;
++
++    /* AP remap Address read write APIs */
++    struct interface_address_remapper_rw_api *remapper_rw_api;
++};
++
++struct mod_pcie_setup_context pcie_setup_context;
++
++static void allocate_ecam_address(
++    struct mod_pcie_setup_mmap *mmap,
++    struct pcie_mmap_size *mmap_size)
++{
++    struct mod_pcie_setup_resource_info *res_info;
++
++    res_info =3D &pcie_setup_context.resource_info;
++
++    if (mmap_size->ecam !=3D 0) {
++        if (mmap_size->ecam > res_info->mmap.ecam.size) {
++            FWK_LOG_ERR(MOD_NAME "No memory left to allocate for ECAM")=
;
++            fwk_unexpected();
++        }
++        mmap->ecam.start =3D res_info->mmap.ecam.start;
++        mmap->ecam.size =3D mmap_size->ecam;
++        res_info->mmap.ecam.start +=3D mmap_size->ecam;
++        res_info->mmap.ecam.size -=3D mmap_size->ecam;
++    } else {
++        /*
++         * Reset the values to zero to prevent caller from using garbag=
e values.
++         */
++        mmap->ecam.start =3D 0;
++        mmap->ecam.size =3D 0;
++    }
++}
++
++static void allocate_mmiol_address(
++    struct mod_pcie_setup_mmap *mmap,
++    struct pcie_mmap_size *mmap_size)
++{
++    struct mod_pcie_setup_resource_info *res_info;
++
++    res_info =3D &pcie_setup_context.resource_info;
++
++    if (mmap_size->mmiol !=3D 0) {
++        if (mmap_size->mmiol > res_info->mmap.mmiol.size) {
++            FWK_LOG_ERR(MOD_NAME "No memory left to allocate for MMIOL"=
);
++            fwk_unexpected();
++        }
++        mmap->mmiol.start =3D res_info->mmap.mmiol.start;
++        mmap->mmiol.size =3D mmap_size->mmiol;
++        res_info->mmap.mmiol.start +=3D mmap_size->mmiol;
++        res_info->mmap.mmiol.size -=3D mmap_size->mmiol;
++    } else {
++        /*
++         * Reset the values to zero to prevent caller from using garbag=
e values.
++         */
++        mmap->mmiol.start =3D 0;
++        mmap->mmiol.size =3D 0;
++    }
++}
++
++static void allocate_mmioh_address(
++    struct mod_pcie_setup_mmap *mmap,
++    struct pcie_mmap_size *mmap_size)
++{
++    struct mod_pcie_setup_resource_info *res_info;
++
++    res_info =3D &pcie_setup_context.resource_info;
++
++    if (mmap_size->mmioh !=3D 0) {
++        if (mmap_size->mmioh > res_info->mmap.mmioh.size) {
++            FWK_LOG_ERR(MOD_NAME "No memory left to allocate for MMIOH"=
);
++            fwk_unexpected();
++        }
++        mmap->mmioh.start =3D res_info->mmap.mmioh.start;
++        mmap->mmioh.size =3D mmap_size->mmioh;
++        res_info->mmap.mmioh.start +=3D mmap_size->mmioh;
++        res_info->mmap.mmioh.size -=3D mmap_size->mmioh;
++    } else {
++        /*
++         * Reset the values to zero to prevent caller from using garbag=
e values.
++         */
++        mmap->mmioh.start =3D 0;
++        mmap->mmioh.size =3D 0;
++    }
++}
++
++static void allocate_bus(
++    struct mod_pcie_setup_mmap *mmap,
++    struct pcie_mmap_size *mmap_size)
++{
++    struct mod_pcie_setup_resource_info *res_info;
++
++    res_info =3D &pcie_setup_context.resource_info;
++
++    if (mmap_size->bus !=3D 0) {
++        if (mmap_size->bus > res_info->mmap.bus.size) {
++            FWK_LOG_ERR(MOD_NAME "No bus left to allocate");
++            fwk_unexpected();
++        }
++        mmap->bus.start =3D res_info->mmap.bus.start;
++        mmap->bus.size =3D mmap_size->bus;
++        res_info->mmap.bus.start +=3D mmap_size->bus;
++        res_info->mmap.bus.size -=3D mmap_size->bus;
++    } else {
++        /*
++         * Reset the values to zero to prevent caller from using garbag=
e values.
++         */
++        mmap->bus.start =3D 0;
++        mmap->bus.size =3D 0;
++    }
++}
++
++/*
++ * This takes in the size required for each of the region and then allo=
cates
++ * regions for them from platform provided configuration.
++ */
++static inline void get_address_range(
++    struct mod_pcie_setup_mmap *mmap,
++    struct pcie_mmap_size *mmap_size)
++{
++    allocate_ecam_address(mmap, mmap_size);
++    allocate_mmiol_address(mmap, mmap_size);
++    allocate_mmioh_address(mmap, mmap_size);
++    allocate_bus(mmap, mmap_size);
++}
++
++static int map_region_in_io_block(
++    enum interface_io_block_carveout_type carveout_type,
++    struct mod_pcie_setup_config *config,
++    uint64_t address,
++    uint64_t size,
++    uint8_t index,
++    uint8_t *region)
++{
++    struct interface_io_block_carveout_info carveout_info =3D {
++        .base =3D address,
++        .size =3D size,
++        .carveout_type =3D carveout_type,
++        .target_id =3D config->ep_config[index].rp_node_id
++    };
++    struct interface_io_block_setup_mmap mmap_info =3D {
++        .io_block_address =3D config->reg_base,
++        .carveout_info =3D &carveout_info,
++        .region_count =3D 1,
++        .source_id =3D config->nci_source_node_id,
++    };
++    int status;
++
++    status =3D pcie_setup_context.io_block_memmap_api->map_region(&mmap=
_info);
++    if (status =3D=3D FWK_SUCCESS) {
++        *region =3D carveout_info.region_id;
++    }
++
++    return status;
++}
++
++static int unmap_region_in_io_block(
++    struct mod_pcie_setup_config *config,
++    uint8_t region)
++{
++    struct interface_io_block_carveout_info carveout_info =3D {
++        .region_id =3D region,
++    };
++    struct interface_io_block_setup_mmap mmap_info =3D {
++        .io_block_address =3D config->reg_base,
++        .carveout_info =3D &carveout_info,
++        .region_count =3D 1,
++        .source_id =3D config->nci_source_node_id,
++    };
++    int status;
++
++    status =3D pcie_setup_context.io_block_memmap_api->unmap_region(&mm=
ap_info);
++
++    return status;
++}
++
++static int discover_and_configure_pcie_device(
++    struct mod_pcie_setup_config *config,
++    uint8_t index,
++    struct mod_pcie_setup_mmap *mmap)
++{
++    struct interface_address_remapper_rw_api *remapper_rw_api;
++    struct mod_pcie_discovery_api *pcie_discovery_api;
++    struct mod_pcie_setup_resource_info *res_info;
++    struct pcie_discovery_rw_api pcie_rw_api;
++    struct pcie_mmap_size mmap_size =3D { 0 };
++    uint8_t region;
++    int status;
++
++    res_info =3D &pcie_setup_context.resource_info;
++
++    status =3D map_region_in_io_block(
++        INTERFACE_IO_BLOCK_CARVEOUT_TYPE_ECAM,
++        config,
++        res_info->mmap.ecam.start,
++        res_info->mmap.ecam.size,
++        index,
++        &region);
++    if (status !=3D FWK_SUCCESS) {
++        FWK_LOG_ERR(MOD_NAME "NCI mapping failed");
++        return status;
++    }
++
++    remapper_rw_api =3D pcie_setup_context.remapper_rw_api;
++    pcie_rw_api.read8 =3D remapper_rw_api->read8;
++    pcie_rw_api.write8 =3D remapper_rw_api->write8;
++    pcie_rw_api.read32 =3D remapper_rw_api->read32;
++    pcie_rw_api.write32 =3D remapper_rw_api->write32;
++
++    pcie_discovery_api =3D pcie_setup_context.pcie_discovery_api;
++    pcie_discovery_api->calculate_resource(
++        res_info->mmap.ecam.start + res_info->translation,
++        &mmap_size,
++        res_info->mmap.bus.start,
++        &pcie_rw_api);
++    get_address_range(mmap, &mmap_size);
++
++    status =3D unmap_region_in_io_block(config, region);
++    if (status !=3D FWK_SUCCESS) {
++        return status;
++    }
++
++    if (mmap->ecam.size !=3D 0) {
++        status =3D map_region_in_io_block(
++            INTERFACE_IO_BLOCK_CARVEOUT_TYPE_ECAM,
++            config,
++            mmap->ecam.start,
++            mmap->ecam.size,
++            index,
++            &region);
++        if (status !=3D FWK_SUCCESS) {
++            FWK_LOG_ERR(MOD_NAME "ECAM Mapping in NCI failed");
++            return status;
++        }
++    }
++
++    if (mmap->mmiol.size !=3D 0) {
++        status =3D map_region_in_io_block(
++            INTERFACE_IO_BLOCK_CARVEOUT_TYPE_MMIOL,
++            config,
++            mmap->mmiol.start,
++            mmap->mmiol.size,
++            index,
++            &region);
++        if (status !=3D FWK_SUCCESS) {
++            FWK_LOG_ERR(MOD_NAME "MMIOL Mapping in NCI failed");
++            return status;
++        }
++    }
++
++    if (mmap->mmioh.size !=3D 0) {
++        status =3D map_region_in_io_block(
++            INTERFACE_IO_BLOCK_CARVEOUT_TYPE_MMIOH,
++            config,
++            mmap->mmioh.start,
++            mmap->mmioh.size,
++            index,
++            &region);
++        if (status !=3D FWK_SUCCESS) {
++            FWK_LOG_ERR(MOD_NAME "MMIOH Mapping in NCI failed");
++            return status;
++        }
++    }
++
++    return FWK_SUCCESS;
++}
++
++static int configure_pcie_endpoint(struct mod_pcie_setup_config *config=
)
++{
++    struct interface_cmn_memmap_rnsam_api *cmn_memmap_rnsam_api;
++    struct mod_pcie_setup_mmap ep_mmap;
++    struct mod_pcie_setup_resource_info *res_info;
++    uint64_t ecam_start;
++    uint64_t mmiol_start;
++    uint64_t mmioh_start;
++    size_t ecam_size;
++    size_t mmiol_size;
++    size_t mmioh_size;
++    uint8_t index;
++    int status;
++
++    res_info =3D &pcie_setup_context.resource_info;
++
++    ecam_start =3D res_info->mmap.ecam.start;
++    mmiol_start =3D res_info->mmap.mmiol.start;
++    mmioh_start =3D res_info->mmap.mmioh.start;
++    ecam_size =3D 0;
++    mmiol_size =3D 0;
++    mmioh_size =3D 0;
++
++    cmn_memmap_rnsam_api =3D pcie_setup_context.cmn_memmap_rnsam_api;
++    status =3D cmn_memmap_rnsam_api->map_io_region(
++        res_info->mmap.ecam.start,
++        res_info->mmap.ecam.size,
++        config->cmn_node_id);
++    if (status !=3D FWK_SUCCESS) {
++        return status;
++    }
++
++    for (index =3D 0; index < res_info->ep_count; index++) {
++        if (config->ep_config[index].valid) {
++            memset(&ep_mmap, 0, sizeof(ep_mmap));
++            status =3D
++                discover_and_configure_pcie_device(config, index, &ep_m=
map);
++            if (status !=3D FWK_SUCCESS) {
++                return status;
++            }
++            ecam_size +=3D ep_mmap.ecam.size;
++            mmiol_size +=3D ep_mmap.mmiol.size;
++            mmioh_size +=3D ep_mmap.mmioh.size;
++        }
++    }
++
++    if (ecam_size !=3D 0) {
++        status =3D cmn_memmap_rnsam_api->map_io_region(
++            ecam_start, ecam_size, config->cmn_node_id);
++        if (status !=3D FWK_SUCCESS) {
++            return status;
++        }
++    }
++
++    if (mmiol_size !=3D 0) {
++        status =3D cmn_memmap_rnsam_api->map_io_region(
++            mmiol_start, mmiol_size, config->cmn_node_id);
++        if (status !=3D FWK_SUCCESS) {
++            return status;
++        }
++    }
++
++    if (mmioh_size !=3D 0) {
++        status =3D cmn_memmap_rnsam_api->map_io_region(
++            mmioh_start, mmioh_size, config->cmn_node_id);
++        if (status !=3D FWK_SUCCESS) {
++            return status;
++        }
++    }
++
++    return FWK_SUCCESS;
++}
++
++static int configure_pcie_ecam_mmio_space(
++    struct mod_pcie_setup_config *config,
++    unsigned int element)
++{
++    int status =3D FWK_SUCCESS;
++
++    FWK_LOG_INFO(MOD_NAME "Configuring PCIe: %d", element);
++    status =3D configure_pcie_endpoint(config);
++
++    return status;
++}
++
++/* Framework APIs. */
++static int mod_pcie_setup_init(
++    fwk_id_t module_id,
++    unsigned int block_count,
++    const void *data)
++{
++    const struct mod_pcie_setup_module_config *module_config;
++
++    if (block_count =3D=3D 0) {
++        /* There must be at least one pcie setup config data */
++        fwk_unexpected();
++        return FWK_E_PARAM;
++    }
++
++    if (data =3D=3D NULL) {
++        fwk_unexpected();
++        return FWK_E_DATA;
++    }
++
++    pcie_setup_context.module_config =3D data;
++    module_config =3D data;
++    if ((module_config =3D=3D NULL) || (module_config->resource_info_co=
unt =3D=3D 0)) {
++        return FWK_E_PARAM;
++    }
++
++    /*
++     * Copy first instance of the resource info for binding. target API=
 and
++     * module ids are common for all the chip variants.
++     */
++    memcpy(
++        &pcie_setup_context.resource_info,
++        module_config->resource_info,
++        sizeof(pcie_setup_context.resource_info));
++    pcie_setup_context.config =3D
++        fwk_mm_calloc(block_count, sizeof(struct mod_pcie_setup_config =
*));
++    if (pcie_setup_context.config =3D=3D NULL) {
++        return FWK_E_NOMEM;
++    }
++
++    return FWK_SUCCESS;
++}
++
++static int mod_pcie_setup_element_init(
++    fwk_id_t element_id,
++    unsigned int unused,
++    const void *data)
++{
++    struct mod_pcie_setup_config *config;
++
++    config =3D (struct mod_pcie_setup_config *)data;
++    if ((config =3D=3D NULL) || (config->reg_base =3D=3D 0)) {
++        fwk_unexpected();
++        return FWK_E_DATA;
++    }
++
++    pcie_setup_context.config[fwk_id_get_element_idx(element_id)] =3D c=
onfig;
++
++    return FWK_SUCCESS;
++}
++
++static int mod_pcie_setup_bind(fwk_id_t id, unsigned int round)
++{
++    struct mod_pcie_setup_resource_info *res_info;
++    int status;
++
++    res_info =3D &pcie_setup_context.resource_info;
++
++    status =3D fwk_module_bind(
++        res_info->address_remapper_id,
++        res_info->address_remapper_api_id,
++        &pcie_setup_context.remapper_rw_api);
++    if (status !=3D FWK_SUCCESS) {
++        return status;
++    }
++
++    status =3D fwk_module_bind(
++        res_info->cmn_id,
++        res_info->cmn_api_id,
++        &pcie_setup_context.cmn_memmap_rnsam_api);
++    if (status !=3D FWK_SUCCESS) {
++        return status;
++    }
++
++    status =3D fwk_module_bind(
++        FWK_ID_MODULE(FWK_MODULE_IDX_SYSTEM_INFO),
++        FWK_ID_API(FWK_MODULE_IDX_SYSTEM_INFO, MOD_SYSTEM_INFO_GET_API_=
IDX),
++        &pcie_setup_context.system_info_api);
++    if (status !=3D FWK_SUCCESS) {
++        return status;
++    }
++
++    status =3D fwk_module_bind(
++        res_info->io_block_id,
++        res_info->io_block_api_id,
++        &pcie_setup_context.io_block_memmap_api);
++    if (status !=3D FWK_SUCCESS) {
++        return status;
++    }
++
++    return fwk_module_bind(
++        FWK_ID_MODULE(FWK_MODULE_IDX_PCIE_DISCOVERY),
++        FWK_ID_API(
++            FWK_MODULE_IDX_PCIE_DISCOVERY,
++            MOD_PCIE_DISCOVERY_API_IDX_CALCULATE_RESOURCES),
++        &pcie_setup_context.pcie_discovery_api);
++}
++
++static int mod_pcie_setup_start(fwk_id_t id)
++{
++    const struct mod_pcie_setup_module_config *module_config;
++    struct mod_pcie_setup_resource_info *res_info;
++    struct mod_pcie_setup_config *config;
++    unsigned int element;
++    unsigned int chip_id;
++    int status;
++
++    if (fwk_id_is_type(id, FWK_ID_TYPE_MODULE)) {
++        status =3D pcie_setup_context.system_info_api->get_system_info(
++            &pcie_setup_context.system_info);
++        if (status !=3D FWK_SUCCESS) {
++            return status;
++        }
++
++        chip_id =3D pcie_setup_context.system_info->chip_id;
++        module_config =3D pcie_setup_context.module_config;
++        if (chip_id >=3D module_config->resource_info_count) {
++            FWK_LOG_ERR(MOD_NAME "Module configuration not valid.");
++            return FWK_E_PARAM;
++        }
++
++        memcpy(
++            &pcie_setup_context.resource_info,
++            &module_config->resource_info[chip_id],
++            sizeof(pcie_setup_context.resource_info));
++
++        return FWK_SUCCESS;
++    }
++
++    fwk_assert(fwk_module_is_valid_element_id(id));
++
++    element =3D fwk_id_get_element_idx(id);
++
++    res_info =3D &pcie_setup_context.resource_info;
++
++    if (fwk_id_type_is_valid(res_info->plat_notification.source_id)) {
++        /* Bind to the platform notification that is needed to start mo=
dule
++         * configuration. */
++        status =3D fwk_notification_subscribe(
++            res_info->plat_notification.notification_id,
++            res_info->plat_notification.source_id,
++            id);
++    } else {
++        config =3D pcie_setup_context.config[element];
++        status =3D configure_pcie_ecam_mmio_space(config, element);
++    }
++
++    return status;
++}
++
++static int mod_pcie_setup_process_notification(
++    const struct fwk_event *event,
++    struct fwk_event *resp_event)
++{
++    struct mod_pcie_setup_resource_info *res_info;
++    struct mod_pcie_setup_config *config;
++    unsigned int element;
++    int status;
++
++    fwk_assert(!fwk_id_is_type(event->target_id, FWK_ID_TYPE_MODULE));
++
++    res_info =3D &pcie_setup_context.resource_info;
++    if (fwk_id_is_equal(
++            event->id, res_info->plat_notification.notification_id)) {
++        status =3D fwk_notification_unsubscribe(
++            event->id, event->source_id, event->target_id);
++        if (status !=3D FWK_SUCCESS) {
++            return status;
++        }
++
++        element =3D fwk_id_get_element_idx(event->target_id);
++        config =3D pcie_setup_context.config[element];
++        status =3D configure_pcie_ecam_mmio_space(config, element);
++        if (status !=3D FWK_SUCCESS) {
++            return status;
++        }
++    }
++
++    return FWK_SUCCESS;
++}
++
++const struct fwk_module module_pcie_setup =3D {
++    .type =3D FWK_MODULE_TYPE_DRIVER,
++    .init =3D mod_pcie_setup_init,
++    .element_init =3D mod_pcie_setup_element_init,
++    .bind =3D mod_pcie_setup_bind,
++    .start =3D mod_pcie_setup_start,
++    .process_notification =3D mod_pcie_setup_process_notification,
++};
diff --git a/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0005-neover=
se-rd-rdv3-add-support-to-pass-pcie-configurat.patch b/meta-arm-bsp/recip=
es-bsp/scp-firmware/files/rdn2/0005-neoverse-rd-rdv3-add-support-to-pass-=
pcie-configurat.patch
new file mode 100644
index 000000000000..c842812a9d37
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0005-neoverse-rd-r=
dv3-add-support-to-pass-pcie-configurat.patch
@@ -0,0 +1,273 @@
+From 1ee8adb6799d636d8f567bb3c7d3a5827e42a993 Mon Sep 17 00:00:00 2001
+From: Nishant Sharma <nishant.sharma@arm.com>
+Date: Mon, 1 Apr 2024 23:15:44 +0100
+Subject: [PATCH] neoverse-rd/rdv3: add support to pass pcie
+ configuration via sds
+
+UEFI configures and pass the memory map region info to the OS thru
+ACPI tables. Currently, this is hardcoded in the table.
+
+The memory map region info calculated at SCP is passed to UEFI via
+ARM-TF. To achieve this SCP should program it in the SDS which is then
+conusmed by ARM-TF to produce device tree. This device tree blob is then
+passed to UEFI.
+
+Add the support to bind with SDS interface and save configuration info
+for each of the block.
+
+Signed-off-by: Nishant Sharma <nishant.sharma@arm.com>
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/referen=
ce-design/platsw/scp-firmware/-/commit/ba131459f3f4557ef0e3cde86a586ea632=
702547]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ .../module/pcie_setup/CMakeLists.txt          |   2 +-
+ .../pcie_setup/include/mod_pcie_setup.h       |  22 ++++
+ .../module/pcie_setup/src/mod_pcie_setup.c    | 109 ++++++++++++++++--
+ 3 files changed, 122 insertions(+), 11 deletions(-)
+
+diff --git a/product/neoverse-rd/module/pcie_setup/CMakeLists.txt b/prod=
uct/neoverse-rd/module/pcie_setup/CMakeLists.txt
+index a284d205462d..702f12093b83 100644
+--- a/product/neoverse-rd/module/pcie_setup/CMakeLists.txt
++++ b/product/neoverse-rd/module/pcie_setup/CMakeLists.txt
+@@ -16,4 +16,4 @@ target_sources(${SCP_MODULE_TARGET}
+                PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/src/mod_pcie_setup.=
c")
+=20
+ target_link_libraries(${SCP_MODULE_TARGET}
+-    PRIVATE module-system-info module-pcie_discovery)
++    PRIVATE module-system-info module-pcie_discovery module-sds)
+diff --git a/product/neoverse-rd/module/pcie_setup/include/mod_pcie_setu=
p.h b/product/neoverse-rd/module/pcie_setup/include/mod_pcie_setup.h
+index c387c442fced..3f5eec17a8dc 100644
+--- a/product/neoverse-rd/module/pcie_setup/include/mod_pcie_setup.h
++++ b/product/neoverse-rd/module/pcie_setup/include/mod_pcie_setup.h
+@@ -39,6 +39,24 @@ struct mod_pcie_setup_mmap {
+     struct mod_pcie_setup_carveout bus;
+ };
+=20
++/*!
++ * \brief Placeholder to put ECAM, MMIOL, MMIOH and Bus number info for=
 each RP.
++ */
++struct mod_pcie_setup_block_mmap {
++    uint64_t ep_count;
++    struct mod_pcie_setup_mmap ep[];
++};
++
++/*!
++ * \brief Placeholder to put information of all the block present on th=
e
++ *        platform.
++ */
++struct mod_pcie_setup_block_mmap_list {
++    uint64_t block_count;
++    uint64_t table_size;
++    struct mod_pcie_setup_block_mmap blocks[];
++};
++
+ /*!
+  * \brief configuration for a single end point and memory map for non i=
o macro.
+  */
+@@ -68,6 +86,8 @@ struct mod_pcie_setup_config {
+     uint8_t nci_source_node_id;
+     /*!* ID of the Io Virtualization block. */
+     uint8_t block_id;
++    /*! Identifier of the SDS structure to place PCIE mmap info. */
++    uint32_t sds_struct_id;
+     /*! End point config for RPs */
+     struct mod_pcie_setup_ep_config *ep_config;
+ };
+@@ -113,6 +133,8 @@ struct mod_pcie_setup_resource_info {
+     uint8_t ep_count;
+     /*! Platform notification source and notification id */
+     struct mod_pcie_setup_platform_notification plat_notification;
++    /*! Structure ID for PCIe configuration info in SDS table. */
++    uint32_t sds_struct_id;
+ };
+=20
+ /*!
+diff --git a/product/neoverse-rd/module/pcie_setup/src/mod_pcie_setup.c =
b/product/neoverse-rd/module/pcie_setup/src/mod_pcie_setup.c
+index e722119a0546..e9cfae148c60 100644
+--- a/product/neoverse-rd/module/pcie_setup/src/mod_pcie_setup.c
++++ b/product/neoverse-rd/module/pcie_setup/src/mod_pcie_setup.c
+@@ -10,6 +10,7 @@
+=20
+ #include <mod_pcie_discovery.h>
+ #include <mod_pcie_setup.h>
++#include <mod_sds.h>
+ #include <mod_system_info.h>
+=20
+ #include <interface_address_remapper.h>
+@@ -62,10 +63,64 @@ struct mod_pcie_setup_context {
+=20
+     /* AP remap Address read write APIs */
+     struct interface_address_remapper_rw_api *remapper_rw_api;
++
++    /* APIs to program PCIe memory map configuration info in SDS. */
++    struct mod_sds_api *sds_api;
++
++    /*
++     * Size of block config. This depends on the number of rootport in
++     * the block.
++     */
++    size_t block_config_size;
+ };
+=20
+ struct mod_pcie_setup_context pcie_setup_context;
+=20
++static int pcie_setup_update_sds(
++    struct mod_pcie_setup_block_mmap *block_info,
++    struct mod_pcie_setup_config *config)
++{
++    static uint32_t offset =3D sizeof(struct mod_pcie_setup_block_mmap_=
list);
++    static uint64_t count =3D 0;
++    static uint64_t table_size =3D sizeof(struct mod_pcie_setup_block_m=
map_list);
++    size_t block_size;
++    int status;
++
++    count++;
++    status =3D pcie_setup_context.sds_api->struct_write(
++        config->sds_struct_id,
++        offsetof(struct mod_pcie_setup_block_mmap_list, block_count),
++        &count,
++        sizeof(((struct mod_pcie_setup_block_mmap_list *)0)->block_coun=
t));
++    if (status !=3D FWK_SUCCESS) {
++        FWK_LOG_ERR("Block count: SDS Update failed, error:%d", status)=
;
++        return status;
++    }
++
++    block_size =3D sizeof(struct mod_pcie_setup_block_mmap) +
++        (block_info->ep_count * sizeof(struct mod_pcie_setup_mmap));
++
++    table_size +=3D block_size;
++    status =3D pcie_setup_context.sds_api->struct_write(
++        config->sds_struct_id,
++        offsetof(struct mod_pcie_setup_block_mmap_list, table_size),
++        &table_size,
++        sizeof(((struct mod_pcie_setup_block_mmap_list *)0)->table_size=
));
++    if (status !=3D FWK_SUCCESS) {
++        FWK_LOG_ERR("Table Size: SDS Update failed, error:%d", status);
++        return status;
++    }
++
++    status =3D pcie_setup_context.sds_api->struct_write(
++        config->sds_struct_id, offset, block_info, block_size);
++    offset +=3D block_size;
++    if (status !=3D FWK_SUCCESS) {
++        FWK_LOG_ERR("PCIe Table: SDS Update failed, error:%d", status);
++    }
++
++    return status;
++}
++
+ static void allocate_ecam_address(
+     struct mod_pcie_setup_mmap *mmap,
+     struct pcie_mmap_size *mmap_size)
+@@ -325,10 +380,12 @@ static int discover_and_configure_pcie_device(
+     return FWK_SUCCESS;
+ }
+=20
+-static int configure_pcie_endpoint(struct mod_pcie_setup_config *config=
)
++static int configure_pcie_endpoint(
++    struct mod_pcie_setup_config *config,
++    struct mod_pcie_setup_block_mmap *block_mmap)
+ {
+     struct interface_cmn_memmap_rnsam_api *cmn_memmap_rnsam_api;
+-    struct mod_pcie_setup_mmap ep_mmap;
++    struct mod_pcie_setup_mmap *ep_mmap;
+     struct mod_pcie_setup_resource_info *res_info;
+     uint64_t ecam_start;
+     uint64_t mmiol_start;
+@@ -359,18 +416,23 @@ static int configure_pcie_endpoint(struct mod_pcie=
_setup_config *config)
+=20
+     for (index =3D 0; index < res_info->ep_count; index++) {
+         if (config->ep_config[index].valid) {
+-            memset(&ep_mmap, 0, sizeof(ep_mmap));
+-            status =3D
+-                discover_and_configure_pcie_device(config, index, &ep_m=
map);
++            ep_mmap =3D &block_mmap->ep[block_mmap->ep_count];
++            block_mmap->ep_count++;
++            status =3D discover_and_configure_pcie_device(config, index=
, ep_mmap);
+             if (status !=3D FWK_SUCCESS) {
+                 return status;
+             }
+-            ecam_size +=3D ep_mmap.ecam.size;
+-            mmiol_size +=3D ep_mmap.mmiol.size;
+-            mmioh_size +=3D ep_mmap.mmioh.size;
++            ecam_size +=3D ep_mmap->ecam.size;
++            mmiol_size +=3D ep_mmap->mmiol.size;
++            mmioh_size +=3D ep_mmap->mmioh.size;
+         }
+     }
+=20
++    status =3D pcie_setup_update_sds(block_mmap, config);
++    if (status !=3D FWK_SUCCESS) {
++        return status;
++    }
++
+     if (ecam_size !=3D 0) {
+         status =3D cmn_memmap_rnsam_api->map_io_region(
+             ecam_start, ecam_size, config->cmn_node_id);
+@@ -402,10 +464,16 @@ static int configure_pcie_ecam_mmio_space(
+     struct mod_pcie_setup_config *config,
+     unsigned int element)
+ {
++    struct mod_pcie_setup_block_mmap *block_mmap;
+     int status =3D FWK_SUCCESS;
+=20
+     FWK_LOG_INFO(MOD_NAME "Configuring PCIe: %d", element);
+-    status =3D configure_pcie_endpoint(config);
++    block_mmap =3D fwk_mm_calloc(pcie_setup_context.block_config_size, =
1);
++    if (block_mmap =3D=3D NULL) {
++        return FWK_E_NOMEM;
++    }
++    status =3D configure_pcie_endpoint(config, block_mmap);
++    fwk_mm_free(block_mmap);
+=20
+     return status;
+ }
+@@ -417,6 +485,7 @@ static int mod_pcie_setup_init(
+     const void *data)
+ {
+     const struct mod_pcie_setup_module_config *module_config;
++    size_t block_config_size;
+=20
+     if (block_count =3D=3D 0) {
+         /* There must be at least one pcie setup config data */
+@@ -449,6 +518,11 @@ static int mod_pcie_setup_init(
+         return FWK_E_NOMEM;
+     }
+=20
++    block_config_size =3D sizeof(struct mod_pcie_setup_block_mmap) +
++        (sizeof(struct mod_pcie_setup_mmap) *
++         pcie_setup_context.resource_info.ep_count);
++    pcie_setup_context.block_config_size =3D block_config_size;
++
+     return FWK_SUCCESS;
+ }
+=20
+@@ -509,12 +583,27 @@ static int mod_pcie_setup_bind(fwk_id_t id, unsign=
ed int round)
+         return status;
+     }
+=20
+-    return fwk_module_bind(
++    status=3D fwk_module_bind(
+         FWK_ID_MODULE(FWK_MODULE_IDX_PCIE_DISCOVERY),
+         FWK_ID_API(
+             FWK_MODULE_IDX_PCIE_DISCOVERY,
+             MOD_PCIE_DISCOVERY_API_IDX_CALCULATE_RESOURCES),
+         &pcie_setup_context.pcie_discovery_api);
++    if (status !=3D FWK_SUCCESS) {
++        return status;
++    }
++
++    if (pcie_setup_context.sds_api =3D=3D NULL) {
++        status =3D fwk_module_bind(
++                FWK_ID_MODULE(FWK_MODULE_IDX_SDS),
++                FWK_ID_API(FWK_MODULE_IDX_SDS, 0),
++                &pcie_setup_context.sds_api);
++        if (status !=3D FWK_SUCCESS) {
++            return status;
++        }
++    }
++
++    return status;
+ }
+=20
+ static int mod_pcie_setup_start(fwk_id_t id)
diff --git a/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0006-neover=
se-rd-pcie_setup-add-additional-params-in-conf.patch b/meta-arm-bsp/recip=
es-bsp/scp-firmware/files/rdn2/0006-neoverse-rd-pcie_setup-add-additional=
-params-in-conf.patch
new file mode 100644
index 000000000000..5438504fda49
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0006-neoverse-rd-p=
cie_setup-add-additional-params-in-conf.patch
@@ -0,0 +1,121 @@
+From 6770873f9d100d4938bc0afea5dc0026c1702ce3 Mon Sep 17 00:00:00 2001
+From: Nishant Sharma <nishant.sharma@arm.com>
+Date: Tue, 5 Dec 2023 16:44:59 +0000
+Subject: [PATCH] neoverse-rd/pcie_setup: add additional params in config
+ data
+
+Add parameters requied to by UEFI to build ACPI tables.
+interrupt id: Each rootport has unique interrupt Id this is needed for
+              IORT table generation.
+rootport id: This is needed to correctly generated ITS and SMMU nodes
+             and link them.
+translation id: This is needed by UEFI to generate address of IO blocks
+                in the remote chips.
+smmu_base: Needed to create the IORT table for each IO Block.
+
+Signed-off-by: Nishant Sharma <nishant.sharma@arm.com>
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/referen=
ce-design/platsw/scp-firmware/-/commit/c9dd8ede5c90eaafdcebcc6a36288356f4=
460b3c]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ .../module/pcie_setup/include/mod_pcie_setup.h   |  9 +++++++++
+ .../module/pcie_setup/src/mod_pcie_setup.c       | 16 +++++++++++++++-
+ 2 files changed, 24 insertions(+), 1 deletion(-)
+
+diff --git a/product/neoverse-rd/module/pcie_setup/include/mod_pcie_setu=
p.h b/product/neoverse-rd/module/pcie_setup/include/mod_pcie_setup.h
+index 3f5eec17a8dc..0616fd2d1bb6 100644
+--- a/product/neoverse-rd/module/pcie_setup/include/mod_pcie_setup.h
++++ b/product/neoverse-rd/module/pcie_setup/include/mod_pcie_setup.h
+@@ -37,12 +37,17 @@ struct mod_pcie_setup_mmap {
+     struct mod_pcie_setup_carveout mmiol;
+     struct mod_pcie_setup_carveout mmioh;
+     struct mod_pcie_setup_carveout bus;
++    uint64_t interrupt_id;
+ };
+=20
+ /*!
+  * \brief Placeholder to put ECAM, MMIOL, MMIOH and Bus number info for=
 each RP.
+  */
+ struct mod_pcie_setup_block_mmap {
++    uint64_t id;
++    uint64_t segment;
++    uint64_t translation;
++    uint64_t smmu_base;
+     uint64_t ep_count;
+     struct mod_pcie_setup_mmap ep[];
+ };
+@@ -88,6 +93,8 @@ struct mod_pcie_setup_config {
+     uint8_t block_id;
+     /*! Identifier of the SDS structure to place PCIE mmap info. */
+     uint32_t sds_struct_id;
++    /*! SMMU base address for the block. */
++    uint64_t smmu_base;
+     /*! End point config for RPs */
+     struct mod_pcie_setup_ep_config *ep_config;
+ };
+@@ -135,6 +142,8 @@ struct mod_pcie_setup_resource_info {
+     struct mod_pcie_setup_platform_notification plat_notification;
+     /*! Structure ID for PCIe configuration info in SDS table. */
+     uint32_t sds_struct_id;
++    /*! List of the interrupt IDs for the end points. */
++    uint64_t *ep_interrupt_ids;
+ };
+=20
+ /*!
+diff --git a/product/neoverse-rd/module/pcie_setup/src/mod_pcie_setup.c =
b/product/neoverse-rd/module/pcie_setup/src/mod_pcie_setup.c
+index e9cfae148c60..fbc9c7023974 100644
+--- a/product/neoverse-rd/module/pcie_setup/src/mod_pcie_setup.c
++++ b/product/neoverse-rd/module/pcie_setup/src/mod_pcie_setup.c
+@@ -299,6 +299,7 @@ static int discover_and_configure_pcie_device(
+     struct mod_pcie_setup_resource_info *res_info;
+     struct pcie_discovery_rw_api pcie_rw_api;
+     struct pcie_mmap_size mmap_size =3D { 0 };
++    uint64_t ecam_adjusted_address;
+     uint8_t region;
+     int status;
+=20
+@@ -322,9 +323,14 @@ static int discover_and_configure_pcie_device(
+     pcie_rw_api.read32 =3D remapper_rw_api->read32;
+     pcie_rw_api.write32 =3D remapper_rw_api->write32;
+=20
++    ecam_adjusted_address =3D res_info->mmap.ecam.start;
++
++    if (res_info->mmap.ecam.start < res_info->translation) {
++        ecam_adjusted_address +=3D res_info->translation;
++    }
+     pcie_discovery_api =3D pcie_setup_context.pcie_discovery_api;
+     pcie_discovery_api->calculate_resource(
+-        res_info->mmap.ecam.start + res_info->translation,
++        ecam_adjusted_address,
+         &mmap_size,
+         res_info->mmap.bus.start,
+         &pcie_rw_api);
+@@ -425,6 +431,10 @@ static int configure_pcie_endpoint(
+             ecam_size +=3D ep_mmap->ecam.size;
+             mmiol_size +=3D ep_mmap->mmiol.size;
+             mmioh_size +=3D ep_mmap->mmioh.size;
++            ep_mmap->interrupt_id =3D res_info->ep_interrupt_ids[index]=
;
++            block_mmap->segment =3D pcie_setup_context.system_info->chi=
p_id;
++            block_mmap->translation =3D res_info->translation;
++            block_mmap->smmu_base =3D config->smmu_base;
+         }
+     }
+=20
+@@ -465,6 +475,7 @@ static int configure_pcie_ecam_mmio_space(
+     unsigned int element)
+ {
+     struct mod_pcie_setup_block_mmap *block_mmap;
++    unsigned int chip_id;
+     int status =3D FWK_SUCCESS;
+=20
+     FWK_LOG_INFO(MOD_NAME "Configuring PCIe: %d", element);
+@@ -472,6 +483,9 @@ static int configure_pcie_ecam_mmio_space(
+     if (block_mmap =3D=3D NULL) {
+         return FWK_E_NOMEM;
+     }
++    chip_id =3D pcie_setup_context.system_info->chip_id;
++    block_mmap->id =3D
++        config->block_id + (chip_id * pcie_setup_context.block_count);
+     status =3D configure_pcie_endpoint(config, block_mmap);
+     fwk_mm_free(block_mmap);
+=20
diff --git a/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0007-neover=
se-rd-pcie_setup-notification-for-pcie-initial.patch b/meta-arm-bsp/recip=
es-bsp/scp-firmware/files/rdn2/0007-neoverse-rd-pcie_setup-notification-f=
or-pcie-initial.patch
new file mode 100644
index 000000000000..f9eb531f3658
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0007-neoverse-rd-p=
cie_setup-notification-for-pcie-initial.patch
@@ -0,0 +1,120 @@
+From 9deb5c9dec06bf78f88feaa9d362a6c3210f190c Mon Sep 17 00:00:00 2001
+From: Nishant Sharma <nishant.sharma@arm.com>
+Date: Mon, 1 Apr 2024 22:17:15 +0100
+Subject: [PATCH] neoverse-rd/pcie_setup: notification for pcie
+ initialisation
+
+PCIe setup module program memory regions in the CMN and IO Block and
+then write the configuration information in the SDS for the next boot
+stage to consume. This means platform module should not ungate CPU
+before the SDS update.
+
+Add support to send a notification for the completion of PCIe
+initialisation.
+
+Signed-off-by: Nishant Sharma <nishant.sharma@arm.com>
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/referen=
ce-design/platsw/scp-firmware/-/commit/b5ffccf97091859df409e2639497194d2f=
b9ab66]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ .../pcie_setup/include/mod_pcie_setup.h       | 19 +++++++++++++
+ .../module/pcie_setup/src/mod_pcie_setup.c    | 27 +++++++++++++++++++
+ 2 files changed, 46 insertions(+)
+
+diff --git a/product/neoverse-rd/module/pcie_setup/include/mod_pcie_setu=
p.h b/product/neoverse-rd/module/pcie_setup/include/mod_pcie_setup.h
+index 0616fd2d1bb6..a8111977d1d6 100644
+--- a/product/neoverse-rd/module/pcie_setup/include/mod_pcie_setup.h
++++ b/product/neoverse-rd/module/pcie_setup/include/mod_pcie_setup.h
+@@ -18,6 +18,16 @@
+ #include <stddef.h>
+ #include <stdint.h>
+=20
++/*!
++ * \brief PCIe setup notification indices.
++ */
++enum mod_pcie_setup_notification_idx {
++    /*! PCIe initialisation completed. */
++    MOD_PCIE_SETUP_NOTIFICATION_IDX_INITIALISED,
++    /*! Number of defined notification. */
++    MOD_PCIE_SETUP_NOTIFICATION_IDX_COUNT
++};
++
+ /*!
+  * \brief Defines base address and size of carveout.
+  */
+@@ -159,4 +169,13 @@ struct mod_pcie_setup_module_config {
+     struct mod_pcie_setup_resource_info *resource_info;
+ };
+=20
++/*!
++ * \brief Identifiers for the ::MOD_PCIE_SETUP_NOTIFICATION_IDX_INITIAL=
ISED
++ *        notification.
++ */
++static const fwk_id_t mod_pcie_setup_notification_initialised =3D
++    FWK_ID_NOTIFICATION_INIT(
++        FWK_MODULE_IDX_PCIE_SETUP,
++        MOD_PCIE_SETUP_NOTIFICATION_IDX_INITIALISED);
++
+ #endif /* MOD_PCIE_SETUP_H */
+diff --git a/product/neoverse-rd/module/pcie_setup/src/mod_pcie_setup.c =
b/product/neoverse-rd/module/pcie_setup/src/mod_pcie_setup.c
+index fbc9c7023974..92e624d4ec22 100644
+--- a/product/neoverse-rd/module/pcie_setup/src/mod_pcie_setup.c
++++ b/product/neoverse-rd/module/pcie_setup/src/mod_pcie_setup.c
+@@ -72,10 +72,26 @@ struct mod_pcie_setup_context {
+      * the block.
+      */
+     size_t block_config_size;
++
++    /* Number of IO Blocks . */
++    size_t block_count;
+ };
+=20
+ struct mod_pcie_setup_context pcie_setup_context;
+=20
++static int pcie_setup_send_initialised_notification(void)
++{
++    struct fwk_event notification_event =3D { 0 };
++    unsigned int notification_count;
++
++    notification_event.id =3D mod_pcie_setup_notification_initialised;
++    notification_event.source_id =3D fwk_module_id_pcie_setup;
++
++    FWK_LOG_INFO(MOD_NAME
++                 "Sending PCIe initialisation completion notification."=
);
++    return fwk_notification_notify(&notification_event, &notification_c=
ount);
++}
++
+ static int pcie_setup_update_sds(
+     struct mod_pcie_setup_block_mmap *block_info,
+     struct mod_pcie_setup_config *config)
+@@ -489,6 +505,15 @@ static int configure_pcie_ecam_mmio_space(
+     status =3D configure_pcie_endpoint(config, block_mmap);
+     fwk_mm_free(block_mmap);
+=20
++    if (status !=3D FWK_SUCCESS) {
++        FWK_LOG_ERR(MOD_NAME "PCIe(%d) Setup Failed.", element);
++        return status;
++    }
++
++    if (element =3D=3D (pcie_setup_context.block_count - 1)) {
++        status =3D pcie_setup_send_initialised_notification();
++    }
++
+     return status;
+ }
+=20
+@@ -512,6 +537,7 @@ static int mod_pcie_setup_init(
+         return FWK_E_DATA;
+     }
+=20
++    pcie_setup_context.block_count =3D block_count;
+     pcie_setup_context.module_config =3D data;
+     module_config =3D data;
+     if ((module_config =3D=3D NULL) || (module_config->resource_info_co=
unt =3D=3D 0)) {
+@@ -709,5 +735,6 @@ const struct fwk_module module_pcie_setup =3D {
+     .element_init =3D mod_pcie_setup_element_init,
+     .bind =3D mod_pcie_setup_bind,
+     .start =3D mod_pcie_setup_start,
++    .notification_count =3D (unsigned int)MOD_PCIE_SETUP_NOTIFICATION_I=
DX_COUNT,
+     .process_notification =3D mod_pcie_setup_process_notification,
+ };
diff --git a/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0008-neover=
se-rd-rdn2-add-pcie-mmap-sds-region.patch b/meta-arm-bsp/recipes-bsp/scp-=
firmware/files/rdn2/0008-neoverse-rd-rdn2-add-pcie-mmap-sds-region.patch
new file mode 100644
index 000000000000..5634575be6d4
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0008-neoverse-rd-r=
dn2-add-pcie-mmap-sds-region.patch
@@ -0,0 +1,103 @@
+From 982932dab62576ec2c8eb6fe07c27d252b45160b Mon Sep 17 00:00:00 2001
+From: Nishant Sharma <nishant.sharma@arm.com>
+Date: Thu, 28 Mar 2024 00:52:49 +0000
+Subject: [PATCH] neoverse-rd/rdn2 add pcie mmap sds region
+
+UEFI configures and pass the memory map region info to the OS thru
+ACPI tables. Currently, this is hardcoded in the table.
+
+The memory map region info calculated at SCP is passed to UEFI via
+ARM-TF. To achieve this SCP should program it in the SDS which is then
+conusmed by ARM-TF to produce device tree. This device tree blob is then
+passed to UEFI.
+
+Add SDS region to pass PCIe MMAP data.
+
+Signed-off-by: Nishant Sharma <nishant.sharma@arm.com>
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/referen=
ce-design/platsw/scp-firmware/-/commit/d9e5963ae1d6a5901018b39e564befa4f9=
d56468]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ product/neoverse-rd/rdn2/include/platform_core.h |  6 +++++-
+ product/neoverse-rd/rdn2/include/platform_sds.h  | 11 ++++++++++-
+ 2 files changed, 15 insertions(+), 2 deletions(-)
+
+diff --git a/product/neoverse-rd/rdn2/include/platform_core.h b/product/=
neoverse-rd/rdn2/include/platform_core.h
+index 26a7c0d3295c..c0d29ef77404 100644
+--- a/product/neoverse-rd/rdn2/include/platform_core.h
++++ b/product/neoverse-rd/rdn2/include/platform_core.h
+@@ -1,6 +1,6 @@
+ /*
+  * Arm SCP/MCP Software
+- * Copyright (c) 2020-2023, Arm Limited and Contributors. All rights re=
served.
++ * Copyright (c) 2020-2024, Arm Limited and Contributors. All rights re=
served.
+  *
+  * SPDX-License-Identifier: BSD-3-Clause
+  */
+@@ -14,13 +14,17 @@
+=20
+ #define PLATFORM_CORE_PER_CLUSTER_MAX 1
+=20
++#define NUMBER_OF_ROOTPORTS 4
+ #define CORES_PER_CLUSTER 1
+ #if (PLATFORM_VARIANT =3D=3D 0 || PLATFORM_VARIANT =3D=3D 3)
+ #    define NUMBER_OF_CLUSTERS 16
++#    define NUM_PCIE_INTEG_CTRL 4
+ #elif (PLATFORM_VARIANT =3D=3D 1)
+ #    define NUMBER_OF_CLUSTERS 8
++#    define NUM_PCIE_INTEG_CTRL 1
+ #elif (PLATFORM_VARIANT =3D=3D 2)
+ #    define NUMBER_OF_CLUSTERS 4
++#    define NUM_PCIE_INTEG_CTRL 1
+ #else
+ #    error "Unsupported PLATFORM_VARIANT value"
+ #endif
+diff --git a/product/neoverse-rd/rdn2/include/platform_sds.h b/product/n=
eoverse-rd/rdn2/include/platform_sds.h
+index 2463075c7259..662faa03ab6e 100644
+--- a/product/neoverse-rd/rdn2/include/platform_sds.h
++++ b/product/neoverse-rd/rdn2/include/platform_sds.h
+@@ -1,6 +1,6 @@
+ /*
+  * Arm SCP/MCP Software
+- * Copyright (c) 2020-2022, Arm Limited and Contributors. All rights re=
served.
++ * Copyright (c) 2020-2024, Arm Limited and Contributors. All rights re=
served.
+  *
+  * SPDX-License-Identifier: BSD-3-Clause
+  */
+@@ -10,6 +10,7 @@
+=20
+ #include <platform_core.h>
+=20
++#include <mod_pcie_setup.h>
+ #include <mod_sds.h>
+=20
+ #include <stdint.h>
+@@ -27,6 +28,7 @@ enum platform_sds_struct_id {
+     PLATFORM_SDS_RESET_SYNDROME =3D SDS_STRUCT_ID(5),
+     PLATFORM_SDS_FEATURE_AVAILABILITY =3D SDS_STRUCT_ID(6),
+     PLATFORM_SDS_ISOLATED_CPU_MPID_LIST =3D SDS_STRUCT_ID(128),
++    PLATFORM_SDS_PCIE_MMAP =3D SDS_STRUCT_ID(129),
+ };
+=20
+ enum platform_sds_region_idx {
+@@ -41,6 +43,7 @@ enum platform_sds_ram_idx {
+     PLATFORM_SDS_RESET_SYNDROME_IDX,
+     PLATFORM_SDS_FEATURE_AVAILABILITY_IDX,
+     PLATFORM_SDS_ISOLATED_CPU_MPID_LIST_IDX,
++    PLATFORM_SDS_PCIE_MMAP_IDX,
+     PLATFORM_SDS_IDX_COUNT
+ };
+=20
+@@ -61,6 +64,12 @@ enum platform_sds_ram_idx {
+ #define PLATFORM_SDS_ISOLATED_CPU_MPID_LIST_SIZE \
+     ((NUMBER_OF_CLUSTERS * sizeof(uint64_t)) + sizeof(uint64_t))
+=20
++#define PLATFORM_SDS_PCIE_MMAP_SIZE \
++    (sizeof(struct mod_pcie_setup_block_mmap_list)) + \
++    (NUM_PCIE_INTEG_CTRL * \
++     (sizeof(struct mod_pcie_setup_block_mmap) + \
++      (sizeof(struct mod_pcie_setup_mmap) * NUMBER_OF_ROOTPORTS)))
++
+ /*
+  * Field masks and offsets for the PLATFORM_SDS_AP_CPU_INFO structure.
+  */
diff --git a/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0009-neover=
se-rd-rdn2-enable-dynamic-pcie-setup.patch b/meta-arm-bsp/recipes-bsp/scp=
-firmware/files/rdn2/0009-neoverse-rd-rdn2-enable-dynamic-pcie-setup.patc=
h
new file mode 100644
index 000000000000..1218d05976c5
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0009-neoverse-rd-r=
dn2-enable-dynamic-pcie-setup.patch
@@ -0,0 +1,704 @@
+From 2f352680eef6eecfd4e7ca154dc892983a6b7026 Mon Sep 17 00:00:00 2001
+From: Nishant Sharma <nishant.sharma@arm.com>
+Date: Thu, 28 Mar 2024 00:56:57 +0000
+Subject: [PATCH] neoverse-rd/rdn2: enable dynamic pcie setup
+
+This patch enables the supprot for dynamically discovering PCIe and then
+configuring it using pcie_setup module.
+
+Add the pcie_setup config file.
+
+Signed-off-by: Nishant Sharma <nishant.sharma@arm.com>
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/referen=
ce-design/platsw/scp-firmware/-/commit/4e4383891539ee70dd8870572017c62f90=
5b3e45]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ .../pcie_integ_ctrl/src/mod_pcie_integ_ctrl.c |   3 +-
+ .../module/platform_system/CMakeLists.txt     |   5 +-
+ .../neoverse-rd/rdn2/scp_ramfw/CMakeLists.txt |   3 +-
+ .../neoverse-rd/rdn2/scp_ramfw/Firmware.cmake |   8 +-
+ .../rdn2/scp_ramfw/config_cmn700.c            | 216 +-----------------
+ .../rdn2/scp_ramfw/config_cmn700.h            | 110 +++++++++
+ .../rdn2/scp_ramfw/config_pcie_integ_ctrl.c   |  31 +--
+ .../rdn2/scp_ramfw/config_pcie_setup.c        | 153 +++++++++++++
+ .../neoverse-rd/rdn2/scp_ramfw/config_sds.c   |  11 +-
+ 9 files changed, 289 insertions(+), 251 deletions(-)
+ create mode 100644 product/neoverse-rd/rdn2/scp_ramfw/config_cmn700.h
+ create mode 100644 product/neoverse-rd/rdn2/scp_ramfw/config_pcie_setup=
.c
+
+diff --git a/product/neoverse-rd/rdn2/module/pcie_integ_ctrl/src/mod_pci=
e_integ_ctrl.c b/product/neoverse-rd/rdn2/module/pcie_integ_ctrl/src/mod_=
pcie_integ_ctrl.c
+index 8517a20a8534..09d4d2bb322e 100644
+--- a/product/neoverse-rd/rdn2/module/pcie_integ_ctrl/src/mod_pcie_integ=
_ctrl.c
++++ b/product/neoverse-rd/rdn2/module/pcie_integ_ctrl/src/mod_pcie_integ=
_ctrl.c
+@@ -124,8 +124,7 @@ static int pcie_integ_ctrl_init(
+ {
+     if (element_count =3D=3D 0) {
+         /* There must be at least one pcie integ config data */
+-        fwk_unexpected();
+-        return FWK_E_PARAM;
++        return FWK_SUCCESS;
+     }
+=20
+     ctx_table =3D fwk_mm_calloc(element_count, sizeof(ctx_table[0]));
+diff --git a/product/neoverse-rd/rdn2/module/platform_system/CMakeLists.=
txt b/product/neoverse-rd/rdn2/module/platform_system/CMakeLists.txt
+index 0d1668ff774c..e6a0098d6565 100644
+--- a/product/neoverse-rd/rdn2/module/platform_system/CMakeLists.txt
++++ b/product/neoverse-rd/rdn2/module/platform_system/CMakeLists.txt
+@@ -1,6 +1,6 @@
+ #
+ # Arm SCP/MCP Software
+-# Copyright (c) 2021-2022, Arm Limited and Contributors. All rights res=
erved.
++# Copyright (c) 2021-2024, Arm Limited and Contributors. All rights res=
erved.
+ #
+ # SPDX-License-Identifier: BSD-3-Clause
+ #
+@@ -40,4 +40,5 @@ target_sources(${SCP_MODULE_TARGET}
+=20
+ target_link_libraries(${SCP_MODULE_TARGET}
+     PRIVATE module-sds module-clock module-power-domain module-ppu-v1
+-            module-scmi module-system-power module-apremap module-syste=
m-info)
++            module-scmi module-system-power module-apremap module-syste=
m-info
++            module-pcie-setup)
+diff --git a/product/neoverse-rd/rdn2/scp_ramfw/CMakeLists.txt b/product=
/neoverse-rd/rdn2/scp_ramfw/CMakeLists.txt
+index 969f64ed361f..7bf59cefc1f2 100644
+--- a/product/neoverse-rd/rdn2/scp_ramfw/CMakeLists.txt
++++ b/product/neoverse-rd/rdn2/scp_ramfw/CMakeLists.txt
+@@ -75,7 +75,8 @@ target_sources(
+             "${CMAKE_CURRENT_SOURCE_DIR}/config_sp805.c"
+             "${CMAKE_CURRENT_SOURCE_DIR}/../src/config_system_info.c"
+             "${CMAKE_CURRENT_SOURCE_DIR}/../src/config_pl011.c"
+-            "${CMAKE_CURRENT_SOURCE_DIR}/../src/config_sid.c")
++            "${CMAKE_CURRENT_SOURCE_DIR}/../src/config_sid.c"
++            "${CMAKE_CURRENT_SOURCE_DIR}/config_pcie_setup.c")
+=20
+ if(SCP_ENABLE_SCMI_PERF_FAST_CHANNELS)
+     target_sources(rdn2-bl2 PRIVATE "config_fch_polled.c")
+diff --git a/product/neoverse-rd/rdn2/scp_ramfw/Firmware.cmake b/product=
/neoverse-rd/rdn2/scp_ramfw/Firmware.cmake
+index c1e255090e86..da6dafe70376 100644
+--- a/product/neoverse-rd/rdn2/scp_ramfw/Firmware.cmake
++++ b/product/neoverse-rd/rdn2/scp_ramfw/Firmware.cmake
+@@ -43,6 +43,10 @@ list(PREPEND SCP_MODULE_PATHS
+     "${CMAKE_CURRENT_LIST_DIR}/../module/apremap")
+ list(PREPEND SCP_MODULE_PATHS
+      "${CMAKE_CURRENT_LIST_DIR}/../module/pcie_integ_ctrl")
++list(PREPEND SCP_MODULE_PATHS
++     "${CMAKE_CURRENT_LIST_DIR}/../../module/pcie_setup")
++ list(PREPEND SCP_MODULE_PATHS
++     "${CMAKE_SOURCE_DIR}/module/pcie_discovery")
+=20
+ # The order of the modules in the following list is the order in which =
the
+ # modules are initialized, bound, started during the pre-runtime phase.
+@@ -64,7 +68,6 @@ list(APPEND SCP_MODULES "gtimer")
+ list(APPEND SCP_MODULES "timer")
+ list(APPEND SCP_MODULES "cmn700")
+ list(APPEND SCP_MODULES "apcontext")
+-list(APPEND SCP_MODULES "pcie_integ_ctrl")
+ list(APPEND SCP_MODULES "mhu2")
+ list(APPEND SCP_MODULES "transport")
+ list(APPEND SCP_MODULES "scmi")
+@@ -72,6 +75,9 @@ list(APPEND SCP_MODULES "sds")
+ list(APPEND SCP_MODULES "system-pll")
+ list(APPEND SCP_MODULES "scmi-power-domain")
+ list(APPEND SCP_MODULES "scmi-system-power")
++list(APPEND SCP_MODULES "pcie_discovery")
++list(APPEND SCP_MODULES "pcie-setup")
++list(APPEND SCP_MODULES "pcie_integ_ctrl")
+ list(APPEND SCP_MODULES "platform-system")
+ list(APPEND SCP_MODULES "sp805")
+ list(APPEND SCP_MODULES "psu")
+diff --git a/product/neoverse-rd/rdn2/scp_ramfw/config_cmn700.c b/produc=
t/neoverse-rd/rdn2/scp_ramfw/config_cmn700.c
+index 4335a71a997d..3b614dd181bc 100644
+--- a/product/neoverse-rd/rdn2/scp_ramfw/config_cmn700.c
++++ b/product/neoverse-rd/rdn2/scp_ramfw/config_cmn700.c
+@@ -1,11 +1,12 @@
+ /*
+  * Arm SCP/MCP Software
+- * Copyright (c) 2020-2023, Arm Limited and Contributors. All rights re=
served.
++ * Copyright (c) 2020-2024, Arm Limited and Contributors. All rights re=
served.
+  *
+  * SPDX-License-Identifier: BSD-3-Clause
+  */
+=20
+ #include "clock_soc.h"
++#include "config_cmn700.h"
+ #include "platform_core.h"
+ #include "platform_def.h"
+ #include "scp_css_mmap.h"
+@@ -22,105 +23,6 @@
+ #include <stddef.h>
+ #include <stdint.h>
+=20
+-/* CCG ports available on the variant 2. */
+-enum rdn2cfg2_cmn700_ccg_port {
+-    CCG_PORT_0,
+-    CCG_PORT_1,
+-    CCG_PORT_2,
+-    CCG_PORT_3,
+-    CCG_PORT_4,
+-    CCG_PER_CHIP,
+-};
+-
+-/* Total RN-Fs (N2 CPUs) per chips for variant 2. */
+-#define RNF_PER_CHIP_CFG2 4
+-
+-/*
+- * CMN700 nodes
+- */
+-#if (PLATFORM_VARIANT =3D=3D 0)
+-#    define MEM_CNTRL0_ID 64
+-#    define MEM_CNTRL1_ID 128
+-#    define MEM_CNTRL2_ID 192
+-#    define MEM_CNTRL3_ID 256
+-#    define MEM_CNTRL4_ID 108
+-#    define MEM_CNTRL5_ID 172
+-#    define MEM_CNTRL6_ID 234
+-#    define MEM_CNTRL7_ID 298
+-
+-#    define NODE_ID_HND  260
+-#    define NODE_ID_HNI0 0
+-#    define NODE_ID_HNP0 324
+-#    define NODE_ID_HNP1 340
+-#    define NODE_ID_HNP2 348
+-#    define NODE_ID_HNP3 362
+-#    define NODE_ID_HNP4 364
+-#    define NODE_ID_SBSX 196
+-
+-#    define NODE_ID_NON_PCIE_IO_MACRO NODE_ID_HNP4
+-
+-#    define MESH_SIZE_X 6
+-#    define MESH_SIZE_Y 6
+-
+-#elif (PLATFORM_VARIANT =3D=3D 1)
+-#    define MEM_CNTRL0_ID 32
+-#    define MEM_CNTRL1_ID 64
+-
+-#    define NODE_ID_HND  68
+-#    define NODE_ID_HNI0 0
+-#    define NODE_ID_HNP0 2
+-#    define NODE_ID_HNP1 3
+-#    define NODE_ID_SBSX 66
+-
+-#    define NODE_ID_NON_PCIE_IO_MACRO NODE_ID_HNP1
+-
+-#    define MESH_SIZE_X 3
+-#    define MESH_SIZE_Y 3
+-
+-#elif (PLATFORM_VARIANT =3D=3D 2)
+-#    define MEM_CNTRL0_ID 108
+-#    define MEM_CNTRL1_ID 172
+-#    define MEM_CNTRL2_ID 234
+-#    define MEM_CNTRL3_ID 298
+-
+-#    define NODE_ID_HND  256
+-#    define NODE_ID_HNI0 0
+-#    define NODE_ID_HNP0 0x144
+-#    define NODE_ID_HNP1 0x154
+-#    define NODE_ID_HNP2 0x15c
+-#    define NODE_ID_HNP3 0x16a
+-#    define NODE_ID_SBSX 196
+-
+-#    define NODE_ID_NON_PCIE_IO_MACRO NODE_ID_HNP1
+-
+-#    define MESH_SIZE_X 6
+-#    define MESH_SIZE_Y 6
+-
+-#elif (PLATFORM_VARIANT =3D=3D 3)
+-#    define MEM_CNTRL0_ID 16
+-#    define MEM_CNTRL1_ID 1168
+-#    define MEM_CNTRL2_ID 8
+-#    define MEM_CNTRL3_ID 1160
+-#    define MEM_CNTRL4_ID 24
+-#    define MEM_CNTRL5_ID 1176
+-#    define MEM_CNTRL6_ID 32
+-#    define MEM_CNTRL7_ID 1184
+-
+-#    define NODE_ID_HND  42
+-#    define NODE_ID_HNI0 256
+-#    define NODE_ID_HNP0 44
+-#    define NODE_ID_HNP1 298
+-#    define NODE_ID_HNP2 554
+-#    define NODE_ID_HNP3 682
+-#    define NODE_ID_HNP4 938
+-#    define NODE_ID_SBSX 172
+-
+-#    define NODE_ID_NON_PCIE_IO_MACRO NODE_ID_HNP4
+-
+-#    define MESH_SIZE_X 10
+-#    define MESH_SIZE_Y 6
+-#endif
+-
+ #if (PLATFORM_VARIANT =3D=3D 0 || PLATFORM_VARIANT =3D=3D 3)
+ static const unsigned int snf_table[] =3D {
+     MEM_CNTRL0_ID, /* Maps to HN-F logical node 0  */
+@@ -341,120 +243,6 @@ static const struct mod_cmn700_mem_region_map mmap=
[] =3D {
+         .type =3D MOD_CMN700_MEM_REGION_TYPE_IO,
+         .node_id =3D NODE_ID_HNP4,
+     },
+-#endif
+-    {
+-        /*
+-         * Peripherals, PCIe 32-bit MMIO to IO Macro 0
+-         */
+-        .base =3D AP_PCIE_MMIOL_BASE,
+-        .size =3D AP_PCIE_MMIOL_SIZE_PER_RC,
+-        .type =3D MOD_CMN700_MEM_REGION_TYPE_IO,
+-        .node_id =3D NODE_ID_HNP0,
+-    },
+-#if (PLATFORM_VARIANT =3D=3D 0 || PLATFORM_VARIANT =3D=3D 3)
+-    {
+-        /*
+-         * Peripherals, PCIe 32-bit MMIO to IO Macro 1
+-         */
+-        .base =3D AP_PCIE_MMIOL_BASE + (1 * AP_PCIE_MMIOL_SIZE_PER_RC),
+-        .size =3D AP_PCIE_MMIOL_SIZE_PER_RC,
+-        .type =3D MOD_CMN700_MEM_REGION_TYPE_IO,
+-        .node_id =3D NODE_ID_HNP1,
+-    },
+-    {
+-        /*
+-         * Peripherals, PCIe 32-bit MMIO to IO Macro 2
+-         */
+-        .base =3D AP_PCIE_MMIOL_BASE + (2 * AP_PCIE_MMIOL_SIZE_PER_RC),
+-        .size =3D AP_PCIE_MMIOL_SIZE_PER_RC,
+-        .type =3D MOD_CMN700_MEM_REGION_TYPE_IO,
+-        .node_id =3D NODE_ID_HNP2,
+-    },
+-    {
+-        /*
+-         * Peripherals, PCIe 32-bit MMIO to IO Macro 3
+-         */
+-        .base =3D AP_PCIE_MMIOL_BASE + (3 * AP_PCIE_MMIOL_SIZE_PER_RC),
+-        .size =3D AP_PCIE_MMIOL_SIZE_PER_RC,
+-        .type =3D MOD_CMN700_MEM_REGION_TYPE_IO,
+-        .node_id =3D NODE_ID_HNP3,
+-    },
+-#endif
+-    {
+-        /*
+-         * PCIe ECAM0 to IO Macro 0
+-         */
+-        .base =3D AP_PCIE_ECAM_BASE,
+-        .size =3D AP_PCIE_ECAM_SIZE_PER_RC,
+-        .type =3D MOD_CMN700_MEM_REGION_TYPE_IO,
+-        .node_id =3D NODE_ID_HNP0,
+-    },
+-#if (PLATFORM_VARIANT =3D=3D 0 || PLATFORM_VARIANT =3D=3D 3)
+-    {
+-        /*
+-         * PCIe ECAM0 to IO Macro 1
+-         */
+-        .base =3D AP_PCIE_ECAM_BASE + (1 * AP_PCIE_ECAM_SIZE_PER_RC),
+-        .size =3D AP_PCIE_ECAM_SIZE_PER_RC,
+-        .type =3D MOD_CMN700_MEM_REGION_TYPE_IO,
+-        .node_id =3D NODE_ID_HNP1,
+-    },
+-    {
+-        /*
+-         * PCIe ECAM0 to IO Macro 2
+-         */
+-        .base =3D AP_PCIE_ECAM_BASE + (2 * AP_PCIE_ECAM_SIZE_PER_RC),
+-        .size =3D AP_PCIE_ECAM_SIZE_PER_RC,
+-        .type =3D MOD_CMN700_MEM_REGION_TYPE_IO,
+-        .node_id =3D NODE_ID_HNP2,
+-    },
+-    {
+-        /*
+-         * PCIe ECAM0 to IO Macro 3
+-         */
+-        .base =3D AP_PCIE_ECAM_BASE + (3 * AP_PCIE_ECAM_SIZE_PER_RC),
+-        .size =3D AP_PCIE_ECAM_SIZE_PER_RC,
+-        .type =3D MOD_CMN700_MEM_REGION_TYPE_IO,
+-        .node_id =3D NODE_ID_HNP3,
+-    },
+-#endif
+-    {
+-        /*
+-         * Peripherals, PCIe 64-bit MMIO to IO Macro 0
+-         */
+-        .base =3D AP_PCIE_MMIOH_BASE,
+-        .size =3D AP_PCIE_MMIOH_SIZE_PER_RC,
+-        .type =3D MOD_CMN700_MEM_REGION_TYPE_IO,
+-        .node_id =3D NODE_ID_HNP0,
+-    },
+-#if (PLATFORM_VARIANT =3D=3D 0 || PLATFORM_VARIANT =3D=3D 3)
+-    {
+-        /*
+-         * Peripherals, PCIe 64-bit MMIO to IO Macro 1
+-         */
+-        .base =3D AP_PCIE_MMIOH_BASE + (1 * AP_PCIE_MMIOH_SIZE_PER_RC),
+-        .size =3D AP_PCIE_MMIOH_SIZE_PER_RC,
+-        .type =3D MOD_CMN700_MEM_REGION_TYPE_IO,
+-        .node_id =3D NODE_ID_HNP1,
+-    },
+-    {
+-        /*
+-         * Peripherals, PCIe 64-bit MMIO to IO Macro 2
+-         */
+-        .base =3D AP_PCIE_MMIOH_BASE + (2 * AP_PCIE_MMIOH_SIZE_PER_RC),
+-        .size =3D AP_PCIE_MMIOH_SIZE_PER_RC,
+-        .type =3D MOD_CMN700_MEM_REGION_TYPE_IO,
+-        .node_id =3D NODE_ID_HNP2,
+-    },
+-    {
+-        /*
+-         * Peripherals, PCIe 64-bit MMIO to IO Macro 3
+-         */
+-        .base =3D AP_PCIE_MMIOH_BASE + (3 * AP_PCIE_MMIOH_SIZE_PER_RC),
+-        .size =3D AP_PCIE_MMIOH_SIZE_PER_RC,
+-        .type =3D MOD_CMN700_MEM_REGION_TYPE_IO,
+-        .node_id =3D NODE_ID_HNP3,
+-    },
+ #endif
+     {
+         /*
+diff --git a/product/neoverse-rd/rdn2/scp_ramfw/config_cmn700.h b/produc=
t/neoverse-rd/rdn2/scp_ramfw/config_cmn700.h
+new file mode 100644
+index 000000000000..1423ad3e6ce9
+--- /dev/null
++++ b/product/neoverse-rd/rdn2/scp_ramfw/config_cmn700.h
+@@ -0,0 +1,110 @@
++/*
++ * Arm SCP/MCP Software
++ * Copyright (c) 2024, Arm Limited and Contributors. All rights reserve=
d.
++ *
++ * SPDX-License-Identifier: BSD-3-Clause
++ */
++
++#ifndef CONFIG_CMN700_H
++#define CONFIG_CMN700_H
++
++/* CCG ports available on the variant 2. */
++enum rdn2cfg2_cmn700_ccg_port {
++    CCG_PORT_0,
++    CCG_PORT_1,
++    CCG_PORT_2,
++    CCG_PORT_3,
++    CCG_PORT_4,
++    CCG_PER_CHIP,
++};
++
++/* Total RN-Fs (N2 CPUs) per chips for variant 2. */
++#define RNF_PER_CHIP_CFG2 4
++
++/*
++ * CMN700 nodes
++ */
++#if (PLATFORM_VARIANT =3D=3D 0)
++#    define MEM_CNTRL0_ID 64
++#    define MEM_CNTRL1_ID 128
++#    define MEM_CNTRL2_ID 192
++#    define MEM_CNTRL3_ID 256
++#    define MEM_CNTRL4_ID 108
++#    define MEM_CNTRL5_ID 172
++#    define MEM_CNTRL6_ID 234
++#    define MEM_CNTRL7_ID 298
++
++#    define NODE_ID_HND  260
++#    define NODE_ID_HNI0 0
++#    define NODE_ID_HNP0 324
++#    define NODE_ID_HNP1 340
++#    define NODE_ID_HNP2 348
++#    define NODE_ID_HNP3 362
++#    define NODE_ID_HNP4 364
++#    define NODE_ID_SBSX 196
++
++#    define NODE_ID_NON_PCIE_IO_MACRO NODE_ID_HNP4
++
++#    define MESH_SIZE_X 6
++#    define MESH_SIZE_Y 6
++
++#elif (PLATFORM_VARIANT =3D=3D 1)
++#    define MEM_CNTRL0_ID 32
++#    define MEM_CNTRL1_ID 64
++
++#    define NODE_ID_HND  68
++#    define NODE_ID_HNI0 0
++#    define NODE_ID_HNP0 2
++#    define NODE_ID_HNP1 3
++#    define NODE_ID_SBSX 66
++
++#    define NODE_ID_NON_PCIE_IO_MACRO NODE_ID_HNP1
++
++#    define MESH_SIZE_X 3
++#    define MESH_SIZE_Y 3
++
++#elif (PLATFORM_VARIANT =3D=3D 2)
++#    define MEM_CNTRL0_ID 108
++#    define MEM_CNTRL1_ID 172
++#    define MEM_CNTRL2_ID 234
++#    define MEM_CNTRL3_ID 298
++
++#    define NODE_ID_HND  256
++#    define NODE_ID_HNI0 0
++#    define NODE_ID_HNP0 0x144
++#    define NODE_ID_HNP1 0x154
++#    define NODE_ID_HNP2 0x15c
++#    define NODE_ID_HNP3 0x16a
++#    define NODE_ID_SBSX 196
++
++#    define NODE_ID_NON_PCIE_IO_MACRO NODE_ID_HNP1
++
++#    define MESH_SIZE_X 6
++#    define MESH_SIZE_Y 6
++
++#elif (PLATFORM_VARIANT =3D=3D 3)
++#    define MEM_CNTRL0_ID 16
++#    define MEM_CNTRL1_ID 1168
++#    define MEM_CNTRL2_ID 8
++#    define MEM_CNTRL3_ID 1160
++#    define MEM_CNTRL4_ID 24
++#    define MEM_CNTRL5_ID 1176
++#    define MEM_CNTRL6_ID 32
++#    define MEM_CNTRL7_ID 1184
++
++#    define NODE_ID_HND  42
++#    define NODE_ID_HNI0 256
++#    define NODE_ID_HNP0 44
++#    define NODE_ID_HNP1 298
++#    define NODE_ID_HNP2 554
++#    define NODE_ID_HNP3 682
++#    define NODE_ID_HNP4 938
++#    define NODE_ID_SBSX 172
++
++#    define NODE_ID_NON_PCIE_IO_MACRO NODE_ID_HNP4
++
++#    define MESH_SIZE_X 10
++#    define MESH_SIZE_Y 6
++#endif
++
++#endif /* CONFIG_CMN700_H */
+diff --git a/product/neoverse-rd/rdn2/scp_ramfw/config_pcie_integ_ctrl.c=
 b/product/neoverse-rd/rdn2/scp_ramfw/config_pcie_integ_ctrl.c
+index 8ebc641f81cb..255a469ea03f 100644
+--- a/product/neoverse-rd/rdn2/scp_ramfw/config_pcie_integ_ctrl.c
++++ b/product/neoverse-rd/rdn2/scp_ramfw/config_pcie_integ_ctrl.c
+@@ -1,6 +1,6 @@
+ /*
+  * Arm SCP/MCP Software
+- * Copyright (c) 2021-2023, Arm Limited and Contributors. All rights re=
served.
++ * Copyright (c) 2021-2024, Arm Limited and Contributors. All rights re=
served.
+  *
+  * SPDX-License-Identifier: BSD-3-Clause
+  */
+@@ -53,35 +53,6 @@
+ #endif
+=20
+ static const struct fwk_element pcie_integ_ctrl_element_table[] =3D {
+-    IO_MACRO_ELEMENT_CONFIG(
+-        0,
+-        PCIE_INTEG_CTRL_REG_BASE(0),
+-        AP_PCIE_ECAM_SIZE_PER_RC,
+-        AP_PCIE_MMIOL_SIZE_PER_RC,
+-        AP_PCIE_MMIOH_SIZE_PER_RC),
+-
+-#if (PLATFORM_VARIANT =3D=3D 0 || PLATFORM_VARIANT =3D=3D 3)
+-    IO_MACRO_ELEMENT_CONFIG(
+-        1,
+-        PCIE_INTEG_CTRL_REG_BASE(1),
+-        AP_PCIE_ECAM_SIZE_PER_RC,
+-        AP_PCIE_MMIOL_SIZE_PER_RC,
+-        AP_PCIE_MMIOH_SIZE_PER_RC),
+-
+-    IO_MACRO_ELEMENT_CONFIG(
+-        2,
+-        PCIE_INTEG_CTRL_REG_BASE(2),
+-        AP_PCIE_ECAM_SIZE_PER_RC,
+-        AP_PCIE_MMIOL_SIZE_PER_RC,
+-        AP_PCIE_MMIOH_SIZE_PER_RC),
+-
+-    IO_MACRO_ELEMENT_CONFIG(
+-        3,
+-        PCIE_INTEG_CTRL_REG_BASE(3),
+-        AP_PCIE_ECAM_SIZE_PER_RC,
+-        AP_PCIE_MMIOL_SIZE_PER_RC,
+-        AP_PCIE_MMIOH_SIZE_PER_RC),
+-#endif
+     {
+         .name =3D "Non-PCIe IO Macro",
+         .data =3D &((struct mod_pcie_integ_ctrl_config) {
+diff --git a/product/neoverse-rd/rdn2/scp_ramfw/config_pcie_setup.c b/pr=
oduct/neoverse-rd/rdn2/scp_ramfw/config_pcie_setup.c
+new file mode 100644
+index 000000000000..720236c3f446
+--- /dev/null
++++ b/product/neoverse-rd/rdn2/scp_ramfw/config_pcie_setup.c
+@@ -0,0 +1,153 @@
++/*
++ * Arm SCP/MCP Software
++ * Copyright (c) 2024, Arm Limited and Contributors. All rights reserve=
d.
++ *
++ * SPDX-License-Identifier: BSD-3-Clause
++ */
++
++#include "clock_soc.h"
++#include "config_cmn700.h"
++#include "platform_def.h"
++#include "platform_sds.h"
++#include "scp_css_mmap.h"
++#include "scp_software_mmap.h"
++
++#include <mod_apremap.h>
++#include <mod_cmn700.h>
++#include <mod_pcie_integ_ctrl.h>
++#include <mod_pcie_setup.h>
++
++#include <fwk_id.h>
++#include <fwk_module.h>
++#include <fwk_module_idx.h>
++
++#define ECAM_BASE_ADDRESS              (0x1010000000ULL)
++#define MMIOH_BASE_ADDRESS             (0x4000000000ULL)
++#define CHIP_ADDRESS_SPACE_SIZE        (UINT64_C(64) * FWK_TIB)
++#define CHIP_ADDRESS_SPACE_OFFSET(idx) (idx * CHIP_ADDRESS_SPACE_SIZE)
++/* PCIe ECAM and MMIO addresses */
++#define CHIP_PCIE_ECAM_SIZE      (0x40000000UL)
++#define CHIP_PCIE_MMIOH_SIZE     (0x4000000000ULL)
++#define CHIP_PCIE_BUS_SIZE       256
++#define CHIP_PCIE_MMIOL_SIZE     (0x8000000UL)
++#define CHIP0_PCIE_MMIOL_BASE    (0x60000000UL)
++#define CHIP1_PCIE_MMIOL_BASE    (CHIP0_PCIE_MMIOL_BASE + CHIP_PCIE_MMI=
OL_SIZE)
++#define CHIP2_PCIE_MMIOL_BASE    (CHIP1_PCIE_MMIOL_BASE + CHIP_PCIE_MMI=
OL_SIZE)
++#define CHIP3_PCIE_MMIOL_BASE    (CHIP2_PCIE_MMIOL_BASE + CHIP_PCIE_MMI=
OL_SIZE)
++#define NUMBER_OF_ENDPOINTS      4
++#define NUMBER_OF_CHIPS          4
++#define SMMU_REGISTER_BLOCK_BASE 0x40000000
++#define SMMU_REGISTER_BLOCK_SIZE 0x2000000
++#define SMMU_REGISTER_BLOCK_ADDRESS(idx) \
++    (SMMU_REGISTER_BLOCK_BASE + (idx * SMMU_REGISTER_BLOCK_SIZE))
++#define CHIP_MEMMAP(idx) \
++    { \
++        .translation =3D CHIP_ADDRESS_SPACE_SIZE * idx, \
++        .mmap =3D { \
++            .ecam =3D { \
++                .start =3D ECAM_BASE_ADDRESS, \
++                .size =3D CHIP_PCIE_ECAM_SIZE, \
++            }, \
++            .mmiol =3D { \
++                .start =3D CHIP##idx##_PCIE_MMIOL_BASE, \
++                .size =3D CHIP_PCIE_MMIOL_SIZE, \
++            }, \
++            .mmioh =3D { \
++                .start =3D MMIOH_BASE_ADDRESS, \
++                .size =3D CHIP_PCIE_MMIOH_SIZE \
++            }, \
++            .bus =3D { \
++                .start =3D 0, \
++                .size =3D CHIP_PCIE_BUS_SIZE \
++            } \
++        }, \
++        .cmn_id =3D FWK_ID_MODULE(FWK_MODULE_IDX_CMN700), \
++        .io_block_id =3D FWK_ID_MODULE(FWK_MODULE_IDX_PCIE_INTEG_CTRL),=
 \
++        .cmn_api_id =3D FWK_ID_API(FWK_MODULE_IDX_CMN700, \
++                                 MOD_CMN700_API_IDX_MAP_IO_REGION), \
++        .io_block_api_id =3D FWK_ID_API(FWK_MODULE_IDX_PCIE_INTEG_CTRL,=
 \
++                                      MOD_PCIE_INTEG_CTRL_API_IDX_MAP_R=
EGION), \
++        .address_remapper_id =3D FWK_ID_MODULE(FWK_MODULE_IDX_APREMAP),=
 \
++        .address_remapper_api_id =3D FWK_ID_API(FWK_MODULE_IDX_APREMAP,=
 \
++                                          MOD_APREMAP_API_IDX_AP_MEM_RW=
),\
++        .ep_interrupt_ids =3D ((uint64_t [NUMBER_OF_ENDPOINTS]) { \
++                0, \
++                0x10000, \
++                0x20000, \
++                0x30000, \
++                }), \
++        .ep_count =3D NUMBER_OF_ENDPOINTS \
++    }
++
++#define IO_MACRO_EP_CONFIG(x40_en, x41_en, x8_en, x16_en) \
++    ((struct mod_pcie_setup_ep_config[4]){ \
++        { .valid =3D x40_en, \
++          .allow_ns_access =3D true, \
++          .rp_node_id =3D MOD_PCIE_INTEG_CTRL_NODE_X4_0 }, \
++        { .valid =3D x41_en, \
++          .allow_ns_access =3D true, \
++          .rp_node_id =3D MOD_PCIE_INTEG_CTRL_NODE_X4_1 }, \
++        { .valid =3D x8_en, \
++          .allow_ns_access =3D true, \
++          .rp_node_id =3D MOD_PCIE_INTEG_CTRL_NODE_X8 }, \
++        { .valid =3D x16_en, \
++          .allow_ns_access =3D true, \
++          .rp_node_id =3D MOD_PCIE_INTEG_CTRL_NODE_X16 }, \
++    })
++
++#define IO_MACRO_PCIE_ELEMENT_CONFIG(idx, x40_en, x41_en, x8_en, x16_en=
) \
++    { \
++        .name =3D "IO Macro " #idx, \
++        .data =3D &((struct mod_pcie_setup_config){ \
++            .reg_base =3D PCIE_INTEG_CTRL_REG_BASE(idx), \
++            .cmn_node_id =3D NODE_ID_HNP##idx, \
++            .block_id =3D idx, \
++            .smmu_base =3D SMMU_REGISTER_BLOCK_ADDRESS(idx), \
++            .sds_struct_id =3D PLATFORM_SDS_PCIE_MMAP, \
++            .ep_config =3D IO_MACRO_EP_CONFIG(x40_en, x41_en, x8_en, x1=
6_en) }) \
++    }
++
++#if (PLATFORM_VARIANT =3D=3D 0 || PLATFORM_VARIANT =3D=3D 3)
++#    define NON_PCIE_IO_MACRO_REG_BASE PCIE_INTEG_CTRL_REG_BASE(4)
++#elif (PLATFORM_VARIANT =3D=3D 1) || \
++    (PLATFORM_VARIANT =3D=3D 2) /* RD-N2 Cfg1 and RD-N2-Cfg2 */
++#    define NON_PCIE_IO_MACRO_REG_BASE PCIE_INTEG_CTRL_REG_BASE(1)
++#endif
++
++static const struct fwk_element pcie_setup_element_table[] =3D {
++#if (PLATFORM_VARIANT =3D=3D 1)
++    IO_MACRO_PCIE_ELEMENT_CONFIG(0, true, true, true, true),
++#else
++    IO_MACRO_PCIE_ELEMENT_CONFIG(0, false, false, false, true),
++#endif
++
++#if (PLATFORM_VARIANT =3D=3D 0 || PLATFORM_VARIANT =3D=3D 3)
++    IO_MACRO_PCIE_ELEMENT_CONFIG(1, false, false, false, true),
++
++    IO_MACRO_PCIE_ELEMENT_CONFIG(2, false, false, false, true),
++
++    IO_MACRO_PCIE_ELEMENT_CONFIG(3, false, false, false, true),
++#endif
++    { 0 }
++};
++
++static const struct mod_pcie_setup_module_config module_config =3D {
++    .resource_info_count =3D NUMBER_OF_CHIPS,
++    .resource_info =3D ((struct mod_pcie_setup_resource_info[NUMBER_OF_=
CHIPS]) {
++        CHIP_MEMMAP(0),
++#if (PLATFORM_VARIANT =3D=3D 2)
++            CHIP_MEMMAP(1), CHIP_MEMMAP(2), CHIP_MEMMAP(3),
++#endif
++    }),
++};
++
++static const struct fwk_element *pcie_setup_get_element_table(
++    fwk_id_t module_id)
++{
++    return pcie_setup_element_table;
++}
++
++struct fwk_module_config config_pcie_setup =3D {
++    .data =3D &module_config,
++    .elements =3D FWK_MODULE_DYNAMIC_ELEMENTS(pcie_setup_get_element_ta=
ble),
++};
+diff --git a/product/neoverse-rd/rdn2/scp_ramfw/config_sds.c b/product/n=
eoverse-rd/rdn2/scp_ramfw/config_sds.c
+index cf6c0bd20f64..a65dc161ae48 100644
+--- a/product/neoverse-rd/rdn2/scp_ramfw/config_sds.c
++++ b/product/neoverse-rd/rdn2/scp_ramfw/config_sds.c
+@@ -1,6 +1,6 @@
+ /*
+  * Arm SCP/MCP Software
+- * Copyright (c) 2020-2023, Arm Limited and Contributors. All rights re=
served.
++ * Copyright (c) 2020-2024, Arm Limited and Contributors. All rights re=
served.
+  *
+  * SPDX-License-Identifier: BSD-3-Clause
+  */
+@@ -101,6 +101,15 @@ static struct fwk_element sds_element_table[] =3D {
+                 .finalize =3D true,
+                 }),
+     },
++    [PLATFORM_SDS_PCIE_MMAP_IDX] =3D {
++        .name =3D "PCIE MMAP",
++        .data =3D &((struct mod_sds_structure_desc){
++                .id =3D PLATFORM_SDS_PCIE_MMAP,
++                .size =3D PLATFORM_SDS_PCIE_MMAP_SIZE,
++                .region_id =3D PLATFORM_SDS_REGION_SECURE,
++                .finalize =3D true,
++                }),
++    },
+     [PLATFORM_SDS_IDX_COUNT] =3D { 0 }, /* Termination description. */
+ };
+=20
diff --git a/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0010-module=
-cxl-add-support-for-CXL.patch b/meta-arm-bsp/recipes-bsp/scp-firmware/fi=
les/rdn2/0010-module-cxl-add-support-for-CXL.patch
new file mode 100644
index 000000000000..2d18b8dc2255
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0010-module-cxl-ad=
d-support-for-CXL.patch
@@ -0,0 +1,775 @@
+From 3505f17e0016fe3333e6ac1fa2082044107b6d4d Mon Sep 17 00:00:00 2001
+From: Sayanta Pattanayak <sayanta.pattanayak@arm.com>
+Date: Mon, 10 Jan 2022 18:35:58 +0530
+Subject: [PATCH] module/cxl: add support for CXL
+
+Pcie_enumeration module invokes the CXL module API for discovering PCIe
+device with extended CXL capability. Internally CXL module also looks
+for CXL Device with DOE capability. Once DOE capability is found, then
+execute DOE operation to fetch CDAT structures, which carry
+information about CXL Device Memory range, type of memory etc. Based on
+CDAT structure information and CXL device memory range supported, CMN700
+runtime API will be invoked for mapping designated Host address space to
+CXL device memory area.
+
+Signed-off-by: Sayanta Pattanayak <sayanta.pattanayak@arm.com>
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/referen=
ce-design/platsw/scp-firmware/-/commit/86701ec35b8a1d4c6f290884fccda3be1b=
9a1d1c]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ module/cxl/CMakeLists.txt                     |  20 +
+ module/cxl/Module.cmake                       |   9 +
+ module/cxl/include/mod_cxl.h                  | 243 +++++++++++
+ module/cxl/src/Makefile                       |  11 +
+ module/cxl/src/mod_cxl.c                      | 406 ++++++++++++++++++
+ .../neoverse-rd/rdn2/scp_ramfw/Firmware.cmake |   5 +-
+ 6 files changed, 693 insertions(+), 1 deletion(-)
+ create mode 100644 module/cxl/CMakeLists.txt
+ create mode 100644 module/cxl/Module.cmake
+ create mode 100644 module/cxl/include/mod_cxl.h
+ create mode 100644 module/cxl/src/Makefile
+ create mode 100644 module/cxl/src/mod_cxl.c
+
+diff --git a/module/cxl/CMakeLists.txt b/module/cxl/CMakeLists.txt
+new file mode 100644
+index 000000000000..fc712a2ebc07
+--- /dev/null
++++ b/module/cxl/CMakeLists.txt
+@@ -0,0 +1,20 @@
++#
++# Arm SCP/MCP Software
++# Copyright (c) 2024, Arm Limited and Contributors. All rights reserved=
.
++#
++# SPDX-License-Identifier: BSD-3-Clause
++#
++
++add_library(${SCP_MODULE_TARGET} SCP_MODULE)
++
++target_include_directories(
++    ${SCP_MODULE_TARGET}
++    PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/include")
++
++target_sources(
++    ${SCP_MODULE_TARGET}
++    PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/src/mod_cxl.c")
++
++target_link_libraries (
++    ${SCP_MODULE_TARGET} PRIVATE module-apremap module-sds
++                                 module-pcie_discovery module-cmn700)
+diff --git a/module/cxl/Module.cmake b/module/cxl/Module.cmake
+new file mode 100644
+index 000000000000..99c426e678e5
+--- /dev/null
++++ b/module/cxl/Module.cmake
+@@ -0,0 +1,9 @@
++#
++# Arm SCP/MCP Software
++# Copyright (c) 2024, Arm Limited and Contributors. All rights reserved=
.
++#
++# SPDX-License-Identifier: BSD-3-Clause
++#
++
++set(SCP_MODULE "cxl")
++set(SCP_MODULE_TARGET "module-cxl")
+diff --git a/module/cxl/include/mod_cxl.h b/module/cxl/include/mod_cxl.h
+new file mode 100644
+index 000000000000..8ae399dcab1f
+--- /dev/null
++++ b/module/cxl/include/mod_cxl.h
+@@ -0,0 +1,243 @@
++/*
++ * Arm SCP/MCP Software
++ * Copyright (c) 2024, Arm Limited and Contributors. All rights reserve=
d.
++ *
++ * SPDX-License-Identifier: BSD-3-Clause
++ *
++ * Description:
++ *     CXL module header file.
++ */
++
++#ifndef MOD_CXL_H
++#define MOD_CXL_H
++
++#include <fwk_macros.h>
++
++#include <stdbool.h>
++#include <stdint.h>
++
++#define WORD_MASK     UINT64_C(0xFFFFFFFF)
++#define WORD_SHIFT    UINT64_C(32)
++
++/* Extended Capabilities (PCI-X 2.0 and Express) */
++#define PCI_EXT_CAP_ID(header)         ((header) & 0x0000ffff)
++#define PCI_EXT_CAP_VER(header)        (((header) >> 16) & 0xf)
++#define PCI_EXT_CAP_NEXT(header)       (((header) >> 20) & 0xfff)
++#define PCI_CFG_SPACE_SIZE             256
++#define PCI_CFG_SPACE_EXP_SIZE         4096
++
++/* PCIe DVSEC for CXL Device */
++#define DVSEC_CXL_HEADER1              0x4
++#define DVSEC_VENDOR_ID_MASK           0xFFFF
++#define DVSEC_CXL_VENDOR_ID            0x1E98
++#define DVSEC_REVISION_MASK            0xF
++#define DVSEC_REVISION_BIT_POS         16
++#define DVSEC_CXL_REVISION             0x1
++
++#define DVSEC_CXL_HEADER2              0x8
++#define DVSEC_CXL_DEVICE_ID_MASK       0xFFFF
++#define DVSEC_CXL_DEVICE_ID            0x0
++
++#define DVSEC_CXL_CTRL_STATUS          0xC
++#define DVSEC_CXL_CTRL_STATUS_2        0x10
++#define DVSEC_CXL_LOCK_CAP2            0x14
++#define DVSEC_CXL_RANGE_1_SIZE_HIGH    0x18
++#define DVSEC_CXL_RANGE_1_SIZE_LOW     0x1C
++#define DVSEC_CXL_RANGE_1_BASE_HIGH    0x20
++#define DVSEC_CXL_RANGE_1_BASE_LOW     0x24
++#define DVSEC_CXL_RANGE_2_SIZE_HIGH    0x28
++#define DVSEC_CXL_RANGE_2_SIZE_LOW     0x2C
++#define DVSEC_CXL_RANGE_2_BASE_HIGH    0x30
++#define DVSEC_CXL_RANGE_2_BASE_LOW     0x34
++
++#define CXL_DEVICE_CAP_ARRAY_REG1      0x0
++#define CXL_DEVICE_CAP_ARRAY_REG2      0x4
++#define CXL_DEVICE_CAP1_HEADER_REG1    0x10
++#define CXL_DEVICE_CAP1_HEADER_REG2    0x14
++#define CXL_DEVICE_CAP1_HEADER_REG3    0x18
++#define CXL_DEVICE_CAP2_HEADER_REG1    0x20
++#define CXL_DEVICE_CAP2_HEADER_REG2    0x24
++#define CXL_DEVICE_CAP2_HEADER_REG3    0x28
++
++#define MAILBOX_CAP_REG                0x0
++#define MAILBOX_CONTROL_REG            0x4
++#define MAILBOX_COMMAND_REG1           0x8
++#define MAILBOX_COMMAND_REG2           0xC
++#define MAILBOX_STATUS_REG1            0x10
++#define MAILBOX_STATUS_REG2            0x14
++#define MAILBOX_BG_CMD_STATUS_REG      0x18
++#define MAILBOX_COMMAND_PAYLOAD_REG    0x20
++
++#define CXLDEV_MBOX_CTRL_DOORBELL      BIT(0)
++
++#define DOE_DATA_OBJ_HEADER_1          0x0
++#define DOE_DATA_OBJ_HEADER_2          0x4
++
++#define DOE_CAPABILITIES_REG           0x4
++#define DOE_CONTROL_REG                0x8
++#define DOE_STATUS_REG                 0xC
++#define DOE_WRITE_DATA_MAILBOX_REG     0x10
++#define DOE_READ_DATA_MAILBOX_REG      0x14
++
++#define PCIE_DVSEC_ID                  0x23
++#define PCIE_DOE_ID                    0x2E
++
++#define DOE_DATA_OBJECT_LENGTH         0x0003ffff
++#define CXL_DOE_TABLE_ENTRY_HANDLE     0xffff0000
++#define CXL_DOE_TABLE_ENTRY_HANDLE_LAST 0xffff
++
++#define   DOE_STAT_DOE_BUSY            UINT32_C(0x1)
++#define   DOE_STAT_DATA_OBJ_READY      (UINT32_C(0x1) << 31)
++#define   DOE_CTRL_DOE_GO              (UINT32_C(0x1) << 31)
++
++/*!
++ * \brief Data object header
++ *
++ * \details Data Object Exchange(DOE) Header1 and Header2 put together.
++ *      Reference taken from PCI-SIG ECN and
++ *      CXL Specification (Revision 3.0, Version 0.7).
++ */
++struct DOEHeader {
++    uint16_t vendor_id;
++    uint8_t data_obj_type;
++    uint8_t reserved;
++    uint32_t length;
++};
++
++#define DOE_DATA_OBJ_TYPE_COMPLIANCE   0x0
++#define DOE_DATA_OBJ_TYPE_CDAT         0x2
++
++/*!
++ * \brief DOE read request data
++ *
++ * \details DOE read request data structure. For CXL, DOE requests are =
made
++ *      to read CDAT tables.
++ *      Reference taken from CXL Specification (Revision 3.0, Version 0=
.7).
++ */
++struct cxl_cdat_read_entry_req {
++    struct DOEHeader header;
++    uint8_t req_code;
++    uint8_t table_type;
++    uint16_t entry_handle;
++};
++
++#define CXL_CDAT_DOE_ENTRYHANDLE_LAST_ENTRY  0xFFFF
++/* Size in DW(4 Bytes) */
++#define CDAT_READ_ENTRY_REQ_SIZE    3
++
++/*!
++ * \brief DOE read response data
++ *
++ * \details DOE read response data structure. For CXL, DOE responses ca=
rry
++ *      information about CDAT tables.
++ *      Reference taken from CXL Specification (Revision 3.0, Version 0=
.7).
++ */
++struct cxl_cdat_read_entry_resp {
++    struct DOEHeader header;
++    uint8_t rsp_code;
++    uint8_t table_type;
++    uint16_t entry_handle;
++    uint32_t cdat_table[32];
++};
++
++/* Size in DW(4 Bytes) */
++#define CDAT_READ_ENTRY_RESP_SIZE    3
++
++/*!
++ * \brief Coherent Device Attribute Table(CDAT) Header
++ *
++ * \details CDAT header, which is followed by variable number of CDAT s=
tructures.
++ *      Reference taken from CDAT Specification (Revision 1.02).
++ */
++struct cdat_table_header {
++    uint32_t length;
++    uint8_t revision;
++    uint8_t checksum;
++    uint8_t reserved[6];
++    uint32_t sequence;
++};
++
++/* Size in DW(4 Bytes) */
++#define CDAT_TABLE_HEADER_SIZE    4
++
++/*!
++ * \brief Device Scoped Memory Affinity Structure (DSMAS)
++ *
++ * \details DSMAS returns Device Physical Address(DPA) range and it's a=
ttributes.
++ *      Reference taken from CDAT Specification (Revision 1.02).
++ */
++struct cdat_dsmas {
++    uint8_t type;
++    uint8_t reserved_1;
++    uint16_t length;
++    uint8_t DSMADhandle;
++    uint8_t flags;
++    uint16_t reserved_2;
++    uint64_t DPA_base;
++    uint64_t DPA_length;
++};
++
++/* Size in DW(4 Bytes) */
++#define CDAT_STRUCTURE_DSMAS_SIZE   6
++
++/* Size in DW(4 Bytes) */
++#define CDAT_STRUCTURE_DSLBIS_SIZE   6
++
++struct cxl_cdat_dsmas_doe_resp {
++    struct cxl_cdat_read_entry_resp resp;
++    struct cdat_table_header header;
++    struct cdat_dsmas       dsmas;
++};
++
++/*!
++ * \brief Type of CDAT structures
++ */
++enum cdat_structure_type {
++    CDAT_STRUCTURE_DSMAS =3D 0,
++    CDAT_STRUCTURE_DSLBIS,
++    CDAT_STRUCTURE_DSMSCIS,
++    CDAT_STRUCTURE_DSIS,
++    CDAT_STRUCTURE_DSEMTS,
++    CDAT_STRUCTURE_SSLBIS,
++    CDAT_STRUCTURE_COUNT
++};
++
++struct cxl_mem_region {
++    uint64_t cxl_mem_base;
++    uint64_t free_cxl_mem_base;
++    uint64_t cxl_mem_size;
++};
++
++/*!
++ * \brief Module interface.
++ */
++struct mod_cxl_api {
++    /*!
++     * \brief Find out whether a PCIe device supports CXL extended capa=
bility.
++     *
++     * \param Ecam base address of PCIe device, which will be  checked =
for
++     *      device capability.
++     */
++    void (*find_cxl_cap)(uint64_t config_base);
++
++    /*!
++     * \brief Call CMN api to map host address space to CXL mem region.
++     */
++    void (*map_cxl_mem_region)(void);
++};
++
++/*!
++ * \brief Remote memory details
++ *
++ * \details It will hold combined details of host address space and
++ *      device address space.
++ */
++struct remote_memory_config {
++    uint32_t  addressbaselow;
++    uint32_t  addressbasehigh;
++    uint32_t  lengthlow;
++    uint32_t  lengthhigh;
++};
++
++void update_cxl_mem_region(uint64_t mem_base, uint64_t size);
++#endif /* MOD_CXL_H */
+diff --git a/module/cxl/src/Makefile b/module/cxl/src/Makefile
+new file mode 100644
+index 000000000000..f5c65bf4d324
+--- /dev/null
++++ b/module/cxl/src/Makefile
+@@ -0,0 +1,11 @@
++#
++# Arm SCP/MCP Software
++# Copyright (c) 2024, Arm Limited and Contributors. All rights reserved=
.
++#
++# SPDX-License-Identifier: BSD-3-Clause
++#
++
++BS_LIB_NAME :=3D CXL
++BS_LIB_SOURCES =3D mod_cxl.c
++
++include $(BS_DIR)/lib.mk
+diff --git a/module/cxl/src/mod_cxl.c b/module/cxl/src/mod_cxl.c
+new file mode 100644
+index 000000000000..6e6e47dcd257
+--- /dev/null
++++ b/module/cxl/src/mod_cxl.c
+@@ -0,0 +1,406 @@
++/*
++ * Arm SCP/MCP Software
++ * Copyright (c) 2024, Arm Limited and Contributors. All rights reserve=
d.
++ *
++ * SPDX-License-Identifier: BSD-3-Clause
++ *
++ * Description:
++ *     CXL module for discovering CXL capable PCIe device.
++ *     Execute DOE operation.
++ */
++
++#include <interface_cmn.h>
++
++#include <mod_apremap.h>
++#include <mod_cxl.h>
++#include <mod_pcie_discovery.h>
++
++#include <fwk_assert.h>
++#include <fwk_event.h>
++#include <fwk_id.h>
++#include <fwk_list.h>
++#include <fwk_log.h>
++#include <fwk_mm.h>
++#include <fwk_module.h>
++#include <fwk_module_idx.h>
++#include <fwk_notification.h>
++#include <fwk_status.h>
++
++#define MOD_NAME "[PCIE_CXL] "
++
++#define MAX_REMOTE_MEM  5
++
++/* AP remap Adress read write APIs */
++static struct interface_address_remapper_rw_api *remapper_rw_api;
++
++/* APIs to configure CMN700 moudle */
++static struct interface_cmn_memmap_rnsam_api *cmn_api;
++
++/* AP remap Address translation enable/disable APIs */
++struct mod_apremap_cmn_atrans_api *apremap_cmn_atrans_api;
++
++static struct remote_memory_config remote_mem[MAX_REMOTE_MEM];
++static uint32_t next_remote_mem;
++static struct cxl_mem_region host_cxl_mem;
++static uint64_t remote_mem_size;
++
++int is_doe_busy(uint64_t doe_stat_reg,
++                struct pcie_discovery_rw_api rw_api)
++{
++    uint32_t doe_stat_val;
++
++    doe_stat_val =3D rw_api.read32(doe_stat_reg);
++    if (doe_stat_val & DOE_STAT_DOE_BUSY)
++        return FWK_E_BUSY;
++
++    return FWK_SUCCESS;
++}
++
++static void update_cdat_data(uint32_t *doe_resp_cdat_data, uint16_t len=
gth)
++{
++    uint32_t cur_index;
++    struct cdat_dsmas *dsmas =3D NULL;
++    uint64_t dev_phys_addr;
++
++    /* skipping the CDAT header. */
++    cur_index =3D 4;
++    while (cur_index < length) {
++        switch ((doe_resp_cdat_data[cur_index] & 0xff)) {
++        case CDAT_STRUCTURE_DSMAS:
++            dsmas =3D (struct cdat_dsmas *)(&(doe_resp_cdat_data[cur_in=
dex]));
++            dev_phys_addr =3D host_cxl_mem.free_cxl_mem_base + dsmas->D=
PA_base;
++            remote_mem[next_remote_mem].addressbaselow =3D
++                dev_phys_addr & WORD_MASK;
++            remote_mem[next_remote_mem].addressbasehigh =3D
++                (dev_phys_addr >> WORD_SHIFT) & WORD_MASK;
++            remote_mem[next_remote_mem].lengthlow =3D
++                dsmas->DPA_length & WORD_MASK;
++            remote_mem[next_remote_mem].lengthhigh =3D
++                dsmas->DPA_length >> WORD_SHIFT;
++            host_cxl_mem.free_cxl_mem_base +=3D dsmas->DPA_length;
++            next_remote_mem++;
++            cur_index +=3D CDAT_STRUCTURE_DSMAS_SIZE;
++            remote_mem_size +=3D dsmas->DPA_length;
++            break;
++        case CDAT_STRUCTURE_DSLBIS:
++            cur_index +=3D CDAT_STRUCTURE_DSLBIS_SIZE;
++            break;
++        default:
++            break;
++        }
++    }
++
++    return;
++}
++
++/* Receive DOE response data a DWORD at a time. */
++
++static uint16_t doe_receive_response(uint64_t doe_base,
++                             struct pcie_discovery_rw_api rw_api)
++{
++    uint32_t doe_resp_cdat_data[15] =3D {};
++    uint32_t cur_index =3D 0;
++    uint32_t data;
++    uint32_t val;
++    uint64_t reg;
++    uint16_t length;
++    uint16_t entry_handle =3D 0;
++
++    reg =3D doe_base + DOE_STATUS_REG;
++    val =3D rw_api.read32(reg);
++
++    if (val & DOE_STAT_DATA_OBJ_READY) {
++        cur_index =3D 0;
++        reg =3D doe_base + DOE_READ_DATA_MAILBOX_REG;
++
++        /* Read the DOE header. */
++        data =3D rw_api.read32(reg);
++        rw_api.write32(reg, 0x1);
++
++        /* Read the DOE Header 2 for data length. */
++        data =3D rw_api.read32(reg);
++        length =3D data & DOE_DATA_OBJECT_LENGTH;
++        rw_api.write32(reg, 0x1);
++
++        if (length < 2) {
++            FWK_LOG_WARN(MOD_NAME " DOE data read error \n");
++            return 0;
++        }
++
++        /* Read DOE read entry response header. */
++        data =3D rw_api.read32(reg);
++        entry_handle =3D ((data & CXL_DOE_TABLE_ENTRY_HANDLE) >> 16);
++        rw_api.write32(reg, 0x1);
++
++        length -=3D 3;
++        while (cur_index < length) {
++            doe_resp_cdat_data[cur_index] =3D rw_api.read32(reg);
++            cur_index++;
++            rw_api.write32(reg, 0x1);
++        }
++
++        update_cdat_data(doe_resp_cdat_data, length);
++    }
++
++    return entry_handle;
++}
++
++/*
++ * Execute DOE command to fetch CDAT structures.
++ *
++ * The steps include -
++ * 1. System firmware checks that the DOE Busy bit is Clear.
++ * 2. System firmware writes entire data object a DWORD at a time via
++ *    DOE Write Data Mailbox register.
++ * 3. System firmware writes 1b to the DOE Go bit.
++ * 4. The DOE instance consumes the DOE request from the DOE mailbox.
++ * 5. The DOE instance generates a DOE Response and Sets Data Object Re=
ady bit.
++ * 6. System firmware polls the Data Object Ready bit and, provided it =
is Set,
++ *    reads data from the DOE Read Data Mailbox and writes to the DOE R=
ead Data
++ *    Mailbox to indicate a successful read, a DWORD at a time until th=
e entire
++ *    DOE Response is read.
++ *
++ */
++static void send_doe_command(uint64_t doe_base,
++                             struct pcie_discovery_rw_api rw_api)
++{
++    uint32_t val;
++    uint64_t reg;
++    uint32_t cur_index =3D 0;
++    struct cxl_cdat_read_entry_req cxl_doe_req;
++
++    /* CDAT DOE Request header & Read entry request object */
++    cxl_doe_req.header.vendor_id =3D DVSEC_CXL_VENDOR_ID;
++    cxl_doe_req.header.data_obj_type =3D DOE_DATA_OBJ_TYPE_CDAT;
++    cxl_doe_req.header.length =3D CDAT_READ_ENTRY_REQ_SIZE;
++
++    /* 0 indicates this a request to read */
++    cxl_doe_req.req_code =3D 0;
++
++    /* 0 indicates table type as CDAT */
++    cxl_doe_req.table_type =3D 0;
++
++    /* 0 represents very first entry in the table */
++    cxl_doe_req.entry_handle =3D 0;
++
++    reg =3D doe_base + DOE_WRITE_DATA_MAILBOX_REG;
++
++    do {
++        if (is_doe_busy(doe_base + DOE_STATUS_REG, rw_api)) {
++            FWK_LOG_WARN(MOD_NAME " DOE busy \n");
++            return;
++        }
++
++        while (cur_index < CDAT_READ_ENTRY_REQ_SIZE) {
++            rw_api.write32(
++                reg,
++                *((uint32_t *)(&cxl_doe_req) + cur_index));
++            cur_index++;
++        }
++
++        reg =3D doe_base + DOE_CONTROL_REG;
++        val =3D rw_api.read32(reg);
++        val |=3D DOE_CTRL_DOE_GO;
++        rw_api.write32(reg, val);
++
++        cxl_doe_req.entry_handle =3D doe_receive_response(doe_base, rw_=
api);
++
++    } while ( cxl_doe_req.entry_handle < CXL_DOE_TABLE_ENTRY_HANDLE_LAS=
T);
++
++    return;
++}
++
++/*
++ * Find out whether the PCIe device supports CXL extended capability.
++ */
++static uint16_t find_pcie_ext_cap(uint64_t config_base,
++                                  uint16_t ext_cap_off, uint16_t cap_id=
,
++                                  struct pcie_discovery_rw_api rw_api)
++{
++    uint64_t cap_offset;
++    uint32_t cap_val;
++
++    cap_offset =3D config_base + ext_cap_off;
++
++    do {
++        cap_val =3D  rw_api.read32(cap_offset);
++        if ((PCI_EXT_CAP_ID(cap_val) =3D=3D cap_id)) {
++            cap_val =3D rw_api.read32(cap_offset +
++                DVSEC_CXL_HEADER1);
++            if ((cap_val & 0xffff) =3D=3D DVSEC_CXL_VENDOR_ID)
++                return ext_cap_off;
++        }
++
++        ext_cap_off =3D PCI_EXT_CAP_NEXT(cap_val);
++        cap_offset =3D config_base + ext_cap_off;
++    } while (ext_cap_off);
++
++   return 0;
++}
++
++/*
++ * Find out whether the PCIe device supports DOE capability.
++ */
++static uint16_t find_pcie_doe_cap(uint64_t config_base,
++                                  uint16_t ext_cap_off, uint16_t cap_id=
,
++                                  struct pcie_discovery_rw_api rw_api)
++{
++    uint64_t cap_offset;
++    uint32_t cap_val;
++
++    cap_offset =3D config_base + ext_cap_off;
++
++    do {
++        cap_val =3D  rw_api.read32(cap_offset);
++        if (PCI_EXT_CAP_ID(cap_val) =3D=3D cap_id)
++            return ext_cap_off;
++
++        ext_cap_off =3D PCI_EXT_CAP_NEXT(cap_val);
++        cap_offset =3D config_base + ext_cap_off;
++    } while (ext_cap_off);
++
++   return 0;
++}
++
++/*
++ * This function gets the details about the Host physical address space=
, which
++ * is reserved and configured for  CXL Memory.
++ */
++void update_cxl_mem_region(uint64_t mem_base, uint64_t size)
++{
++    host_cxl_mem.cxl_mem_base =3D mem_base;
++    host_cxl_mem.free_cxl_mem_base =3D mem_base;
++    host_cxl_mem.cxl_mem_size =3D size;
++
++}
++
++void map_cxl_mem_region(void)
++{
++   int status;
++
++   apremap_cmn_atrans_api->enable();
++   status =3D cmn_api->map_ccg_for_cxl_mem (remote_mem_size);
++   if (status !=3D FWK_SUCCESS) {
++       FWK_LOG_ERR(MOD_NAME "CXL Mem region mapping failed, Status %d",=
 status);
++       return;
++   }
++   apremap_cmn_atrans_api->disable();
++}
++
++void find_cxl_capability(uint64_t config_base)
++{
++    uint32_t offset =3D 0;
++    uint64_t cap_offset;
++    uint32_t vendor_id;
++    uint32_t cxl_id;
++    uint64_t cap_val;
++    struct pcie_discovery_rw_api rw_api;
++
++    rw_api.read8 =3D remapper_rw_api->read8;
++    rw_api.write8 =3D remapper_rw_api->write8;
++    rw_api.read32 =3D remapper_rw_api->read32;
++    rw_api.write32 =3D remapper_rw_api->write32;
++
++    offset =3D find_pcie_ext_cap(config_base,
++                               PCI_CFG_SPACE_SIZE,
++                               PCIE_DVSEC_ID,
++                               rw_api);
++    if (!offset) {
++        return;
++    }
++
++    cap_offset =3D config_base + offset + DVSEC_CXL_HEADER1;
++    cap_val =3D  rw_api.read32(cap_offset);
++    vendor_id =3D cap_val & DVSEC_VENDOR_ID_MASK;
++
++    cap_offset =3D config_base + offset + DVSEC_CXL_HEADER2;
++    cap_val =3D  rw_api.read32(cap_offset);
++    cxl_id =3D cap_val & DVSEC_CXL_DEVICE_ID_MASK;
++
++    if ((vendor_id !=3D DVSEC_CXL_VENDOR_ID) || (cxl_id !=3D DVSEC_CXL_=
DEVICE_ID)) {
++        FWK_LOG_WARN(MOD_NAME "No CXL Device found");
++        return;
++    }
++
++    offset =3D find_pcie_doe_cap(config_base,
++                               PCI_CFG_SPACE_SIZE,
++                               PCIE_DOE_ID,
++                               rw_api);
++    if (!offset) {
++        FWK_LOG_WARN(MOD_NAME "DOE Capability Not Found \n");
++        return;
++    }
++
++    send_doe_command(config_base + offset, rw_api);
++
++    return;
++}
++
++static int cxl_bind(fwk_id_t id, unsigned int round)
++{
++    int status;
++
++    status =3D fwk_module_bind(
++        FWK_ID_MODULE(FWK_MODULE_IDX_APREMAP),
++        FWK_ID_API(FWK_MODULE_IDX_APREMAP, MOD_APREMAP_API_IDX_AP_MEM_R=
W),
++        &remapper_rw_api);
++    if (status !=3D FWK_SUCCESS) {
++        return status;
++    }
++
++    status =3D fwk_module_bind(
++                 FWK_ID_MODULE(FWK_MODULE_IDX_CMN700),
++                 FWK_ID_API(FWK_MODULE_IDX_CMN700, 0),
++                 &cmn_api);
++    if (status !=3D FWK_SUCCESS) {
++        return status;
++    }
++
++    status =3D fwk_module_bind(
++                 FWK_ID_MODULE(FWK_MODULE_IDX_APREMAP),
++                 FWK_ID_API(FWK_MODULE_IDX_APREMAP,
++                 MOD_APREMAP_API_IDX_CMN_ATRANS),
++                 &apremap_cmn_atrans_api);
++    if (status !=3D FWK_SUCCESS) {
++        return status;
++    }
++
++    return FWK_SUCCESS;
++}
++
++static int cxl_init(fwk_id_t module_id,
++                    unsigned int element_count,
++                    const void *unused)
++{
++    return FWK_SUCCESS;
++}
++
++static struct mod_cxl_api cxl_api =3D {
++    .find_cxl_cap =3D find_cxl_capability,
++    .map_cxl_mem_region =3D map_cxl_mem_region,
++};
++
++static int cxl_bind_request(fwk_id_t requester_id,
++                            fwk_id_t id,
++                            fwk_id_t api_id,
++                            const void **api)
++{
++
++    if (!fwk_module_is_valid_module_id(requester_id)) {
++        return FWK_E_ACCESS;
++    }
++
++    *api =3D &cxl_api;
++    return FWK_SUCCESS;
++}
++
++const struct fwk_module_config config_cxl =3D { 0 };
++
++const struct fwk_module module_cxl =3D {
++    .type =3D FWK_MODULE_TYPE_SERVICE,
++    .api_count =3D 1,
++    .event_count =3D 0,
++    .init =3D cxl_init,
++    .process_bind_request =3D cxl_bind_request,
++    .bind =3D cxl_bind,
++};
+diff --git a/product/neoverse-rd/rdn2/scp_ramfw/Firmware.cmake b/product=
/neoverse-rd/rdn2/scp_ramfw/Firmware.cmake
+index da6dafe70376..aa90c6478a26 100644
+--- a/product/neoverse-rd/rdn2/scp_ramfw/Firmware.cmake
++++ b/product/neoverse-rd/rdn2/scp_ramfw/Firmware.cmake
+@@ -45,8 +45,10 @@ list(PREPEND SCP_MODULE_PATHS
+      "${CMAKE_CURRENT_LIST_DIR}/../module/pcie_integ_ctrl")
+ list(PREPEND SCP_MODULE_PATHS
+      "${CMAKE_CURRENT_LIST_DIR}/../../module/pcie_setup")
+- list(PREPEND SCP_MODULE_PATHS
++list(PREPEND SCP_MODULE_PATHS
+      "${CMAKE_SOURCE_DIR}/module/pcie_discovery")
++list(PREPEND SCP_MODULE_PATHS
++     "${CMAKE_SOURCE_DIR}/module/cxl")
+=20
+ # The order of the modules in the following list is the order in which =
the
+ # modules are initialized, bound, started during the pre-runtime phase.
+@@ -78,6 +80,7 @@ list(APPEND SCP_MODULES "scmi-system-power")
+ list(APPEND SCP_MODULES "pcie_discovery")
+ list(APPEND SCP_MODULES "pcie-setup")
+ list(APPEND SCP_MODULES "pcie_integ_ctrl")
++list(APPEND SCP_MODULES "cxl")
+ list(APPEND SCP_MODULES "platform-system")
+ list(APPEND SCP_MODULES "sp805")
+ list(APPEND SCP_MODULES "psu")
diff --git a/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0011-module=
-cmn700-configuring-CCG-for-mapping-Host-addre.patch b/meta-arm-bsp/recip=
es-bsp/scp-firmware/files/rdn2/0011-module-cmn700-configuring-CCG-for-map=
ping-Host-addre.patch
new file mode 100644
index 000000000000..97f42da5ad52
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0011-module-cmn700=
-configuring-CCG-for-mapping-Host-addre.patch
@@ -0,0 +1,451 @@
+From c601f77dff85691d72faf316ddd0fde0c1e337d1 Mon Sep 17 00:00:00 2001
+From: Sayanta Pattanayak <sayanta.pattanayak@arm.com>
+Date: Mon, 10 Jan 2022 21:17:54 +0530
+Subject: [PATCH] module/cmn700: configuring CCG for mapping Host address
+ to CXL mem
+
+A Memory region is reserved for CXL Memory.
+CXL.Mem (0x3fe_0000_0000) comes under 4TB Chip-0 memory and the whole
+region is by default configured as SCG. Configured CXL.Mem region in
+HNF-SAM HTG and CCG SA node IDs for HTGs in following order -
+
+HNF_SAM_CCG_SA_NODEID_REG
+HNF_SAM_HTG_CFG3_MEMREGION
+HNF_SAM_HTG_CFG2_MEMREGION
+HNF_SAM_HTG_CFG1_MEMREGION
+
+CXL Memory region is accessible as Normal memory with above
+configuration.
+
+This patch maps Host address space to CXL device mem area through CCG
+node,  based on the CXL device memory size, which is discovered by CXL
+module. CXL module invokes runtime CMN700 API for mapping the host
+address space and configuring CCG node.
+
+This patch also adds a flag "cxl_mem" in CCG_Config structure for
+identifying host region and configuration reserved for CXL device
+memory purpose and thus differentiating from Remote chip memory.
+
+Signed-off-by: Sayanta Pattanayak <sayanta.pattanayak@arm.com>
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/referen=
ce-design/platsw/scp-firmware/-/commit/36269eaf4ba840dc4da7f5f2ccf3b5074e=
1654b4]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ interface/cmn/interface_cmn.h                 | 10 +-
+ module/cmn700/CMakeLists.txt                  |  4 +-
+ module/cmn700/include/mod_cmn700.h            |  5 +-
+ module/cmn700/src/cmn700.h                    | 22 ++++-
+ module/cmn700/src/cmn700_ccg.c                | 95 ++++++++++++++++++-
+ module/cmn700/src/cmn700_ccg.h                |  7 +-
+ module/cmn700/src/mod_cmn700.c                | 29 ++++++
+ .../rdn2/scp_ramfw/config_cmn700.c            | 31 +++++-
+ .../rdn2/scp_ramfw/config_cmn700.h            |  9 ++
+ 9 files changed, 201 insertions(+), 11 deletions(-)
+
+diff --git a/interface/cmn/interface_cmn.h b/interface/cmn/interface_cmn=
.h
+index 81321ada46d7..deaa3261ab60 100644
+--- a/interface/cmn/interface_cmn.h
++++ b/interface/cmn/interface_cmn.h
+@@ -1,6 +1,6 @@
+ /*
+  * Arm SCP/MCP Software
+- * Copyright (c) 2023, Arm Limited and Contributors. All rights reserve=
d.
++ * Copyright (c) 2023-2024, Arm Limited and Contributors. All rights re=
served.
+  *
+  * SPDX-License-Identifier: BSD-3-Clause
+  */
+@@ -45,6 +45,14 @@ struct interface_cmn_memmap_rnsam_api {
+      * \return One of the standard framework status codes
+      */
+     int (*map_io_region)(uint64_t base, size_t size, uint32_t node_id);
++
++    /*!
++     * \brief Configure CCG and HNF SAM for mapping Host address space =
to
++     *        access CXL Mem region.
++     *
++     * \param size Mapping memory region size
++     */
++    int (*map_ccg_for_cxl_mem)(uint64_t size);
+ };
+=20
+ /*!
+diff --git a/module/cmn700/CMakeLists.txt b/module/cmn700/CMakeLists.txt
+index 51e3dbb28d3f..f3f3261359d0 100644
+--- a/module/cmn700/CMakeLists.txt
++++ b/module/cmn700/CMakeLists.txt
+@@ -1,6 +1,6 @@
+ #
+ # Arm SCP/MCP Software
+-# Copyright (c) 2021-2023, Arm Limited and Contributors. All rights res=
erved.
++# Copyright (c) 2021-2024, Arm Limited and Contributors. All rights res=
erved.
+ #
+ # SPDX-License-Identifier: BSD-3-Clause
+ #
+@@ -17,4 +17,4 @@ target_sources(
+                                  "${CMAKE_CURRENT_SOURCE_DIR}/src/cmn70=
0_ccg.c")
+=20
+ target_link_libraries(${SCP_MODULE_TARGET}
+-    PRIVATE module-clock module-timer module-sds module-system-info)
++    PRIVATE module-clock module-timer module-sds module-system-info mod=
ule-cxl)
+diff --git a/module/cmn700/include/mod_cmn700.h b/module/cmn700/include/=
mod_cmn700.h
+index 4331c81aeca5..f7b0a3c8791f 100644
+--- a/module/cmn700/include/mod_cmn700.h
++++ b/module/cmn700/include/mod_cmn700.h
+@@ -1,6 +1,6 @@
+ /*
+  * Arm SCP/MCP Software
+- * Copyright (c) 2020-2023, Arm Limited and Contributors. All rights re=
served.
++ * Copyright (c) 2020-2024, Arm Limited and Contributors. All rights re=
served.
+  *
+  * SPDX-License-Identifier: BSD-3-Clause
+  */
+@@ -314,6 +314,9 @@ struct mod_cmn700_ccg_config {
+     /*! SMP Mode */
+     bool smp_mode;
+=20
++    /*! CXL Mem enabled */
++    bool cxl_mem;
++
+     /*!
+      * \brief CCLA to CCLA direct connect mode
+      *
+diff --git a/module/cmn700/src/cmn700.h b/module/cmn700/src/cmn700.h
+index 77598d1d244e..c7d31e47eda9 100644
+--- a/module/cmn700/src/cmn700.h
++++ b/module/cmn700/src/cmn700.h
+@@ -1,6 +1,6 @@
+ /*
+  * Arm SCP/MCP Software
+- * Copyright (c) 2020-2023, Arm Limited and Contributors. All rights re=
served.
++ * Copyright (c) 2020-2024, Arm Limited and Contributors. All rights re=
served.
+  *
+  * SPDX-License-Identifier: BSD-3-Clause
+  *
+@@ -190,6 +190,14 @@ struct cmn700_hnf_reg {
+             uint8_t   RESERVED6[0x3C00 - 0x1C08];
+     FWK_RW  uint64_t
+         HNF_RN_CLUSTER_PHYSID[HNF_RN_CLUSTER_MAX][HNF_RN_PHYIDS_REG_MAX=
];
++            uint8_t   RESERVED7[0x5400 - 0x4C00];
++    FWK_RW  uint64_t  HNF_SAM_HTG_CFG1_MEMREGION[8];
++            uint8_t   RESERVED8[0x5480 - 0x5440];
++    FWK_RW  uint64_t  HNF_SAM_HTG_CFG2_MEMREGION[8];
++            uint8_t   RESERVED9[0x5500 - 0x54C0];
++    FWK_RW  uint64_t  HNF_SAM_HTG_CFG3_MEMREGION[8];
++            uint8_t   RESERVED10[0x5700 - 0x5540];
++    FWK_RW  uint64_t  HNF_SAM_CCG_SA_NODEID_REG[4];
+ };
+=20
+ /*
+@@ -419,6 +427,18 @@ struct cmn700_mxp_reg {
+ #define CMN700_PPU_PWPR_OPMODE_FAM      UINT64_C(0x0000000000000030)
+ #define CMN700_PPU_PWPR_DYN_EN          UINT64_C(0x0000000000000100)
+=20
++/* Used by HNSAM HTG configuration */
++#define CMN700_HNF_SAM_HTG_REGION_VALID_POS                63
++#define CMN700_HNF_SAM_HTG_REGION_ADDR_RES_MASK            UINT64_C(0xf=
ffff)
++#define CMN700_HNF_SAM_HTG_SA_DEVICE_INTERLEAVE_CNTL_MASK  UINT64_C(0xf=
)
++#define CMN700_HNF_SAM_HTG_SA_DEVICE_INTERLEAVE_CNTL_POS   32
++#define CMN700_HNF_SAM_HTG_SA_PORTS_CNT_MASK               UINT64_C(0x7=
)
++#define CMN700_HNF_SAM_HTG_SA_PORTS_CNT_POS                40
++#define CMN700_HNF_SAM_HTG_SN_MODE_MASK                    UINT64_C(0x7=
)
++#define CMN700_HNF_SAM_HTG_SN_MODE_POS                     25
++#define CMN700_HNF_SAM_HTG_MODE_CXSA                       UINT64_C(0x7=
)
++#define CMN700_HNF_SAM_CCG_SA_NODEID_MASK                  UINT64_C(0x7=
FF)
++
+ /* Mesh and Node ID mapping */
+ #define CMN700_MESH_X_MAX 12
+ #define CMN700_MESH_Y_MAX 12
+diff --git a/module/cmn700/src/cmn700_ccg.c b/module/cmn700/src/cmn700_c=
cg.c
+index c25398c74d41..9270bb5b6b89 100644
+--- a/module/cmn700/src/cmn700_ccg.c
++++ b/module/cmn700/src/cmn700_ccg.c
+@@ -1,6 +1,6 @@
+ /*
+  * Arm SCP/MCP Software
+- * Copyright (c) 2021-2022, Arm Limited and Contributors. All rights re=
served.
++ * Copyright (c) 2021-2024, Arm Limited and Contributors. All rights re=
served.
+  *
+  * SPDX-License-Identifier: BSD-3-Clause
+  */
+@@ -10,6 +10,7 @@
+=20
+ #include <internal/cmn700_ctx.h>
+=20
++#include <mod_cxl.h>
+ #include <mod_timer.h>
+=20
+ #include <fwk_assert.h>
+@@ -661,6 +662,78 @@ static int enable_and_start_ccg_link_up_sequence(
+     return FWK_SUCCESS;
+ }
+=20
++int ccg_setup_for_remote_mem(
++    uint64_t size,
++    struct cmn700_device_ctx *ctx,
++    const struct mod_cmn700_ccg_config *ccg_config)
++{
++    uint64_t reg_val;
++    unsigned int index;
++    unsigned int ccg_ldid;
++    struct cmn700_hnf_reg *hnf_reg;
++    struct cmn700_ccg_ra_reg *ccg_ra_reg;
++
++    cmn700_ccg_ctx.is_prog_for_port_agg =3D false;
++    /* Enable CXSA */
++    ccg_ldid =3D get_ldid(ctx, cmn700_ccg_ctx.is_prog_for_port_agg);
++    ccg_ra_reg =3D ctx->ccg_ra_reg_table[ccg_ldid].ccg_ra_reg;
++
++    for (index =3D 0; index < ctx->hnf_count; index++) {
++        /* Programming sequence to enable CXL.mem regions inside HNSAM =
*/
++
++        hnf_reg =3D (struct cmn700_hnf_reg *)ctx->hnf_node[index];
++
++        /* Configuring CCG SA node IDs for HTGs in the HNSAM */
++        reg_val =3D hnf_reg->HNF_SAM_CCG_SA_NODEID_REG[0];
++        reg_val &=3D ~(CMN700_HNF_SAM_CCG_SA_NODEID_MASK);
++        reg_val |=3D get_node_id(ccg_ra_reg);
++        hnf_reg->HNF_SAM_CCG_SA_NODEID_REG[0] =3D reg_val;
++
++        /* CXSA/CXLSA aggregated SA selection function */
++        hnf_reg->HNF_SAM_HTG_CFG3_MEMREGION[0] |=3D
++            (CMN700_HNF_SAM_HTG_MODE_CXSA <<
++            CMN700_HNF_SAM_HTG_SN_MODE_POS);
++
++        /* 64B interleaved */
++        reg_val =3D hnf_reg->HNF_SAM_HTG_CFG3_MEMREGION[0];
++        reg_val &=3D ~(CMN700_HNF_SAM_HTG_SA_DEVICE_INTERLEAVE_CNTL_MAS=
K <<
++               CMN700_HNF_SAM_HTG_SA_DEVICE_INTERLEAVE_CNTL_POS);
++        hnf_reg->HNF_SAM_HTG_CFG3_MEMREGION[0] |=3D reg_val;
++
++        /* 1 CXSA/CXLSA port used */
++        reg_val =3D hnf_reg->HNF_SAM_HTG_CFG3_MEMREGION[0];
++        reg_val &=3D ~(CMN700_HNF_SAM_HTG_SA_PORTS_CNT_MASK <<
++               CMN700_HNF_SAM_HTG_SA_PORTS_CNT_POS);
++        hnf_reg->HNF_SAM_HTG_CFG3_MEMREGION[0] |=3D reg_val;
++
++        /* htg_region_end_addr[51:20] =3D end address of HTG region */
++        reg_val =3D ccg_config->ra_mmap_table[0].base +
++              (size - 1);
++        reg_val &=3D ~(CMN700_HNF_SAM_HTG_REGION_ADDR_RES_MASK);
++        hnf_reg->HNF_SAM_HTG_CFG2_MEMREGION[0] |=3D reg_val;
++
++        /* htg_region_base_addr[51:20] =3D start address of HTG region =
*/
++        reg_val =3D ccg_config->ra_mmap_table[0].base;
++        reg_val &=3D ~(CMN700_HNF_SAM_HTG_REGION_ADDR_RES_MASK);
++        hnf_reg->HNF_SAM_HTG_CFG1_MEMREGION[0] |=3D reg_val;
++
++        /* Configuring HTG region as Valid */
++        hnf_reg->HNF_SAM_HTG_CFG1_MEMREGION[0] |=3D
++            (UINT64_C(0x1) << CMN700_HNF_SAM_HTG_REGION_VALID_POS);
++    }
++
++    /*
++     * Program the CXRA SAM with the address range and the correspondin=
g
++     * remote HAID.
++     */
++    program_ccg_ra_sam_addr_region(ctx, ccg_config);
++
++    update_cxl_mem_region(ccg_config->ra_mmap_table[0].base,
++                          ccg_config->ra_mmap_table[0].size);
++
++    return FWK_SUCCESS;
++}
++
+ int ccg_setup(
+     const unsigned int chip_id,
+     struct cmn700_device_ctx *ctx,
+@@ -695,9 +768,14 @@ int ccg_setup(
+         /* Set the global config data */
+         config =3D ccg_config;
+=20
+-        if (ccg_config->smp_mode) {
+-            enable_smp_mode(ctx, ccg_config);
+-        }
++        /* If the CCG port config is for remote CXL mem, then following
++         * port configuration sequence is not necessary, so return from
++         * this point.
++         */
++        if (ccg_config->cxl_mem =3D=3D true)
++            return FWK_SUCCESS;
++
++        enable_smp_mode(ctx, ccg_config);
+=20
+         /*
+          * In order to assign unique AgentIDs across multiple chips, ch=
ip_id is
+@@ -817,6 +895,9 @@ int ccg_exchange_protocol_credit(
+     struct cmn700_ccg_ra_reg *ccg_ra_reg;
+     struct cmn700_ccg_ha_reg *ccg_ha_reg;
+=20
++    if (ccg_config->cxl_mem =3D=3D true)
++        return FWK_SUCCESS;
++
+     cmn700_ccg_ctx.is_prog_for_port_agg =3D false;
+=20
+     do {
+@@ -862,6 +943,9 @@ int ccg_enter_system_coherency(
+=20
+     cmn700_ccg_ctx.is_prog_for_port_agg =3D false;
+=20
++    if (ccg_config->cxl_mem =3D=3D true)
++        return FWK_SUCCESS;
++
+     do {
+         config =3D ccg_config;
+         ccg_ldid =3D get_ldid(ctx, cmn700_ccg_ctx.is_prog_for_port_agg)=
;
+@@ -919,6 +1003,9 @@ int ccg_enter_dvm_domain(
+=20
+     cmn700_ccg_ctx.is_prog_for_port_agg =3D false;
+=20
++    if (ccg_config->cxl_mem =3D=3D true)
++        return FWK_SUCCESS;
++
+     do {
+         config =3D ccg_config;
+         ccg_ldid =3D get_ldid(ctx, cmn700_ccg_ctx.is_prog_for_port_agg)=
;
+diff --git a/module/cmn700/src/cmn700_ccg.h b/module/cmn700/src/cmn700_c=
cg.h
+index 3bc330e2d5d7..fa12a9af008c 100644
+--- a/module/cmn700/src/cmn700_ccg.h
++++ b/module/cmn700/src/cmn700_ccg.h
+@@ -1,6 +1,6 @@
+ /*
+  * Arm SCP/MCP Software
+- * Copyright (c) 2021-2022, Arm Limited and Contributors. All rights re=
served.
++ * Copyright (c) 2021-2024, Arm Limited and Contributors. All rights re=
served.
+  *
+  * SPDX-License-Identifier: BSD-3-Clause
+  *
+@@ -20,6 +20,11 @@ int ccg_setup(
+     struct cmn700_device_ctx *ctx,
+     const struct mod_cmn700_ccg_config *ccg_config);
+=20
++int ccg_setup_for_remote_mem(
++    uint64_t size,
++    struct cmn700_device_ctx *ctx,
++    const struct mod_cmn700_ccg_config *ccg_config);
++
+ int ccg_exchange_protocol_credit(
+     struct cmn700_device_ctx *ctx,
+     const struct mod_cmn700_ccg_config *ccg_config);
+diff --git a/module/cmn700/src/mod_cmn700.c b/module/cmn700/src/mod_cmn7=
00.c
+index b2ba846d7a8a..c8ac6fb1fde8 100644
+--- a/module/cmn700/src/mod_cmn700.c
++++ b/module/cmn700/src/mod_cmn700.c
+@@ -582,6 +582,14 @@ static int cmn700_setup_rnsam_ccg_regions(void)
+             region->base + region->size - 1,
+             mmap_type_name[region->type]);
+=20
++        /* If the region is for extended memory area like CXL.Mem
++         * and connected through CCG then the region shouldn't be
++         * marked as Non-Hash region. CXL.Mem region should be part
++         * of Hashed cache group area.
++         */
++        if (config->ccg_config_table[idx].cxl_mem =3D=3D true)
++            continue;
++
+         for (count =3D 0; count < ctx->internal_rnsam_count; count++) {
+             rnsam =3D ctx->internal_rnsam_table[count];
+=20
+@@ -1096,6 +1104,26 @@ static int map_io_region(uint64_t base, size_t si=
ze, uint32_t node_id)
+     return FWK_SUCCESS;
+ }
+=20
++static int map_ccg_for_cxl_mem(uint64_t size)
++{
++    uint32_t idx;
++    const struct mod_cmn700_config *config =3D ctx->config;
++    const struct mod_cmn700_ccg_config *ccg_config;
++
++    cmn700_rnsam_stall();
++
++    /* Do configuration of CCG Node for mapping remote CXL Mem area. */
++    for (idx =3D 0; idx < config->ccg_table_count; idx++) {
++        ccg_config =3D &(config->ccg_config_table[idx]);
++        if (ccg_config->cxl_mem =3D=3D true)
++            ccg_setup_for_remote_mem(size, ctx, ccg_config);
++    }
++
++    cmn700_rnsam_unstall();
++
++    return FWK_SUCCESS;
++}
++
+ /*
+  * Framework handlers
+  */
+@@ -1234,6 +1262,7 @@ static int cmn700_process_notification(
+=20
+ static struct interface_cmn_memmap_rnsam_api memmap_rnsam_api =3D {
+     .map_io_region =3D map_io_region,
++    .map_ccg_for_cxl_mem =3D map_ccg_for_cxl_mem,
+ };
+=20
+ static int cmn700_process_bind_request(
+diff --git a/product/neoverse-rd/rdn2/scp_ramfw/config_cmn700.c b/produc=
t/neoverse-rd/rdn2/scp_ramfw/config_cmn700.c
+index 3b614dd181bc..c398483d0358 100644
+--- a/product/neoverse-rd/rdn2/scp_ramfw/config_cmn700.c
++++ b/product/neoverse-rd/rdn2/scp_ramfw/config_cmn700.c
+@@ -286,6 +286,35 @@ static const struct mod_cmn700_mem_region_map mmap[=
] =3D {
+     },
+ };
+=20
++#if (PLATFORM_VARIANT =3D=3D 1)
++static const struct mod_cmn700_ccg_config ccg_config_table_chip_0[] =3D=
 {
++    {
++        .remote_rnf_count =3D 0,
++        .remote_mmap_table =3D {
++            .base =3D UINT64_C(0x3fe00000000),
++            .size =3D UINT64_C(8) * FWK_GIB,
++            .type =3D MOD_CMN700_REGION_TYPE_CCG,
++        },
++        .ra_mmap_table =3D {
++            {
++                .base =3D UINT64_C(0x3fe00000000),
++                .size =3D UINT64_C(8) * FWK_GIB,
++                .remote_haid =3D 0,
++            },
++            { 0 }
++        },
++        .remote_agentid_to_linkid_map =3D {
++            {
++                .remote_agentid_start =3D (RNF_PER_CHIP * CHIP_0),
++                .remote_agentid_end =3D (RNF_PER_CHIP * CHIP_0)
++            },
++        },
++        .smp_mode =3D false,
++        .cxl_mem  =3D true,
++    },
++};
++#endif
++
+ #if (PLATFORM_VARIANT =3D=3D 2)
+ /* Multichip Related configuration data */
+=20
+@@ -670,7 +699,7 @@ static const struct fwk_element cmn700_device_table[=
] =3D {
+                               .snf_count =3D FWK_ARRAY_SIZE(snf_table),
+                               .mmap_table =3D mmap,
+                               .mmap_count =3D FWK_ARRAY_SIZE(mmap),
+-#if (PLATFORM_VARIANT =3D=3D 2)
++#if ((PLATFORM_VARIANT =3D=3D 2) || (PLATFORM_VARIANT =3D=3D 1))
+                               .ccg_config_table =3D ccg_config_table_ch=
ip_0,
+                               .ccg_table_count =3D
+                                   FWK_ARRAY_SIZE(ccg_config_table_chip_=
0),
+diff --git a/product/neoverse-rd/rdn2/scp_ramfw/config_cmn700.h b/produc=
t/neoverse-rd/rdn2/scp_ramfw/config_cmn700.h
+index 1423ad3e6ce9..7877b5f8fbb3 100644
+--- a/product/neoverse-rd/rdn2/scp_ramfw/config_cmn700.h
++++ b/product/neoverse-rd/rdn2/scp_ramfw/config_cmn700.h
+@@ -8,6 +8,15 @@
+ #ifndef CONFIG_CMN700_H
+ #define CONFIG_CMN700_H
+=20
++/* CCIX Related macros */
++#define CHIP_0 0
++#define CHIP_1 1
++#define CHIP_2 2
++#define CHIP_3 3
++
++#define RNF_PER_CHIP 8
++#define CHIP_COUNT   4
++
+ /* CCG ports available on the variant 2. */
+ enum rdn2cfg2_cmn700_ccg_port {
+     CCG_PORT_0,
diff --git a/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0012-pcie_e=
numeration-add-api-for-detecting-cxl-device.patch b/meta-arm-bsp/recipes-=
bsp/scp-firmware/files/rdn2/0012-pcie_enumeration-add-api-for-detecting-c=
xl-device.patch
new file mode 100644
index 000000000000..54e91486d4b0
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0012-pcie_enumerat=
ion-add-api-for-detecting-cxl-device.patch
@@ -0,0 +1,94 @@
+From 5de8c23248ab9d2e7f0a1f2658f0aa60014f13b2 Mon Sep 17 00:00:00 2001
+From: Sayanta Pattanayak <sayanta.pattanayak@arm.com>
+Date: Wed, 21 Sep 2022 15:17:51 +0530
+Subject: [PATCH] pcie_enumeration: add api for detecting cxl device
+
+As part of PCIe enumeration logic, extend the enumeration to CXL module
+for discovering a PCIe device with extended CXL capability. This patch
+invokes CXL module APIs for discovering CXL device and mapping Host
+address space to CXL device memory region at the end of enumeration
+proces.
+
+Signed-off-by: Sayanta Pattanayak <sayanta.pattanayak@arm.com>
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/referen=
ce-design/platsw/scp-firmware/-/commit/e79a32f25a5f585e17beabdf42b4242260=
f9f8ff]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ module/pcie_discovery/CMakeLists.txt          |  3 +++
+ .../pcie_discovery/src/mod_pcie_discovery.c   | 24 +++++++++++++++++++
+ 2 files changed, 27 insertions(+)
+
+diff --git a/module/pcie_discovery/CMakeLists.txt b/module/pcie_discover=
y/CMakeLists.txt
+index b7ad3a93050d..8e89dc4dcbbf 100644
+--- a/module/pcie_discovery/CMakeLists.txt
++++ b/module/pcie_discovery/CMakeLists.txt
+@@ -14,3 +14,6 @@ target_include_directories(
+ target_sources(
+     ${SCP_MODULE_TARGET}
+     PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/src/mod_pcie_discovery.c")
++
++target_link_libraries (
++    ${SCP_MODULE_TARGET} PRIVATE module-cxl)
+diff --git a/module/pcie_discovery/src/mod_pcie_discovery.c b/module/pci=
e_discovery/src/mod_pcie_discovery.c
+index dda38ffdbd0f..d9f4d5b3dc69 100644
+--- a/module/pcie_discovery/src/mod_pcie_discovery.c
++++ b/module/pcie_discovery/src/mod_pcie_discovery.c
+@@ -5,6 +5,7 @@
+  * SPDX-License-Identifier: BSD-3-Clause
+  */
+=20
++#include <mod_cxl.h>
+ #include <mod_pcie_discovery.h>
+=20
+ #include <fwk_assert.h>
+@@ -19,6 +20,9 @@
+ #include <stddef.h>
+ #include <stdint.h>
+=20
++/* APIs required to find CXL capable device and operation */
++static struct mod_cxl_api *cxl_api;
++
+ /* PCIe configuration space offset definitions */
+ #define PCIE_BAR_OFFSET 0x10
+=20
+@@ -250,6 +254,8 @@ static uint8_t pcie_bus_scan(
+                 sub_bnum =3D sec_bnum - 1;
+                 bar_count =3D DEVICE_BAR_COUNT;
+             }
++            cxl_api->find_cxl_cap(config_addr);
++
+             get_mmio_memory_size(config_addr, mmap_size, rw_api, bar_co=
unt);
+         }
+     }
+@@ -299,6 +305,23 @@ static int calculate_resource(
+     /* Align for host bridge */
+     align_address_for_bridge_window(mmap_size);
+=20
++    cxl_api->map_cxl_mem_region();
++
++    return FWK_SUCCESS;
++}
++
++
++static int pcie_discovery_bind(fwk_id_t id, unsigned int round)
++{
++    int status;
++
++    status =3D fwk_module_bind(FWK_ID_MODULE(FWK_MODULE_IDX_CXL),
++                             FWK_ID_API(FWK_MODULE_IDX_CXL, 0),
++                             &cxl_api);
++    if (status !=3D FWK_SUCCESS) {
++        return status;
++    }
++
+     return FWK_SUCCESS;
+ }
+=20
+@@ -336,6 +359,7 @@ const struct fwk_module module_pcie_discovery =3D {
+     .api_count =3D MOD_PCIE_DISCOVERY_API_IDX_MAP,
+     .init =3D pcie_discovery_init,
+     .process_bind_request =3D pcie_discovery_process_bind_request,
++    .bind =3D pcie_discovery_bind,
+ };
+=20
+ const struct fwk_module_config config_pcie_discovery =3D { 0 };
diff --git a/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0013-Temp-p=
cie_enumeration-Enable-CXL-support-only-in-RD-.patch b/meta-arm-bsp/recip=
es-bsp/scp-firmware/files/rdn2/0013-Temp-pcie_enumeration-Enable-CXL-supp=
ort-only-in-RD-.patch
new file mode 100644
index 000000000000..2d29aa676484
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0013-Temp-pcie_enu=
meration-Enable-CXL-support-only-in-RD-.patch
@@ -0,0 +1,136 @@
+From e3df32a79c35036f17ee4d17e807d0e3dbc96aa6 Mon Sep 17 00:00:00 2001
+From: Prabin CA <prabin.ca@arm.com>
+Date: Thu, 11 Apr 2024 17:39:49 +0530
+Subject: [PATCH] [Temp] pcie_enumeration: Enable CXL support only in
+ RD-N2
+
+mod_pcie_discovery is a generic scp module used by both RD-N2 and
+RD-Fremont, right now mod_pcie_discovery is depending on CXL module.
+But CXL module is not enabled for RD-Fremont, so we have to suppress
+CXL features in RD-Fremont and need to be enabled only in RD-N2.
+
+Signed-off-by: Prabin CA <prabin.ca@arm.com>
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/referen=
ce-design/platsw/scp-firmware/-/commit/74464141057a5f0510ef9b6f9977977bcb=
5a31a0]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ framework/CMakeLists.txt                      |  4 ++++
+ module/pcie_discovery/CMakeLists.txt          |  2 ++
+ .../pcie_discovery/src/mod_pcie_discovery.c   | 21 +++++++++++++++----
+ .../neoverse-rd/rdn2/scp_ramfw/Firmware.cmake |  2 ++
+ 4 files changed, 25 insertions(+), 4 deletions(-)
+
+diff --git a/framework/CMakeLists.txt b/framework/CMakeLists.txt
+index edc92f250487..0a31a1e39ad9 100644
+--- a/framework/CMakeLists.txt
++++ b/framework/CMakeLists.txt
+@@ -147,6 +147,10 @@ if(SCP_ENABLE_AE_EXTENSION)
+     target_compile_definitions(framework PUBLIC "BUILD_HAS_AE_EXTENSION=
")
+ endif()
+=20
++if(SCP_ENABLE_CXL_SUPPORT)
++    target_compile_definitions(framework PUBLIC "BUILD_HAS_CXL_SUPPORT"=
)
++endif()
++
+ #
+ # Handle the framework logging filter level.
+ #
+diff --git a/module/pcie_discovery/CMakeLists.txt b/module/pcie_discover=
y/CMakeLists.txt
+index 8e89dc4dcbbf..881482d7bcdb 100644
+--- a/module/pcie_discovery/CMakeLists.txt
++++ b/module/pcie_discovery/CMakeLists.txt
+@@ -15,5 +15,7 @@ target_sources(
+     ${SCP_MODULE_TARGET}
+     PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}/src/mod_pcie_discovery.c")
+=20
++if(SCP_ENABLE_CXL_SUPPORT)
+ target_link_libraries (
+     ${SCP_MODULE_TARGET} PRIVATE module-cxl)
++endif()
+diff --git a/module/pcie_discovery/src/mod_pcie_discovery.c b/module/pci=
e_discovery/src/mod_pcie_discovery.c
+index d9f4d5b3dc69..38dd89638932 100644
+--- a/module/pcie_discovery/src/mod_pcie_discovery.c
++++ b/module/pcie_discovery/src/mod_pcie_discovery.c
+@@ -5,7 +5,10 @@
+  * SPDX-License-Identifier: BSD-3-Clause
+  */
+=20
+-#include <mod_cxl.h>
++#if defined(BUILD_HAS_CXL_SUPPORT)
++        #include <mod_cxl.h>
++#endif
++
+ #include <mod_pcie_discovery.h>
+=20
+ #include <fwk_assert.h>
+@@ -20,8 +23,10 @@
+ #include <stddef.h>
+ #include <stdint.h>
+=20
+-/* APIs required to find CXL capable device and operation */
+-static struct mod_cxl_api *cxl_api;
++#if defined(BUILD_HAS_CXL_SUPPORT)
++        /* APIs required to find CXL capable device and operation */
++        static struct mod_cxl_api *cxl_api;
++#endif
+=20
+ /* PCIe configuration space offset definitions */
+ #define PCIE_BAR_OFFSET 0x10
+@@ -254,7 +259,10 @@ static uint8_t pcie_bus_scan(
+                 sub_bnum =3D sec_bnum - 1;
+                 bar_count =3D DEVICE_BAR_COUNT;
+             }
++
++#if defined(BUILD_HAS_CXL_SUPPORT)
+             cxl_api->find_cxl_cap(config_addr);
++#endif
+=20
+             get_mmio_memory_size(config_addr, mmap_size, rw_api, bar_co=
unt);
+         }
+@@ -305,12 +313,14 @@ static int calculate_resource(
+     /* Align for host bridge */
+     align_address_for_bridge_window(mmap_size);
+=20
++#if defined(BUILD_HAS_CXL_SUPPORT)
+     cxl_api->map_cxl_mem_region();
++#endif
+=20
+     return FWK_SUCCESS;
+ }
+=20
+-
++#if defined(BUILD_HAS_CXL_SUPPORT)
+ static int pcie_discovery_bind(fwk_id_t id, unsigned int round)
+ {
+     int status;
+@@ -324,6 +334,7 @@ static int pcie_discovery_bind(fwk_id_t id, unsigned=
 int round)
+=20
+     return FWK_SUCCESS;
+ }
++#endif
+=20
+ static int pcie_discovery_init(
+     fwk_id_t module_id,
+@@ -359,7 +370,9 @@ const struct fwk_module module_pcie_discovery =3D {
+     .api_count =3D MOD_PCIE_DISCOVERY_API_IDX_MAP,
+     .init =3D pcie_discovery_init,
+     .process_bind_request =3D pcie_discovery_process_bind_request,
++#if defined(BUILD_HAS_CXL_SUPPORT)
+     .bind =3D pcie_discovery_bind,
++#endif
+ };
+=20
+ const struct fwk_module_config config_pcie_discovery =3D { 0 };
+diff --git a/product/neoverse-rd/rdn2/scp_ramfw/Firmware.cmake b/product=
/neoverse-rd/rdn2/scp_ramfw/Firmware.cmake
+index aa90c6478a26..5c54a342377f 100644
+--- a/product/neoverse-rd/rdn2/scp_ramfw/Firmware.cmake
++++ b/product/neoverse-rd/rdn2/scp_ramfw/Firmware.cmake
+@@ -30,6 +30,8 @@ set(SCP_TARGET_EXCLUDE_SCMI_PERF_PROTOCOL_OPS TRUE)
+=20
+ set(SCP_ENABLE_OUTBAND_MSG_SUPPORT_INIT TRUE)
+=20
++set(SCP_ENABLE_CXL_SUPPORT TRUE)
++
+ if(SCP_ENABLE_SCMI_PERF_FAST_CHANNELS)
+      option(BUILD_HAS_MOD_TRANSPORT_FC
+             "SCMI-PERF fast channel requires transport layer to be enab=
led" ON)
diff --git a/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0014-TEMP-c=
mn700-program-hnf-sam-end-addr-before-start-ad.patch b/meta-arm-bsp/recip=
es-bsp/scp-firmware/files/rdn2/0014-TEMP-cmn700-program-hnf-sam-end-addr-=
before-start-ad.patch
new file mode 100644
index 000000000000..34e224cb6026
--- /dev/null
+++ b/meta-arm-bsp/recipes-bsp/scp-firmware/files/rdn2/0014-TEMP-cmn700-p=
rogram-hnf-sam-end-addr-before-start-ad.patch
@@ -0,0 +1,37 @@
+From eb01c66d326dc711c8906a8416d2b155fc096a32 Mon Sep 17 00:00:00 2001
+From: Vijayenthiran Subramaniam <vijayenthiran.subramaniam@arm.com>
+Date: Mon, 23 Aug 2021 14:20:42 +0530
+Subject: [PATCH] [TEMP] cmn700: program hnf sam end addr before start
+ addr
+
+This patch is a temporary workaround to suppress the model warnings
+thrown while updating the end address after the start address in the HNF
+register.
+
+Signed-off-by: Vijayenthiran Subramaniam <vijayenthiran.subramaniam@arm.=
com>
+
+Upstream-Status: Pending [https://gitlab.arm.com/infra-solutions/referen=
ce-design/platsw/scp-firmware/-/commit/7204340e0f6dbb1b1d100b13a8c8ba8ec0=
fe2ed8]
+Signed-off-by: Jon Mason <jon.mason@arm.com>
+---
+ module/cmn700/src/mod_cmn700.c | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/module/cmn700/src/mod_cmn700.c b/module/cmn700/src/mod_cmn7=
00.c
+index c8ac6fb1fde8..91f58375bf9e 100644
+--- a/module/cmn700/src/mod_cmn700.c
++++ b/module/cmn700/src/mod_cmn700.c
+@@ -181,12 +181,12 @@ static void process_node_hnf(struct cmn700_hnf_reg=
 *hnf)
+=20
+         /* Configure sub-region entry */
+         if (get_hnsam_range_comp_en_mode(hnf)) {
++            hnf->SAM_MEMREGION_END_ADDR[region_sub_count] =3D
++                ((base + region->size - 1));
+             hnf->SAM_MEMREGION[region_sub_count] =3D region->node_id |
+                 ((base / SAM_GRANULARITY)
+                  << CMN700_HNF_SAM_MEMREGION_BASE_POS) |
+                 CMN700_HNF_SAM_MEMREGION_VALID;
+-            hnf->SAM_MEMREGION_END_ADDR[region_sub_count] =3D
+-                ((base + region->size - 1));
+         } else {
+             hnf->SAM_MEMREGION[region_sub_count] =3D region->node_id |
+                 (sam_encode_region_size(region->size)
diff --git a/meta-arm-bsp/recipes-bsp/scp-firmware/scp-firmware-rdn2.inc =
b/meta-arm-bsp/recipes-bsp/scp-firmware/scp-firmware-rdn2.inc
index b4e0437b20c3..a867750c14a9 100644
--- a/meta-arm-bsp/recipes-bsp/scp-firmware/scp-firmware-rdn2.inc
+++ b/meta-arm-bsp/recipes-bsp/scp-firmware/scp-firmware-rdn2.inc
@@ -8,7 +8,21 @@ EXTRA_OECMAKE +=3D "-D SCP_PLATFORM_VARIANT=3D0"
=20
 SCP_LOG_LEVEL =3D "DEBUG"
=20
-SRC_URI_SCP_FIRMWARE =3D "gitsm://gitlab.arm.com/infra-solutions/referen=
ce-design/platsw/scp-firmware.git;protocol=3Dhttps"
-SRCBRANCH =3D "refinfra-bmc"
-# Use the RD-INFRA-2024.12.20 tag
-SRCREV  =3D "62bc3f079d1ae5780df1459d4c66de2dbee54359"
+FILESEXTRAPATHS:prepend :=3D "${THISDIR}/files/rdn2:"
+
+SRC_URI +=3D " \
+    file://0001-neoverse-rd-module-add-io-block-driver.patch \
+    file://0002-neoverse-rd-pcie_integ_ctrl-define-apis-with-io_bloc.pat=
ch \
+    file://0003-pcie_discovery-Add-support-to-do-device-discovery.patch =
\
+    file://0004-neoverse-rd-pcie_setup-enable-io-virtualisation-bloc.pat=
ch \
+    file://0005-neoverse-rd-rdv3-add-support-to-pass-pcie-configurat.pat=
ch \
+    file://0006-neoverse-rd-pcie_setup-add-additional-params-in-conf.pat=
ch \
+    file://0007-neoverse-rd-pcie_setup-notification-for-pcie-initial.pat=
ch \
+    file://0008-neoverse-rd-rdn2-add-pcie-mmap-sds-region.patch \
+    file://0009-neoverse-rd-rdn2-enable-dynamic-pcie-setup.patch \
+    file://0010-module-cxl-add-support-for-CXL.patch \
+    file://0011-module-cmn700-configuring-CCG-for-mapping-Host-addre.pat=
ch \
+    file://0012-pcie_enumeration-add-api-for-detecting-cxl-device.patch =
\
+    file://0013-Temp-pcie_enumeration-Enable-CXL-support-only-in-RD-.pat=
ch \
+    file://0014-TEMP-cmn700-program-hnf-sam-end-addr-before-start-ad.pat=
ch \
+"
--=20
2.54.0 (Apple Git-157)

