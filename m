Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937974;
	b=Jl9u8aCp+gaj2WDha3sT3CVraQgAKwH880ezffkIIsprusj5nkUztR6BUwU3GR00Xxf7
	 TVt1hZDHKvo9mDvxYGKPCxdiYzTN9VLcaIlZ7Ao7IO1CRaRpkHpeGGwwrJS3VblkNiGoG
	 726FUwSPC+n0qQewIlY1A/eQbFJZrx/r4GflziHbNeSAxLOR1vsedM7OgHyb0yxGXB/Z3
	 egHbYagSkDY+6FeMZFdFjXB8PH2B21rBDXl2dhT8A37oceU61gPUGVs5CJR0dMW8XP2pu
	 NDHSUt/9wMEXXyQtujwwDlf15FePcDi1DLUdHfva0e/GV1iZiSlquLdgGBiKyGpVYwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937974;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aM7H0XTfP9tx9jbJQE/ezHL7gK2MoHelRBnAHVr9Fb0=;
	b=dvjH25btI4YKTpR7elwVBqGPHOVeQwFo3yrBPzJEL4N0zKc0k/G/l+Bgfh5mkrtd7nCN
	 BXMFKicch+5UAHsWIUTANvfdGSoH7Nf27J68t2BwUXTDlCP+4bQVnGsPWQ4rAt2wCmizy
	 o3HC3UQf4Gh21vuU/kkgZ2OP2lwJPIP4M+c1h/zaMBSMOlbGvFZjinUCy+1yn3v8ILUCJ
	 Oq5SMgGFuLHb2/9l5panvzDZwaTCC/r1WYdW9oPpqE0ARpaanLtuuP551Xaiul37Kow82
	 S1bHB5HSas78/jPsjyKooQDFrGp77fXP1onk4wcK+zmo3W3FG/MJGLYk5T4k8M4fbNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=cP5l4A31;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=RAbnm8VC;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33269606A68E;
	Thu, 10 Dec 2026 21:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33269606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=cP5l4A31;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=RAbnm8VC
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937968; bh=aM7H0XTfP9tx9jbJQE/ezHL
	7gK2MoHelRBnAHVr9Fb0=; b=cP5l4A31LTgDaeml+l2fgrjC7wDDLtOsMzSrCGAvWj5VZ5sVSJ
	OPJre8PfNu2mYJH40tLqdBbsRW9o8eqqpSCA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937968; bh=aM7H0XTfP9tx9jbJQE/ezHL
	7gK2MoHelRBnAHVr9Fb0=; b=RAbnm8VCJKXA7xIxsfkf2y1o5qRiIqeQHhr/K1Kyp3DPNp6s8H
	e0lUwlCDp3dMBO3N1c7iGd8dQ+5cyYqkttN94irOQl4L7BuDgN8Woe4O4ppwdpZXU5wirGgtVWz
	F1e4UPoqSajHgpLqHbAyfAalpzlfsXlCirUWtEqJFars9aHEV2q4nXRgUvzXOGxin62u04COh56
	hy6NyleYz3BaMTQ45MbznAkbBYYlpX47OfcjgwbUPMbg9/knHV0zoYLNDRxry8M/PVsFv/aBs69
	TFMe80mDT7KiN26kEVYJMpd8V1cpYvtr+A/JF3EkYpceaao+coHjPWVa0X5XUCKjldQ==;
Message-Instance: m=1; h=sha256:d/JeCu5e5V+WSRryF56FI5YvU8YnF5DbHlvQohel
	lcU=:YOgZ7yD4yTF4UMD04hpo3XSdn962J54u3NQ4Os097ls=;
