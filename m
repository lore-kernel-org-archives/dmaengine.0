Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937973;
	b=HPQwhuvRZCn6Oi1HmyDDV1nro1RtWm4UW3ih7DiWZIoXenZbk5LYu6kadKGRjxmhKd0I
	 UV+D+Psq1bqCGApi/XK2xILGofJSIQCUzn3vVsPmKfoQOkyUlUwMsejDxKzQPqLRekodK
	 TmG17E9pJewOztizJ3tIoYiU8YhwuiJVUXHqA097w/x8p3Oo3vu5sLwxNIv/yjjYDvEQx
	 kvgbhjq8P4B9ggm87PWocbwQ/l9kQR1swoJd5DFao2uQCnGI+9OgbEPGbskyDDBhLZGdw
	 4gsFNLijk5DXdvSTa7E6Eclyryj74wm8ogIWpOlx9m4Xn+NwK3B5eT8Pb/hDGOJZfXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937973;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FrJZIWq5/YSd9JSFgmyEjzGVyJIjGqEa8envjiya56M=;
	b=WRnPpBVreDqeRv/yXzanFWwlSGd1O6yuzBTc1Hgcomh/l8DidDb0RBVs6kYXx4g9pjVn
	 rlwWh8IK8PNeEvnnkigaWtsPNl5SAHuQH6MqrEBlpWJ4c5ZNF/Smp0DJblLYPuSonReXL
	 qIidtJWXXzRFvSnWlsjt0E1FkIjCu9rfK0RyHV0+O+SX/BOG/uYi/Lk9EFP3VOgJm80CK
	 P/OhCys981bh8gJRcuWSF/rVpKTFY99CcjOwbiVYnLxugmVdDgyQa2d0QJDaDmPnBJks6
	 U4xzVSP57UsfTLJFG444NgFZ1zEpBdhiy/Z5aEW7ghKP2eXthFjtgMjgW45d3jpSJ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=FZeuEvYa;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=gcLMH32y;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17725606A680;
	Thu, 10 Dec 2026 21:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17725606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=FZeuEvYa;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=gcLMH32y
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937961; bh=FrJZIWq5/YSd9JSFgmyEjzG
	VyJIjGqEa8envjiya56M=; b=FZeuEvYaao1pLxO7nhqpUyzXbfspxE6yWkui3URb++g+G7Oabm
	+jiMGcUOIA3N3KXFgG03oH3gYuMlfB3sFPAg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937961; bh=FrJZIWq5/YSd9JSFgmyEjzG
	VyJIjGqEa8envjiya56M=; b=gcLMH32yfxGU0ZBLFNbJjiqa0x/343YReEWwaQj2ga4X9DWlKC
	sWCxZ0tHUe0QYMqAx0CAIQ2i+2sit6/KetLb5DdPO2pgK7oumOem8CABqpSYmMK4UnfWULgJJ8D
	2WhfQK84bzIxAY/Uh3Y1oqFgrwjri+Z+m7rJnwwYI7uJls9M5sbZ5mc0us1VeTXfqt1yS38u8X6
	eLfKRchUNqLcytJphnqmC5xE9K80zByjl0eduBQZcS6OL5R0A0KtafHiig8clob6V528rGC2b2D
	4aRaWj6QM6foNZl1XJiCKek+FzycaUuj/2OQ0knK3zPj5EilJ3GunTIqkn/nt9Zi51w==;
Message-Instance: m=1; h=sha256:2yHG7n0ZUbUdWafCfW0Z74/OqyEXHA8ZrNwhuRSG
	zK4=:LNC8l7Z8DNF7BUuZPZFZU0/98Y5NWr+dw6ifXBleXBc=;
DKIM2-Signature: i=1; m=1; t=1796937961; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,
	PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0
	QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtv
	bnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVs
	Lm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRk
	ZXZAbHVubi5jaD4=,PHNldG90YXVAbWFpbmxpbmluZy5vcmc+,PHBhYmVuaUByZWRoYXQuY29t
	Pg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5l
	bC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2
	Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+; s=
	v2-ed25519-20261206:ed25519-sha256:FnGWEtz2au4pLfEs4fgY1Kn6bWwEm3TAnK7gwgGw
	YKN/G0Zj99v6LEHIZAa5cMxG8xIotfUOXqFwg2KOa0P5AA==|v2-mldsa44-20261206:
	mldsa44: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|
	v2-rsa-20261206:rsa-sha256:j6yjCe+40iacqewq9bgaQ0MaRfAXiMzJdWKc3E/6fa/d52VI
	bOS0JC2Qug91KXoAKBzF8Dl9dQYAfaLOXXfczKtHwv/cl1R+QGX26ZotM/VJQNSZWnZEnEX5
	3D5aDpOemfVJhsJKgyco49I+KnDmF96El9XiYznKkqEr5msvi13YPrtkBTigFKgykPr94vWt
	WfaptRuY/lJDkxaQIlviiz5vK8HC7lmAlcnXl33LMntOjxJkRsvb+7wVaxuNdzz12wVThpa4
	V+nRN9XINSGlWCc6BMeiQdSzno/Y7Nj1NxoAmTdtBY1sPifcVhCmYjKCUX28J+WyVP04vAOr
	m7BhEA==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Fri, 11 Dec 2026 00:25:55 +0300
