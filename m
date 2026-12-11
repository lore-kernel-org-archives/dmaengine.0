Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797020281;
	b=RxhSKLR/q64BoIZkv4BWEWGPaByC+gDu+A1FW3qgyIgSZ10w9EP7ieLw7dYOr+crQNaX
	 Rj68Ll9Cq7YxP4Q55H9PLjuJXUjypL8IasvWgHmtQSKGFIrCt1rFYJQv8KE5nJaqfweOo
	 MaoofTWuZ2bRrFZ8anDYnLna5TSpl0B/El7kURYoO9L8eZAXSRF/Rsvb85SlG6civwhIF
	 BgSiTIfXcmdiLQiK5kL2TjQ00jP92u/Q15854H2QIGpjAgQ5KEp+VNuQVVACv0DwlQOZn
	 FAvGJxFPUhkgExp1iM9QwxCG65n7W52TdDI5Gltfuu5PGix5zyyYu2w2OrLAzFZyzhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020281;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vv79Yt+/THCtmP85Si0UvaZifILatbZqz7SXFakKgPM=;
	b=GGCe1zjNVgG8dfbPNuVvfZNqa71c2EezoZ/jHOHJ8AYliqEdtYyAwZMRrXUk4BBxp5tU
	 G49qQurhP+IgIj5q2sdPA9sxkKFW40Lx4CxOTIbw+ms9yei2aI6XWzY8hvE4dMNkX1y6a
	 X0rQFllKxOZkzNuj3YvUEhpPxddov1/qJKFzI2ODQFLENicxrI0+6aH4j0aQ8Bx5mouHV
	 yYXB+O1jP+PniI5c8vMIoPkac9krZP79GXCZ0VY9vvshnOSFAUmKeJZ51RsciCPcAprr7
	 1+FYRWBnSobXMDkvoOas/cFSAI3C/3gliFumYOzTHvgsKa0FvOTdTgunK6c/mdqCRlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViRjNnBD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 150AD60A3812;
	Fri, 11 Dec 2026 20:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViRjNnBD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797020280;
	b=I8LLNwg4YYALe9PSLb9Efis/BcPxY2o8oCxbYmShM2TDgXWC2xXuyPlWVkw105q2jlgF
	 VUvZv3IPZ00fQGdXhQ/+PYdYMJgMyyyRnxotIaqB9nWpwBwKluRNHa3WkF7u3jLjNGism
	 TlUJgUyctPxmaGtEfDjRnxOc1Q9SLngG2y0z3PckMoTiF+TDIN/PkdMl+h2oKfGPG2F2W
	 QASVgE8vR3GpfpiSzjKln9n+Bznku6l3ORzk5kdsdqTMRxZq4dv7uhjq2dxXYWc7AOMnH
	 O7JQ4yHICijC6YeVfJpm1oy7q7vEh/YNPW7SX147FWdZKb88DvaDS5z9n339e2ewb9g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797020280;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vv79Yt+/THCtmP85Si0UvaZifILatbZqz7SXFakKgPM=;
	b=jZXbJViPkuXbj8jxNQRpNiQngSpbg4JzPqUzZcIw3faOJa82KEUQdN2NilyGL3eVcm8y
	 c/sEhzVN0jgjwREiyp7giFVLsgYBkpqbhHtdrDBKcuYKOGZJkWLlxH4yOf0W9DuNAvxfZ
	 MX/Sq1RxU6d3bdxNrj/zwDPrwcnQ5iHOp97oPQ7wyJoRC15EE15MkIlAZG9dzdvNGpOOu
	 q7ifxUgKVdz6emNgt6DpXhGOP/dmB6iS7gLDxsHkGwGmM5cfLqlGKpZy/0kCGpOiRV6KC
	 SW3iY93ft796H2nLzeWxeJMeTHdc0fws74DyxJbR6xIjoduR4j2LmW4YWucffVWJ85A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A69511F01812;
	Fri, 11 Dec 2026 20:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797020280;
	bh=Vv79Yt+/THCtmP85Si0UvaZifILatbZqz7SXFakKgPM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ViRjNnBD6+udfO54kdidtPjcYnZnLaAh8x6DDuWq5gDuLul02c+0ggFnqQIHxuxYM
	 af8+xhSl9xVrWGFRgsdYbEH4zzxMgRkC3rSDlCKbZrW3kstHxFpIPLMfLuAUOo5kJU
	 wb+YUz8agUZ6zLD9TsJv5kfe1lNbeHxBZCL+6yceQe7rI8hYGYGB1IqRmqW/PdoB8L
	 UzVmfqlZLZ8lvDnOXqzq2Gg9Wq+5N7MWn2Zjz/5dOZ4fQOiPW0mzkaoFOuS3ZcHi9J
	 yoWvKj//AXfw/4zzmWbCiIcTTigrduLZTgZhKA4VhRVU4VGawB5Wi/ShsmICJBmmfu
	 czlP0aVjIjKLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C50E152A2B;
	Fri, 11 Dec 2026 20:17:49 +0000 (UTC)
