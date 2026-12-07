Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647616;
	b=t4MFD6X7OhZ0tatexJRwAa9EeTLflloYoS5KDe288TMDbXiwGSbLBxc11AxmRuYGc2H2
	 5Hoq8nAiMOPw+Bfg0FfPZpoHK/04XZBOhsmHW84HwT8hOuiW8JwBaPWGKH50aO4qSy/NY
	 nvab18Uajtu0VFOnqIb23nGhRPV6+YtOrDPzDKE2t+JaZ9InGpKQe8rSMH8hNUkHagLda
	 iuJjy0tjKA+s/BD6X3LcjC/WSa+OX6PLTB8FjhSCGmgtu7RxNljN3//rkXXhV70JjYfat
	 BDkgj0OKyjVmDmQ0W6HJnZfJqTyiQ0Sy3+Qy6AfXE0a3Onj0ud5dsqkYeXWi579zP7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647616;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IHpU7ZQ82sOYkHucaF1j7yVvuKUIM0XiLO1sKMgkVgI=;
	b=fpHRFzFTWeFqKRraTIsFPnC3icDqm1G8ZRb+rZlBwfw6uKvWKbTnRYXl9dmlMzxiAtFH
	 FQ6HUIsCcy4oTO4FPPSH62raMscKemaf5midAp/+fZNTIqPWI35urJA9nSKdZMfDtE8XH
	 9evQGwZ7vdqsOv7rlfQmTDOOeOV4irSe0aG4bHKtbnAw9VDA/ocoeQig+cixlt7GQMKhf
	 ZCwt8F2Q8wQVaB95rUjliTGw9EA9FD6i6YWSwDjzgNu2TnISbOVfF7RJEXuOPGY8eH6fn
	 9nZww/1b62vSlTNVH2ceffqsKE7Axyt1O2AZqV+mIUIJoDzh1AgqrsQDiDYDJlzTXuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=ZjxRgsF5;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=SNnfWqK7;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C16A360A2621;
	Mon,  7 Dec 2026 12:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C16A360A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=ZjxRgsF5;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=SNnfWqK7
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647604; bh=IHpU7ZQ82sOYkHucaF1j7yV
	vuKUIM0XiLO1sKMgkVgI=; b=ZjxRgsF5Otllb9L7BcJokIYIclx5xjCqMZF3EGbe0XuotLuuKf
	aLtBNFUsUiAy9zfbHvAVbxwPG19p7q5xahBw==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647604; bh=IHpU7ZQ82sOYkHucaF1j7yV
	vuKUIM0XiLO1sKMgkVgI=; b=SNnfWqK7rnVeGilcQyhW80z6qM1NtA2BwghsKz4cPjwJ0XClQO
	9AtgUB9Ks/y/VoCyRu7rgivK+W+06f6WKeiNcfk4rMiBukSsbc5mo+YDhCC06mISN7VrcfRIhaI
	L/S2YaIAuBu8vetZebuICvXeqLGN5ZV+kQvtW7AZi1V+zjX/YXjkj4/OzSJwlGq1/Rq9dKsmUDK
	Dulfcpn2Lj1hvYK0LqRTq783dHmKGs+WSuzYwq4ONbrYhc/DpGmXBp387AdhIAk0J4stHnLq+Re
	+7V/QGIKSmBbhsxO/wRcVNkIQ/5yphPKm/1gYCSf56+Uyq64IVWamVomKpugyCVgnMA==;
Message-Instance: m=1; h=sha256:Oil3EVJ8/M7xQieS06UsCCVhl57h6Ds5c+tTymhX
	RRc=:kjJipRFISAzoNG36yGvVJnRCIfwMnJo4zAzdnPEwIVc=;
DKIM2-Signature: i=1; m=1; t=1796647604; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,
	PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0
	QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtv
	bnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVs
	Lm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRk
	ZXZAbHVubi5jaD4=,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJu
	ZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdl
	ci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2
	Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:LwxVQLAbzgedEjiM
	wJgYgDZdYigy0FK1jQ8TTR5ZjQhzKwVQg/jcliZOo5RcYhGLswZCB4+RqHak+QOryiDjBA==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAABAaKDI=|v2-rsa-20261206:rsa-sha256:Chl093LcW6G9/s8tVyHNT3rQ5ols
	Ufu63dqxb81DBGV0lZ/mJ18figbimWMLFTBN47lavMZP7mCF6PQbdulK3SCYSi9/f+Oq90lC
	3RZJW8kguocnE0txOYvFclkQvCRE80mxNBeNj+AKQ0LqidiU66A1modLIoLF7PZrEiSXq3vz
	6Lo2QfOzHKkW0KdmYYeJLuisg+xWYXpu1NQz+TypI5V52UTrGZe3wCIvJgj3j2jM8MsRWgU7
	FeXWd77bUxtJ1ldoOgo+Sg4umv4fNg69DE4EpGpW/dFMT49i+vFF1fAw7NQ0X0T53Au30hQg
	RP0kDM6UwvRb1xIVB1CknywCaA==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Mon, 07 Dec 2026 15:46:38 +0300