Subject: [PATCH v2 01/14] net: ipa: add IPA v2.x version definitions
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
Message-Id: <20261211-qcom-ipa2-support-v2-1-262afa3b27bc@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796937958; l=7356;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=LNC8l7Z8DNF7BUuZPZFZU0/98Y5NWr+dw6ifXBleXBc=;
 b=f8FO6FJleI5sTLFoEtyIL5Vhophkr5BP9sjlfHFyseq3hY8O6OK1EWWx3UiTKSFUaY8WLlDYS
 hj/Ztm3ASyPAHHYVCbDHnidy03Jh3ZqaMbg/xLxWCSX1zSVAFoN4JiM
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x hardware uses BAM rather than GSI as its DMA transport, and its
IPA-resident table entries and command fields are 32 bits wide, unlike
the 64-bit GSI hardware that follows.

Add IPA_VERSION_2_0, IPA_VERSION_2_5 and IPA_VERSION_2_6L to enum
ipa_version, together with predicate macros to tell the two apart.
Extend struct ipa with the table and rule bookkeeping the v2.x table
setup will need: separate filter and route tables (including IPv6 filter
tables), per-IP-version uplink filter rule sets, a downlink match-all
rule, a WAN route rule, a system header table and processing context,
and a zeroed system window. Document the new struct ipa members with
kernel-doc.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/ipa.h         | 75 +++++++++++++++++++++++++++++++++++++++++++
 drivers/net/ipa/ipa_version.h | 15 +++++++++
 2 files changed, 90 insertions(+)

diff --git a/drivers/net/ipa/ipa.h b/drivers/net/ipa/ipa.h
index 7ef10a4ff35e..2cdba687dcb1 100644
--- a/drivers/net/ipa/ipa.h
+++ b/drivers/net/ipa/ipa.h
@@ -33,6 +33,40 @@ struct ipa_smp2p;
  * @power:		IPA power information
  * @table_addr:		DMA address of filter/route table content
  * @table_virt:		Virtual address of filter/route table content
+ * @filter_table_addr:	DMA address of IPA v2.x IPv4 filter table content
+ * @filter_table_virt:	Virtual address of IPA v2.x IPv4 filter table content
+ * @filter_table_size:	Size (bytes) of IPA v2.x IPv4 filter table content
+ * @filter_table_addr_v6:	DMA address of IPA v2.x IPv6 filter table content
+ * @filter_table_virt_v6:	Virtual address of IPA v2.x IPv6 filter table content
+ * @filter_table_size_v6:	Size (bytes) of IPA v2.x IPv6 filter table content
+ * @ap_filter_rule_addr:	DMA address of the AP's match-all filter rule
+ * @ap_filter_rule_virt:	Virtual address of the AP's match-all filter rule
+ * @modem_flt_rule_virt:	Filter rule sets installed for the AP's uplink
+ *				pipe, indexed by IP version
+ * @modem_flt_rule_addr:	DMA addresses of the filter rule sets, indexed
+ *				by IP version
+ * @modem_flt_rule_size:	Sizes (bytes) of the filter rule sets, indexed
+ *				by IP version
+ * @dl_flt_rule_virt:	Virtual address of the match-all rule for the
+ *			modem's TX pipe
+ * @dl_flt_rule_addr:	DMA address of the match-all rule for the modem's
+ *			TX pipe
+ * @dl_flt_rule_size:	Size (bytes) of the match-all rule for the modem's
+ *			TX pipe
+ * @wan_route_rule_addr:	DMA address of the route rule that delivers
+ *				downlink traffic to the AP WAN pipe
+ * @wan_route_rule_virt:	Virtual address of the route rule that delivers
+ *				downlink traffic to the AP WAN pipe
+ * @proc_ctx_virt:		Virtual address of the processing context for
+ *				the QMAP mux
+ * @proc_ctx_addr:		DMA address of the processing context for the
+ *				QMAP mux
+ * @proc_ctx_size:		Size (bytes) of the QMAP processing context
+ * @route_table_addr:	DMA address of IPA v2.x route table content
+ * @route_table_virt:	Virtual address of IPA v2.x route table content
+ * @route_table_size:	Size (bytes) of IPA v2.x route table content
+ * @ap_route_rule_addr:	DMA address of the AP's match-all route rule
+ * @ap_route_rule_virt:	Virtual address of the AP's match-all route rule
  * @route_count:	Total number of entries in a routing table
  * @modem_route_count:	Number of modem entries in a routing table
  * @filter_count:	Maximum number of entries in a filter table