From: Sai Sree Kartheek Adivi via B4 Relay <devnull+s-adivi.ti.com@kernel.org>
Date: Sat, 12 Dec 2026 01:47:49 +0530
Subject: [PATCH v14 16/20] dmaengine: ti: k3-psil-am62l: Add AM62Lx PSIL
 and PDMA data
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-dma-upstream-v13-v14-16-016c68ce1fba@ti.com>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
In-Reply-To: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
To: Vignesh Raghavendra <vigneshr@ti.com>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Nishanth Menon <nm@ti.com>, Santosh Shilimkar <ssantosh@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 Sebin Francis <sebin.francis@ti.com>, 
 Sai Sree Kartheek Adivi <s-adivi@ti.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797020263; l=14107;
 i=s-adivi@ti.com; s=20261124; h=from:subject:message-id;
 bh=qtis5XCJV4REhYrReq3z4V6Mn56PiNo996udWrLvqRs=;
 b=Q/PGKsl68EU2VmH2bRwUqDSYLhxg0jCXcJuiS4aqgWTqx6WoQmE4ZjKi8LxlhMUV73R3ZyytU
 T8ZkQDxCOBaC36lXGwT/v1sf24jZnHdp6qzhgT8mUmWtu9hD3MmJAiV
X-Developer-Key: i=s-adivi@ti.com; a=ed25519;
 pk=EtOwVxmXDuYMgw3DqFtPDBpf8ZvbO89w1fJm4w5yPI8=
X-Endpoint-Received: by B4 Relay for s-adivi@ti.com/20261124 with
 auth_id=1627
X-Original-From: Sai Sree Kartheek Adivi <s-adivi@ti.com>
Reply-To: s-adivi@ti.com
Content-Transfer-Encoding: 7bit

From: Sai Sree Kartheek Adivi <s-adivi@ti.com>

Add PSIL and PDMA data for AM62Lx SoC.

Introduce new PSIL_EP_PDMA_XYMF type for channels that have multiple
selectable fifos. Also add a new fifo_id field to psil_endpoint_config
to specify the selectable fifo_id.

AM62L's BCDMA and PKTDMA controllers are addressed by mapped channel
ID instead of PSI-L thread ID, so psil_set_new_ep_config() needs to
tell these nodes apart to know which dma_spec.args[] index holds the
channel ID and whether to call psil_get_ep_config_by_id() with
is_pktdma true or false. Do this with a small of_device_id match
table (psil_dma_of_data) looked up via of_match_node(), instead of
of_device_is_compatible() checks repeated for each compatible string.
This keeps the per-controller parsing rules in one table and avoids
another copy-pasted else-if branch when a future SoC needs the same
treatment.

Signed-off-by: Sai Sree Kartheek Adivi <s-adivi@ti.com>
---
 drivers/dma/ti/Makefile        |   3 +-
 drivers/dma/ti/k3-psil-am62l.c | 169 +++++++++++++++++++++++++++++++++++++++++
 drivers/dma/ti/k3-psil-priv.h  |   5 ++
 drivers/dma/ti/k3-psil.c       | 122 +++++++++++++++++++++++++++--
 include/linux/dma/k3-psil.h    |   6 ++
 5 files changed, 298 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/ti/Makefile b/drivers/dma/ti/Makefile