DKIM2-Signature: i=1; m=1; t=1796937968; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,
	PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0
	QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtv
	bnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVs
	Lm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRk
	ZXZAbHVubi5jaD4=,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJu
	ZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdl
	ci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2
	Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:Qu8pZL3fdNbTLCBg
	lQwKbmCuIxldhxxJHl4A74Abtmu+FOZRW6QboVqkLuDvdK1q3junAZHXWxBlzxJ1NCrgAw==|
	v2-mldsa44-20261206:mldsa44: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
	+AAAAAAAABIhMko=|v2-rsa-20261206:rsa-sha256:T5tPz5ZBMEME4HsLkulD90NFt3On
	U5cHGaXAR5hekarAd3hlRlmoJdZBEeRKa20WEg9WVea43lpeOfM3C2aDvDln3nBjyQ2u2w+h
	Q+vnXeLFQrvq7DBnj3F9W7n/zPziHtwGA00C/UufO4TzgxK1SdrviHY9nUk1Kifj7d/XeMFr
	njANnDgWKjZaQG1EiR8DJP7oYcH4s5UKacTv6VlVo8Am7y0Nuv8BHQGd/7d7B28KFVZy9+2V
	G6gj5P517t3cnktXdmRMDURklSHjUyji6QvaSMTPB+WTIATzvBpmSM8Nq7us5k7YLffI/TY3
	mZWx2alsr59+2iRIjlsIIdliJA==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Fri, 11 Dec 2026 00:26:01 +0300
Subject: [PATCH v2 07/14] net: ipa: add support for IPA v2.x endpoints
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
Message-Id: <20261211-qcom-ipa2-support-v2-7-262afa3b27bc@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796937958; l=17451;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=YOgZ7yD4yTF4UMD04hpo3XSdn962J54u3NQ4Os097ls=;
 b=RjIOFs8dqaP8vo8X1B0E2a/lBjdDbgMNjtrzv2sC6t6vISyuyyCyHVhhFkaD9TTev+Ho9JVjJ
 CZq/IqYC7wRCRJhO7VwMQaMSnXykvP8movYoFT0qXH8l0+gH/agv9g0
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x endpoints are largely the same as the endpoints on later
versions.  The status structure layout, the aggregation machinery, and
several register programming details differ, so add the v2.x handling:

- Status decoding: the v2.x status words place the filter fields in
  word 3, the router/NAT fields in word 6, the full 32-bit time of day
  in word 5, and the 48-bit tag in word 3 bits 16-31 plus word 4;
  there is no sequence number, and a routing rule miss is reported as
  rule index 0xff.  Status parsing gains v2.x sanity checks: an
  invalid RX status length stops parsing with an error, and a trailing
  status-sized block is treated as padding rather than a packet;
  ipa_status_format_packet() interprets the v2.x opcode values (small
  integers) rather than the v3+ bitmask values.

- Tagged transfers: v2.x signals a valid tag with a status mask bit;
  the IPA tag process stores IPA_COOKIE in the tag to mark pipeline
  synchronization, and v2.6L firmware tags ordinary WAN downlink data,
  which must be delivered rather than dropped.

- Aggregation: the suspend workaround and the special RX reset sequence
  apply to GSI hardware only (the v2.x register tables have no
  aggregation state registers); modem pause is not supported on v2.x.

- Filter map: IPA v2.x uses a fixed filter map (0x1fffff) rather
  than one derived from the endpoint data.

- Register programming: in BASIC mode the v2.x ENDP_INIT_MODE
  destination pipe is the fallback for packets matching no rule (route
  them to the AP LAN consumer); the default route sends fragments to
  the AP's modem TX pipe and does not retain the header; NAT, resource group, and
  sequence number initialization are skipped; endpoint reset just
  resets the BAM pipe.

While at it, fix the endpoint count computation in ipa_endpoint_init(): a
zero maximum from ipa_endpoint_max() means the endpoint data was
rejected, but adding one to it produced a bogus endpoint_count of 1
that passed the zero check, letting the driver silently continue
with a nonsense endpoint set.  Check the maximum directly and fail
with -EINVAL instead.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/ipa_endpoint.c | 197 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 178 insertions(+), 19 deletions(-)

