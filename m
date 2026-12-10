Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937966;
	b=gYjYDhx94i3pOkFr+AtYyjT0UNGCentmutwOhV2rKrBNBrsKao6WjXSjRa0k99MQE7c7
	 On7GKUy7KgeHWXu8i+ngH1pFTXIepD+GcO/xF/KEjqUXVHYexn5XV9TxjpnlrjGry7KO+
	 YfCJAzUVYuoyCvtl7ro9j+yGyPSw4VOfNObP5bVBpsFowzYyUkZsGlxSzGD+v9EMAfJje
	 wVEbEbit3tDvy5JWeaOE0p/3O1duyJrTTWwKaq1JZ0rCDP+gf5UWbetzMBb5CJR0WbqS4
	 MoZ+TW4R2hbk+5xBBBEfQ0dlL2kuRSOW8xCESf5IwsGNX9ycjb1rAmMzqrgsuS+G6XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937966;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fmNbVXd2gYR3K69x1opoE4iceZo0tpva4QsKtd3nxQY=;
	b=FUcSCx6usW1IPZaFjxyENiAvzSHpUvWtqtVoopw3aAgwshv0UWzmSsb3/cTHSSJ+oAsn
	 UKMzl7qgwKFGFFTdsMP4lhoRGNyNeJFRKbsL9+2UYk3BHFqyse1bTJkBHLIvksMuslq6j
	 CnWUQ6FkWrkuXs38AwcxqYW8soQhXTtStp6I9TvXkl7RrDvG48tnkM/J1mzOnpkW5JfBh
	 scHCbWE11lOvds4AqC1hnkhLLejiSmJnybL8nO4Y3br4YpDJiMUbpmSbYjQn5zoAGetmt
	 Cm6hL3d1Ild8QO4EREQluEFD+RheAAZyLDc9DXu9s6ic6PT862Ru7n6oy4G9cOgVvPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=JqD4cOeJ;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=RWp9cZr1;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC64606A325;
	Thu, 10 Dec 2026 21:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC64606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=JqD4cOeJ;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=RWp9cZr1
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937963; bh=fmNbVXd2gYR3K69x1opoE4i
	ceZo0tpva4QsKtd3nxQY=; b=JqD4cOeJZaDBrjFIldda9SO8S56KSQxMuKExUkkik9KeiPrOsE
	k8QZ6vbFHzwsqoSH6RwkvLh55MiRp6UKZzAA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937963; bh=fmNbVXd2gYR3K69x1opoE4i
	ceZo0tpva4QsKtd3nxQY=; b=RWp9cZr1QqPUqkP5LUy27dvSky1/RERgnbZ+/yj/kxblbtMswm
	knR8rmJ6KWivEmx6Fi3rHxskmeBDKGWR128a3flOhrNDCBXW8esGxFXLYRUmkqTEzyegvsT/dyQ
	zNDz4728z1nWUpqjiUaZ/KnZsNoTK/RPhDazQRMW5DWxSkwNkPqF/K7+3c3TD4ujsGeKb/tMVGd
	W49PJKY0Sv5Gasrd46JEgkIx9XF7by6w2XY3rhke2bS8RjfjKpBaY01sfNlHto2gEHYQfynnhVg
	63tASkHzuKazZaWVrhZ5vbqbL+Dt6U2E3icN9Zjj0cHyOsY/aM8luiWGPSJag5kgpkg==;
Message-Instance: m=1; h=sha256:8ZoTnoORpZmti5Hp7KtxV6M6+Tut1CygpDYRznvo
	h6o=:qAtAu4FSIWvMlSinVpq9wq48PpJAA6QyT/TYhtK7A+g=;