index 3b91c02e55eaf..41bfba944dc6c 100644
--- a/drivers/dma/ti/Makefile
+++ b/drivers/dma/ti/Makefile
@@ -14,6 +14,7 @@ k3-psil-lib-objs := k3-psil.o \
 		    k3-psil-am62.o \
 		    k3-psil-am62a.o \
 		    k3-psil-j784s4.o \
-		    k3-psil-am62p.o
+		    k3-psil-am62p.o \
+		    k3-psil-am62l.o
 obj-$(CONFIG_TI_K3_PSIL) += k3-psil-lib.o
 obj-$(CONFIG_TI_DMA_CROSSBAR) += dma-crossbar.o
diff --git a/drivers/dma/ti/k3-psil-am62l.c b/drivers/dma/ti/k3-psil-am62l.c
new file mode 100644
index 0000000000000..ee77fae3787a4
--- /dev/null
+++ b/drivers/dma/ti/k3-psil-am62l.c
@@ -0,0 +1,169 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ *  Copyright (C) 2024-2025 Texas Instruments Incorporated - https://www.ti.com
+ */
+
+#include <linux/kernel.h>
+
+#include "k3-psil-priv.h"
+
+#define PSIL_PDMA_XY_TR(x, ch)					\
+	{							\
+		.thread_id = x,					\
+		.ep_config = {					\
+			.ep_type = PSIL_EP_PDMA_XY,		\
+			.mapped_channel_id = ch,		\
+			.default_flow_id = -1,			\
+		},						\
+	}
+
+#define PSIL_PDMA_XYMF_TR(x, ch, fifo)				\
+	{							\
+		.thread_id = x,					\
+		.ep_config = {					\
+			.ep_type = PSIL_EP_PDMA_XYMF,		\
+			.mapped_channel_id = ch,		\
+			.default_flow_id = -1,			\
+			.fifo_id = fifo,			\
+		},						\
+	}
+
+#define PSIL_PDMA_XY_PKT(x, ch)					\
+	{							\
+		.thread_id = x,					\
+		.ep_config = {					\
+			.ep_type = PSIL_EP_PDMA_XY,		\
+			.mapped_channel_id = ch,		\
+			.pkt_mode = 1,				\
+			.default_flow_id = -1			\
+		},						\
+	}
+
+#define PSIL_ETHERNET(x, ch, flow_base, flow_cnt)		\
+	{							\
+		.thread_id = x,					\
+		.ep_config = {					\
+			.ep_type = PSIL_EP_NATIVE,		\
+			.pkt_mode = 1,				\
+			.needs_epib = 1,			\
+			.psd_size = 16,				\
+			.mapped_channel_id = ch,		\
+			.flow_start = flow_base,		\
+			.flow_num = flow_cnt,			\
+			.default_flow_id = flow_base,		\
+		},						\
+	}
+
+#define PSIL_PDMA_MCASP(x, ch)				\
+	{						\
+		.thread_id = x,				\
+		.ep_config = {				\
+			.ep_type = PSIL_EP_PDMA_XY,	\
+			.pdma_acc32 = 1,		\
+			.pdma_burst = 1,		\
+			.mapped_channel_id = ch,	\
+			.default_flow_id = -1		\
+		},					\
+	}
+
+/* PSI-L source thread IDs, used for RX (DMA_DEV_TO_MEM) */
+static struct psil_ep am62l_src_ep_map[] = {
+	/* PDMA_MAIN1 - UART0-6 */
+	PSIL_PDMA_XY_PKT(0x4400, 0),
+	PSIL_PDMA_XY_PKT(0x4401, 2),
+	PSIL_PDMA_XY_PKT(0x4402, 4),
+	PSIL_PDMA_XY_PKT(0x4403, 6),
+	PSIL_PDMA_XY_PKT(0x4404, 8),
+	PSIL_PDMA_XY_PKT(0x4405, 10),
+	PSIL_PDMA_XY_PKT(0x4406, 12),
+	/* PDMA_MAIN0 - SPI0 - CH0-3 */
+	PSIL_PDMA_XYMF_TR(0x4300, 16, 0),
+	PSIL_PDMA_XYMF_TR(0x4300, 18, 1),
+	PSIL_PDMA_XYMF_TR(0x4300, 20, 2),
+	PSIL_PDMA_XYMF_TR(0x4300, 22, 3),
+	/* PDMA_MAIN0 - SPI1 - CH0-3 */
+	PSIL_PDMA_XYMF_TR(0x4301, 24, 0),
+	PSIL_PDMA_XYMF_TR(0x4301, 26, 1),
+	PSIL_PDMA_XYMF_TR(0x4301, 28, 2),
+	PSIL_PDMA_XYMF_TR(0x4301, 30, 3),
+	/* PDMA_MAIN0 - SPI2 - CH0-3 */
+	PSIL_PDMA_XYMF_TR(0x4302, 32, 0),
+	PSIL_PDMA_XYMF_TR(0x4302, 34, 1),
+	PSIL_PDMA_XYMF_TR(0x4302, 36, 2),
+	PSIL_PDMA_XYMF_TR(0x4302, 38, 3),
+	/* PDMA_MAIN0 - SPI3 - CH0-3 */
+	PSIL_PDMA_XYMF_TR(0x4303, 40, 0),
+	PSIL_PDMA_XYMF_TR(0x4303, 42, 1),
+	PSIL_PDMA_XYMF_TR(0x4303, 44, 2),
+	PSIL_PDMA_XYMF_TR(0x4303, 46, 3),
+	/* PDMA_MAIN2 - MCASP0-2 */
+	PSIL_PDMA_MCASP(0x4500, 48),
+	PSIL_PDMA_MCASP(0x4501, 50),
+	PSIL_PDMA_MCASP(0x4502, 52),
+	/* PDMA_MAIN0 - AES */
+	PSIL_PDMA_XY_TR(0x4700, 65),
+	/* PDMA_MAIN0 - ADC */
+	PSIL_PDMA_XY_TR(0x4503, 80),
+	PSIL_PDMA_XY_TR(0x4504, 81),
+	PSIL_ETHERNET(0x4600, 96, 96, 16),
+};
+
+/* PSI-L destination thread IDs, used for TX (DMA_MEM_TO_DEV) */
+static struct psil_ep am62l_dst_ep_map[] = {
+	/* PDMA_MAIN1 - UART0-6 */
+	PSIL_PDMA_XY_PKT(0xC400, 1),
+	PSIL_PDMA_XY_PKT(0xC401, 3),
+	PSIL_PDMA_XY_PKT(0xC402, 5),
+	PSIL_PDMA_XY_PKT(0xC403, 7),
+	PSIL_PDMA_XY_PKT(0xC404, 9),
+	PSIL_PDMA_XY_PKT(0xC405, 11),
+	PSIL_PDMA_XY_PKT(0xC406, 13),
+	/* PDMA_MAIN0 - SPI0 - CH0-3 */
+	PSIL_PDMA_XYMF_TR(0xC300, 17, 0),
+	PSIL_PDMA_XYMF_TR(0xC300, 19, 1),
+	PSIL_PDMA_XYMF_TR(0xC300, 21, 2),
+	PSIL_PDMA_XYMF_TR(0xC300, 23, 3),
+	/* PDMA_MAIN0 - SPI1 - CH0-3 */
+	PSIL_PDMA_XYMF_TR(0xC301, 25, 0),
+	PSIL_PDMA_XYMF_TR(0xC301, 27, 1),
+	PSIL_PDMA_XYMF_TR(0xC301, 29, 2),
+	PSIL_PDMA_XYMF_TR(0xC301, 31, 3),
+	/* PDMA_MAIN0 - SPI2 - CH0-3 */
+	PSIL_PDMA_XYMF_TR(0xC302, 33, 0),
+	PSIL_PDMA_XYMF_TR(0xC302, 35, 1),
+	PSIL_PDMA_XYMF_TR(0xC302, 37, 2),
+	PSIL_PDMA_XYMF_TR(0xC302, 39, 3),
+	/* PDMA_MAIN0 - SPI3 - CH0-3 */
+	PSIL_PDMA_XYMF_TR(0xC303, 41, 0),
+	PSIL_PDMA_XYMF_TR(0xC303, 43, 1),
+	PSIL_PDMA_XYMF_TR(0xC303, 45, 2),
+	PSIL_PDMA_XYMF_TR(0xC303, 47, 3),
+	/* PDMA_MAIN2 - MCASP0-2 */
+	PSIL_PDMA_MCASP(0xC500, 49),
+	PSIL_PDMA_MCASP(0xC501, 51),
+	PSIL_PDMA_MCASP(0xC502, 53),
+	/* PDMA_MAIN0 - SHA */
+	PSIL_PDMA_XY_TR(0xC700, 64),
+	/* PDMA_MAIN0 - AES */
+	PSIL_PDMA_XY_TR(0xC701, 66),
+	/* PDMA_MAIN0 - CRC32 - CH0-1 */
+	PSIL_PDMA_XYMF_TR(0xC702, 67, 0),
+	PSIL_PDMA_XYMF_TR(0xC702, 68, 1),
+	/* CPSW3G */
+	PSIL_ETHERNET(0xc600, 64, 64, 2),
+	PSIL_ETHERNET(0xc601, 66, 66, 2),
+	PSIL_ETHERNET(0xc602, 68, 68, 2),
+	PSIL_ETHERNET(0xc603, 70, 70, 2),
+	PSIL_ETHERNET(0xc604, 72, 72, 2),
+	PSIL_ETHERNET(0xc605, 74, 74, 2),
+	PSIL_ETHERNET(0xc606, 76, 76, 2),
+	PSIL_ETHERNET(0xc607, 78, 78, 2),
+};
+
+struct psil_ep_map am62l_ep_map = {
+	.name = "am62l",
+	.src = am62l_src_ep_map,
+	.src_count = ARRAY_SIZE(am62l_src_ep_map),
+	.dst = am62l_dst_ep_map,
+	.dst_count = ARRAY_SIZE(am62l_dst_ep_map),
+};
diff --git a/drivers/dma/ti/k3-psil-priv.h b/drivers/dma/ti/k3-psil-priv.h
index a577be97e3447..970afd46a79e6 100644
--- a/drivers/dma/ti/k3-psil-priv.h
+++ b/drivers/dma/ti/k3-psil-priv.h
@@ -35,6 +35,10 @@ struct psil_ep_map {
 };
 
 struct psil_endpoint_config *psil_get_ep_config(u32 thread_id);
