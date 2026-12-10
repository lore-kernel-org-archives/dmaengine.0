Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937991;
	b=CExDoKcI9vJcinuEKUbRZ/D3D6Fe0WBfRGa7ZMW2muHG+kZA12LtUpInptnaxCKEMcnP
	 5czNuuSgjAQzjqllXi22BvWFvfB4Fk33m+z5JlrM8UEBb7QsFV2qxa8Xkk8ZlvIUh3Qjt
	 +Dl2VC48MtI+A5lMRxQvfZAlARp8Rc1dNpmobJqR2Li4ePDF/G0jBTIcn+pEVKv+36KLD
	 IbMoBUXCEM9hu1l7yMEelmRFLqGfb3cvo1fSd91kAwiT1UX8WciUC2FhAZN5N+qCS7MHI
	 RZWIB16Yvevyr2HJ5VKkByplDXItWLBLHY5SPEzTI1X9BtV7kwUNCzbDRE0f74LtBdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937991;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rnPiZ3miwxxw8O+osmCLA+vDQi/7Tz+ovjhRdj+s7vk=;
	b=BE6p2d3XXzbHJdEOuV5+tq9neILvzqgJkyO+6tT4jAseBsuNYv9bMNXA5t0d0cKU13Xq
	 Xhdn/MdYs0CsDKnIRWsnR7GzlMVPa2HZqf1316k78G9t/mRAkLNsVi0v42FF1hqs9ZPkj
	 oyFOA3hbofZnvSVRbvjzChF8I/IPorcpQSWr9JbcmAtI6fMT2fz41mNlShaPhjycR13D0
	 j1xZ8ZXSjDGUXUupJL5+b1qJiiV4o6e1lZSMtafASsTPXdazph3EnXvxOUPusspBnpDOX
	 Kg1Hyq1bzyZW6A7po8owj36T9vexdMAzATZqsqPtt9QK460AQ6m61emc7x/aHAM2FrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=u0fIQsip;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=EEKQqIwB;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E026606A685;
	Thu, 10 Dec 2026 21:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E026606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=u0fIQsip;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=EEKQqIwB
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937976; bh=rnPiZ3miwxxw8O+osmCLA+v
	DQi/7Tz+ovjhRdj+s7vk=; b=u0fIQsipNRmFrUIxSJWogrCPJ2VG3UKKjH8NPrOKbvKjPTc8bV
	EiGuBaNoZBIwcW56tIJMoCpi9CnSbH1vufDw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937976; bh=rnPiZ3miwxxw8O+osmCLA+v
	DQi/7Tz+ovjhRdj+s7vk=; b=EEKQqIwB1g2t9oFTd6v8tTiI4cRWJgSgaZFzCryUdEE3IGk/Ui
	4wKiELaNYqUBoS5peE5/QOzQeYbPPqmNNLVsKCTARCoqjIR1N/0xx6h10LatfgF8Uh0ZM4LGD0G
	1UX+lnPHpOxG9a9qNV9ljuyXR8/cF2cXZ9B8XJ15LboaHEWVFSHw9FxkATCtGUxTyCKbvs0GhJc
	PWV2fKV4fNsvTn3t8z6DlhJL1NBXd0vpZKKBzonARw6mvnCnb6U45ozu7geA2oKPOjOREHbpG7z
	VTHyEIYcysvv9I+XCbrUJCrlnr6toFa1dI6rVRJ6rewFqMlXtQIHlRVy/68BMC3yc3A==;
Message-Instance: m=1; h=sha256:3+wm4dPZSezar6wumlEgJBc1tbGtYQ+CaidrgRQ1
	Snw=:tJij7kztj3AIPTsoVFEZbcxiQ0mqFcUxZAIfOEf+voU=;
DKIM2-Signature: i=1; m=1; t=1796937976; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,
	PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0
	QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtv
	bnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVs
	Lm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRk
	ZXZAbHVubi5jaD4=,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJu
	ZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdl
	ci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2
	Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:C/bH0yq2qMbHfXV2
	+QbVvFzbGxk2F1oCMkMhgsFLP3zYoI0NJL3Lylfr87XEduiIghvN6MxkMLWSnorE0mAZBA==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAAwaKUA=|v2-rsa-20261206:rsa-sha256:bXHZRuelI+qD9932iUCOyhRWMU/V
	39xRkcYjMu7j6zrL5eF8oznMqfsUt09RON5hT08EOKH0odKZxBwAIu6TlGVjpI/y8PbnimMp
	EFmyiWXzD74x4V8MOh12HrkUHkC57QhPgnCKA8eBvZJpp6Tn5X4fhWIa1pDL6pB5msJgPzd3
	GgXlhqpggrFPblpCawXB2M/Wl7rKTnD5XKYo6KzAMhLWLJbvs3U3yNlm/JmJe+LvX6Uc13h4
	uHlk5uj1b2e/r3xekxn/n0K0dAKGnLI0FscG/bAv458OjkRKlD9JuZl5/Va9Jev8nSboq0oi
	gzkS7YaHSPj4ZyV8uodCJBVtvA==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Fri, 11 Dec 2026 00:26:07 +0300