DKIM2-Signature: i=1; m=1; t=1796937963; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,
	PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0
	QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtv
	bnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVs
	Lm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRk
	ZXZAbHVubi5jaD4=,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJu
	ZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdl
	ci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2
	Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:IpifnpyeJFzZHNed
	VQTqmiYria23ZtGjUSbe1lgMNqYRzJEjliSF3NSJpI9DrlW5z8bhG0U8GCDKsLGx9Q+ADw==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAABkpN0E=|v2-rsa-20261206:rsa-sha256:LDQzx9gyn5EH+JsxcPM75zzxRv6r
	c2/bQ7dQf4+zIyOmFRoI4nOpIEOusijX+E21NFZ+yBYOZbczb1r+Ti1NcTfMpSIF8kyK2Fex
	Pb418GtjJ33OpZ4B/hU0dAycv6dGeAbJJlt+vBlJLKGMAs2HJLlq9y0xtE+k/ZQfNqyIeV01
	B211GoYDWXeLYPQVLAckVKh1xM/m+j3/c7Q8u3GDC5n84woKIzMkt1TnUmtQvmlGUPrQrZfG
	HPXgHxqS2nHQxSdEvsY3QTANB17+afHMiIgYYMw9Xydk51KPHixAub57S0f6seoTMuSxoEBY
	MW44disyQrv3N4NaBXVmNVU5Cg==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Fri, 11 Dec 2026 00:25:57 +0300
Subject: [PATCH v2 03/14] net: ipa: add IPA v2.x register definitions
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
Message-Id: <20261211-qcom-ipa2-support-v2-3-262afa3b27bc@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796937958; l=14401;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=qAtAu4FSIWvMlSinVpq9wq48PpJAA6QyT/TYhtK7A+g=;
 b=wl/P9jVM0E5+v7fExGtw4DJmCOco9vpiuSWjbArNnr2hjM+vbXLtsvSVve6IZHhDQS+dEMWBW
 em54ANe321NDDe/IuXpvxRAWxzCG5ZEfEv/QSrbVdpqdo2eYUuhmSf2
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x hardware uses a different register layout from the v3.0+
hardware the driver already supports: the per-endpoint ENDP_INIT
registers are 32-bit strided registers starting at 0x0070 instead of
blocks at 0x0800, and a few registers are new or absent.  Add a
register table for IPA v2.x, shared by the v2.5 and v2.6L variants
whose layouts are identical, based on the vendor register headers.

Extend ipa_reg_id_valid() accordingly: COMP_SW_RESET and
V2_ENABLED_PIPES exist only on v2.x hardware (the latter only on
v2.6L), and several existing cases describing v3.0+ registers (e.g.,
the resource group types and the hashed-table configuration) need
explicit lower bounds so that they are rejected on v2.x rather than
silently resolving to offset 0.

STATE_AGGR_ACTIVE and AGGR_FORCE_CLOSE are deliberately not defined
for v2.x: their v3.x offsets (0x10c and 0x1ec) fall inside the v2.x
ENDP_INIT_CFG and ENDP_INIT_HDR_EXT register blocks, so they cannot
be carried over; the aggregation suspend workaround that uses them
is made GSI-only later in the series.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/Makefile            |   2 +-
 drivers/net/ipa/ipa_reg.c           |  57 ++++++---
 drivers/net/ipa/ipa_reg.h           |   3 +
 drivers/net/ipa/reg/ipa_reg-v2.6L.c | 232 ++++++++++++++++++++++++++++++++++++
 4 files changed, 276 insertions(+), 18 deletions(-)

diff --git a/drivers/net/ipa/Makefile b/drivers/net/ipa/Makefile
index 7bfab02b27b9..681f9fb1e71b 100644
--- a/drivers/net/ipa/Makefile
+++ b/drivers/net/ipa/Makefile
@@ -2,7 +2,7 @@
 #
 # Makefile for the Qualcomm IPA driver.
 
-IPA_REG_VERSIONS	:=	3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.5
+IPA_REG_VERSIONS	:=	2.6L 3.1 3.5.1 4.2 4.5 4.7 4.9 4.11 5.0 5.5
 
 # Some IPA versions can reuse another set of GSI register definitions.
 GSI_REG_VERSIONS	:=	3.1 3.5.1 4.0 4.5 4.9 4.11 5.0