+struct psil_endpoint_config *psil_get_ep_config_by_id(u32 channel_id,
+						      bool is_pktdma,
+						      u32 *thread_id,
+						      bool *dev_to_mem);
 
 /* SoC PSI-L endpoint maps */
 extern struct psil_ep_map am654_ep_map;
@@ -46,5 +50,6 @@ extern struct psil_ep_map am62_ep_map;
 extern struct psil_ep_map am62a_ep_map;
 extern struct psil_ep_map j784s4_ep_map;
 extern struct psil_ep_map am62p_ep_map;
+extern struct psil_ep_map am62l_ep_map;
 
 #endif /* K3_PSIL_PRIV_H_ */
diff --git a/drivers/dma/ti/k3-psil.c b/drivers/dma/ti/k3-psil.c
index c4b6f0df46861..e24bf30c3e062 100644
--- a/drivers/dma/ti/k3-psil.c
+++ b/drivers/dma/ti/k3-psil.c
@@ -17,6 +17,33 @@
 static DEFINE_MUTEX(ep_map_mutex);
 static const struct psil_ep_map *soc_ep_map;
 
+/*
+ * Describes how to pull a mapped_channel_id out of a "dmas" phandle's
+ * args for controllers that use psil_get_ep_config_by_id() instead of
+ * psil_get_ep_config(). One entry per compatible string, instead of
+ * repeating of_device_is_compatible() at every caller.
+ */
+struct psil_dma_of_data {
+	bool is_pktdma;
+	u8 chan_id_arg_index;	/* which dma_spec.args[] index is the channel ID */
+};
+
+static const struct psil_dma_of_data am62l_pktdma_v2_of_data = {
+	.is_pktdma = true,
+	.chan_id_arg_index = 0,
+};
+
+static const struct psil_dma_of_data am62l_bcdma_v2_of_data = {
+	.is_pktdma = false,
+	.chan_id_arg_index = 2,
+};
+
+static const struct of_device_id psil_dma_of_match[] = {
+	{ .compatible = "ti,am62l-dmss-pktdma", .data = &am62l_pktdma_v2_of_data },
+	{ .compatible = "ti,am62l-dmss-bcdma",  .data = &am62l_bcdma_v2_of_data },
+	{ /* sentinel */ },
+};
+
 static const struct soc_device_attribute k3_soc_devices[] = {
 	{ .family = "AM65X", .data = &am654_ep_map },
 	{ .family = "J721E", .data = &j721e_ep_map },
@@ -28,6 +55,7 @@ static const struct soc_device_attribute k3_soc_devices[] = {
 	{ .family = "J784S4", .data = &j784s4_ep_map },
 	{ .family = "AM62PX", .data = &am62p_ep_map },
 	{ .family = "J722S", .data = &am62p_ep_map },
+	{ .family = "AM62LX", .data = &am62l_ep_map },
 	{ /* sentinel */ }
 };
 
@@ -71,12 +99,71 @@ struct psil_endpoint_config *psil_get_ep_config(u32 thread_id)
 }
 EXPORT_SYMBOL_GPL(psil_get_ep_config);
 