Subject: [PATCH v2 13/14] net: ipa: add hw config describing IPA v2.x
 hardware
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-qcom-ipa2-support-v2-13-262afa3b27bc@mainlining.org>
References: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
In-Reply-To: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
To: Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andy Gross <agross@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
 devicetree@vger.kernel.org, Nickolay Goppen <setotau@mainlining.org>, 
 Sireesh Kodali <sireeshkodali1@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796937958; l=25621;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=tJij7kztj3AIPTsoVFEZbcxiQ0mqFcUxZAIfOEf+voU=;
 b=bcGulRTfh41XMT9CzNCozUe7C44GHT2pQmpGLUHdVcOc0spYzAyGj7Fq36qcAnfUTLhlA95vu
 IgPJtEY5d+sAYwdehHShQbqCBcrnRb20+7ucyuxn/F5yqGVnQdesHb7
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

Add the config for IPA v2.5 and v2.6L.  IPA v2.5 is found on
msm8996. IPA v2.6L hardware is found on following SoCs: msm8920,
msm8940, msm8952, msm8953, msm8956, msm8976, sdm630, sdm660.  The
configuration is not SoC-specific; the driver changes needed to
support it are:

- Match the new "qcom,msm8996-ipa" and "qcom,msm8953-ipa" device
  tree compatibles to the v2.5 and v2.6L configuration data.

- Enable the "2x DCMP" clock along with the core clock in COMP_CFG,
  as the vendor stack does (it writes 0x11 rather than 0x01), so
  the IPA clocks match what the modem firmware expects.

- On IPA v2.6L, validate the channel IDs from the configuration data
  against the V2_ENABLED_PIPES register, which reports the number of
  IPA pipes implemented in hardware (the vendor stack reads it to
  obtain its ipa_num_pipes value), instead of trusting them blindly.

- Skip the per-endpoint TX_SUSPEND setup for all IPA versions <=3.0
  (IPA v2.x, like v3.0, has no IRQ_SUSPEND_EN register), while still
  tracking the endpoints and enabling the top-level TX_SUSPEND
  interrupt; extend the SUSPEND interrupt status clear workaround to
  those versions as well.

- Report the v2.x versions in the sysfs "version" attribute
  (including the "2.6L" suffix), and report "MAP" (plain MAP header,
  no checksum offload) from the rx_offload/tx_offload attributes for
  v2.x endpoints configured without checksum offload; reporting
  MAPv4 there would make the modem stack build an rmnet link that
  does not match the modem's data format.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 .../ABI/testing/sysfs-devices-platform-soc-ipa     |  11 +-
 drivers/net/ipa/Makefile                           |   2 +-
 drivers/net/ipa/data/ipa_data-v2.5.c               | 265 +++++++++++++++++++++
 drivers/net/ipa/data/ipa_data-v2.6L.c              | 264 ++++++++++++++++++++
 drivers/net/ipa/ipa_data.h                         |   2 +
 drivers/net/ipa/ipa_interrupt.c                    |  33 +--
 drivers/net/ipa/ipa_main.c                         |  50 +++-
 drivers/net/ipa/ipa_sysfs.c                        |  28 ++-
 8 files changed, 632 insertions(+), 23 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-devices-platform-soc-ipa b/Documentation/ABI/testing/sysfs-devices-platform-soc-ipa
index 3b3bae2369d4..16aa8f35b721 100644
--- a/Documentation/ABI/testing/sysfs-devices-platform-soc-ipa
+++ b/Documentation/ABI/testing/sysfs-devices-platform-soc-ipa
@@ -15,7 +15,8 @@ Contact:	Alex Elder <elder@kernel.org>
 Description:
 		The .../XXXXXXX.ipa/version file contains the IPA hardware
 		version, as a period-separated set of two or three integers
-		(e.g., "3.5.1" or "4.2").
+		(e.g., "3.5.1" or "4.2").  IPA v2.6L hardware reports the
+		version as "2.6L", with an "L" suffix.
 
 What:		.../XXXXXXX.ipa/feature/
 Date:		June 2021
@@ -34,7 +35,9 @@ Description:
 		The .../XXXXXXX.ipa/feature/rx_offload file contains a
 		string indicating the type of receive checksum offload
 		that is supported by the hardware.  The possible values
-		are "MAPv4" or "MAPv5".
+		are "MAP", "MAPv4", or "MAPv5".  "MAP" indicates that
+		the hardware uses the plain MAP header with no checksum
+		offload.
 
 What:		.../XXXXXXX.ipa/feature/tx_offload
 Date:		June 2021
@@ -44,7 +47,9 @@ Description:
 		The .../XXXXXXX.ipa/feature/tx_offload file contains a
 		string indicating the type of transmit checksum offload
 		that is supported by the hardware.  The possible values
-		are "MAPv4" or "MAPv5".
+		are "MAP", "MAPv4", or "MAPv5".  "MAP" indicates that
+		the hardware uses the plain MAP header with no checksum
+		offload.
 
 What:		.../XXXXXXX.ipa/endpoint_id/
 Date:		July 2022