@@ -54,6 +88,11 @@ struct ipa_smp2p;
  * @zero_addr:		DMA address of preallocated zero-filled memory
  * @zero_virt:		Virtual address of preallocated zero-filled memory
  * @zero_size:		Size (bytes) of preallocated zero-filled memory
+ * @system_hdr_addr:	DMA address of the IPA v2.x system header table
+ * @system_hdr_virt:	Virtual address of the IPA v2.x system header table
+ * @system_hdr_size:	Size (bytes) of the IPA v2.x system header table
+ * @system_window_page:	Page for the zeroed window mapped at the IPA v2.x
+ *			system table range
  * @endpoint_count:	Number of defined bits in most bitmaps below
  * @available_count:	Number of defined bits in the available bitmap
  * @defined:		Bitmap of endpoints defined in config data
@@ -82,6 +121,34 @@ struct ipa {
 
 	dma_addr_t table_addr;
 	__le64 *table_virt;
+	/* Separate filter/route table content used on IPA v2.x */
+	dma_addr_t filter_table_addr;
+	void *filter_table_virt;
+	size_t filter_table_size;
+	dma_addr_t filter_table_addr_v6;
+	void *filter_table_virt_v6;
+	size_t filter_table_size_v6;
+	dma_addr_t ap_filter_rule_addr;
+	void *ap_filter_rule_virt;
+	/* Rule sets installed for the AP's uplink pipe, indexed by IP version */
+	void *modem_flt_rule_virt[2];
+	dma_addr_t modem_flt_rule_addr[2];
+	size_t modem_flt_rule_size[2];
+	/* Match-all rule set for the modem's TX (downlink to AP) pipe */
+	void *dl_flt_rule_virt;
+	dma_addr_t dl_flt_rule_addr;
+	size_t dl_flt_rule_size;
+	dma_addr_t wan_route_rule_addr;
+	void *wan_route_rule_virt;
+	/* Processing context for the QMAP mux */
+	void *proc_ctx_virt;
+	dma_addr_t proc_ctx_addr;
+	size_t proc_ctx_size;
+	dma_addr_t route_table_addr;
+	void *route_table_virt;
+	size_t route_table_size;
+	dma_addr_t ap_route_rule_addr;
+	void *ap_route_rule_virt;
 	u32 route_count;
 	u32 modem_route_count;
 	u32 filter_count;
@@ -110,6 +177,14 @@ struct ipa {
 	void *zero_virt;
 	size_t zero_size;
 
+	/* System (DRAM) header table used by IPA v2.x */
+	dma_addr_t system_hdr_addr;
+	void *system_hdr_virt;
+	size_t system_hdr_size;
+
+	/* Zeroed window mapped at the v2.x system table range */
+	struct page *system_window_page;
+
 	/* Bitmaps indicating endpoint state */
 	u32 endpoint_count;
 	u32 available_count;
diff --git a/drivers/net/ipa/ipa_version.h b/drivers/net/ipa/ipa_version.h
index c157c72a5bad..b89210b6c2bb 100644
--- a/drivers/net/ipa/ipa_version.h
+++ b/drivers/net/ipa/ipa_version.h
@@ -10,6 +10,9 @@
 
 /**
  * enum ipa_version
+ * @IPA_VERSION_2_0:	IPA version 2.0
+ * @IPA_VERSION_2_5:	IPA version 2.5
+ * @IPA_VERSION_2_6L:	IPA version 2.6L
  * @IPA_VERSION_3_0:	IPA version 3.0/GSI version 1.0
  * @IPA_VERSION_3_1:	IPA version 3.1/GSI version 1.0
  * @IPA_VERSION_3_5:	IPA version 3.5/GSI version 1.2
@@ -29,8 +32,14 @@
  *
  * Defines the version of IPA (and GSI) hardware present on the platform.
  * Please update ipa_version_string() whenever a new version is added.
+ *
+ * IPA v2.x hardware uses BAM rather than GSI as its DMA transport, and its
+ * IPA-resident table entries and command fields are 32 bits wide.
  */
 enum ipa_version {
+	IPA_VERSION_2_0,
+	IPA_VERSION_2_5,
+	IPA_VERSION_2_6L,
 	IPA_VERSION_3_0,
 	IPA_VERSION_3_1,
 	IPA_VERSION_3_5,
@@ -49,6 +58,12 @@ enum ipa_version {
 	IPA_VERSION_COUNT,			/* Last; not a version */
 };
 
+/* IPA v2.x uses BAM; v3.0+ uses GSI as its DMA transport */
+#define IPA_HAS_GSI(version)		((version) > IPA_VERSION_2_6L)
+
+/* IPA v2.x hardware is 32-bit; v3.0+ is 64-bit */
+#define IPA_IS_64BIT(version)		((version) > IPA_VERSION_2_6L)
+
 /* Execution environment IDs */
 enum gsi_ee_id {
 	GSI_EE_AP		= 0x0,

-- 
2.56.1

