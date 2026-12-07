Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647620;
	b=EVHz2czEC2Fzw0WiUMzdOuGv252ePqyIBnEtpbtvdrCktfW/I28clGkVax/srCDGE0pp
	 AXsFtiEN5Opnj/MUqfynkVCC3TPLBQ+mIShGC6J8KIoqAudlDaZ+Apwd8ZOa31rQWlPNJ
	 qWSkmnJgjyryvO/dbsRJKGfwmjqRZY5O6FEPuvb2rsMJSQClIXEgfNzOcGiDPp42EHbuN
	 nxoqmlmLznuD9ZnKMbKtOQRdftdyKwYGSNa3omnKxULbEa/HLH7YdS4L+TkY/Y1ZdRM7u
	 0MTjO9nHqISpUya/nv5j8u31DvRmuOB+/Y4cTe7jvUSCQTZJt74bYfGu4E8KGJrhIcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647620;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0FkV6GTNCZ8JXGuGLNPSKJK3ZLdsUYTakqi4aTGcDJg=;
	b=3/I+9q7opAf066K1EM8Grja3D7kgvik+MyQYRduaPQzEB3VI2WvfQPyWuFsP/cYccWFR
	 bGfe8BF5ZkX5Y8qhdbRElaVnaEsWXmu3IwFj0A3kDnyZsG/5wX3ZtIKqj6C+m6ABNNlkI
	 TD739vtbizhPQwrWu3yOOw56UrfwXmHgwIuv+cfzARPZB0AV6iTO0UWegS7OO/Wl/sqDL
	 pYOnh9fYaTTiWWxraCKd+Vx4kvY9B/I434Bangj2aIwatrgOnavUaOPWgDP5ZCm6ltv7I
	 BAmfx/eErS7SJQ/DXRcGoQn+F933skOM2UASgpPPJhImy5+7fP781q2RtRr80bVg+og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=nALsadwi;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=BaRdVh7Z;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611F160A6F62;
	Mon,  7 Dec 2026 12:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 611F160A6F62
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=nALsadwi;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=BaRdVh7Z
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647611; bh=0FkV6GTNCZ8JXGuGLNPSKJK
	3ZLdsUYTakqi4aTGcDJg=; b=nALsadwiSVaYZtKzgjf+06moSXjcY6y3xyZx5FyNWvzW660HuA
	9X0XlS8Aqf4XcCPWDKZ2QlP8gtckdG6I6XDg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647611; bh=0FkV6GTNCZ8JXGuGLNPSKJK
	3ZLdsUYTakqi4aTGcDJg=; b=BaRdVh7ZXga+p4emGu14TX6s6XEq1CyaIxrIgx8iQerCCZmyO3
	xNAd9leGj34SppKxxFJs/Yx3B16MW3ETw7WCw1tpziRTSahKh6O6jv0eFlAJlieui2XaPKq/ymO
	zI+WY+2YUbu828hO1o2u/ss66D72Y03VqvD+aWVDfDFYRJCzhSWKOYvVSH6aUBnm41oekEkOWOT
	R48Z3Y6XL/86zBh4IFdb13xOLfzRR7FaZcxbwKewdtbIUUaMa8BZnkUtaXe12CpbHdURCRLoZNN
	Tu3/U6OoZ4QkSqZbB1B9ZKxNFdIQvvvsknZb9gZo2sMAJlxPaDcwDPUSJfZUwP435aw==;
Message-Instance: m=1; h=sha256:oaAEw/AnG6Wknsq/OPsXpNfijocVonVAgmmBhizy
	Pd4=:WGRGAlX+E6hL5mGUSDyY5WIGc4isfPl6Be/yInPRnLM=;
DKIM2-Signature: i=1; m=1; t=1796647611; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,
	PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0
	QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtv
	bnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVs
	Lm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRk
	ZXZAbHVubi5jaD4=,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJu
	ZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdl
	ci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2
	Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:mN+m+8rjphmx7IKy
	sFJaUbUYyUVkCZI6FmbF2heoOMk3HyqjpGaO05CA+PyrF5WkG8zMf7fV6oo1sztA6eyNAw==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAABEcJTA=|v2-rsa-20261206:rsa-sha256:m199wY8yMaFK9emOHMV2WcQTTSBE
	OJsm4FzvNDw9UncZAEMZATsgOrFiGytyuLfRqnWxh4ipXf619Sp2IHtgO71TUVhc/8wqnztb
	nXj4ylehIYGl4eSD8b2axJ1Db2TVq2E0OmAbwi+7nmezHyQ6pD/+hWe0rbVkF6FmSz2kfRVb
	8l9pJNCtDhdRg49Scsj9txo21U6vM8f18yI5pkh9R0vCApQhU2Ib6WVIp+2R4qnvLiC+n0Zs
	OfsPahiCzGJkch0Jw9L0r82a4EQ6E4xbCNVouTtK8lcO5Q4f39zh8d8MeM7rmv6ysnNNYHiP
	M+hkO8u2O2QHB4Xjc/Aj1Z9JZg==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Mon, 07 Dec 2026 15:46:44 +0300