diff --git a/drivers/net/ipa/Makefile b/drivers/net/ipa/Makefile
index f644dbe9242e..acb603e26a75 100644
--- a/drivers/net/ipa/Makefile
+++ b/drivers/net/ipa/Makefile
@@ -7,7 +7,7 @@ IPA_REG_VERSIONS	:=	2.6L 3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.5
 # Some IPA versions can reuse another set of GSI register definitions.
 GSI_REG_VERSIONS	:=	3.1 3.5.1 4.0 4.5 4.9 4.11 5.0
 
-IPA_DATA_VERSIONS	:=	3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.2 5.5
+IPA_DATA_VERSIONS	:=	2.5 2.6L 3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.2 5.5
 
 obj-$(CONFIG_QCOM_IPA)	+=	ipa.o
 
diff --git a/drivers/net/ipa/data/ipa_data-v2.5.c b/drivers/net/ipa/data/ipa_data-v2.5.c
new file mode 100644
index 000000000000..e5adc1f464f4
--- /dev/null
+++ b/drivers/net/ipa/data/ipa_data-v2.5.c
@@ -0,0 +1,265 @@
+// SPDX-License-Identifier: GPL-2.0
+
+/* Copyright (c) 2012-2018, The Linux Foundation. All rights reserved.
+ * Copyright (C) 2019-2024 Linaro Ltd.
+ */
+
+#include <linux/array_size.h>
+#include <linux/log2.h>
+
+#include "../ipa_data.h"
+#include "../ipa_endpoint.h"
+#include "../ipa_mem.h"
+#include "../ipa_version.h"
+
+/* Endpoint configuration for the IPA v2.x hardware. */
+static const struct ipa_gsi_endpoint_data ipa_gsi_endpoint_data[] = {
+	[IPA_ENDPOINT_AP_COMMAND_TX] = {
+		.ee_id		= GSI_EE_AP,
+		.channel_id	= 3,
+		.endpoint_id	= 3,
+		.channel_name	= "cmd_tx",
+		.toward_ipa	= true,
+		.channel = {
+			.tre_count	= 256,
+			.event_count	= 256,
+			.tlv_count	= 20,
+		},
+		.endpoint = {
+			.config = {
+				.dma_mode	= true,
+				.dma_endpoint	= IPA_ENDPOINT_AP_LAN_RX,
+			},
+		},
+	},
+	[IPA_ENDPOINT_AP_LAN_RX] = {
+		.ee_id		= GSI_EE_AP,
+		.channel_id	= 2,
+		.endpoint_id	= 2,
+		.channel_name	= "ap_lan_rx",
+		.channel = {
+			.tre_count	= 256,
+			.event_count	= 256,
+			.tlv_count	= 8,
+		},
+		.endpoint	= {
+			.config	= {
+				.aggregation	= true,
+				.status_enable	= true,
+				.rx = {
+					.buffer_size	= 8192,
+					.pad_align	= ilog2(sizeof(u32)),
+					.aggr_time_limit = 500,
+				},
+			},
+		},
+	},
+	[IPA_ENDPOINT_AP_MODEM_TX] = {
+		.ee_id		= GSI_EE_AP,
+		.channel_id	= 4,
+		.endpoint_id	= 4,
+		.channel_name	= "ap_modem_tx",
+		.toward_ipa	= true,
+		.channel = {
+			.tre_count	= 256,
+			.event_count	= 256,
+			.tlv_count	= 8,
+		},
+		.endpoint	= {
+			.config	= {
+				/* Plain QMAP uplink: only the 4-byte MAP
+				 * header, no checksum offload.  QMAPv3
+				 * uplink is not validated on this hardware.
+				 */
+				.checksum	= false,
+				.qmap		= true,
+				.status_enable	= true,
+				.tx = {
+					/* The v2.x firmware only supports
+					 * status generation to the AP LAN
+					 * consumer (endpoint 2); pointing at
+					 * MODEM_AP_RX as v3.x data does makes
+					 * the modem assert "Unsupported" in
+					 * ipa_dl_prdcr_status_gen_proc on the
+					 * first uplink packet.
+					 */
+					.status_endpoint =
+						IPA_ENDPOINT_AP_LAN_RX,
+				},
+			},
+		},
+	},
+	[IPA_ENDPOINT_AP_MODEM_RX] = {
+		.ee_id		= GSI_EE_AP,
+		.channel_id	= 5,
+		.endpoint_id	= 5,
+		.channel_name	= "ap_modem_rx",
+		.toward_ipa	= false,
+		.channel = {
+			.tre_count	= 256,
+			.event_count	= 256,
+			.tlv_count	= 8,
+		},
+		.endpoint	= {
+			.config = {
+				/* Plain QMAP downlink: no checksum trailer, so
+				 * checksum offload stays off.  rmnet
+				 * deaggregates the QMAP frames it receives.
+				 */
+				.checksum	= false,
+				.qmap		= true,
+				.aggregation	= false,
+				/* Parse the packet statuses the IPA prepends
+				 * on this endpoint.  This is also what lets
+				 * the tag-process status packets (IPA_COOKIE)
+				 * be recognized instead of being delivered as
+				 * 4-byte data frames.
+				 */
+				.status_enable	= true,
+				.rx = {
+					/* Large enough for the modem's maximum
+					 * aggregate (63 * 512 bytes).
+					 */
+					.buffer_size	= 32768,
+				},
+			},
+		},
+	},
+	[IPA_ENDPOINT_MODEM_LAN_TX] = {
+		.ee_id		= GSI_EE_MODEM,
+		.channel_id	= 6,
+		.endpoint_id	= 6,
+		.toward_ipa	= true,
+	},
+	[IPA_ENDPOINT_MODEM_COMMAND_TX] = {
+		.ee_id		= GSI_EE_MODEM,
+		.channel_id	= 7,
+		.endpoint_id	= 7,
+		.toward_ipa	= true,
+	},
+	[IPA_ENDPOINT_MODEM_LAN_RX] = {
+		.ee_id		= GSI_EE_MODEM,
+		.channel_id	= 8,
+		.endpoint_id	= 8,
+		.toward_ipa	= false,
+	},
+	[IPA_ENDPOINT_MODEM_AP_RX] = {
+		.ee_id		= GSI_EE_MODEM,
+		.channel_id	= 9,
+		.endpoint_id	= 9,
+		.toward_ipa	= false,
+	},
+};
+
+/* Interconnect bandwidths are in 1000 byte/second units */
+static const struct ipa_interconnect_data ipa_interconnect_data[] = {
+	{
+		.name			= "memory",
+		.peak_bandwidth		= 1200000,	/* 1200 MBps */
+		.average_bandwidth	= 100000,	/* 100 MBps */
+	},
+	{
+		.name			= "imem",
+		.peak_bandwidth		= 350000,	/* 350 MBps */
+		.average_bandwidth	= 0,		/* unused */
+	},
+	{
+		.name			= "config",
+		.peak_bandwidth		= 40000,	/* 40 MBps */
+		.average_bandwidth	= 0,		/* unused */
+	},
+};
+
+/* Clock and interconnect configuration data for IPA v2.x */
+static const struct ipa_power_data ipa_power_data = {
+	.core_clock_rate	= 200 * 1000 * 1000,	/* Hz */
+	.interconnect_count	= ARRAY_SIZE(ipa_interconnect_data),
+	.interconnect_data	= ipa_interconnect_data,
+};
+
+/* IPA-resident memory region data for an SoC having IPA v2.5 */
+static const struct ipa_mem ipa_mem_local_data_v2_5[] = {
+	{
+		.id		= IPA_MEM_UC_SHARED,
+		.offset		= 0x0000,
+		.size		= 0x0080,
+		.canary_count	= 0,
+	},
+	{
+		.id		= IPA_MEM_UC_INFO,
+		.offset		= 0x0080,
+		.size		= 0x0200,
+		.canary_count	= 0,
+	},
+	{
+		.id		= IPA_MEM_V4_FILTER,
+		.offset		= 0x0288,
+		.size		= 0x0058,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_V6_FILTER,
+		.offset		= 0x02e8,
+		.size		= 0x0058,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_V4_ROUTE,
+		.offset		= 0x0348,
+		.size		= 0x003c,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_V6_ROUTE,
+		.offset		= 0x0388,
+		.size		= 0x003c,
+		.canary_count	= 1,
+	},
+	{
+		.id		= IPA_MEM_MODEM_HEADER,
+		.offset		= 0x03c8,
+		.size		= 0x0140,
+		.canary_count	= 1,
+	},
+	{
+		.id		= IPA_MEM_MODEM_PROC_CTX,
+		.offset		= 0x0510,
+		.size		= 0x0200,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_AP_PROC_CTX,
+		.offset		= 0x0710,
+		.size		= 0x0200,
+		.canary_count	= 0,
+	},
+	{
+		.id		= IPA_MEM_MODEM,
+		.offset		= 0x0914,
+		.size		= 0x16a8,
+		.canary_count	= 1,
+	},
+};
+
+/* Memory configuration data for an SoC having IPA v2.5 */
+static const struct ipa_mem_data ipa_mem_data_v2_5 = {
+	.local_count	= ARRAY_SIZE(ipa_mem_local_data_v2_5),
+	.local		= ipa_mem_local_data_v2_5,
+	.smem_size	= 0x00002000,
+};
+
+/* Configuration data for an SoC having IPA v2.5 */
+const struct ipa_data ipa_data_v2_5 = {
+	.version		= IPA_VERSION_2_5,
+	/* The vendor v2 stack applies this BCR value for all versions >= v2.5 */
+	.backward_compat	= 0x1fff7f,
+	/* The modem owns route entries 0..6, the AP owns 7..14.  This is
+	 * IPA_MEM_v2_5_V4_MODEM_RT_INDEX_HI / V4_APPS_RT_INDEX_LO.
+	 */
+	.modem_route_count	= 7,
+	.endpoint_count		= ARRAY_SIZE(ipa_gsi_endpoint_data),
+	.endpoint_data		= ipa_gsi_endpoint_data,
+	.mem_data		= &ipa_mem_data_v2_5,
+	.power_data		= &ipa_power_data,
+};
+
diff --git a/drivers/net/ipa/data/ipa_data-v2.6L.c b/drivers/net/ipa/data/ipa_data-v2.6L.c
new file mode 100644
index 000000000000..4d12490e5c0f
--- /dev/null
+++ b/drivers/net/ipa/data/ipa_data-v2.6L.c
@@ -0,0 +1,264 @@
+// SPDX-License-Identifier: GPL-2.0
+
+/* Copyright (c) 2012-2018, The Linux Foundation. All rights reserved.
+ * Copyright (C) 2019-2024 Linaro Ltd.
+ */
+
+#include <linux/array_size.h>
+#include <linux/log2.h>
+
+#include "../ipa_data.h"
+#include "../ipa_endpoint.h"
+#include "../ipa_mem.h"
+#include "../ipa_version.h"
+
+/* Endpoint configuration for the IPA v2.x hardware. */
+static const struct ipa_gsi_endpoint_data ipa_gsi_endpoint_data[] = {
+	[IPA_ENDPOINT_AP_COMMAND_TX] = {
+		.ee_id		= GSI_EE_AP,
+		.channel_id	= 3,
+		.endpoint_id	= 3,
+		.channel_name	= "cmd_tx",
+		.toward_ipa	= true,
+		.channel = {
+			.tre_count	= 256,
+			.event_count	= 256,
+			.tlv_count	= 20,
+		},
+		.endpoint = {
+			.config = {
+				.dma_mode	= true,
+				.dma_endpoint	= IPA_ENDPOINT_AP_LAN_RX,
+			},
+		},
+	},
+	[IPA_ENDPOINT_AP_LAN_RX] = {
+		.ee_id		= GSI_EE_AP,
+		.channel_id	= 2,
+		.endpoint_id	= 2,
+		.channel_name	= "ap_lan_rx",
+		.channel = {
+			.tre_count	= 256,
+			.event_count	= 256,
+			.tlv_count	= 8,
+		},
+		.endpoint	= {
+			.config	= {
+				.aggregation	= true,
+				.status_enable	= true,
+				.rx = {
+					.buffer_size	= 8192,
+					.pad_align	= ilog2(sizeof(u32)),
+					.aggr_time_limit = 500,
+				},
+			},
+		},
+	},
+	[IPA_ENDPOINT_AP_MODEM_TX] = {
+		.ee_id		= GSI_EE_AP,
+		.channel_id	= 4,
+		.endpoint_id	= 4,
+		.channel_name	= "ap_modem_tx",
+		.toward_ipa	= true,
+		.channel = {
+			.tre_count	= 256,
+			.event_count	= 256,
+			.tlv_count	= 8,
+		},
+		.endpoint	= {
+			.config	= {
+				/* Plain QMAP uplink: only the 4-byte MAP
+				 * header, no checksum offload.  QMAPv3
+				 * uplink is not validated on this hardware.
+				 */
+				.checksum	= false,
+				.qmap		= true,
+				.status_enable	= true,
+				.tx = {
+					/* The v2.x firmware only supports
+					 * status generation to the AP LAN
+					 * consumer (endpoint 2); pointing at
+					 * MODEM_AP_RX as v3.x data does makes
+					 * the modem assert "Unsupported" in
+					 * ipa_dl_prdcr_status_gen_proc on the
+					 * first uplink packet.
+					 */
+					.status_endpoint =
+						IPA_ENDPOINT_AP_LAN_RX,
+				},
+			},
+		},
+	},
+	[IPA_ENDPOINT_AP_MODEM_RX] = {
+		.ee_id		= GSI_EE_AP,
+		.channel_id	= 5,
+		.endpoint_id	= 5,
+		.channel_name	= "ap_modem_rx",
+		.toward_ipa	= false,
+		.channel = {
+			.tre_count	= 256,
+			.event_count	= 256,
+			.tlv_count	= 8,
+		},
+		.endpoint	= {
+			.config = {
+				/* Plain QMAP downlink: no checksum trailer, so
+				 * checksum offload stays off.  rmnet
+				 * deaggregates the QMAP frames it receives.
+				 */
+				.checksum	= false,
+				.qmap		= true,
+				.aggregation	= false,
+				/* Parse the packet statuses the IPA prepends
+				 * on this endpoint.  This is also what lets
+				 * the tag-process status packets (IPA_COOKIE)
+				 * be recognized instead of being delivered as
+				 * 4-byte data frames.
+				 */
+				.status_enable	= true,
+				.rx = {
+					/* Large enough for the modem's maximum
+					 * aggregate (63 * 512 bytes).
+					 */
+					.buffer_size	= 32768,
+				},
+			},
+		},
+	},
+	[IPA_ENDPOINT_MODEM_LAN_TX] = {
+		.ee_id		= GSI_EE_MODEM,
+		.channel_id	= 6,
+		.endpoint_id	= 6,
+		.toward_ipa	= true,
+	},
+	[IPA_ENDPOINT_MODEM_COMMAND_TX] = {
+		.ee_id		= GSI_EE_MODEM,
+		.channel_id	= 7,
+		.endpoint_id	= 7,
+		.toward_ipa	= true,
+	},
+	[IPA_ENDPOINT_MODEM_LAN_RX] = {
+		.ee_id		= GSI_EE_MODEM,
+		.channel_id	= 8,
+		.endpoint_id	= 8,
+		.toward_ipa	= false,
+	},
+	[IPA_ENDPOINT_MODEM_AP_RX] = {
+		.ee_id		= GSI_EE_MODEM,
+		.channel_id	= 9,
+		.endpoint_id	= 9,
+		.toward_ipa	= false,
+	},
+};
+
+/* Interconnect bandwidths are in 1000 byte/second units */
+static const struct ipa_interconnect_data ipa_interconnect_data[] = {
+	{
+		.name			= "memory",
+		.peak_bandwidth		= 1200000,	/* 1200 MBps */
+		.average_bandwidth	= 100000,	/* 100 MBps */
+	},
+	{
+		.name			= "imem",
+		.peak_bandwidth		= 350000,	/* 350 MBps */
+		.average_bandwidth	= 0,		/* unused */
+	},
+	{
+		.name			= "config",
+		.peak_bandwidth		= 40000,	/* 40 MBps */
+		.average_bandwidth	= 0,		/* unused */
+	},
+};
+
+/* Clock and interconnect configuration data for IPA v2.x */
+static const struct ipa_power_data ipa_power_data = {
+	.core_clock_rate	= 200 * 1000 * 1000,	/* Hz */
+	.interconnect_count	= ARRAY_SIZE(ipa_interconnect_data),
+	.interconnect_data	= ipa_interconnect_data,
+};
+
+/* IPA-resident memory region data for an SoC having IPA v2.6L */
+static const struct ipa_mem ipa_mem_local_data_v2_6L[] = {
+	{
+		.id		= IPA_MEM_UC_SHARED,
+		.offset		= 0x0000,
+		.size		= 0x0080,
+		.canary_count	= 0,
+	},
+	{
+		.id		= IPA_MEM_UC_INFO,
+		.offset		= 0x0080,
+		.size		= 0x0200,
+		.canary_count	= 0,
+	},
+	{
+		.id		= IPA_MEM_V4_FILTER,
+		.offset		= 0x0288,
+		.size		= 0x0058,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_V6_FILTER,
+		.offset		= 0x02e8,
+		.size		= 0x0058,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_V4_ROUTE,
+		.offset		= 0x0348,
+		.size		= 0x003c,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_V6_ROUTE,
+		.offset		= 0x0388,
+		.size		= 0x003c,
+		.canary_count	= 1,
+	},
+	{
+		.id		= IPA_MEM_MODEM_HEADER,
+		.offset		= 0x03c8,
+		.size		= 0x0140,
+		.canary_count	= 1,
+	},
+	{
+		.id		= IPA_MEM_ZIP,
+		.offset		= 0x0510,
+		.size		= 0x0200,
+		.canary_count	= 2,
+	},
+	{
+		.id		= IPA_MEM_MODEM,
+		.offset		= 0x0714,
+		.size		= 0x18e8,
+		.canary_count	= 1,
+	},
+	{
+		.id		= IPA_MEM_END_MARKER,
+		.offset		= 0x2000,
+		.size		= 0,
+		.canary_count	= 1,
+	},
+};
+
+/* Memory configuration data for an SoC having IPA v2.6L */
+static const struct ipa_mem_data ipa_mem_data_v2_6L = {
+	.local_count	= ARRAY_SIZE(ipa_mem_local_data_v2_6L),
+	.local		= ipa_mem_local_data_v2_6L,
+	.smem_size	= 0x00002000,
+};
+
+/* Configuration data for an SoC having IPA v2.6L */
+const struct ipa_data ipa_data_v2_6L = {
+	.version		= IPA_VERSION_2_6L,
+	/* Unfortunately we don't know what this BCR value corresponds to */
+	.backward_compat	= 0x1fff7f,
+	/* The modem owns route entries 0..6, the AP owns 7..14.  This is
+	 * IPA_MEM_v2_6L_V4_MODEM_RT_INDEX_HI / V4_APPS_RT_INDEX_LO.
+	 */
+	.modem_route_count	= 7,
+	.endpoint_count		= ARRAY_SIZE(ipa_gsi_endpoint_data),
+	.endpoint_data		= ipa_gsi_endpoint_data,
+	.mem_data		= &ipa_mem_data_v2_6L,
+	.power_data		= &ipa_power_data,
+};
diff --git a/drivers/net/ipa/ipa_data.h b/drivers/net/ipa/ipa_data.h
index dc744d46d31a..c84507a84b95 100644
--- a/drivers/net/ipa/ipa_data.h
+++ b/drivers/net/ipa/ipa_data.h
@@ -247,6 +247,8 @@ struct ipa_data {
 	const struct ipa_power_data *power_data;
 };
 