+struct psil_endpoint_config *psil_get_ep_config_by_id(u32 channel_id,
+						       bool is_pktdma,
+						       u32 *thread_id,
+						       bool *dev_to_mem)
+{
+	int i;
+
+	mutex_lock(&ep_map_mutex);
+	if (!soc_ep_map) {
+		const struct soc_device_attribute *soc;
+
+		soc = soc_device_match(k3_soc_devices);
+		if (soc) {
+			soc_ep_map = soc->data;
+		} else {
+			pr_err("PSIL: No compatible machine found for map\n");
+			mutex_unlock(&ep_map_mutex);
+			return ERR_PTR(-ENOTSUPP);
+		}
+	}
+
+	if (soc_ep_map->src) {
+		for (i = 0; i < soc_ep_map->src_count; i++) {
+			struct psil_ep *ep = &soc_ep_map->src[i];
+
+			if (ep->ep_config.mapped_channel_id != (s16)channel_id)
+				continue;
+			if ((bool)ep->ep_config.pkt_mode != is_pktdma)
+				continue;
+			*thread_id = ep->thread_id;
+			*dev_to_mem = true;
+			mutex_unlock(&ep_map_mutex);
+			return &ep->ep_config;
+		}
+	}
+
+	if (soc_ep_map->dst) {
+		for (i = 0; i < soc_ep_map->dst_count; i++) {
+			struct psil_ep *ep = &soc_ep_map->dst[i];
+
+			if (ep->ep_config.mapped_channel_id != (s16)channel_id)
+				continue;
+			if ((bool)ep->ep_config.pkt_mode != is_pktdma)
+				continue;
+			*thread_id = ep->thread_id;
+			*dev_to_mem = false;
+			mutex_unlock(&ep_map_mutex);
+			return &ep->ep_config;
+		}
+	}
+
+	mutex_unlock(&ep_map_mutex);
+	return ERR_PTR(-ENOENT);
+}
+EXPORT_SYMBOL_GPL(psil_get_ep_config_by_id);
+
 int psil_set_new_ep_config(struct device *dev, const char *name,
 			   struct psil_endpoint_config *ep_config)
 {
 	struct psil_endpoint_config *dst_ep_config;
-	struct of_phandle_args dma_spec;
-	u32 thread_id;
+	struct of_phandle_args dma_spec = { 0 };
+	const struct of_device_id *match;
+	u32 thread_id = 0;
+	u32 channel_id = 0;
+	bool by_channel_id = false;
 	int index;
 
 	if (!dev || !dev->of_node)
@@ -90,17 +177,40 @@ int psil_set_new_ep_config(struct device *dev, const char *name,
 				       index, &dma_spec))
 		return -ENOENT;
 