diff --git a/drivers/net/ipa/ipa_endpoint.c b/drivers/net/ipa/ipa_endpoint.c
index eff6d9770de6..51817b92cf70 100644
--- a/drivers/net/ipa/ipa_endpoint.c
+++ b/drivers/net/ipa/ipa_endpoint.c
@@ -84,6 +84,13 @@ enum ipa_status_mask {
 	IPA_STATUS_MASK_BYTE_LIMIT		= BIT(15),
 };
 
+/* Cookie stored in the status tag_f_2 field by the IPA tag process
+ * (IPA_IP_PACKET_TAG_STATUS command).  The tag process is used to
+ * flush/synchronize the IPA pipeline, and its status packets carry
+ * this cookie in the 48-bit tag.
+ */
+#define IPA_COOKIE				0x57831603
+
 /* Special IPA filter/router rule field value indicating "rule miss" */
 #define IPA_STATUS_RULE_MISS	0x3ff	/* 10-bit filter/router rule fields */
 
@@ -156,46 +163,81 @@ static u32 ipa_status_extract(struct ipa *ipa, const void *data,
 	case STATUS_FILTER_LOCAL:
 		return le32_get_bits(word[3], GENMASK(0, 0));
 	case STATUS_FILTER_HASH:
+		if (version <= IPA_VERSION_2_6L)
+			return 0;	/* Not present on IPA v2.x */
 		return le32_get_bits(word[3], GENMASK(1, 1));
 	case STATUS_FILTER_GLOBAL:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[3], GENMASK(1, 1));
 		return le32_get_bits(word[3], GENMASK(2, 2));
 	case STATUS_FILTER_RETAIN:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[3], GENMASK(7, 7));
 		return le32_get_bits(word[3], GENMASK(3, 3));
 	case STATUS_FILTER_RULE_INDEX:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[3], GENMASK(15, 8));
 		return le32_get_bits(word[3], GENMASK(13, 4));
 	/* ROUTER_TABLE is in word 3, bits 14-21 (IPA v5.0+) */
 	case STATUS_ROUTER_LOCAL:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[6], GENMASK(16, 16));
 		if (version < IPA_VERSION_5_0)
 			return le32_get_bits(word[3], GENMASK(14, 14));
 		return le32_get_bits(word[1], GENMASK(27, 27));
 	case STATUS_ROUTER_HASH:
+		if (version <= IPA_VERSION_2_6L)
+			return 0;	/* Not present on IPA v2.x */
 		if (version < IPA_VERSION_5_0)
 			return le32_get_bits(word[3], GENMASK(15, 15));
 		return le32_get_bits(word[1], GENMASK(28, 28));
 	case STATUS_UCP:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[6], GENMASK(23, 23));
 		if (version < IPA_VERSION_5_0)
 			return le32_get_bits(word[3], GENMASK(16, 16));
 		return le32_get_bits(word[7], GENMASK(31, 31));
 	case STATUS_ROUTER_TABLE:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[6], GENMASK(21, 17));
 		if (version < IPA_VERSION_5_0)
 			return le32_get_bits(word[3], GENMASK(21, 17));
 		return le32_get_bits(word[3], GENMASK(21, 14));
 	case STATUS_ROUTER_RULE_INDEX:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[6], GENMASK(31, 24));
 		return le32_get_bits(word[3], GENMASK(31, 22));
 	case STATUS_NAT_HIT:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[6], GENMASK(0, 0));
 		return le32_get_bits(word[4], GENMASK(0, 0));
 	case STATUS_NAT_INDEX:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[6], GENMASK(13, 1));
 		return le32_get_bits(word[4], GENMASK(13, 1));
 	case STATUS_NAT_TYPE:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[6], GENMASK(15, 14));
 		return le32_get_bits(word[4], GENMASK(15, 14));
 	case STATUS_TAG_LOW32:
+		/* IPA v2.x: word 5 is the full 32-bit time of day, and the
+		 * 48-bit tag is in word 3 bits 16-31 (high) and word 4 (low).
+		 */
+		if (version <= IPA_VERSION_2_6L)
+			return le32_to_cpu(word[4]);
 		return le32_get_bits(word[4], GENMASK(31, 16)) |
 			(le32_get_bits(word[5], GENMASK(15, 0)) << 16);
 	case STATUS_TAG_HIGH16:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_get_bits(word[3], GENMASK(31, 16));
 		return le32_get_bits(word[5], GENMASK(31, 16));
 	case STATUS_SEQUENCE:
+		if (version <= IPA_VERSION_2_6L)
+			return 0;	/* Not present on IPA v2.x */
 		return le32_get_bits(word[6], GENMASK(7, 0));
 	case STATUS_TIME_OF_DAY:
+		if (version <= IPA_VERSION_2_6L)
+			return le32_to_cpu(word[5]);
 		return le32_get_bits(word[6], GENMASK(31, 8));
 	case STATUS_HEADER_LOCAL:
 		return le32_get_bits(word[7], GENMASK(0, 0));
@@ -534,6 +576,13 @@ static void ipa_endpoint_suspend_aggr(struct ipa_endpoint *endpoint)
 {
 	struct ipa *ipa = endpoint->ipa;
 
+	/* The aggregation suspend workaround applies to GSI hardware
+	 * only; IPA v2.x (BAM) register tables have no aggregation
+	 * state registers.
+	 */
+	if (!IPA_HAS_GSI(ipa->version))
+		return;
+
 	if (!endpoint->config.aggregation)
 		return;
 
@@ -579,6 +628,10 @@ void ipa_endpoint_modem_pause_all(struct ipa *ipa, bool enable)
 {
 	u32 endpoint_id = 0;
 
+	/* Pausing is not supported on IPA v2.6L */
+	if (ipa->version <= IPA_VERSION_2_6L)
+		return;
+
 	while (endpoint_id < ipa->endpoint_count) {
 		struct ipa_endpoint *endpoint = &ipa->endpoint[endpoint_id++];
 
@@ -936,7 +989,17 @@ static void ipa_endpoint_init_mode(struct ipa_endpoint *endpoint)
 		val = reg_encode(reg, ENDP_MODE, IPA_DMA);
 		val |= reg_encode(reg, DEST_PIPE_INDEX, dma_endpoint_id);
 	} else {
+		/* In BASIC mode DEST_PIPE_INDEX is the fallback destination
+		 * used when no filter or routing rule matches.  Stock routes
+		 * these to the AP LAN consumer (endpoint 2); see ipa2-lite's
+		 * REG_IPA_EP_MODE and downstream ipa2_cfg_ep_mode().
+		 */
 		val = reg_encode(reg, ENDP_MODE, IPA_BASIC);
+		if (ipa->version <= IPA_VERSION_2_6L) {
+			u32 lan_rx_id = ipa->name_map[IPA_ENDPOINT_AP_LAN_RX]->endpoint_id;
+
+			val |= reg_encode(reg, DEST_PIPE_INDEX, lan_rx_id);
+		}
 	}
 	/* All other bits unspecified (and 0) */
 
@@ -1401,7 +1464,8 @@ static void ipa_endpoint_replenish_enable(struct ipa_endpoint *endpoint)
 	set_bit(IPA_REPLENISH_ENABLED, endpoint->replenish_flags);
 
 	/* Start replenishing if hardware currently has no buffers */
-	if (gsi_channel_trans_idle(&endpoint->ipa->dma_subsys, endpoint->channel_id))
+	if (gsi_channel_trans_idle(&endpoint->ipa->dma_subsys,
+				   endpoint->channel_id))
 		ipa_endpoint_replenish(endpoint);
 }
 
@@ -1467,8 +1531,21 @@ static bool ipa_endpoint_skb_build(struct ipa_endpoint *endpoint,
  /* The format of an IPA packet status structure is the same for several
   * status types (opcodes).  Other types aren't currently supported.
  */
-static bool ipa_status_format_packet(enum ipa_status_opcode opcode)
-{
+static bool ipa_status_format_packet(struct ipa *ipa, u32 opcode)
+{
+	if (ipa->version <= IPA_VERSION_2_6L) {
+		/* IPA v2.x uses enum values, not the v3+ bitmask values. */
+		switch (opcode) {
+		case 0:	/* packet */
+		case 2:	/* dropped */
+		case 3:	/* suspended */
+		case 6:	/* packet, second pass */
+			return true;
+		default:
+			return false;
+		}
+	}
+
 	switch (opcode) {
 	case IPA_STATUS_OPCODE_PACKET:
 	case IPA_STATUS_OPCODE_DROPPED_PACKET:
@@ -1488,7 +1565,7 @@ ipa_endpoint_status_skip(struct ipa_endpoint *endpoint, const void *data)
 	u32 endpoint_id;
 
 	opcode = ipa_status_extract(ipa, data, STATUS_OPCODE);
-	if (!ipa_status_format_packet(opcode))
+	if (!ipa_status_format_packet(ipa, opcode))
 		return true;
 
 	endpoint_id = ipa_status_extract(ipa, data, STATUS_DST_ENDPOINT);
@@ -1507,8 +1584,12 @@ ipa_endpoint_status_tag_valid(struct ipa_endpoint *endpoint, const void *data)
 	u32 endpoint_id;
 
 	status_mask = ipa_status_extract(ipa, data, STATUS_MASK);
-	if (!status_mask)
+	if (ipa->version <= IPA_VERSION_2_6L) {
+		if (!(status_mask & IPA_STATUS_MASK_TAG_VALID))
+			return false;	/* No valid tag */
+	} else if (!status_mask) {
 		return false;	/* No valid tag */
+	}
 
 	/* The status contains a valid tag.  We know the packet was sent to
 	 * this endpoint (already verified by ipa_endpoint_status_skip()).
@@ -1519,6 +1600,35 @@ ipa_endpoint_status_tag_valid(struct ipa_endpoint *endpoint, const void *data)
 	command_endpoint = ipa->name_map[IPA_ENDPOINT_AP_COMMAND_TX];
 	if (endpoint_id == command_endpoint->endpoint_id) {
 		complete(&ipa->completion);
+	} else if (ipa->version <= IPA_VERSION_2_6L) {
+		u32 tag_low32;
+		u32 tag_high16;
+
+		tag_low32 = ipa_status_extract(ipa, data, STATUS_TAG_LOW32);
+		tag_high16 = ipa_status_extract(ipa, data, STATUS_TAG_HIGH16);
+
+		/* The IPA tag process (IPA_IP_PACKET_TAG_STATUS) stores
+		 * IPA_COOKIE in tag_f_2, the high 32 bits of the 48-bit
+		 * tag.  Such a status is a pipeline flush/synchronization
+		 * marker, not an unexpected packet: consume it without
+		 * treating it as an error.
+		 */
+		if (tag_high16 == (IPA_COOKIE >> 16) &&
+		    (tag_low32 >> 16) == (IPA_COOKIE & 0xffff)) {
+			dev_dbg(ipa->dev,
+				"IPA tag process status from endpoint %u\n",
+				endpoint_id);
+			return true;	/* pipeline sync marker, drop it */
+		}
+
+		/* IPA v2.6L firmware tags ordinary WAN downlink data with a
+		 * non-cookie tag.  Dropping those packets leaves the modem
+		 * netdev with RX == 0 even though the downlink arrives.
+		 */
+		dev_dbg_ratelimited(ipa->dev,
+				    "tagged data from endpoint %u, delivering\n",
+				    endpoint_id);
+		return false;
 	} else {
 		dev_err(ipa->dev, "unexpected tagged packet from endpoint %u\n",
 			endpoint_id);
@@ -1546,8 +1656,11 @@ ipa_endpoint_status_drop(struct ipa_endpoint *endpoint, const void *data)
 
 	/* Drop the packet if it fails to match a routing rule; otherwise no */
 	rule = ipa_status_extract(ipa, data, STATUS_ROUTER_RULE_INDEX);
+	if (rule == (ipa->version <= IPA_VERSION_2_6L ? 0xff :
+		     IPA_STATUS_RULE_MISS))
+		return true;
 
-	return rule == IPA_STATUS_RULE_MISS;
+	return false;
 }
 
 static void ipa_endpoint_status_parse(struct ipa_endpoint *endpoint,
@@ -1566,9 +1679,13 @@ static void ipa_endpoint_status_parse(struct ipa_endpoint *endpoint,
 		u32 len;
 
 		if (resid < IPA_STATUS_SIZE) {
-			dev_err(dev,
-				"short message (%u bytes < %zu byte status)\n",
-				resid, IPA_STATUS_SIZE);
+			if (ipa->version <= IPA_VERSION_2_6L)
+				dev_dbg(dev, "short RX status transaction (%u bytes)\n",
+					resid);
+			else
+				dev_err(dev,
+					"short message (%u bytes < %zu byte status)\n",
+					resid, IPA_STATUS_SIZE);
 			break;
 		}
 
@@ -1591,6 +1708,16 @@ static void ipa_endpoint_status_parse(struct ipa_endpoint *endpoint,
 		if (endpoint->config.checksum)
 			len += sizeof(struct rmnet_map_dl_csum_trailer);
 
+		if (ipa->version <= IPA_VERSION_2_6L &&
+		    (len > resid || length > buffer_size)) {
+			u32 word0 = le32_to_cpu(*(__le32 *)data);
+
+			dev_err_ratelimited(dev,
+					    "invalid RX status length %u (resid %u, word0 0x%08x)\n",
+					    length, resid, word0);
+			break;
+		}
+
 		if (!ipa_endpoint_status_drop(endpoint, data)) {
 			void *data2;
 			u32 extra;
@@ -1610,6 +1737,11 @@ static void ipa_endpoint_status_parse(struct ipa_endpoint *endpoint,
 		/* Consume status and the full packet it describes */
 		data += len;
 		resid -= len;
+
+		/* A trailing status-sized block is padding, not a packet. */
+		if (ipa->version <= IPA_VERSION_2_6L &&
+		    resid <= IPA_STATUS_SIZE)
+			break;
 	}
 }
 
@@ -1665,8 +1797,19 @@ void ipa_endpoint_default_route_set(struct ipa *ipa, u32 endpoint_id)
 	val = reg_encode(reg, ROUTE_DEF_PIPE, endpoint_id);
 	val |= reg_bit(reg, ROUTE_DEF_HDR_TABLE);
 	/* ROUTE_DEF_HDR_OFST is 0 */
-	val |= reg_encode(reg, ROUTE_FRAG_DEF_PIPE, endpoint_id);
-	val |= reg_bit(reg, ROUTE_DEF_RETAIN_HDR);
+	if (ipa->version <= IPA_VERSION_2_6L) {
+		/* Stock v2.5/2.6L: fragments go to the AP's modem TX pipe
+		 * and the default route does not retain the header.
+		 * ipa_endpoint_default_route_clear() passes endpoint_id 0,
+		 * which also clears the fragment pipe.
+		 */
+		if (endpoint_id)
+			val |= reg_encode(reg, ROUTE_FRAG_DEF_PIPE,
+					  ipa->name_map[IPA_ENDPOINT_AP_MODEM_TX]->endpoint_id);
+	} else {
+		val |= reg_encode(reg, ROUTE_FRAG_DEF_PIPE, endpoint_id);
+		val |= reg_bit(reg, ROUTE_DEF_RETAIN_HDR);
+	}
 
 	iowrite32(val, ipa->reg_virt + reg_offset(reg));
 }
@@ -1781,9 +1924,13 @@ static void ipa_endpoint_reset(struct ipa_endpoint *endpoint)
 
 	/* On IPA v3.5.1, if an RX endpoint is reset while aggregation
 	 * is active, we need to handle things specially to recover.
-	 * All other cases just need to reset the underlying GSI channel.
+	 * All other cases just need to reset the underlying channel.
+	 * The special sequence reads a byte through a GSI TRE, so it
+	 * only applies to GSI-based hardware; BAM (IPA v2.x) just gets
+	 * its pipe reset.
 	 */
-	special = ipa->version < IPA_VERSION_4_0 && !endpoint->toward_ipa &&
+	special = IPA_HAS_GSI(ipa->version) &&
+			ipa->version < IPA_VERSION_4_0 && !endpoint->toward_ipa &&
 			endpoint->config.aggregation;
 	if (special && ipa_endpoint_aggr_active(endpoint))
 		ret = ipa_endpoint_reset_rx_aggr(endpoint);
@@ -1812,7 +1959,8 @@ static void ipa_endpoint_program(struct ipa_endpoint *endpoint)
 		(void)ipa_endpoint_program_suspend(endpoint, false);
 	}
 	ipa_endpoint_init_cfg(endpoint);
-	ipa_endpoint_init_nat(endpoint);
+	if (endpoint->ipa->version > IPA_VERSION_2_6L)
+		ipa_endpoint_init_nat(endpoint);
 	ipa_endpoint_init_hdr(endpoint);
 	ipa_endpoint_init_hdr_ext(endpoint);
 	ipa_endpoint_init_hdr_metadata_mask(endpoint);
@@ -1825,8 +1973,10 @@ static void ipa_endpoint_program(struct ipa_endpoint *endpoint)
 			ipa_endpoint_init_hol_block_disable(endpoint);
 	}
 	ipa_endpoint_init_deaggr(endpoint);
-	ipa_endpoint_init_rsrc_grp(endpoint);
-	ipa_endpoint_init_seq(endpoint);
+	if (endpoint->ipa->version > IPA_VERSION_2_6L) {
+		ipa_endpoint_init_rsrc_grp(endpoint);
+		ipa_endpoint_init_seq(endpoint);
+	}
 	ipa_endpoint_status(endpoint);
 }
 
@@ -2161,13 +2311,18 @@ int ipa_endpoint_init(struct ipa *ipa, u32 count,
 {
 	enum ipa_endpoint_name name;
 	u32 filtered;
+	u32 max;
 
 	BUILD_BUG_ON(!IPA_REPLENISH_BATCH);
 
-	/* Number of endpoints is one more than the maximum ID */
-	ipa->endpoint_count = ipa_endpoint_max(ipa, count, data) + 1;
-	if (!ipa->endpoint_count)
+	/* Number of endpoints is one more than the maximum ID.  A zero
+	 * maximum means the configuration was rejected; fail loudly rather
+	 * than silently running with endpoint_count == 1.
+	 */
+	max = ipa_endpoint_max(ipa, count, data);
+	if (!max)
 		return -EINVAL;
+	ipa->endpoint_count = max + 1;
 
 	/* Initialize endpoint state bitmaps */
 	ipa->defined = bitmap_zalloc(ipa->endpoint_count, GFP_KERNEL);
@@ -2195,6 +2350,10 @@ int ipa_endpoint_init(struct ipa *ipa, u32 count,
 			ipa->modem_tx_count++;
 	}
 
+	/* IPA v2.x uses a fixed filter map */
+	if (ipa->version <= IPA_VERSION_2_6L)
+		filtered = 0x1fffff;
+
 	/* Make sure the set of filtered endpoints is valid */
 	if (!ipa_filtered_valid(ipa, filtered)) {
 		ipa_endpoint_exit(ipa);

-- 
2.56.1