+extern const struct ipa_data ipa_data_v2_5;
+extern const struct ipa_data ipa_data_v2_6L;
 extern const struct ipa_data ipa_data_v3_1;
 extern const struct ipa_data ipa_data_v3_5_1;
 extern const struct ipa_data ipa_data_v4_2;
diff --git a/drivers/net/ipa/ipa_interrupt.c b/drivers/net/ipa/ipa_interrupt.c
index 7a2d94367ec6..b67fcd83ecd3 100644
--- a/drivers/net/ipa/ipa_interrupt.c
+++ b/drivers/net/ipa/ipa_interrupt.c
@@ -61,8 +61,8 @@ static void ipa_interrupt_suspend_clear_all(struct ipa_interrupt *interrupt)
 		reg = ipa_reg(ipa, IRQ_SUSPEND_INFO);
 		val = ioread32(ipa->reg_virt + reg_n_offset(reg, unit));
 
-		/* SUSPEND interrupt status isn't cleared on IPA version 3.0 */
-		if (!val || ipa->version == IPA_VERSION_3_0)
+		/* SUSPEND interrupt status isn't cleared on IPA version <=3.0 */
+		if (!val || ipa->version <= IPA_VERSION_3_0)
 			continue;
 
 		reg = ipa_reg(ipa, IRQ_SUSPEND_CLR);