Subject: [PATCH 14/16] net: ipa: add hw config describing IPA v2.x hardware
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
Message-Id: <20261207-qcom-ipa2-support-v1-14-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
In-Reply-To: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647593; l=20353;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=WGRGAlX+E6hL5mGUSDyY5WIGc4isfPl6Be/yInPRnLM=;
 b=Av9KjXfEnr9YP7AzdzNN7Zp3r9cyy5YMQGAQ0A0OeIRlv2ab9/CJvFgtYyjr3TVQXZtTR7soY
 /eF19eAIRVaCGUDbqg1Y/o8VREIFzyp5EfhzIqNap5H6K11JqWUh9tN
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/Makefile              |   2 +-
 drivers/net/ipa/data/ipa_data-v2.5.c  | 257 ++++++++++++++++++++++++++++++++++
 drivers/net/ipa/data/ipa_data-v2.6L.c | 256 +++++++++++++++++++++++++++++++++
 drivers/net/ipa/ipa_interrupt.c       |   8 +-
 drivers/net/ipa/ipa_main.c            |  50 ++++++-
 drivers/net/ipa/ipa_sysfs.c           |  28 +++-
 6 files changed, 592 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ipa/Makefile b/drivers/net/ipa/Makefile
index 4e64dd9170f9..310d9a2ee7e9 100644
--- a/drivers/net/ipa/Makefile
+++ b/drivers/net/ipa/Makefile
@@ -7,7 +7,7 @@ IPA_REG_VERSIONS	:=	2.5 2.6L 3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.5
 # Some IPA versions can reuse another set of GSI register definitions.
 GSI_REG_VERSIONS	:=	3.1 3.5.1 4.0 4.5 4.9 4.11 5.0
 
-IPA_DATA_VERSIONS	:=	2.5 3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.2 5.5
+IPA_DATA_VERSIONS	:=	2.5 2.6L 3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.2 5.5
 
 obj-$(CONFIG_QCOM_IPA)	+=	ipa.o
 
diff --git a/drivers/net/ipa/data/ipa_data-v2.5.c b/drivers/net/ipa/data/ipa_data-v2.5.c
new file mode 100644
index 000000000000..a57851b2e6b3
--- /dev/null
+++ b/drivers/net/ipa/data/ipa_data-v2.5.c
@@ -0,0 +1,257 @@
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
index 000000000000..11eac98fb43f
--- /dev/null
+++ b/drivers/net/ipa/data/ipa_data-v2.6L.c
@@ -0,0 +1,256 @@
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
diff --git a/drivers/net/ipa/ipa_interrupt.c b/drivers/net/ipa/ipa_interrupt.c
index 7a2d94367ec6..6da27f888c0b 100644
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
@@ -215,8 +215,8 @@ static void ipa_interrupt_suspend_control(struct ipa_interrupt *interrupt,
 
 	WARN_ON(!test_bit(endpoint_id, ipa->available));
 
-	/* IPA version 3.0 does not support TX_SUSPEND interrupt control */
-	if (ipa->version == IPA_VERSION_3_0)
+	/* IPA version <=3.0 does not support TX_SUSPEND interrupt control */
+	if (ipa->version <= IPA_VERSION_3_0)
 		return;
 
 	weight = bitmap_weight(interrupt->suspend_enabled, ipa->endpoint_count);
diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
index 5cee1b2bf4d4..9b02d70ff2a3 100644
--- a/drivers/net/ipa/ipa_main.c
+++ b/drivers/net/ipa/ipa_main.c
@@ -4,6 +4,7 @@
  * Copyright (C) 2018-2024 Linaro Ltd.
  */
 
+#include <linux/bitmap.h>
 #include <linux/bug.h>
 #include <linux/firmware.h>
 #include <linux/io.h>
@@ -510,6 +511,7 @@ static void ipa_hardware_dcd_deconfig(struct ipa *ipa)
 static void ipa_hardware_config(struct ipa *ipa, const struct ipa_data *data)
 {
 	const struct reg *reg;
+	u32 val;
 
 	/* IPA v2.x requires a software reset and the core clock enabled */
 	if (ipa->version <= IPA_VERSION_2_6L) {
@@ -517,8 +519,13 @@ static void ipa_hardware_config(struct ipa *ipa, const struct ipa_data *data)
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
 
@@ -548,6 +555,38 @@ static void ipa_hardware_deconfig(struct ipa *ipa)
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
@@ -560,6 +599,7 @@ static int ipa_config(struct ipa *ipa, const struct ipa_data *data)
 	int ret;
 
 	ipa_hardware_config(ipa, data);
+	ipa_v2_pipe_count_check(ipa);
 
 	ret = ipa_mem_config(ipa);
 	if (ret)
@@ -672,6 +712,14 @@ static int ipa_firmware_load(struct device *dev)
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