diff --git a/drivers/net/ipa/ipa_reg.c b/drivers/net/ipa/ipa_reg.c
index 30bd69f4c147..cc9bc7233fac 100644
--- a/drivers/net/ipa/ipa_reg.c
+++ b/drivers/net/ipa/ipa_reg.c
@@ -16,11 +16,32 @@ static bool ipa_reg_id_valid(struct ipa *ipa, enum ipa_reg_id reg_id)
 	enum ipa_version version = ipa->version;
 
 	switch (reg_id) {
+	case COMP_SW_RESET:
+		return version <= IPA_VERSION_2_6L;
+
+	/* The vendor register header lists this under 2.6/2.6L only */
+	case V2_ENABLED_PIPES:
+		return version == IPA_VERSION_2_6L;
+
+	case CLKON_CFG:
+	case QSB_MAX_WRITES:
+	case QSB_MAX_READS:
+	case SRC_RSRC_GRP_01_RSRC_TYPE:
+	case SRC_RSRC_GRP_23_RSRC_TYPE:
+	case DST_RSRC_GRP_01_RSRC_TYPE:
+	case DST_RSRC_GRP_23_RSRC_TYPE:
+	case ENDP_INIT_NAT:
+	case ENDP_INIT_RSRC_GRP:
+	case ENDP_INIT_SEQ:
+		return version >= IPA_VERSION_3_0;
+
 	case FILT_ROUT_HASH_EN:
 		return version == IPA_VERSION_4_2;
 
 	case FILT_ROUT_HASH_FLUSH:
-		return version < IPA_VERSION_5_0 && version != IPA_VERSION_4_2;
+		return version >= IPA_VERSION_3_0 &&
+		       version < IPA_VERSION_5_0 &&
+		       version != IPA_VERSION_4_2;
 
 	case FILT_ROUT_CACHE_FLUSH:
 	case ENDP_FILTER_CACHE_CFG:
@@ -43,39 +64,40 @@ static bool ipa_reg_id_valid(struct ipa *ipa, enum ipa_reg_id reg_id)
 
 	case SRC_RSRC_GRP_45_RSRC_TYPE:
 	case DST_RSRC_GRP_45_RSRC_TYPE:
-		return version <= IPA_VERSION_3_1 ||
+		return (version >= IPA_VERSION_3_0 &&
+			version <= IPA_VERSION_3_1) ||
 		       version == IPA_VERSION_4_5 ||
 		       version >= IPA_VERSION_5_0;
 
 	case SRC_RSRC_GRP_67_RSRC_TYPE:
 	case DST_RSRC_GRP_67_RSRC_TYPE:
-		return version <= IPA_VERSION_3_1 ||
+		return (version >= IPA_VERSION_3_0 &&
+			version <= IPA_VERSION_3_1) ||
 		       version >= IPA_VERSION_5_0;
 
 	case ENDP_FILTER_ROUTER_HSH_CFG:
-		return version < IPA_VERSION_5_0 &&
-			version != IPA_VERSION_4_2;
+		return version >= IPA_VERSION_3_0 &&
+		       version < IPA_VERSION_5_0 &&
+		       version != IPA_VERSION_4_2;
 
 	case IRQ_SUSPEND_EN:
 	case IRQ_SUSPEND_CLR:
 		return version >= IPA_VERSION_3_1;
 
+	/* Not defined for IPA v2.x: the v3.x offsets (0x10c, 0x1ec) fall
+	 * inside the v2.x ENDP_INIT_CFG and ENDP_INIT_HDR_EXT register
+	 * blocks, so they cannot be carried over to the v2.x table.
+	 */
+	case STATE_AGGR_ACTIVE:
+	case AGGR_FORCE_CLOSE:
+		return version >= IPA_VERSION_3_0;
+
 	case COMP_CFG:
-	case CLKON_CFG:
 	case ROUTE:
 	case SHARED_MEM_SIZE:
-	case QSB_MAX_WRITES:
-	case QSB_MAX_READS:
-	case STATE_AGGR_ACTIVE:
 	case LOCAL_PKT_PROC_CNTXT:
-	case AGGR_FORCE_CLOSE:
-	case SRC_RSRC_GRP_01_RSRC_TYPE:
-	case SRC_RSRC_GRP_23_RSRC_TYPE:
-	case DST_RSRC_GRP_01_RSRC_TYPE:
-	case DST_RSRC_GRP_23_RSRC_TYPE:
 	case ENDP_INIT_CTRL:
 	case ENDP_INIT_CFG:
-	case ENDP_INIT_NAT:
 	case ENDP_INIT_HDR:
 	case ENDP_INIT_HDR_EXT:
 	case ENDP_INIT_HDR_METADATA_MASK:
@@ -84,8 +106,6 @@ static bool ipa_reg_id_valid(struct ipa *ipa, enum ipa_reg_id reg_id)
 	case ENDP_INIT_HOL_BLOCK_EN:
 	case ENDP_INIT_HOL_BLOCK_TIMER:
 	case ENDP_INIT_DEAGGR:
-	case ENDP_INIT_RSRC_GRP:
-	case ENDP_INIT_SEQ:
 	case ENDP_STATUS:
 	case IPA_IRQ_STTS:
 	case IPA_IRQ_EN:
@@ -110,6 +130,9 @@ const struct reg *ipa_reg(struct ipa *ipa, enum ipa_reg_id reg_id)
 static const struct regs *ipa_regs(enum ipa_version version)
 {
 	switch (version) {
+	case IPA_VERSION_2_5:
+	case IPA_VERSION_2_6L:
+		return &ipa_regs_v2_6L;
 	case IPA_VERSION_3_1:
 		return &ipa_regs_v3_1;
 	case IPA_VERSION_3_5_1:
diff --git a/drivers/net/ipa/ipa_reg.h b/drivers/net/ipa/ipa_reg.h
index 61b7c441ae95..77696478f7dd 100644
--- a/drivers/net/ipa/ipa_reg.h
+++ b/drivers/net/ipa/ipa_reg.h
@@ -53,6 +53,7 @@ struct ipa;
 /* enum ipa_reg_id - IPA register IDs */
 enum ipa_reg_id {
 	COMP_CFG,
+	COMP_SW_RESET,				/* IPA v2.x */
 	CLKON_CFG,
 	ROUTE,
 	SHARED_MEM_SIZE,
@@ -68,6 +69,7 @@ enum ipa_reg_id {
 	COUNTER_CFG,					/* Not IPA v4.5+ */
 	IPA_TX_CFG,					/* IPA v3.5+ */
 	FLAVOR_0,					/* IPA v3.5+ */
+	V2_ENABLED_PIPES,				/* IPA v2.6L */
 	IDLE_INDICATION_CFG,				/* IPA v3.5+ */
 	QTIME_TIMESTAMP_CFG,				/* IPA v4.5+ */
 	TIMERS_XO_CLK_DIV_CFG,				/* IPA v4.5+ */
@@ -629,6 +631,7 @@ enum ipa_reg_ipa_irq_uc_field_id {
 	UC_INTR,
 };
 
+extern const struct regs ipa_regs_v2_6L;
 extern const struct regs ipa_regs_v3_1;
 extern const struct regs ipa_regs_v3_5_1;
 extern const struct regs ipa_regs_v4_2;
diff --git a/drivers/net/ipa/reg/ipa_reg-v2.6L.c b/drivers/net/ipa/reg/ipa_reg-v2.6L.c
new file mode 100644
index 000000000000..41b4f96ff4cc
--- /dev/null
+++ b/drivers/net/ipa/reg/ipa_reg-v2.6L.c
@@ -0,0 +1,232 @@
+// SPDX-License-Identifier: GPL-2.0
+
+/* Copyright (C) 2022-2024 Linaro Ltd. */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/types.h>
+
+#include "../ipa_reg.h"
+#include "../ipa_version.h"
+
+static const u32 reg_comp_cfg_fmask[] = {
+	[COMP_CFG_ENABLE]				= BIT(0),
+	[GSI_SNOC_BYPASS_DIS]				= BIT(1),
+	[GEN_QMB_0_SNOC_BYPASS_DIS]			= BIT(2),
+	[GEN_QMB_1_SNOC_BYPASS_DIS]			= BIT(3),
+	[IPA_DCMP_FAST_CLK_EN]				= BIT(4),
+						/* Bits 5-31 reserved */
+};
+
+REG_FIELDS(COMP_CFG, comp_cfg, 0x00000038);
+
+/* Software reset and endpoint availability registers (IPA v2.x) */
+REG(COMP_SW_RESET, comp_sw_reset, 0x0000003c);
+
+REG(V2_ENABLED_PIPES, v2_enabled_pipes, 0x000005dc);
+
+static const u32 reg_route_fmask[] = {
+	[ROUTE_DIS]					= BIT(0),
+	[ROUTE_DEF_PIPE]				= GENMASK(5, 1),
+	[ROUTE_DEF_HDR_TABLE]				= BIT(6),
+	[ROUTE_DEF_HDR_OFST]				= GENMASK(16, 7),
+	[ROUTE_FRAG_DEF_PIPE]				= GENMASK(21, 17),
+						/* Bits 22-23 reserved */
+	[ROUTE_DEF_RETAIN_HDR]				= BIT(24),
+						/* Bits 25-31 reserved */
+};
+
+REG_FIELDS(ROUTE, route, 0x00000044);
+
+static const u32 reg_shared_mem_size_fmask[] = {
+	[MEM_SIZE]					= GENMASK(15, 0),
+	[MEM_BADDR]					= GENMASK(31, 16),
+};
+
+REG_FIELDS(SHARED_MEM_SIZE, shared_mem_size, 0x00000050);
+
+REG(IPA_BCR, ipa_bcr, 0x000005b0);
+
+static const u32 reg_local_pkt_proc_cntxt_fmask[] = {
+	[IPA_BASE_ADDR]					= GENMASK(16, 0),
+						/* Bits 17-31 reserved */
+};
+
+/* Offset must be a multiple of 8 */
+REG_FIELDS(LOCAL_PKT_PROC_CNTXT, local_pkt_proc_cntxt, 0x000005e0);
+
+static const u32 reg_counter_cfg_fmask[] = {
+	[EOT_COAL_GRANULARITY]				= GENMASK(3, 0),
+	[AGGR_GRANULARITY]				= GENMASK(8, 4),
+						/* Bits 5-31 reserved */
+};
+
+REG_FIELDS(COUNTER_CFG, counter_cfg, 0x000005e8);
+
+static const u32 reg_endp_init_ctrl_fmask[] = {
+	[ENDP_SUSPEND]					= BIT(0),
+	[ENDP_DELAY]					= BIT(1),
+						/* Bits 2-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_CTRL, endp_init_ctrl, 0x00000070, 0x0004);
+
+static const u32 reg_endp_init_cfg_fmask[] = {
+	[FRAG_OFFLOAD_EN]				= BIT(0),
+	[CS_OFFLOAD_EN]					= GENMASK(2, 1),
+	[CS_METADATA_HDR_OFFSET]			= GENMASK(6, 3),
+						/* Bit 7 reserved */
+	[CS_GEN_QMB_MASTER_SEL]				= BIT(8),
+						/* Bits 9-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_CFG, endp_init_cfg, 0x000000c0, 0x0004);
+
+static const u32 reg_endp_init_hdr_fmask[] = {
+	[HDR_LEN]					= GENMASK(5, 0),
+	[HDR_OFST_METADATA_VALID]			= BIT(6),
+	[HDR_OFST_METADATA]				= GENMASK(12, 7),
+	[HDR_ADDITIONAL_CONST_LEN]			= GENMASK(18, 13),
+	[HDR_OFST_PKT_SIZE_VALID]			= BIT(19),
+	[HDR_OFST_PKT_SIZE]				= GENMASK(25, 20),
+	[HDR_A5_MUX]					= BIT(26),
+	[HDR_LEN_INC_DEAGG_HDR]				= BIT(27),
+	[HDR_METADATA_REG_VALID]			= BIT(28),
+						/* Bits 29-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_HDR, endp_init_hdr, 0x00000170, 0x0004);
+
+static const u32 reg_endp_init_hdr_ext_fmask[] = {
+	[HDR_ENDIANNESS]				= BIT(0),
+	[HDR_TOTAL_LEN_OR_PAD_VALID]			= BIT(1),
+	[HDR_TOTAL_LEN_OR_PAD]				= BIT(2),
+	[HDR_PAYLOAD_LEN_INC_PADDING]			= BIT(3),
+	[HDR_TOTAL_LEN_OR_PAD_OFFSET]			= GENMASK(9, 4),
+	[HDR_PAD_TO_ALIGNMENT]				= GENMASK(13, 10),
+						/* Bits 14-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_HDR_EXT, endp_init_hdr_ext, 0x000001c0, 0x0004);
+
+REG_STRIDE(ENDP_INIT_HDR_METADATA_MASK, endp_init_hdr_metadata_mask,
+	   0x00000220, 0x0004);
+
+static const u32 reg_endp_init_mode_fmask[] = {
+	[ENDP_MODE]					= GENMASK(2, 0),
+						/* Bit 3 reserved */
+	[DEST_PIPE_INDEX]				= GENMASK(8, 4),
+						/* Bits 9-11 reserved */
+	[BYTE_THRESHOLD]				= GENMASK(27, 12),
+	[PIPE_REPLICATION_EN]				= BIT(28),
+	[PAD_EN]					= BIT(29),
+	[HDR_FTCH_DISABLE]				= BIT(30),
+						/* Bit 31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_MODE, endp_init_mode, 0x000002c0, 0x0004);
+
+static const u32 reg_endp_init_aggr_fmask[] = {
+	[AGGR_EN]					= GENMASK(1, 0),
+	[AGGR_TYPE]					= GENMASK(4, 2),
+	[BYTE_LIMIT]					= GENMASK(9, 5),
+	[TIME_LIMIT]					= GENMASK(14, 10),
+	[PKT_LIMIT]					= GENMASK(20, 15),
+	[SW_EOF_ACTIVE]					= BIT(21),
+	[FORCE_CLOSE]					= BIT(22),
+						/* Bit 23 reserved */
+	[HARD_BYTE_LIMIT_EN]				= BIT(24),
+						/* Bits 25-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_AGGR, endp_init_aggr, 0x00000320, 0x0004);
+
+static const u32 reg_endp_init_hol_block_en_fmask[] = {
+	[HOL_BLOCK_EN]					= BIT(0),
+						/* Bits 1-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_HOL_BLOCK_EN, endp_init_hol_block_en,
+		  0x000003c0, 0x0004);
+
+/* Entire register is a tick count */
+static const u32 reg_endp_init_hol_block_timer_fmask[] = {
+	[TIMER_BASE_VALUE]				= GENMASK(31, 0),
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_HOL_BLOCK_TIMER, endp_init_hol_block_timer,
+		  0x00000420, 0x0004);
+
+static const u32 reg_endp_init_deaggr_fmask[] = {
+	[DEAGGR_HDR_LEN]				= GENMASK(5, 0),
+	[SYSPIPE_ERR_DETECTION]				= BIT(6),
+	[PACKET_OFFSET_VALID]				= BIT(7),
+	[PACKET_OFFSET_LOCATION]			= GENMASK(13, 8),
+	[IGNORE_MIN_PKT_ERR]				= BIT(14),
+						/* Bit 15 reserved */
+	[MAX_PACKET_LEN]				= GENMASK(31, 16),
+};
+
+REG_STRIDE_FIELDS(ENDP_INIT_DEAGGR, endp_init_deaggr, 0x00000470, 0x0004);
+
+static const u32 reg_endp_status_fmask[] = {
+	[STATUS_EN]					= BIT(0),
+	[STATUS_ENDP]					= GENMASK(5, 1),
+						/* Bits 6-7 reserved */
+	[STATUS_LOCATION]				= BIT(8),
+						/* Bits 9-31 reserved */
+};
+
+REG_STRIDE_FIELDS(ENDP_STATUS, endp_status, 0x000004c0, 0x0004);
+
+/* Valid bits defined by enum ipa_irq_id; only used for GSI_EE_AP */
+REG(IPA_IRQ_STTS, ipa_irq_stts, 0x00001008 + 0x1000 * GSI_EE_AP);
+
+/* Valid bits defined by enum ipa_irq_id; only used for GSI_EE_AP */
+REG(IPA_IRQ_EN, ipa_irq_en, 0x0000100c + 0x1000 * GSI_EE_AP);
+
+/* Valid bits defined by enum ipa_irq_id; only used for GSI_EE_AP */
+REG(IPA_IRQ_CLR, ipa_irq_clr, 0x00001010 + 0x1000 * GSI_EE_AP);
+
+static const u32 reg_ipa_irq_uc_fmask[] = {
+	[UC_INTR]					= BIT(0),
+						/* Bits 1-31 reserved */
+};
+
+REG_FIELDS(IPA_IRQ_UC, ipa_irq_uc, 0x0000101c + 0x1000 * GSI_EE_AP);
+
+/* Valid bits defined by ipa->available */
+REG_STRIDE(IRQ_SUSPEND_INFO, irq_suspend_info,
+	   0x00001098 + 0x1000 * GSI_EE_AP, 0x0004);
+
+static const struct reg *reg_array[] = {
+	[COMP_CFG]			= &reg_comp_cfg,
+	[COMP_SW_RESET]			= &reg_comp_sw_reset,
+	[V2_ENABLED_PIPES]		= &reg_v2_enabled_pipes,
+	[ROUTE]				= &reg_route,
+	[SHARED_MEM_SIZE]		= &reg_shared_mem_size,
+	[IPA_BCR]			= &reg_ipa_bcr,
+	[LOCAL_PKT_PROC_CNTXT]		= &reg_local_pkt_proc_cntxt,
+	[COUNTER_CFG]			= &reg_counter_cfg,
+	[ENDP_INIT_CTRL]		= &reg_endp_init_ctrl,
+	[ENDP_INIT_CFG]			= &reg_endp_init_cfg,
+	[ENDP_INIT_HDR]			= &reg_endp_init_hdr,
+	[ENDP_INIT_HDR_EXT]		= &reg_endp_init_hdr_ext,
+	[ENDP_INIT_HDR_METADATA_MASK]	= &reg_endp_init_hdr_metadata_mask,
+	[ENDP_INIT_MODE]		= &reg_endp_init_mode,
+	[ENDP_INIT_AGGR]		= &reg_endp_init_aggr,
+	[ENDP_INIT_HOL_BLOCK_EN]	= &reg_endp_init_hol_block_en,
+	[ENDP_INIT_HOL_BLOCK_TIMER]	= &reg_endp_init_hol_block_timer,
+	[ENDP_INIT_DEAGGR]		= &reg_endp_init_deaggr,
+	[ENDP_STATUS]			= &reg_endp_status,
+	[IPA_IRQ_STTS]			= &reg_ipa_irq_stts,
+	[IPA_IRQ_EN]			= &reg_ipa_irq_en,
+	[IPA_IRQ_CLR]			= &reg_ipa_irq_clr,
+	[IPA_IRQ_UC]			= &reg_ipa_irq_uc,
+	[IRQ_SUSPEND_INFO]		= &reg_irq_suspend_info,
+};
+
+const struct regs ipa_regs_v2_6L = {
+	.reg_count	= ARRAY_SIZE(reg_array),
+	.reg		= reg_array,
+};

-- 
2.56.1