-	thread_id = dma_spec.args[0];
+	match = of_match_node(psil_dma_of_match, dma_spec.np);
+	if (match) {
+		const struct psil_dma_of_data *of_data = match->data;
+		bool dev_to_mem;
 
-	dst_ep_config = psil_get_ep_config(thread_id);
+		if (dma_spec.args_count <= of_data->chan_id_arg_index) {
+			of_node_put(dma_spec.np);
+			return -EINVAL;
+		}
+
+		by_channel_id = true;
+		channel_id = dma_spec.args[of_data->chan_id_arg_index];
+		thread_id = channel_id;
+		dst_ep_config = psil_get_ep_config_by_id(channel_id,
+							  of_data->is_pktdma,
+							  &thread_id, &dev_to_mem);
+	} else {
+		thread_id = dma_spec.args[0];
+		dst_ep_config = psil_get_ep_config(thread_id);
+	}
 	if (IS_ERR(dst_ep_config)) {
-		pr_err("PSIL: thread ID 0x%04x not defined in map\n",
-		       thread_id);
+		if (by_channel_id)
+			pr_err("PSIL: channel ID 0x%04x not defined in map\n",
+			       channel_id);
+		else
+			pr_err("PSIL: thread ID 0x%04x not defined in map\n",
+			       thread_id);
 		of_node_put(dma_spec.np);
 		return PTR_ERR(dst_ep_config);
 	}
 