Subject: [PATCH 08/16] net: ipa: add support for IPA v2.x endpoints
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
Message-Id: <20261207-qcom-ipa2-support-v1-8-b8c03d7f69d2@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647593; l=15866;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=kjJipRFISAzoNG36yGvVJnRCIfwMnJo4zAzdnPEwIVc=;
 b=JVuy0o94IVE84zgwoXLSeT6IVkrlVZjpRazhkV8b9KzjdQ6Jcp9Mt3kDCkvYREu3AvNE4E5Db
 PZ0/uIadJIqDjWk+2RvqC69n/+gB0G73LUQz00vSVpsbeu1+qjKmBsW
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/ipa_endpoint.c | 196 ++++++++++++++++++++++++++++++++++++-----
 1 file changed, 173 insertions(+), 23 deletions(-)

diff --git a/drivers/net/ipa/ipa_endpoint.c b/drivers/net/ipa/ipa_endpoint.c
index c07dbbc60366..8b7c0707792c 100644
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
 
@@ -156,37 +163,61 @@ static u32 ipa_status_extract(struct ipa *ipa, const void *data,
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
 		return le32_get_bits(word[4], GENMASK(31, 16)) |
@@ -194,8 +225,12 @@ static u32 ipa_status_extract(struct ipa *ipa, const void *data,
 	case STATUS_TAG_HIGH16:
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
@@ -579,6 +614,10 @@ void ipa_endpoint_modem_pause_all(struct ipa *ipa, bool enable)
 {
 	u32 endpoint_id = 0;
 
+	/* Pausing is not supported on IPA v2.6L */
+	if (ipa->version <= IPA_VERSION_2_6L)
+		return;
+
 	while (endpoint_id < ipa->endpoint_count) {
 		struct ipa_endpoint *endpoint = &ipa->endpoint[endpoint_id++];
 
@@ -601,6 +640,8 @@ int ipa_endpoint_modem_exception_reset_all(struct ipa *ipa)
 {
 	struct ipa_trans *trans;
 	u32 endpoint_id;
+	u32 value = 0;
+	u32 value_mask = ~0;
 	u32 count;
 
 	/* We need one command per modem TX endpoint, plus the commands
@@ -614,6 +655,14 @@ int ipa_endpoint_modem_exception_reset_all(struct ipa *ipa)
 		return -EBUSY;
 	}
 
+	/* On IPA v2.x, the endpoint status register's low-order bit forces
+	 * aggregation closed rather than enabling status.
+	 */
+	if (ipa->version <= IPA_VERSION_2_6L) {
+		value = 1;
+		value_mask = 1;
+	}
+
 	for_each_set_bit(endpoint_id, ipa->defined, ipa->endpoint_count) {
 		struct ipa_endpoint *endpoint;
 		const struct reg *reg;
@@ -627,11 +676,12 @@ int ipa_endpoint_modem_exception_reset_all(struct ipa *ipa)
 		reg = ipa_reg(ipa, ENDP_STATUS);
 		offset = reg_n_offset(reg, endpoint_id);
 
-		/* Value written is 0, and all bits are updated.  That
-		 * means status is disabled on the endpoint, and as a
-		 * result all other fields in the register are ignored.
+		/* Value written is 0 (force close on IPA v2.x), and all bits
+		 * are updated.  That means status is disabled on the endpoint,
+		 * and as a result all other fields in the register are ignored.
 		 */
-		ipa_cmd_register_write_add(trans, offset, 0, ~0, false);
+		ipa_cmd_register_write_add(trans, offset, value, value_mask,
+					   false);
 	}
 
 	ipa_cmd_pipeline_clear_add(trans);
@@ -917,7 +967,15 @@ static void ipa_endpoint_init_mode(struct ipa_endpoint *endpoint)
 		val = reg_encode(reg, ENDP_MODE, IPA_DMA);
 		val |= reg_encode(reg, DEST_PIPE_INDEX, dma_endpoint_id);
 	} else {
+		/* In BASIC mode DEST_PIPE_INDEX is the fallback destination
+		 * used when no filter or routing rule matches.  Stock routes
+		 * these to the AP LAN consumer (endpoint 2); see ipa2-lite's
+		 * REG_IPA_EP_MODE and downstream ipa2_cfg_ep_mode().
+		 */
+		u32 lan_rx_id = ipa->name_map[IPA_ENDPOINT_AP_LAN_RX]->endpoint_id;
+
 		val = reg_encode(reg, ENDP_MODE, IPA_BASIC);
+		val |= reg_encode(reg, DEST_PIPE_INDEX, lan_rx_id);
 	}
 	/* All other bits unspecified (and 0) */
 
@@ -1382,7 +1440,8 @@ static void ipa_endpoint_replenish_enable(struct ipa_endpoint *endpoint)
 	set_bit(IPA_REPLENISH_ENABLED, endpoint->replenish_flags);
 
 	/* Start replenishing if hardware currently has no buffers */
-	if (gsi_channel_trans_idle(&endpoint->ipa->dma_subsys, endpoint->channel_id))
+	if (gsi_channel_trans_idle(&endpoint->ipa->dma_subsys,
+				   endpoint->channel_id))
 		ipa_endpoint_replenish(endpoint);
 }
 
@@ -1448,8 +1507,21 @@ static bool ipa_endpoint_skb_build(struct ipa_endpoint *endpoint,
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
@@ -1469,7 +1541,7 @@ ipa_endpoint_status_skip(struct ipa_endpoint *endpoint, const void *data)
 	u32 endpoint_id;
 
 	opcode = ipa_status_extract(ipa, data, STATUS_OPCODE);
-	if (!ipa_status_format_packet(opcode))
+	if (!ipa_status_format_packet(ipa, opcode))
 		return true;
 
 	endpoint_id = ipa_status_extract(ipa, data, STATUS_DST_ENDPOINT);
@@ -1488,8 +1560,12 @@ ipa_endpoint_status_tag_valid(struct ipa_endpoint *endpoint, const void *data)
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
@@ -1500,6 +1576,35 @@ ipa_endpoint_status_tag_valid(struct ipa_endpoint *endpoint, const void *data)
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
@@ -1527,8 +1632,11 @@ ipa_endpoint_status_drop(struct ipa_endpoint *endpoint, const void *data)
 
 	/* Drop the packet if it fails to match a routing rule; otherwise no */
 	rule = ipa_status_extract(ipa, data, STATUS_ROUTER_RULE_INDEX);
+	if (rule == (ipa->version <= IPA_VERSION_2_6L ? 0xff :
+		     IPA_STATUS_RULE_MISS))
+		return true;
 
-	return rule == IPA_STATUS_RULE_MISS;
+	return false;
 }
 
 static void ipa_endpoint_status_parse(struct ipa_endpoint *endpoint,
@@ -1547,9 +1655,13 @@ static void ipa_endpoint_status_parse(struct ipa_endpoint *endpoint,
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
 
@@ -1572,6 +1684,16 @@ static void ipa_endpoint_status_parse(struct ipa_endpoint *endpoint,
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
@@ -1591,6 +1713,11 @@ static void ipa_endpoint_status_parse(struct ipa_endpoint *endpoint,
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
 
@@ -1646,8 +1773,15 @@ void ipa_endpoint_default_route_set(struct ipa *ipa, u32 endpoint_id)
 	val = reg_encode(reg, ROUTE_DEF_PIPE, endpoint_id);
 	val |= reg_bit(reg, ROUTE_DEF_HDR_TABLE);
 	/* ROUTE_DEF_HDR_OFST is 0 */
-	val |= reg_encode(reg, ROUTE_FRAG_DEF_PIPE, endpoint_id);
-	val |= reg_bit(reg, ROUTE_DEF_RETAIN_HDR);
+	if (ipa->version <= IPA_VERSION_2_6L) {
+		/* Stock v2.5/2.6L: fragments go to the AP's modem TX pipe
+		 * (4) and the default route does not retain the header.
+		 */
+		val |= reg_encode(reg, ROUTE_FRAG_DEF_PIPE, 4);
+	} else {
+		val |= reg_encode(reg, ROUTE_FRAG_DEF_PIPE, endpoint_id);
+		val |= reg_bit(reg, ROUTE_DEF_RETAIN_HDR);
+	}
 
 	iowrite32(val, ipa->reg_virt + reg_offset(reg));
 }
@@ -1762,9 +1896,13 @@ static void ipa_endpoint_reset(struct ipa_endpoint *endpoint)
 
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
@@ -1793,7 +1931,8 @@ static void ipa_endpoint_program(struct ipa_endpoint *endpoint)
 		(void)ipa_endpoint_program_suspend(endpoint, false);
 	}
 	ipa_endpoint_init_cfg(endpoint);
-	ipa_endpoint_init_nat(endpoint);
+	if (endpoint->ipa->version > IPA_VERSION_2_6L)
+		ipa_endpoint_init_nat(endpoint);
 	ipa_endpoint_init_hdr(endpoint);
 	ipa_endpoint_init_hdr_ext(endpoint);
 	ipa_endpoint_init_hdr_metadata_mask(endpoint);
@@ -1806,8 +1945,10 @@ static void ipa_endpoint_program(struct ipa_endpoint *endpoint)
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
 
@@ -2142,13 +2283,18 @@ int ipa_endpoint_init(struct ipa *ipa, u32 count,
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
@@ -2176,6 +2322,10 @@ int ipa_endpoint_init(struct ipa *ipa, u32 count,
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