@@ -215,25 +215,28 @@ static void ipa_interrupt_suspend_control(struct ipa_interrupt *interrupt,
 
 	WARN_ON(!test_bit(endpoint_id, ipa->available));
 
-	/* IPA version 3.0 does not support TX_SUSPEND interrupt control */
-	if (ipa->version == IPA_VERSION_3_0)
-		return;
-
 	weight = bitmap_weight(interrupt->suspend_enabled, ipa->endpoint_count);
 	if (weight == 1 && !enable)
 		ipa_interrupt_disable(ipa, IPA_IRQ_TX_SUSPEND);
 
-	reg = ipa_reg(ipa, IRQ_SUSPEND_EN);
-	offset = reg_n_offset(reg, unit);
-	val = ioread32(ipa->reg_virt + offset);
+	/* IPA v2.x and v3.0 have no per-endpoint IRQ_SUSPEND_EN register;
+	 * skip the per-endpoint update, but still track the endpoint and
+	 * manage the top-level TX_SUSPEND interrupt.
+	 */
+	if (ipa->version > IPA_VERSION_3_0) {
+		reg = ipa_reg(ipa, IRQ_SUSPEND_EN);
+		offset = reg_n_offset(reg, unit);
+		val = ioread32(ipa->reg_virt + offset);
 
-	if (enable)
-		val |= mask;
-	else
-		val &= ~mask;
-	__change_bit(endpoint_id, interrupt->suspend_enabled);
+		if (enable)
+			val |= mask;
+		else
+			val &= ~mask;
 
-	iowrite32(val, ipa->reg_virt + offset);
+		iowrite32(val, ipa->reg_virt + offset);
+	}
+
+	__change_bit(endpoint_id, interrupt->suspend_enabled);
 
 	if (!weight && enable)
 		ipa_interrupt_enable(ipa, IPA_IRQ_TX_SUSPEND);
diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
index 96351e03deb0..3857e298b089 100644
--- a/drivers/net/ipa/ipa_main.c
+++ b/drivers/net/ipa/ipa_main.c
@@ -4,6 +4,7 @@
  * Copyright (C) 2018-2024 Linaro Ltd.
  */
 
+#include <linux/bitmap.h>
 #include <linux/bug.h>
 #include <linux/firmware.h>
 #include <linux/io.h>
@@ -503,6 +504,7 @@ static void ipa_hardware_dcd_deconfig(struct ipa *ipa)
 static void ipa_hardware_config(struct ipa *ipa, const struct ipa_data *data)
 {
 	const struct reg *reg;
+	u32 val;
 
 	/* IPA v2.x requires a software reset and the core clock enabled */
 	if (ipa->version <= IPA_VERSION_2_6L) {
@@ -510,8 +512,13 @@ static void ipa_hardware_config(struct ipa *ipa, const struct ipa_data *data)
 		iowrite32(1, ipa->reg_virt + reg_offset(reg));
 		iowrite32(0, ipa->reg_virt + reg_offset(reg));
 
+		/* The vendor stack enables both the core and the 2x DCMP
+		 * clock here, i.e. it writes 0x11 rather than 0x01.
+		 */
 		reg = ipa_reg(ipa, COMP_CFG);
-		iowrite32(1, ipa->reg_virt + reg_offset(reg));
+		val = reg_encode(reg, COMP_CFG_ENABLE, 1);
+		val |= reg_encode(reg, IPA_DCMP_FAST_CLK_EN, 1);
+		iowrite32(val, ipa->reg_virt + reg_offset(reg));
 
 		ipa_hardware_config_bcr(ipa, data);
 
@@ -547,6 +554,38 @@ static void ipa_hardware_deconfig(struct ipa *ipa)
 		ipa_hardware_dcd_deconfig(ipa);
 }
 
+/* On IPA v2.6L the V2_ENABLED_PIPES register reports the number of IPA
+ * pipes implemented in hardware; the vendor stack reads it to obtain its
+ * ipa_num_pipes value.  Validate the channel IDs from configuration data
+ * against it instead of trusting them blindly.
+ */
+static void ipa_v2_pipe_count_check(struct ipa *ipa)
+{
+	const struct reg *reg;
+	u32 endpoint_id;
+	u32 pipe_count;
+	u32 channel_id = 0;
+
+	if (ipa->version != IPA_VERSION_2_6L)
+		return;
+
+	reg = ipa_reg(ipa, V2_ENABLED_PIPES);
+	pipe_count = ioread32(ipa->reg_virt + reg_offset(reg));
+	if (!pipe_count)
+		return;
+
+	for_each_set_bit(endpoint_id, ipa->defined, ipa->endpoint_count) {
+		u32 id = ipa->endpoint[endpoint_id].channel_id;
+
+		if (id > channel_id)
+			channel_id = id;
+	}
+
+	if (channel_id >= pipe_count)
+		dev_warn(ipa->dev, "channel %u out of range (hardware has %u pipes)\n",
+			 channel_id, pipe_count);
+}
+
 /**
  * ipa_config() - Configure IPA hardware
  * @ipa:	IPA pointer
@@ -559,6 +598,7 @@ static int ipa_config(struct ipa *ipa, const struct ipa_data *data)
 	int ret;
 
 	ipa_hardware_config(ipa, data);
+	ipa_v2_pipe_count_check(ipa);
 
 	ret = ipa_mem_config(ipa);
 	if (ret)
@@ -671,6 +711,14 @@ static int ipa_firmware_load(struct device *dev)
 }
 
 static const struct of_device_id ipa_match[] = {
+	{
+		.compatible	= "qcom,msm8996-ipa",
+		.data		= &ipa_data_v2_5,
+	},
+	{
+		.compatible	= "qcom,msm8953-ipa",
+		.data		= &ipa_data_v2_6L,
+	},
 	{
 		.compatible	= "qcom,msm8998-ipa",
 		.data		= &ipa_data_v3_1,
diff --git a/drivers/net/ipa/ipa_sysfs.c b/drivers/net/ipa/ipa_sysfs.c
index 8b805a9d49e6..b78683777f23 100644
--- a/drivers/net/ipa/ipa_sysfs.c
+++ b/drivers/net/ipa/ipa_sysfs.c
@@ -13,6 +13,12 @@
 static const char *ipa_version_string(struct ipa *ipa)
 {
 	switch (ipa->version) {
+	case IPA_VERSION_2_0:
+		return "2.0";
+	case IPA_VERSION_2_5:
+		return "2.5";
+	case IPA_VERSION_2_6L:
+		return "2.6L";
 	case IPA_VERSION_3_0:
 		return "3.0";
 	case IPA_VERSION_3_1:
@@ -67,8 +73,24 @@ const struct attribute_group ipa_attribute_group = {
 	.attrs		= ipa_attrs,
 };
 
-static const char *ipa_offload_string(struct ipa *ipa)
+static const char *ipa_offload_string(struct ipa *ipa, bool rx)
 {
+	struct ipa_endpoint *endpoint;
+	enum ipa_endpoint_name name;
+
+	/* Report the offload mode each modem endpoint is actually
+	 * configured for.  With checksum offload disabled the hardware uses
+	 * the plain (legacy) MAP header, and reporting MAPv4 would make the
+	 * modem stack build an rmnet link that does not match the modem's
+	 * data format.
+	 */
+	name = rx ? IPA_ENDPOINT_AP_MODEM_RX : IPA_ENDPOINT_AP_MODEM_TX;
+	endpoint = ipa->name_map[name];
+
+	if (!endpoint ||
+	    (ipa->version <= IPA_VERSION_2_6L && !endpoint->config.checksum))
+		return "MAP";
+
 	return ipa->version < IPA_VERSION_4_5 ? "MAPv4" : "MAPv5";
 }
 
@@ -77,7 +99,7 @@ static ssize_t rx_offload_show(struct device *dev,
 {
 	struct ipa *ipa = dev_get_drvdata(dev);
 
-	return sysfs_emit(buf, "%s\n", ipa_offload_string(ipa));
+	return sysfs_emit(buf, "%s\n", ipa_offload_string(ipa, true));
 }
 
 static DEVICE_ATTR_RO(rx_offload);
@@ -87,7 +109,7 @@ static ssize_t tx_offload_show(struct device *dev,
 {
 	struct ipa *ipa = dev_get_drvdata(dev);
 
-	return sysfs_emit(buf, "%s\n", ipa_offload_string(ipa));
+	return sysfs_emit(buf, "%s\n", ipa_offload_string(ipa, false));
 }
 
 static DEVICE_ATTR_RO(tx_offload);

-- 
2.56.1