+	mutex_lock(&ep_map_mutex);
 	memcpy(dst_ep_config, ep_config, sizeof(*dst_ep_config));
+	mutex_unlock(&ep_map_mutex);
 
 	of_node_put(dma_spec.np);
 	return 0;
diff --git a/include/linux/dma/k3-psil.h b/include/linux/dma/k3-psil.h
index 5f106d852f1cf..8b3bf4f2db9ac 100644
--- a/include/linux/dma/k3-psil.h
+++ b/include/linux/dma/k3-psil.h
@@ -29,12 +29,14 @@ enum udma_tp_level {
  * enum psil_endpoint_type - PSI-L Endpoint type
  * @PSIL_EP_NATIVE:	Normal channel
  * @PSIL_EP_PDMA_XY:	XY mode PDMA
+ * @PSIL_EP_PDMA_XYMF:	XY mode PDMA for channels with multiple selectible fifos
  * @PSIL_EP_PDMA_MCAN:	MCAN mode PDMA
  * @PSIL_EP_PDMA_AASRC: AASRC mode PDMA
  */
 enum psil_endpoint_type {
 	PSIL_EP_NATIVE = 0,
 	PSIL_EP_PDMA_XY,
+	PSIL_EP_PDMA_XYMF,
 	PSIL_EP_PDMA_MCAN,
 	PSIL_EP_PDMA_AASRC,
 };
@@ -59,6 +61,8 @@ enum psil_endpoint_type {
  *			use flow_id == chan_id
  * @default_flow_id:	PKDMA default (r)flow index of mapped channel.
  *			Must be within the flow range of the mapped channel.
+ * @fifo_id:		selectable FIFO id, only valid for PDMA_EP_PDMA_XYMF
+ *			endpoints.
  */
 struct psil_endpoint_config {
 	enum psil_endpoint_type ep_type;
@@ -78,6 +82,8 @@ struct psil_endpoint_config {
 	u16 flow_start;
 	u16 flow_num;
 	s16 default_flow_id;
+	/* XYMF FIFO index (0-3 for CS0-CS3), Only for PSIL_EP_PDMA_XYMF */
+	u8 fifo_id;
 };
 
 int psil_set_new_ep_config(struct device *dev, const char *name,

-- 
2.56.1


