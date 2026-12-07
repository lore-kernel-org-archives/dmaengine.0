Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647608;
	b=2RcgJAjGg+p1CWeyZTywGfRb8Ur2Rk+fMG4FMNC2JP2s4btvi+Kr0icNRSK1wGTmat2l
	 ElealpSRPonKbDUYg/e1PI4w1RSJaZ4HoEcaBzkY1eJ+ZJ6L9Zamv2O9Eof7xQISV3lce
	 OyXs3RKDE0PHOuabkgqCcsOzm/lCPlyUW9N5nemVAl6EtibXaz8iKd2zsKsHWLdxjQKj3
	 /x/qMt9us5KkfG0FMz1grRqGVIpUankwkkG7XMY+BScEwIUCG8W3q/y/wra6TMB7XJQWp
	 WQKhSbADIZt9sQVvztFL5tbYMRqoRjygZhRqBJD5QjKX3Y2QgpFyMGBDzOoUfBU0Qpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647608;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xsNcwwJz1ayLWkeG9rjhM2Ss9wyAHwimXW0Eb3gFWJM=;
	b=nJN7YsfL0YqEoNxAKMuVitu8iHfj3G4dqvTdVebvo1lxGbgUc5RmXmF+uHXK4ez3cbfk
	 5xkMqREF2UQAPV5a7pCmetRt/10aQITGmg6s7+TVq2WHSVvMu7rvBWEiSvEQ1Ud3nDGCU
	 a8GOrCyJSmWN9x/GUv3trIzjZkoHYr6JmWtDHoj7ty51lu4tViVR7NQ0PKiVLI1chjkLj
	 o2/rjD36JrUix7ivYxYpTAEOSd6XRPvQWQ3tRIwRO0VIlZCU0zd1Fiq+SXdwPjvo4qSDp
	 YJgULUtF4e6Nc66sZ0uDmtAe95XWRU75LOIAv+P4WpHRD7AwFQRlLiyGdKsUllopNZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=qKUhAxdF;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=BwhPsx05;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7024D60A3811;
	Mon,  7 Dec 2026 12:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7024D60A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=qKUhAxdF;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=BwhPsx05
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647603; bh=xsNcwwJz1ayLWkeG9rjhM2S
	s9wyAHwimXW0Eb3gFWJM=; b=qKUhAxdFiwZ+LQ74MMuqM/0WIgTh8WGULOLJ7ZWUh2uNzJALw2
	K+jMUdw7RlCFcMdV34ZPky2cQxJ9mQRi0XCg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647603; bh=xsNcwwJz1ayLWkeG9rjhM2S
	s9wyAHwimXW0Eb3gFWJM=; b=BwhPsx05JDwBbW/CJNA6TZyuhUXpVrpPCGieq505VtIiRbTy+L
	XWjAIPNdbtUm7cWYU9+0NGufACw1GPYyV25C1T+h7Pz+y+7aX+zwikeiG6r8Ce2+B2Nl3y9ONVv
	MBLX+7eic1r8G+Bw1QPYuVtrulHwTpWvC9ScWQ0EQm2z1XU+wA/RwnitZvGyb4G6pc50yZc508k
	usu6wHkzw/iaTQuWC8d+ZeEifzUHO3lUQDn7Cyhu8DZr5Ro96kf6kaJ1Edtu7Mk5uK/N17jLzOG
	P2rVO0/KaEHHxUBP6H6HZ1PEPy1rUftdwQovNCJH95DwnjW47VaFHLcw0GnG2++yitA==;
Message-Instance: m=1; h=sha256:ylokr7tJubKhfrOqGrSsyD4vTX/Gf4yDLit6BmN9
	NWk=:oV6aisofScyuPpQbmy18W7f82HlxrLuFrR0zDkrAP/w=;
DKIM2-Signature: i=1; m=1; t=1796647603; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PHZsYWRpbWlyLmx5cGFrQGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5l
	bC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNv
	bm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5v
	cmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsr
	ZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZr
	b3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRkZXZAbHVubi5jaD4=,PHNldG90YXVAbWFpbmxp
	bmluZy5vcmc+,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwu
	b3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5r
	ZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2Vy
	Lmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:WyBrGZwy3g/qixTub0P/
	5IPY7dE8F95VTwCOS3Z3diSm55tkM8c1L951RML/B4LPikLPrYeBHVCss/Szixg9Bg==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAA4dLT8=|v2-rsa-20261206:rsa-sha256:gNYMgzd8cUKmoID3eZknM7jbl7Lk
	4VRK328hTKkEIhh+xtDiN2Sddi7SRWXBF2RteqNjCRjmRHUfQjDwCPjYyq55IOy3z/EBWs45
	mHdkVpUGDGRw6xNvi0k3HiLRMdtGpBU9GPWQRHwdKdgR8wYlCsi60t65/v3miqTnmrKNq0cK
	Y6bpEk69zkoDdbEilSChtF5y0iqveo8cUl/auikjDx/y7juSMYx1ZgTSlcgaoAUiUZxcGMk1
	/XfuBjWCG9g8s1EI1tXDboCdyKW038wanXKkAIa4TWGr2bfXF3VhcLD+PHVXko+y/TT6OrxZ
	PYfXDqgJbweJb10SaMMTE/cJ6w==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Mon, 07 Dec 2026 15:46:37 +0300
Subject: [PATCH 07/16] net: ipa: add support for IPA v2.x commands and
 table init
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
Message-Id: <20261207-qcom-ipa2-support-v1-7-b8c03d7f69d2@mainlining.org>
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
 Sireesh Kodali <sireeshkodali1@gmail.com>, 
 Vladimir Lypak <vladimir.lypak@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647593; l=53302;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=oV6aisofScyuPpQbmy18W7f82HlxrLuFrR0zDkrAP/w=;
 b=2zYVnNt/GKF9jd2x3koEht0QP1kNbFiN7K95l0b/NFOKGWnXNRTwgBusRRXkZrTXDQ+1pbWzC
 RrkcyxKP/S+BFn+fu9JsN7b+RH0J1JJ/Jrb7TYFK05deXRPbUghQgL8
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Co-developed-by: Vladimir Lypak <vladimir.lypak@gmail.com>
Signed-off-by: Vladimir Lypak <vladimir.lypak@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/ipa.h       |   2 +-
 drivers/net/ipa/ipa_cmd.c   | 175 ++++++--
 drivers/net/ipa/ipa_cmd.h   |  11 +
 drivers/net/ipa/ipa_table.c | 989 +++++++++++++++++++++++++++++++++++++++++---
 drivers/net/ipa/ipa_table.h |  21 +
 5 files changed, 1111 insertions(+), 87 deletions(-)

diff --git a/drivers/net/ipa/ipa.h b/drivers/net/ipa/ipa.h
index cd24ec63ca46..0bc78d08f5a1 100644
--- a/drivers/net/ipa/ipa.h
+++ b/drivers/net/ipa/ipa.h
@@ -81,7 +81,7 @@ struct ipa {
 	struct ipa_power *power;
 
 	dma_addr_t table_addr;
-	__le64 *table_virt;
+	void *table_virt;
 	/* Separate filter/route table content used on IPA v2.x */
 	dma_addr_t filter_table_addr;
 	void *filter_table_virt;
diff --git a/drivers/net/ipa/ipa_cmd.c b/drivers/net/ipa/ipa_cmd.c
index 920676953acf..43c63b173635 100644
--- a/drivers/net/ipa/ipa_cmd.c
+++ b/drivers/net/ipa/ipa_cmd.c
@@ -7,6 +7,7 @@
 #include <linux/bitfield.h>
 #include <linux/bits.h>
 #include <linux/device.h>
+#include <linux/iommu.h>
 #include <linux/dma-direction.h>
 #include <linux/types.h>
 
@@ -45,10 +46,16 @@ enum pipeline_clear_options {
 
 /* IPA_CMD_IP_V{4,6}_{FILTER,ROUTING}_INIT */
 
-struct ipa_cmd_hw_ip_fltrt_init {
-	__le64 hash_rules_addr;
-	__le64 flags;
-	__le64 nhash_rules_addr;
+union ipa_cmd_hw_ip_fltrt_init {
+	struct {
+		__le32 nhash_rules_addr;
+		__le32 flags;
+	} v2;
+	struct {
+		__le64 hash_rules_addr;
+		__le64 flags;
+		__le64 nhash_rules_addr;
+	} v3;
 };
 
 /* Field masks for ipa_cmd_hw_ip_fltrt_init structure fields */
@@ -56,19 +63,36 @@ struct ipa_cmd_hw_ip_fltrt_init {
 #define IP_FLTRT_FLAGS_HASH_ADDR_FMASK			GENMASK_ULL(27, 12)
 #define IP_FLTRT_FLAGS_NHASH_SIZE_FMASK			GENMASK_ULL(39, 28)
 #define IP_FLTRT_FLAGS_NHASH_ADDR_FMASK			GENMASK_ULL(55, 40)
+#define IP_V2_IPV4_FLTRT_FLAGS_SIZE_FMASK		GENMASK_ULL(11, 0)
+#define IP_V2_IPV4_FLTRT_FLAGS_ADDR_FMASK		GENMASK_ULL(27, 12)
+#define IP_V2_IPV6_FLTRT_FLAGS_SIZE_FMASK		GENMASK_ULL(15, 0)
+#define IP_V2_IPV6_FLTRT_FLAGS_ADDR_FMASK		GENMASK_ULL(31, 16)
 
 /* IPA_CMD_HDR_INIT_LOCAL */
 
-struct ipa_cmd_hw_hdr_init_local {
-	__le64 hdr_table_addr;
-	__le32 flags;
-	__le32 reserved;
+union ipa_cmd_hw_hdr_init_local {
+	struct {
+		__le32 hdr_table_addr;
+		__le32 flags;
+	} v2;
+	struct {
+		__le64 hdr_table_addr;
+		__le32 flags;
+		__le32 reserved;
+	} v3;
 };
 
 /* Field masks for ipa_cmd_hw_hdr_init_local structure fields */
 #define HDR_INIT_LOCAL_FLAGS_TABLE_SIZE_FMASK		GENMASK(11, 0)
 #define HDR_INIT_LOCAL_FLAGS_HDR_ADDR_FMASK		GENMASK(27, 12)
 
+/* IPA_CMD_HDR_INIT_SYSTEM (IPA v2.x only) */
+
+struct ipa_cmd_hw_hdr_init_system {
+	__le32 hdr_table_addr;
+	__le32 reserved;
+};
+
 /* IPA_CMD_REGISTER_WRITE */
 
 /* For IPA v4.0+, the pipeline clear options are encoded in the opcode */
@@ -109,14 +133,37 @@ struct ipa_cmd_ip_packet_init {
 #define DMA_SHARED_MEM_OPCODE_SKIP_CLEAR_FMASK		GENMASK(8, 8)
 #define DMA_SHARED_MEM_OPCODE_CLEAR_OPTION_FMASK	GENMASK(10, 9)
 
-struct ipa_cmd_hw_dma_mem_mem {
-	__le16 clear_after_read; /* 0 or DMA_SHARED_MEM_CLEAR_AFTER_READ */
-	__le16 size;
-	__le16 local_addr;
-	__le16 flags;
-	__le64 system_addr;
+union ipa_cmd_hw_dma_mem_mem {
+	struct {
+		__le16 reserved;
+		__le16 size;
+		__le32 system_addr;
+		__le16 local_addr;
+		__le16 flags; /* the least significant 14 bits are reserved */
+		__le32 padding;
+	} v2;
+	struct {
+		__le16 clear_after_read; /* 0 or DMA_SHARED_MEM_CLEAR_AFTER_READ */
+		__le16 size;
+		__le16 local_addr;
+		__le16 flags;
+		__le64 system_addr;
+	} v3;
 };
 
+#define CMD_FIELD(_version, _payload, _field)			\
+	(*(((_version) > IPA_VERSION_2_6L) ?			\
+	   &(_payload)->v3._field :				\
+	   &(_payload)->v2._field))
+
+#define SET_DMA_FIELD(_ver, _payload, _field, _value)		\
+	do {							\
+		if ((_ver) >= IPA_VERSION_3_0)			\
+			(_payload)->v3._field = cpu_to_le64(_value);	\
+		else						\
+			(_payload)->v2._field = cpu_to_le32(_value);	\
+	} while (0)
+
 /* Flag allowing atomic clear of target region after reading data (v4.0+)*/
 #define DMA_SHARED_MEM_CLEAR_AFTER_READ			GENMASK(15, 15)
 
@@ -132,15 +179,17 @@ struct ipa_cmd_ip_packet_tag_status {
 	__le64 tag;
 };
 
-#define IP_PACKET_TAG_STATUS_TAG_FMASK			GENMASK_ULL(63, 16)
+#define IPA_IP_PACKET_TAG_FMASK_V2			GENMASK_ULL(63, 32)
+#define IPA_IP_PACKET_TAG_FMASK_V3			GENMASK_ULL(63, 16)
 
 /* Immediate command payload */
 union ipa_cmd_payload {
-	struct ipa_cmd_hw_ip_fltrt_init table_init;
-	struct ipa_cmd_hw_hdr_init_local hdr_init_local;
+	union ipa_cmd_hw_ip_fltrt_init table_init;
+	union ipa_cmd_hw_hdr_init_local hdr_init_local;
+	struct ipa_cmd_hw_hdr_init_system hdr_init_system;
 	struct ipa_cmd_register_write register_write;
 	struct ipa_cmd_ip_packet_init ip_packet_init;
-	struct ipa_cmd_hw_dma_mem_mem dma_shared_mem;
+	union ipa_cmd_hw_dma_mem_mem dma_shared_mem;
 	struct ipa_cmd_ip_packet_tag_status ip_packet_tag_status;
 };
 
@@ -179,7 +228,7 @@ bool ipa_cmd_table_init_valid(struct ipa *ipa, const struct ipa_mem *mem,
 	u32 size;
 
 	size = route ? ipa->route_count : ipa->filter_count + 1;
-	size *= sizeof(__le64);
+	size *= IPA_TABLE_ENTRY_SIZE(ipa->version);
 
 	/* Size must fit in the immediate command field that holds it */
 	if (size > size_max) {
@@ -364,18 +413,28 @@ void ipa_cmd_table_init_add(struct ipa_trans *trans,
 			    dma_addr_t hash_addr)
 {
 	struct ipa *ipa = container_of(trans->dma_subsys, struct ipa, dma_subsys);
-	struct ipa_cmd_hw_ip_fltrt_init *payload;
+	enum ipa_version version = ipa->version;
+	union ipa_cmd_hw_ip_fltrt_init *payload;
 	union ipa_cmd_payload *cmd_payload;
 	dma_addr_t payload_addr;
 	u64 val;
 
 	/* Record the non-hash table offset and size */
 	offset += ipa->mem_offset;
-	val = u64_encode_bits(offset, IP_FLTRT_FLAGS_NHASH_ADDR_FMASK);
-	val |= u64_encode_bits(size, IP_FLTRT_FLAGS_NHASH_SIZE_FMASK);
+	if (version >= IPA_VERSION_3_0) {
+		val = u64_encode_bits(offset, IP_FLTRT_FLAGS_NHASH_ADDR_FMASK);
+		val |= u64_encode_bits(size, IP_FLTRT_FLAGS_NHASH_SIZE_FMASK);
+	} else if (opcode == IPA_CMD_IP_V4_FILTER_INIT ||
+		   opcode == IPA_CMD_IP_V4_ROUTING_INIT) {
+		val = u64_encode_bits(offset, IP_V2_IPV4_FLTRT_FLAGS_ADDR_FMASK);
+		val |= u64_encode_bits(size, IP_V2_IPV4_FLTRT_FLAGS_SIZE_FMASK);
+	} else { /* IPA v2.x IPv6 */
+		val = u64_encode_bits(offset, IP_V2_IPV6_FLTRT_FLAGS_ADDR_FMASK);
+		val |= u64_encode_bits(size, IP_V2_IPV6_FLTRT_FLAGS_SIZE_FMASK);
+	}
 
 	/* The hash table offset and address are zero if its size is 0 */
-	if (hash_size) {
+	if (hash_size && version >= IPA_VERSION_3_0) {
 		/* Record the hash table offset and size */
 		hash_offset += ipa->mem_offset;
 		val |= u64_encode_bits(hash_offset,
@@ -388,10 +447,10 @@ void ipa_cmd_table_init_add(struct ipa_trans *trans,
 	payload = &cmd_payload->table_init;
 
 	/* Fill in all offsets and sizes and the non-hash table address */
-	if (hash_size)
-		payload->hash_rules_addr = cpu_to_le64(hash_addr);
-	payload->flags = cpu_to_le64(val);
-	payload->nhash_rules_addr = cpu_to_le64(addr);
+	if (hash_size && version >= IPA_VERSION_3_0)
+		payload->v3.hash_rules_addr = cpu_to_le64(hash_addr);
+	SET_DMA_FIELD(version, payload, flags, val);
+	SET_DMA_FIELD(version, payload, nhash_rules_addr, addr);
 
 	ipa_trans_cmd_add(trans, payload, sizeof(*payload), payload_addr,
 			  opcode);
@@ -403,7 +462,7 @@ void ipa_cmd_hdr_init_local_add(struct ipa_trans *trans, u32 offset, u16 size,
 {
 	struct ipa *ipa = container_of(trans->dma_subsys, struct ipa, dma_subsys);
 	enum ipa_cmd_opcode opcode = IPA_CMD_HDR_INIT_LOCAL;
-	struct ipa_cmd_hw_hdr_init_local *payload;
+	union ipa_cmd_hw_hdr_init_local *payload;
 	union ipa_cmd_payload *cmd_payload;
 	dma_addr_t payload_addr;
 	u32 flags;
@@ -418,10 +477,32 @@ void ipa_cmd_hdr_init_local_add(struct ipa_trans *trans, u32 offset, u16 size,
 	cmd_payload = ipa_cmd_payload_alloc(ipa, &payload_addr);
 	payload = &cmd_payload->hdr_init_local;
 
-	payload->hdr_table_addr = cpu_to_le64(addr);
+	SET_DMA_FIELD(ipa->version, payload, hdr_table_addr, addr);
 	flags = u32_encode_bits(size, HDR_INIT_LOCAL_FLAGS_TABLE_SIZE_FMASK);
 	flags |= u32_encode_bits(offset, HDR_INIT_LOCAL_FLAGS_HDR_ADDR_FMASK);
-	payload->flags = cpu_to_le32(flags);
+	CMD_FIELD(ipa->version, payload, flags) = cpu_to_le32(flags);
+
+	ipa_trans_cmd_add(trans, payload, sizeof(*payload), payload_addr,
+			  opcode);
+}
+
+/* Tell the IPA where the system (DRAM) header table resides (IPA v2.x) */
+void ipa_cmd_hdr_init_system_add(struct ipa_trans *trans, dma_addr_t addr)
+{
+	struct ipa *ipa = container_of(trans->dma_subsys, struct ipa, dma_subsys);
+	enum ipa_cmd_opcode opcode = IPA_CMD_HDR_INIT_SYSTEM;
+	struct ipa_cmd_hw_hdr_init_system *payload;
+	union ipa_cmd_payload *cmd_payload;
+	dma_addr_t payload_addr;
+
+	if (ipa->version > IPA_VERSION_2_6L)
+		return;
+
+	cmd_payload = ipa_cmd_payload_alloc(ipa, &payload_addr);
+	payload = &cmd_payload->hdr_init_system;
+
+	payload->hdr_table_addr = cpu_to_le32(addr);
+	payload->reserved = 0;
 
 	ipa_trans_cmd_add(trans, payload, sizeof(*payload), payload_addr,
 			  opcode);
@@ -462,13 +543,16 @@ void ipa_cmd_register_write_add(struct ipa_trans *trans, u32 offset, u32 value,
 
 		/* Extract the top 4 bits and encode it into the flags field */
 		flags = u16_encode_bits(offset_high,
-				REGISTER_WRITE_FLAGS_OFFSET_HIGH_FMASK);
+					REGISTER_WRITE_FLAGS_OFFSET_HIGH_FMASK);
 		options = 0;	/* reserved */
 
 	} else {
 		flags = 0;	/* SKIP_CLEAR flag is always 0 */
-		options = u16_encode_bits(clear_option,
-					  REGISTER_WRITE_CLEAR_OPTIONS_FMASK);
+		if (ipa->version > IPA_VERSION_2_6L)
+			options = u16_encode_bits(clear_option,
+						  REGISTER_WRITE_CLEAR_OPTIONS_FMASK);
+		else
+			options = 0;
 	}
 
 	cmd_payload = ipa_cmd_payload_alloc(ipa, &payload_addr);
@@ -513,8 +597,9 @@ void ipa_cmd_dma_shared_mem_add(struct ipa_trans *trans, u32 offset, u16 size,
 				dma_addr_t addr, bool toward_ipa)
 {
 	struct ipa *ipa = container_of(trans->dma_subsys, struct ipa, dma_subsys);
+	enum ipa_version version = ipa->version;
 	enum ipa_cmd_opcode opcode = IPA_CMD_DMA_SHARED_MEM;
-	struct ipa_cmd_hw_dma_mem_mem *payload;
+	union ipa_cmd_hw_dma_mem_mem *payload;
 	union ipa_cmd_payload *cmd_payload;
 	dma_addr_t payload_addr;
 	u16 flags;
@@ -532,8 +617,8 @@ void ipa_cmd_dma_shared_mem_add(struct ipa_trans *trans, u32 offset, u16 size,
 	/* payload->clear_after_read was reserved prior to IPA v4.0.  It's
 	 * never needed for current code, so it's 0 regardless of version.
 	 */
-	payload->size = cpu_to_le16(size);
-	payload->local_addr = cpu_to_le16(offset);
+	CMD_FIELD(version, payload, size) = cpu_to_le16(size);
+	CMD_FIELD(version, payload, local_addr) = cpu_to_le16(offset);
 	/* payload->flags:
 	 *   direction:		0 = write to IPA, 1 read from IPA
 	 * Starting at v4.0 these are reserved; either way, all zero:
@@ -543,8 +628,9 @@ void ipa_cmd_dma_shared_mem_add(struct ipa_trans *trans, u32 offset, u16 size,
 	 * since both values are 0 we won't bother OR'ing them in.
 	 */
 	flags = toward_ipa ? 0 : DMA_SHARED_MEM_FLAGS_DIRECTION_FMASK;
-	payload->flags = cpu_to_le16(flags);
-	payload->system_addr = cpu_to_le64(addr);
+	CMD_FIELD(version, payload, flags) = cpu_to_le16(flags);
+
+	SET_DMA_FIELD(version, payload, system_addr, addr);
 
 	ipa_trans_cmd_add(trans, payload, sizeof(*payload), payload_addr,
 			  opcode);
@@ -561,7 +647,13 @@ static void ipa_cmd_ip_tag_status_add(struct ipa_trans *trans)
 	cmd_payload = ipa_cmd_payload_alloc(ipa, &payload_addr);
 	payload = &cmd_payload->ip_packet_tag_status;
 
-	payload->tag = le64_encode_bits(0, IP_PACKET_TAG_STATUS_TAG_FMASK);
+	/* The mask passed to le64_encode_bits() must be a compile-time
+	 * constant, so select it in each branch rather than in a variable.
+	 */
+	if (trans->dma_subsys->version <= IPA_VERSION_2_6L)
+		payload->tag = le64_encode_bits(0, IPA_IP_PACKET_TAG_FMASK_V2);
+	else
+		payload->tag = le64_encode_bits(0, IPA_IP_PACKET_TAG_FMASK_V3);
 
 	ipa_trans_cmd_add(trans, payload, sizeof(*payload), payload_addr,
 			  opcode);
@@ -616,7 +708,10 @@ u32 ipa_cmd_pipeline_clear_count(void)
 
 void ipa_cmd_pipeline_clear_wait(struct ipa *ipa)
 {
-	wait_for_completion(&ipa->completion);
+	unsigned long timeout = msecs_to_jiffies(1000);
+
+	if (!wait_for_completion_timeout(&ipa->completion, timeout))
+		dev_err(ipa->dev, "%s timed out\n", __func__);
 }
 
 /* Allocate a transaction for the command TX endpoint */
diff --git a/drivers/net/ipa/ipa_cmd.h b/drivers/net/ipa/ipa_cmd.h
index 39675129d003..42c27429a4e3 100644
--- a/drivers/net/ipa/ipa_cmd.h
+++ b/drivers/net/ipa/ipa_cmd.h
@@ -21,6 +21,7 @@ struct ipa_mem;
  * @IPA_CMD_IP_V4_ROUTING_INIT:	Initialize IPv4 routing table
  * @IPA_CMD_IP_V6_ROUTING_INIT:	Initialize IPv6 routing table
  * @IPA_CMD_HDR_INIT_LOCAL:	Initialize IPA-local header memory
+ * @IPA_CMD_HDR_INIT_SYSTEM:	Initialize IPA system (DRAM) header memory
  * @IPA_CMD_REGISTER_WRITE:	Register write performed by IPA
  * @IPA_CMD_IP_PACKET_INIT:	Set up next packet's destination endpoint
  * @IPA_CMD_DMA_SHARED_MEM:	DMA command performed by IPA
@@ -36,6 +37,7 @@ enum ipa_cmd_opcode {
 	IPA_CMD_IP_V4_ROUTING_INIT	= 0x7,
 	IPA_CMD_IP_V6_ROUTING_INIT	= 0x8,
 	IPA_CMD_HDR_INIT_LOCAL		= 0x9,
+	IPA_CMD_HDR_INIT_SYSTEM		= 0xa,
 	IPA_CMD_REGISTER_WRITE		= 0xc,
 	IPA_CMD_IP_PACKET_INIT		= 0x10,
 	IPA_CMD_DMA_SHARED_MEM		= 0x13,
@@ -98,6 +100,15 @@ void ipa_cmd_table_init_add(struct ipa_trans *trans, enum ipa_cmd_opcode opcode,
 void ipa_cmd_hdr_init_local_add(struct ipa_trans *trans, u32 offset, u16 size,
 				dma_addr_t addr);
 
+/**
+ * ipa_cmd_hdr_init_system_add() - Add a system header init command
+ * @trans:	GSI transaction
+ * @addr:	DMA address of the system (DRAM) header table
+ *
+ * Tell the IPA where its system header table resides (IPA v2.x).
+ */
+void ipa_cmd_hdr_init_system_add(struct ipa_trans *trans, dma_addr_t addr);
+
 /**
  * ipa_cmd_register_write_add() - Add a register write command to a transaction
  * @trans:	GSI transaction
diff --git a/drivers/net/ipa/ipa_table.c b/drivers/net/ipa/ipa_table.c
index 8b40210268fb..b2d17202f213 100644
--- a/drivers/net/ipa/ipa_table.c
+++ b/drivers/net/ipa/ipa_table.c
@@ -9,7 +9,10 @@
 #include <linux/device.h>
 #include <linux/dma-mapping.h>
 #include <linux/io.h>
+#include <linux/iommu.h>
+#include <linux/pm_runtime.h>
 #include <linux/types.h>
+#include <linux/unaligned.h>
 
 #include "ipa_dma.h"
 #include "ipa_trans.h"
@@ -17,10 +20,13 @@
 #include "ipa_cmd.h"
 #include "ipa_endpoint.h"
 #include "ipa_mem.h"
+#include "ipa_qmi_msg.h"
 #include "ipa_reg.h"
 #include "ipa_table.h"
 #include "ipa_version.h"
 
+static void ipa_ap_route_setup(struct ipa *ipa);
+
 /**
  * DOC: IPA Filter and Route Tables
  *
@@ -120,7 +126,8 @@
  * 32-bit all-zero rule list terminator.  The "zero rule" is simply an
  * all-zero rule followed by the list terminator.
  */
-#define IPA_ZERO_RULE_SIZE		(2 * sizeof(__le32))
+#define IPA_ZERO_RULE_SIZE(version)	\
+	(IPA_IS_64BIT(version) ? 2 * sizeof(__le32) : sizeof(__le32))
 
 /* Check things that can be validated at build time. */
 static void ipa_table_validate_build(void)
@@ -133,12 +140,6 @@ static void ipa_table_validate_build(void)
 	 * initialize tables.
 	 */
 	BUILD_BUG_ON(sizeof(dma_addr_t) > sizeof(__le64));
-
-	/* A "zero rule" is used to represent no filtering or no routing.
-	 * It is a 64-bit block of zeroed memory.  Code in ipa_table_init()
-	 * assumes that it can be written using a pointer to __le64.
-	 */
-	BUILD_BUG_ON(IPA_ZERO_RULE_SIZE != sizeof(__le64));
 }
 
 static const struct ipa_mem *
@@ -161,7 +162,7 @@ ipa_table_mem(struct ipa *ipa, bool filter, bool hashed, bool ipv6)
 /* Return true if hashed tables are supported */
 bool ipa_table_hash_support(struct ipa *ipa)
 {
-	return ipa->version != IPA_VERSION_4_2;
+	return ipa->version != IPA_VERSION_4_2 && ipa->version > IPA_VERSION_2_6L;
 }
 
 bool ipa_filtered_valid(struct ipa *ipa, u64 filtered)
@@ -194,12 +195,13 @@ static dma_addr_t ipa_table_addr(struct ipa *ipa, bool filter_mask, u16 count)
 	if (!count)
 		return 0;
 
-	WARN_ON(count > max_t(u32, ipa->filter_count, ipa->route_count));
+	/* filter_count excludes the filter map entry at the start */
+	WARN_ON(count > max_t(u32, ipa->filter_count + 1, ipa->route_count));
 
 	/* Skip over the zero rule and possibly the filter mask */
 	skip = filter_mask ? 1 : 2;
 
-	return ipa->table_addr + skip * sizeof(*ipa->table_virt);
+	return ipa->table_addr + skip * IPA_TABLE_ENTRY_SIZE(ipa->version);
 }
 
 static void ipa_table_reset_add(struct ipa_trans *trans, bool filter,
@@ -219,8 +221,8 @@ static void ipa_table_reset_add(struct ipa_trans *trans, bool filter,
 	if (filter)
 		first++;	/* skip over bitmap */
 
-	offset = mem->offset + first * sizeof(__le64);
-	size = count * sizeof(__le64);
+	offset = mem->offset + first * IPA_TABLE_ENTRY_SIZE(ipa->version);
+	size = count * IPA_TABLE_ENTRY_SIZE(ipa->version);
 	addr = ipa_table_addr(ipa, false, count);
 
 	ipa_cmd_dma_shared_mem_add(trans, offset, size, addr, true);
@@ -233,32 +235,48 @@ static void ipa_table_reset_add(struct ipa_trans *trans, bool filter,
 static int
 ipa_filter_reset_table(struct ipa *ipa, bool hashed, bool ipv6, bool modem)
 {
+	enum gsi_ee_id ee_id = modem ? GSI_EE_MODEM : GSI_EE_AP;
+	u32 channel_id = ipa->name_map[IPA_ENDPOINT_AP_COMMAND_TX]->channel_id;
+	u32 tre_max = min_t(u32,
+			    ipa->dma_subsys.channel[channel_id].trans_tre_max,
+			    IPA_COMMAND_TRANS_TRE_MAX);
+	struct ipa_trans *trans = NULL;
 	u64 ep_mask = ipa->filtered;
-	struct ipa_trans *trans;
-	enum gsi_ee_id ee_id;
-
-	trans = ipa_cmd_trans_alloc(ipa, hweight64(ep_mask));
-	if (!trans) {
-		dev_err(ipa->dev, "no transaction for %s filter reset\n",
-			modem ? "modem" : "AP");
-		return -EBUSY;
-	}
+	u32 used = 0;
 
-	ee_id = modem ? GSI_EE_MODEM : GSI_EE_AP;
+	/* A transaction can hold at most trans_tre_max commands, which can
+	 * be fewer than the number of filtered endpoints, so reset the
+	 * table in batches of that size.
+	 */
 	while (ep_mask) {
 		u32 endpoint_id = __ffs(ep_mask);
-		struct ipa_endpoint *endpoint;
 
 		ep_mask ^= BIT(endpoint_id);
 
-		endpoint = &ipa->endpoint[endpoint_id];
-		if (endpoint->ee_id != ee_id)
+		if (ipa->endpoint[endpoint_id].ee_id != ee_id)
 			continue;
 
+		if (!trans) {
+			trans = ipa_cmd_trans_alloc(ipa, tre_max);
+			if (!trans) {
+				dev_err(ipa->dev,
+					"no transaction for %s filter reset\n",
+					modem ? "modem" : "AP");
+				return -EBUSY;
+			}
+			used = 0;
+		}
+
 		ipa_table_reset_add(trans, true, hashed, ipv6, endpoint_id, 1);
+
+		if (++used == tre_max) {
+			ipa_trans_commit_wait(trans);
+			trans = NULL;
+		}
 	}
 
-	ipa_trans_commit_wait(trans);
+	if (trans)
+		ipa_trans_commit_wait(trans);
 
 	return 0;
 }
@@ -422,13 +440,20 @@ static void ipa_table_init_add(struct ipa_trans *trans, bool filter, bool ipv6)
 		/* The size of a route table region determines the number
 		 * of entries it has.
 		 */
-		count = mem->size / sizeof(__le64);
-		hash_count = hash_mem ? hash_mem->size / sizeof(__le64) : 0;
+		count = mem->size / IPA_TABLE_ENTRY_SIZE(ipa->version);
+		hash_count = hash_mem ? hash_mem->size / IPA_TABLE_ENTRY_SIZE(ipa->version) : 0;
 	}
-	size = count * sizeof(__le64);
-	hash_size = hash_count * sizeof(__le64);
+	size = count * IPA_TABLE_ENTRY_SIZE(ipa->version);
+	hash_size = hash_count * IPA_TABLE_ENTRY_SIZE(ipa->version);
 
 	addr = ipa_table_addr(ipa, filter, count);
+	if (filter && ipa->filter_table_virt) {
+		addr = ipa->filter_table_addr;
+		if (ipv6 && ipa->filter_table_virt_v6)
+			addr = ipa->filter_table_addr_v6;
+	}
+	if (!filter && ipa->route_table_virt)
+		addr = ipa->route_table_addr;
 	hash_addr = ipa_table_addr(ipa, filter, hash_count);
 
 	ipa_cmd_table_init_add(trans, opcode, size, mem->offset, addr,
@@ -439,16 +464,18 @@ static void ipa_table_init_add(struct ipa_trans *trans, bool filter, bool ipv6)
 	/* Zero the unused space in the filter table */
 	zero_offset = mem->offset + size;
 	zero_size = mem->size - size;
-	ipa_cmd_dma_shared_mem_add(trans, zero_offset, zero_size,
-				   ipa->zero_addr, true);
+	if (zero_size)
+		ipa_cmd_dma_shared_mem_add(trans, zero_offset, zero_size,
+					   ipa->zero_addr, true);
 	if (!hash_size)
 		return;
 
 	/* Zero the unused space in the hashed filter table */
 	zero_offset = hash_offset + hash_size;
 	zero_size = hash_mem->size - hash_size;
-	ipa_cmd_dma_shared_mem_add(trans, zero_offset, zero_size,
-				   ipa->zero_addr, true);
+	if (zero_size)
+		ipa_cmd_dma_shared_mem_add(trans, zero_offset, zero_size,
+					   ipa->zero_addr, true);
 }
 
 int ipa_table_setup(struct ipa *ipa)
@@ -481,6 +508,9 @@ int ipa_table_setup(struct ipa *ipa)
 
 	ipa_trans_commit_wait(trans);
 
+	if (ipa->version <= IPA_VERSION_2_6L)
+		ipa_ap_route_setup(ipa);
+
 	return 0;
 }
 
@@ -627,7 +657,7 @@ bool ipa_table_mem_valid(struct ipa *ipa, bool filter)
 		return false;
 
 	/* Compute and record the number of entries for each table type */
-	count = mem_ipv4->size / sizeof(__le64);
+	count = mem_ipv4->size / IPA_TABLE_ENTRY_SIZE(ipa->version);
 	if (count < 2)
 		return false;
 	if (filter)
@@ -712,14 +742,663 @@ bool ipa_table_mem_valid(struct ipa *ipa, bool filter)
  *	  ---- zero rule address | /
  *	     +-------------------+
  */
+
+/* Write a value to the next entry in a table, and return the advanced
+ * pointer.  Table entries are 64 bits wide on IPA v3.0+ and 32 bits wide
+ * on IPA v2.x.
+ */
+static void *ipa_table_write(enum ipa_version version, void *virt, u64 value)
+{
+	if (IPA_IS_64BIT(version)) {
+		__le64 *ptr = virt;
+
+		*ptr = cpu_to_le64(value);
+	} else {
+		__le32 *ptr = virt;
+
+		*ptr = cpu_to_le32(value);
+	}
+
+	return virt + IPA_TABLE_ENTRY_SIZE(version);
+}
+
+#define IPA_AP_RULE_SIZE		(sizeof(__le32) * 5)
+#define IPA_AP_FILTER_RULE_SIZE		20
+#define IPA_V2_ENDP_INIT_ROUTE_OFFSET	0x370
+
+/* Install the match-all route used by the AP->modem TX endpoint.
+ *
+ * The route table is split between the modem (low entries) and the AP
+ * (high entries); the split point is ipa->modem_route_count.  The
+ * hardware hashes a packet into the AP's contiguous range, so every
+ * entry in that range must refer to a rule (a single entry is not
+ * enough), and the endpoint must be told where the range starts.
+ */
+static void ipa_ap_route_setup(struct ipa *ipa)
+{
+	const struct ipa_mem *mem;
+
+	if (ipa->version > IPA_VERSION_2_6L)
+		return;
+	struct ipa_trans *trans;
+	u32 endpoint_id;
+	u32 first;
+	u32 count;
+	u32 offset;
+	u32 i;
+
+	if (!ipa->route_table_virt || !ipa->ap_route_rule_virt)
+		return;
+
+	first = ipa->modem_route_count;
+	count = ipa->route_count - first;
+	if (!count)
+		return;
+
+	for (i = 0; i < count; i++)
+		((__le32 *)ipa->route_table_virt)[first + i] =
+			cpu_to_le32((u32)ipa->ap_route_rule_addr);
+
+	trans = ipa_cmd_trans_alloc(ipa, 2);
+	if (!trans) {
+		dev_err(ipa->dev, "no transaction for AP route table\n");
+		return;
+	}
+
+	mem = ipa_mem_find(ipa, IPA_MEM_V4_ROUTE);
+	ipa_cmd_table_init_add(trans, IPA_CMD_IP_V4_ROUTING_INIT,
+			       mem->size, mem->offset,
+			       ipa->route_table_addr, 0, 0, 0);
+
+	mem = ipa_mem_find(ipa, IPA_MEM_V6_ROUTE);
+	ipa_cmd_table_init_add(trans, IPA_CMD_IP_V6_ROUTING_INIT,
+			       mem->size, mem->offset,
+			       ipa->route_table_addr, 0, 0, 0);
+
+	ipa_trans_commit_wait(trans);
+
+	endpoint_id = ipa->name_map[IPA_ENDPOINT_AP_MODEM_TX]->endpoint_id;
+	offset = IPA_V2_ENDP_INIT_ROUTE_OFFSET + endpoint_id * sizeof(u32);
+	iowrite32(first, (u8 *)ipa->reg_virt + offset);
+}
+
+/* === Legacy IPA v2.x filter rule installation ===
+ *
+ * A filter rule in IPA v2.x hardware is a 32-bit header followed by the
+ * enabled equations, each padded to a 32-bit boundary.  The header holds
+ * the equation bitmap (bits 0..15), the action (bits 16..20), and the
+ * routing table index (bits 21..25).  Rules in a set are concatenated and
+ * the set ends with a zero word.
+ *
+ * A route rule uses the same equation format; its header instead holds
+ * the destination pipe (bits 16..20) and a "system memory" bit (21).
+ */
+#define IPA_V2_FLT_RULE_MAX_SIZE	256
+#define IPA_V2_ROUTE_RULE_SIZE		32
+
+static u8 *ipa_rule_pad(u8 *ptr)
+{
+	return (u8 *)ALIGN((unsigned long)ptr, sizeof(u32));
+}
+
+static u8 *ipa_flt_eq_meq32(u8 *ptr,
+			    const struct ipa_ipfltr_mask_eq_32 *eq)
+{
+	*ptr++ = eq->offset;
+	put_unaligned_le32(eq->mask, ptr);
+	ptr += sizeof(u32);
+	put_unaligned_le32(eq->value, ptr);
+	ptr += sizeof(u32);
+
+	return ipa_rule_pad(ptr);
+}
+
+/* Write the body of a filter rule, in the order the hardware expects */
+static u8 *ipa_flt_rule_write(u8 *buf, const struct ipa_filter_spec *spec,
+			      bool retain_hdr)
+{
+	const struct ipa_filter_rule *rule = &spec->filter_rule;
+	u8 *ptr = buf;
+	u32 hdr;
+	u32 count;
+	u32 i;
+
+	hdr = rule->rule_eq_bitmap;
+	hdr |= (spec->filter_action & 0x1f) << 16;
+	hdr |= (spec->route_table_index & 0x1f) << 21;
+	if (retain_hdr)
+		hdr |= BIT(26);
+	put_unaligned_le32(hdr, ptr);
+	ptr += sizeof(u32);
+
+	if (rule->tos_eq_present) {
+		*ptr++ = rule->tos_eq;
+		ptr = ipa_rule_pad(ptr);
+	}
+	if (rule->protocol_eq_present) {
+		*ptr++ = rule->protocol_eq;
+		ptr = ipa_rule_pad(ptr);
+	}
+	count = min_t(u32, rule->num_offset_meq_32, 2);
+	for (i = 0; i < count; i++)
+		ptr = ipa_flt_eq_meq32(ptr, &rule->offset_meq_32[i]);
+
+	count = min_t(u32, rule->num_ihl_offset_range_16, 2);
+	for (i = 0; i < count; i++) {
+		const struct ipa_ipfltr_range_eq_16 *eq;
+
+		eq = &rule->ihl_offset_range_16[i];
+		*ptr++ = eq->offset;
+		put_unaligned_le16(eq->range_high, ptr);
+		ptr += sizeof(u16);
+		put_unaligned_le16(eq->range_low, ptr);
+		ptr += sizeof(u16);
+		ptr = ipa_rule_pad(ptr);
+	}
+	if (rule->ihl_offset_eq_16_present) {
+		*ptr++ = rule->ihl_offset_eq_16.offset;
+		put_unaligned_le16(rule->ihl_offset_eq_16.value, ptr);
+		ptr += sizeof(u16);
+		ptr = ipa_rule_pad(ptr);
+	}
+	if (rule->ihl_offset_eq_32_present) {
+		*ptr++ = rule->ihl_offset_eq_32.offset;
+		put_unaligned_le32(rule->ihl_offset_eq_32.value, ptr);
+		ptr += sizeof(u32);
+		ptr = ipa_rule_pad(ptr);
+	}
+	if (rule->num_ihl_offset_meq_32)
+		ptr = ipa_flt_eq_meq32(ptr, &rule->ihl_offset_meq_32[0]);
+
+	count = min_t(u32, rule->num_offset_meq_128, 2);
+	for (i = 0; i < count; i++) {
+		const struct ipa_ipfltr_mask_eq_128 *eq;
+
+		eq = &rule->offset_meq_128[i];
+		*ptr++ = eq->offset;
+		memcpy(ptr, eq->mask, sizeof(eq->mask));
+		ptr += sizeof(eq->mask);
+		memcpy(ptr, eq->value, sizeof(eq->value));
+		ptr += sizeof(eq->value);
+		ptr = ipa_rule_pad(ptr);
+	}
+	if (rule->tc_eq_present) {
+		*ptr++ = rule->tc_eq;
+		ptr = ipa_rule_pad(ptr);
+	}
+	if (rule->flow_eq_present) {
+		put_unaligned_le32(rule->flow_eq, ptr);
+		ptr += sizeof(u32);
+		ptr = ipa_rule_pad(ptr);
+	}
+	if (rule->num_ihl_offset_meq_32 > 1)
+		ptr = ipa_flt_eq_meq32(ptr, &rule->ihl_offset_meq_32[1]);
+	if (rule->metadata_meq32_present)
+		ptr = ipa_flt_eq_meq32(ptr, &rule->metadata_meq32);
+	if (rule->ipv4_frag_eq_present)
+		ptr = ipa_rule_pad(ptr);
+
+	return ptr;
+}
+
+/* Match-all rule: a masked comparison with a zero mask matches anything */
+static u8 *ipa_flt_rule_write_match_all(u8 *buf, u32 rt_index)
+{
+	u8 *ptr = buf;
+	u32 hdr;
+
+	hdr = 4;			/* one offset_meq_32 equation */
+	hdr |= (rt_index & 0x1f) << 21;
+	put_unaligned_le32(hdr, ptr);
+	ptr += sizeof(u32);
+
+	*ptr++ = 16;			/* offset (zero mask matches any) */
+	ptr = ipa_rule_pad(ptr);
+	put_unaligned_le32(0, ptr);	/* mask */
+	ptr += sizeof(u32);
+	put_unaligned_le32(0, ptr);	/* value */
+	ptr += sizeof(u32);
+
+	return ptr;
+}
+
+static u8 *ipa_rt_rule_write_match_all(u8 *buf, u32 pipe, bool proc_ctx)
+{
+	u8 *ptr = buf;
+	u32 hdr;
+
+	hdr = 4;			/* one offset_meq_32 equation */
+	hdr |= (pipe & 0x1f) << 16;
+	hdr |= BIT(21);			/* header/proc-ctx table in system memory */
+	if (proc_ctx)
+		hdr |= BIT(31);		/* use a header processing context */
+	put_unaligned_le32(hdr, ptr);
+	ptr += sizeof(u32);
+
+	*ptr++ = 16;
+	ptr = ipa_rule_pad(ptr);
+	put_unaligned_le32(0, ptr);
+	ptr += sizeof(u32);
+	put_unaligned_le32(0, ptr);
+	ptr += sizeof(u32);
+
+	return ptr;
+}
+
+/* Return the filter table slot used for a filtering endpoint */
+static u32 ipa_filter_slot(struct ipa *ipa, u32 endpoint_id)
+{
+	u64 below;
+
+	below = ipa->filtered & (BIT_ULL(endpoint_id) - 1);
+
+	return 1 + hweight64(below);
+}
+
+/* Build the system QMAP header table and its processing context.
+ *
+ * The WAN route toward the AP uses a header handle: a 4-byte QMAP header
+ * template with the mux id, inserted through a processing context.  IPA
+ * v2.5 keeps both tables in DRAM, so the header table is armed with
+ * IPA_CMD_HDR_INIT_SYSTEM and the processing context base is written to
+ * the system proc-ctx register.
+ */
+#define IPA_SYS_PKT_PROC_CNTXT_BASE	0x5d8
+#define IPA_QMAP_HDR_LEN		4
+#define IPA_PROC_CTX_ALIGN		32
+
+static int ipa_hdr_proc_ctx_setup(struct ipa *ipa, struct ipa_trans *trans)
+{
+	u8 *hdr;
+	u32 *ctx;
+
+	if (ipa->hdr_table_virt)
+		return 0;
+
+	ipa->hdr_table_virt = dma_alloc_coherent(ipa->dev, PAGE_SIZE,
+						 &ipa->hdr_table_addr,
+						 GFP_KERNEL);
+	if (!ipa->hdr_table_virt)
+		return -ENOMEM;
+	ipa->hdr_table_size = PAGE_SIZE;
+	memset(ipa->hdr_table_virt, 0, ipa->hdr_table_size);
+
+	/* QMAP header template: flags, mux_id, pkt_len (filled by IPA) */
+	hdr = ipa->hdr_table_virt;
+	hdr[1] = 1;	/* QMAP mux id */
+
+	ipa->proc_ctx_virt = dma_alloc_coherent(ipa->dev, PAGE_SIZE,
+						&ipa->proc_ctx_addr,
+						GFP_KERNEL);
+	if (!ipa->proc_ctx_virt) {
+		dma_free_coherent(ipa->dev, ipa->hdr_table_size,
+				  ipa->hdr_table_virt, ipa->hdr_table_addr);
+		ipa->hdr_table_virt = NULL;
+		return -ENOMEM;
+	}
+	ipa->proc_ctx_size = PAGE_SIZE;
+	memset(ipa->proc_ctx_virt, 0, ipa->proc_ctx_size);
+
+	ctx = ipa->proc_ctx_virt;
+	ctx[0] = 1 | (1 << 8) | (IPA_QMAP_HDR_LEN << 16);	/* HDR_ADD */
+	ctx[1] = (u32)ipa->hdr_table_addr;
+	ctx[2] = 0;						/* END */
+
+	ipa_cmd_hdr_init_system_add(trans, ipa->hdr_table_addr);
+	ipa_cmd_register_write_add(trans, IPA_SYS_PKT_PROC_CNTXT_BASE,
+				   (u32)ipa->proc_ctx_addr,
+				   ~(IPA_PROC_CTX_ALIGN - 1), false);
+
+	return 0;
+}
+
+/* Install the filter rules sent by the modem for the AP's uplink pipe,
+ * and a match-all rule on the modem's TX pipe so downlink traffic is
+ * delivered to the AP.  Route table entry 1 is pointed at a pipe-5 rule;
+ * the modem's other route entries are left untouched.
+ */
+
+int ipa_table_install_filter_rules(struct ipa *ipa,
+				   const struct ipa_install_fltr_rule_req *req)
+{
+	const struct ipa_filter_spec *spec;
+	const struct ipa_mem *mem;
+	struct ipa_endpoint *ul_endpoint;
+	struct ipa_endpoint *dl_endpoint;
+	struct ipa_trans *trans;
+	dma_addr_t pipe5_addr;
+	void *pipe5_base;
+	void *old_virt[2] = { };
+	dma_addr_t old_addr[2] = { };
+	u32 old_size[2] = { };
+	void *dl_old_virt = NULL;
+	dma_addr_t dl_old_addr = 0;
+	u32 dl_old_size = 0;
+	u32 count[2] = { };
+	bool any_mux = false;
+	u32 ul_slot;
+	u32 dl_slot;
+	u32 wan_rt;
+	u32 nspecs;
+	u64 rt_mask;
+	u32 i;
+	u32 j;
+	int ret;
+
+	if (!req || !req->filter_spec_list_valid || !req->filter_spec_list_len)
+		return 0;
+
+	if (ipa->version > IPA_VERSION_2_6L ||
+	    !ipa->filter_table_virt || !ipa->filter_table_virt_v6 ||
+	    !ipa->route_table_virt)
+		return -EOPNOTSUPP;
+	if (!ipa->name_map[IPA_ENDPOINT_AP_COMMAND_TX])
+		return -ENODEV;
+
+	ret = pm_runtime_get_sync(ipa->dev);
+	if (ret < 0) {
+		pm_runtime_put_noidle(ipa->dev);
+		return ret;
+	}
+
+	ul_endpoint = ipa->name_map[IPA_ENDPOINT_AP_MODEM_TX];
+	dl_endpoint = ipa->name_map[IPA_ENDPOINT_MODEM_LAN_TX];
+	if (!ul_endpoint || !dl_endpoint) {
+		ret = -ENODEV;
+		goto out_power_put;
+	}
+	ul_slot = ipa_filter_slot(ipa, ul_endpoint->endpoint_id);
+	wan_rt = 8;
+
+	dl_slot = ipa_filter_slot(ipa, dl_endpoint->endpoint_id);
+	if (ul_slot >= 1 + ipa->filter_count ||
+	    dl_slot >= 1 + ipa->filter_count) {
+		ret = -EINVAL;
+		goto out_power_put;
+	}
+
+	nspecs = min_t(u32, req->filter_spec_list_len, IPA_QMI_MAX_FILTERS);
+	for (i = 0; i < nspecs; i++) {
+		if (req->filter_spec_list[i].is_mux_id_valid) {
+			any_mux = true;
+			break;
+		}
+	}
+
+	/* Decode and select the specs to install.  A v2.x modem normally
+	 * leaves mux_id invalid, in which case the whole request belongs
+	 * to the bearer that triggered it and every spec applies.
+	 */
+	for (i = 0; i < nspecs; i++) {
+		u32 ip_type;
+
+		spec = &req->filter_spec_list[i];
+
+		if (any_mux && (!spec->is_mux_id_valid || spec->mux_id != 1))
+			continue;
+		if (!spec->is_routing_table_index_valid ||
+		    spec->route_table_index >= ipa->modem_route_count) {
+			dev_warn(ipa->dev, "spec %u has no valid route table\n",
+				 spec->filter_spec_identifier);
+			continue;
+		}
+		ip_type = spec->ip_type;
+		if (ip_type == IPA_QMI_IP_TYPE_V4)
+			count[0]++;
+		else if (ip_type == IPA_QMI_IP_TYPE_V6)
+			count[1]++;
+	}
+
+	if (!count[0] && !count[1]) {
+		dev_warn(ipa->dev, "no installable filter rules\n");
+		ret = 0;
+		goto out_power_put;
+	}
+
+	/* Allocate replacement rule sets before publishing their addresses */
+	for (i = 0; i < 2; i++) {
+		old_virt[i] = ipa->modem_flt_rule_virt[i];
+		old_addr[i] = ipa->modem_flt_rule_addr[i];
+		old_size[i] = ipa->modem_flt_rule_size[i];
+	}
+	for (i = 0; i < 2; i++) {
+		size_t size;
+
+		if (!count[i])
+			continue;
+		size = (count[i] + 1) * IPA_V2_FLT_RULE_MAX_SIZE +
+		       sizeof(u32);
+		ipa->modem_flt_rule_virt[i] =
+			dma_alloc_coherent(ipa->dev, size,
+					   &ipa->modem_flt_rule_addr[i],
+					   GFP_KERNEL);
+		if (!ipa->modem_flt_rule_virt[i]) {
+			ipa->modem_flt_rule_virt[i] = old_virt[i];
+			ipa->modem_flt_rule_addr[i] = old_addr[i];
+			ipa->modem_flt_rule_size[i] = old_size[i];
+			goto err_free;
+		}
+		ipa->modem_flt_rule_size[i] = size;
+		memset(ipa->modem_flt_rule_virt[i], 0, size);
+	}
+
+	dl_old_virt = ipa->dl_flt_rule_virt;
+	dl_old_addr = ipa->dl_flt_rule_addr;
+	dl_old_size = ipa->dl_flt_rule_size;
+	ipa->dl_flt_rule_virt = dma_alloc_coherent(ipa->dev,
+						   IPA_V2_FLT_RULE_MAX_SIZE,
+						   &ipa->dl_flt_rule_addr,
+						   GFP_KERNEL);
+	if (!ipa->dl_flt_rule_virt) {
+		ipa->dl_flt_rule_virt = dl_old_virt;
+		ipa->dl_flt_rule_addr = dl_old_addr;
+		ipa->dl_flt_rule_size = dl_old_size;
+		goto err_free;
+	}
+	ipa->dl_flt_rule_size = IPA_V2_FLT_RULE_MAX_SIZE;
+	memset(ipa->dl_flt_rule_virt, 0, ipa->dl_flt_rule_size);
+
+	if (!ipa->pipe_5_route_rule_virt) {
+		u8 *ptr;
+
+		pipe5_base = dma_alloc_coherent(ipa->dev,
+						IPA_V2_ROUTE_RULE_SIZE,
+						&pipe5_addr, GFP_KERNEL);
+		if (!pipe5_base)
+			goto err_free;
+		memset(pipe5_base, 0, IPA_V2_ROUTE_RULE_SIZE);
+		ptr = ipa_rt_rule_write_match_all(pipe5_base, 5, true);
+		put_unaligned_le32(0, ptr);
+		ipa->pipe_5_route_rule_virt = pipe5_base;
+		ipa->pipe_5_route_rule_addr = pipe5_addr;
+	}
+
+	/* Uplink rule sets: the modem's rules plus a catch-all that keeps
+	 * normal traffic on its original route table (entry 2).
+	 */
+	for (i = 0; i < 2; i++) {
+		u8 *ptr;
+
+		if (!count[i])
+			continue;
+		ptr = ipa->modem_flt_rule_virt[i];
+		for (j = 0; j < nspecs; j++) {
+			spec = &req->filter_spec_list[j];
+			if (any_mux &&
+			    (!spec->is_mux_id_valid || spec->mux_id != 1))
+				continue;
+			if (!spec->is_routing_table_index_valid ||
+			    spec->route_table_index >= ipa->modem_route_count)
+				continue;
+			if (spec->ip_type != (i ? IPA_QMI_IP_TYPE_V6
+						: IPA_QMI_IP_TYPE_V4))
+				continue;
+			ptr = ipa_flt_rule_write(ptr, spec, true);
+		}
+		ptr = ipa_flt_rule_write_match_all(ptr, 2);
+		put_unaligned_le32(0, ptr);
+	}
+
+	/* Downlink rule set for the modem TX pipe: everything to the AP.
+	 * The route table is in the AP-owned range (stock uses table 8,
+	 * ipa_dflt_wan_rt), not the modem-owned entries 0..6.
+	 */
+	{
+		u8 *ptr = ipa->dl_flt_rule_virt;
+
+		ptr = ipa_flt_rule_write_match_all(ptr, wan_rt);
+		put_unaligned_le32(0, ptr);
+	}
+
+	trans = ipa_cmd_trans_alloc(ipa, 8);
+	if (!trans) {
+		dev_err(ipa->dev, "no transaction for filter table update\n");
+		ret = -EBUSY;
+		goto err_free;
+	}
+
+	ret = ipa_hdr_proc_ctx_setup(ipa, trans);
+	if (ret) {
+		ipa_trans_free(trans);
+		goto err_free;
+	}
+
+	mem = ipa_mem_find(ipa, IPA_MEM_V4_FILTER);
+	if (count[0]) {
+		((__le32 *)ipa->filter_table_virt)[ul_slot] =
+			cpu_to_le32((u32)ipa->modem_flt_rule_addr[0]);
+		ipa_cmd_dma_shared_mem_add(trans,
+					   mem->offset + ul_slot * sizeof(u32), sizeof(u32),
+					   ipa->filter_table_addr + ul_slot * sizeof(u32), true);
+	}
+	if (count[1]) {
+		((__le32 *)ipa->filter_table_virt_v6)[ul_slot] =
+			cpu_to_le32((u32)ipa->modem_flt_rule_addr[1]);
+		mem = ipa_mem_find(ipa, IPA_MEM_V6_FILTER);
+		ipa_cmd_dma_shared_mem_add(trans,
+					   mem->offset + ul_slot * sizeof(u32), sizeof(u32),
+					   ipa->filter_table_addr_v6 + ul_slot * sizeof(u32), true);
+	}
+
+	mem = ipa_mem_find(ipa, IPA_MEM_V4_FILTER);
+	((__le32 *)ipa->filter_table_virt)[dl_slot] =
+		cpu_to_le32((u32)ipa->dl_flt_rule_addr);
+	ipa_cmd_dma_shared_mem_add(trans,
+				   mem->offset + dl_slot * sizeof(u32), sizeof(u32),
+				   ipa->filter_table_addr + dl_slot * sizeof(u32), true);
+
+	mem = ipa_mem_find(ipa, IPA_MEM_V6_FILTER);
+	((__le32 *)ipa->filter_table_virt_v6)[dl_slot] =
+		cpu_to_le32((u32)ipa->dl_flt_rule_addr);
+	ipa_cmd_dma_shared_mem_add(trans,
+				   mem->offset + dl_slot * sizeof(u32), sizeof(u32),
+				   ipa->filter_table_addr_v6 + dl_slot * sizeof(u32), true);
+
+	ipa_trans_commit_wait(trans);
+
+	/* Point the selected modem route entries at the pipe-5 rule.
+	 * The other modem entries keep whatever the modem installed.
+	 */
+	rt_mask = BIT(wan_rt);
+	while (rt_mask) {
+		u32 batch[4];
+		u32 n = 0;
+		u32 rt;
+
+		while (rt_mask && n < ARRAY_SIZE(batch)) {
+			rt = __ffs(rt_mask);
+			rt_mask &= ~BIT(rt);
+			batch[n++] = rt;
+		}
+		trans = ipa_cmd_trans_alloc(ipa, 2 * n);
+		if (!trans) {
+			dev_err(ipa->dev,
+				"no transaction for route table update\n");
+			ret = -EBUSY;
+			goto out_power_put;
+		}
+		for (i = 0; i < n; i++) {
+			rt = batch[i];
+			((__le32 *)ipa->route_table_virt)[rt] =
+				cpu_to_le32((u32)ipa->pipe_5_route_rule_addr);
+			mem = ipa_mem_find(ipa, IPA_MEM_V4_ROUTE);
+			ipa_cmd_dma_shared_mem_add(trans,
+						   mem->offset + rt * sizeof(u32), sizeof(u32),
+						   ipa->route_table_addr + rt * sizeof(u32),
+						   true);
+			mem = ipa_mem_find(ipa, IPA_MEM_V6_ROUTE);
+			ipa_cmd_dma_shared_mem_add(trans,
+						   mem->offset + rt * sizeof(u32), sizeof(u32),
+						   ipa->route_table_addr + rt * sizeof(u32),
+						   true);
+		}
+		ipa_trans_commit_wait(trans);
+	}
+
+	for (i = 0; i < 2; i++) {
+		if (count[i] && old_virt[i])
+			dma_free_coherent(ipa->dev, old_size[i], old_virt[i],
+					  old_addr[i]);
+	}
+	if (dl_old_virt)
+		dma_free_coherent(ipa->dev, dl_old_size, dl_old_virt,
+				  dl_old_addr);
+
+	ret = 0;
+	goto out_power_put;
+
+err_free:
+	for (i = 0; i < 2; i++) {
+		if (!count[i] || ipa->modem_flt_rule_virt[i] == old_virt[i])
+			continue;
+		dma_free_coherent(ipa->dev, ipa->modem_flt_rule_size[i],
+				  ipa->modem_flt_rule_virt[i],
+				  ipa->modem_flt_rule_addr[i]);
+		ipa->modem_flt_rule_virt[i] = old_virt[i];
+		ipa->modem_flt_rule_addr[i] = old_addr[i];
+		ipa->modem_flt_rule_size[i] = old_size[i];
+	}
+	if (ipa->dl_flt_rule_virt != dl_old_virt) {
+		dma_free_coherent(ipa->dev, ipa->dl_flt_rule_size,
+				  ipa->dl_flt_rule_virt,
+				  ipa->dl_flt_rule_addr);
+		ipa->dl_flt_rule_virt = dl_old_virt;
+		ipa->dl_flt_rule_addr = dl_old_addr;
+		ipa->dl_flt_rule_size = dl_old_size;
+	}
+	(void)pm_runtime_put_autosuspend(ipa->dev);
+
+	return ret;
+
+out_power_put:
+	(void)pm_runtime_put_autosuspend(ipa->dev);
+
+	return ret;
+}
+
 int ipa_table_init(struct ipa *ipa)
 {
 	struct device *dev = ipa->dev;
+	enum ipa_version version = ipa->version;
+	u64 filtered = ipa->filtered;
 	dma_addr_t addr;
-	__le64 le_addr;
-	__le64 *virt;
+	dma_addr_t filter_addr;
+	dma_addr_t filter_rule_addr;
+	dma_addr_t route_addr;
+	dma_addr_t rule_addr;
+	void *virt;
+	void *filter_virt;
+	void *filter_virt_v6;
+	void *filter_rule_virt;
+	void *route_virt;
+	void *rule_virt;
+	dma_addr_t filter_addr_v6;
 	size_t size;
+	size_t filter_size;
+	size_t route_size;
 	u32 count;
+	u32 i;
+	u32 val;
 
 	ipa_table_validate_build();
 
@@ -731,7 +1410,8 @@ int ipa_table_init(struct ipa *ipa)
 	 * by dma_alloc_coherent() is guaranteed to be a power-of-2 number
 	 * of pages, which satisfies the rule alignment requirement.
 	 */
-	size = IPA_ZERO_RULE_SIZE + (1 + count) * sizeof(__le64);
+	size = IPA_ZERO_RULE_SIZE(version) +
+	       (1 + count) * IPA_TABLE_ENTRY_SIZE(version);
 	virt = dma_alloc_coherent(dev, size, &addr, GFP_KERNEL);
 	if (!virt)
 		return -ENOMEM;
@@ -740,7 +1420,7 @@ int ipa_table_init(struct ipa *ipa)
 	ipa->table_addr = addr;
 
 	/* First slot is the zero rule */
-	*virt++ = 0;
+	virt = ipa_table_write(version, virt, 0);
 
 	/* Next is the filter table bitmap.  The "soft" bitmap value might
 	 * need to be converted to the hardware representation by shifting
@@ -748,15 +1428,152 @@ int ipa_table_init(struct ipa *ipa)
 	 * filtering, which is possible but not used.  IPA v5.0+ eliminated
 	 * that option, so there's no shifting required.
 	 */
-	if (ipa->version < IPA_VERSION_5_0)
-		*virt++ = cpu_to_le64(ipa->filtered << 1);
-	else
-		*virt++ = cpu_to_le64(ipa->filtered);
+	if (version < IPA_VERSION_5_0)
+		filtered = filtered << 1;
+	virt = ipa_table_write(version, virt, filtered);
 
 	/* All the rest contain the DMA address of the zero rule */
-	le_addr = cpu_to_le64(addr);
 	while (count--)
-		*virt++ = le_addr;
+		virt = ipa_table_write(version, virt, addr);
+
+	if (version > IPA_VERSION_2_6L)
+		return 0;
+
+	/* IPA v2.x route tables are installed from system memory.  Keep a
+	 * separate route table buffer so filter and route entries cannot
+	 * overlap, and so the route table can be re-installed as a whole.
+	 */
+	route_size = ipa->route_count * IPA_TABLE_ENTRY_SIZE(version);
+	route_virt = dma_alloc_coherent(dev, route_size, &route_addr,
+					GFP_KERNEL);
+	if (!route_virt) {
+		dma_free_coherent(dev, size, ipa->table_virt, ipa->table_addr);
+		ipa->table_addr = 0;
+		ipa->table_virt = NULL;
+		return -ENOMEM;
+	}
+	for (i = 0; i < ipa->route_count; i++)
+		((__le32 *)route_virt)[i] = cpu_to_le32((u32)addr);
+
+	rule_virt = dma_alloc_coherent(dev, IPA_AP_RULE_SIZE, &rule_addr,
+				       GFP_KERNEL);
+	if (!rule_virt) {
+		dma_free_coherent(dev, route_size, route_virt, route_addr);
+		dma_free_coherent(dev, size, ipa->table_virt, ipa->table_addr);
+		ipa->table_addr = 0;
+		ipa->table_virt = NULL;
+		return -ENOMEM;
+	}
+
+	/* Route rule: match-all, destination modem LAN RX pipe (Q6_LAN_CONS,
+	 * endpoint 8).  The modem's own UL route rules (route table entries
+	 * 1/2) also target Q6_LAN_CONS, so the AP default must match.
+	 *
+	 * The hardware does not treat an equation-less rule as a match-all,
+	 * so use one meq32 equation with a zero mask; the offset selects
+	 * the IPv4 destination address but the zero mask makes it match
+	 * any packet (and any IP version).
+	 */
+	val = ipa->name_map[IPA_ENDPOINT_MODEM_LAN_RX]->endpoint_id << 16;
+	val |= 1 << 21;			/* rule resides in system memory */
+	val |= 4;			/* IPA_OFFSET_MEQ32_0 */
+	((__le32 *)rule_virt)[0] = cpu_to_le32(val);
+	((__le32 *)rule_virt)[1] = cpu_to_le32(16);	/* IPv4 dst offset */
+	((__le32 *)rule_virt)[2] = 0;			/* mask: match any */
+	((__le32 *)rule_virt)[3] = 0;			/* value */
+	((__le32 *)rule_virt)[4] = 0;			/* rule terminator */
+
+	ipa->route_table_addr = route_addr;
+	ipa->route_table_virt = route_virt;
+	ipa->route_table_size = route_size;
+	ipa->ap_route_rule_addr = rule_addr;
+	ipa->ap_route_rule_virt = rule_virt;
+
+	/* AP filter rule: default match-all, pass to routing, route to the
+	 * AP's share of the route table.
+	 */
+	filter_rule_virt = dma_alloc_coherent(dev, IPA_AP_FILTER_RULE_SIZE,
+					      &filter_rule_addr, GFP_KERNEL);
+	if (!filter_rule_virt) {
+		dma_free_coherent(dev, IPA_AP_RULE_SIZE, rule_virt, rule_addr);
+		dma_free_coherent(dev, route_size, route_virt, route_addr);
+		dma_free_coherent(dev, size, ipa->table_virt, ipa->table_addr);
+		ipa->table_addr = 0;
+		ipa->table_virt = NULL;
+		return -ENOMEM;
+	}
+	/* Match-all IPv4 filter rule using meq32 at offset 12 with a zero
+	 * mask/value pair, then pass to routing with the AP route table.
+	 */
+	val = 4;					/* IPA_OFFSET_MEQ32_0 */
+	val |= ipa->modem_route_count << 21;
+	((__le32 *)filter_rule_virt)[0] = cpu_to_le32(val);
+	((u8 *)filter_rule_virt)[4] = 12;		/* IPv4 source address */
+	((u8 *)filter_rule_virt)[16] = 0;		/* rule terminator */
+
+	/* Filter table: bitmap plus one entry per filtered endpoint. */
+	filter_size = (1 + ipa->filter_count) *
+		      IPA_TABLE_ENTRY_SIZE(version);
+	filter_virt = dma_alloc_coherent(dev, filter_size, &filter_addr,
+					 GFP_KERNEL);
+	if (!filter_virt) {
+		dma_free_coherent(dev, IPA_AP_FILTER_RULE_SIZE, filter_rule_virt,
+				  filter_rule_addr);
+		dma_free_coherent(dev, IPA_AP_RULE_SIZE, rule_virt, rule_addr);
+		dma_free_coherent(dev, route_size, route_virt, route_addr);
+		dma_free_coherent(dev, size, ipa->table_virt, ipa->table_addr);
+		ipa->table_addr = 0;
+		ipa->table_virt = NULL;
+		return -ENOMEM;
+	}
+	val = (u32)ipa->filtered << 1;
+	((__le32 *)filter_virt)[0] = cpu_to_le32(val);
+	for (i = 1; i < 1 + ipa->filter_count; i++)
+		((__le32 *)filter_virt)[i] = cpu_to_le32((u32)addr);
+
+	/* Install the AP match-all filter rule on the AP->modem TX endpoint
+	 * so unmatched uplink traffic routes through the AP's share of the
+	 * route table (ENDP_INIT_ROUTE) instead of the zero rule.  This is
+	 * the effective default when the modem's per-mux METADATA_COMPARE
+	 * rules are not installed (QMI 0x23 is ACKed without programming).
+	 */
+	if (ipa->name_map[IPA_ENDPOINT_AP_MODEM_TX]) {
+		u32 ul_slot = ipa_filter_slot(ipa,
+			ipa->name_map[IPA_ENDPOINT_AP_MODEM_TX]->endpoint_id);
+
+		((__le32 *)filter_virt)[ul_slot] =
+			cpu_to_le32((u32)filter_rule_addr);
+	}
+
+	ipa->filter_table_addr = filter_addr;
+	ipa->filter_table_virt = filter_virt;
+	ipa->filter_table_size = filter_size;
+
+	/* The v4 and v6 filter tables have different rules for the modem's
+	 * TX pipe, so keep a separate copy for IPv6.
+	 */
+	filter_virt_v6 = dma_alloc_coherent(dev, filter_size,
+					    &filter_addr_v6, GFP_KERNEL);
+	if (!filter_virt_v6) {
+		dma_free_coherent(dev, filter_size, filter_virt,
+				  ipa->filter_table_addr);
+		dma_free_coherent(dev, IPA_AP_FILTER_RULE_SIZE, filter_rule_virt,
+				  filter_rule_addr);
+		dma_free_coherent(dev, IPA_AP_RULE_SIZE, rule_virt, rule_addr);
+		dma_free_coherent(dev, route_size, route_virt, route_addr);
+		dma_free_coherent(dev, size, ipa->table_virt, ipa->table_addr);
+		ipa->table_addr = 0;
+		ipa->table_virt = NULL;
+		ipa->filter_table_virt = NULL;
+		return -ENOMEM;
+	}
+	memcpy(filter_virt_v6, filter_virt, filter_size);
+	ipa->filter_table_addr_v6 = filter_addr_v6;
+	ipa->filter_table_virt_v6 = filter_virt_v6;
+	ipa->filter_table_size_v6 = filter_size;
+
+	ipa->ap_filter_rule_addr = filter_rule_addr;
+	ipa->ap_filter_rule_virt = filter_rule_virt;
 
 	return 0;
 }
@@ -766,8 +1583,88 @@ void ipa_table_exit(struct ipa *ipa)
 	u32 count = max_t(u32, 1 + ipa->filter_count, ipa->route_count);
 	struct device *dev = ipa->dev;
 	size_t size;
+	u32 i;
+
+	size = IPA_ZERO_RULE_SIZE(ipa->version) +
+	       (1 + count) * IPA_TABLE_ENTRY_SIZE(ipa->version);
 
-	size = IPA_ZERO_RULE_SIZE + (1 + count) * sizeof(__le64);
+	if (ipa->ap_filter_rule_virt) {
+		dma_free_coherent(dev, IPA_AP_FILTER_RULE_SIZE,
+				  ipa->ap_filter_rule_virt,
+				  ipa->ap_filter_rule_addr);
+		ipa->ap_filter_rule_virt = NULL;
+		ipa->ap_filter_rule_addr = 0;
+	}
+	if (ipa->filter_table_virt) {
+		dma_free_coherent(dev, ipa->filter_table_size,
+				  ipa->filter_table_virt,
+				  ipa->filter_table_addr);
+		ipa->filter_table_virt = NULL;
+		ipa->filter_table_addr = 0;
+		ipa->filter_table_size = 0;
+	}
+	if (ipa->filter_table_virt_v6) {
+		dma_free_coherent(dev, ipa->filter_table_size_v6,
+				  ipa->filter_table_virt_v6,
+				  ipa->filter_table_addr_v6);
+		ipa->filter_table_virt_v6 = NULL;
+		ipa->filter_table_addr_v6 = 0;
+		ipa->filter_table_size_v6 = 0;
+	}
+	for (i = 0; i < ARRAY_SIZE(ipa->modem_flt_rule_virt); i++) {
+		if (!ipa->modem_flt_rule_virt[i])
+			continue;
+		dma_free_coherent(dev, ipa->modem_flt_rule_size[i],
+				  ipa->modem_flt_rule_virt[i],
+				  ipa->modem_flt_rule_addr[i]);
+		ipa->modem_flt_rule_virt[i] = NULL;
+		ipa->modem_flt_rule_addr[i] = 0;
+		ipa->modem_flt_rule_size[i] = 0;
+	}
+	if (ipa->dl_flt_rule_virt) {
+		dma_free_coherent(dev, ipa->dl_flt_rule_size,
+				  ipa->dl_flt_rule_virt,
+				  ipa->dl_flt_rule_addr);
+		ipa->dl_flt_rule_virt = NULL;
+		ipa->dl_flt_rule_addr = 0;
+		ipa->dl_flt_rule_size = 0;
+	}
+	if (ipa->hdr_table_virt) {
+		dma_free_coherent(dev, ipa->hdr_table_size,
+				  ipa->hdr_table_virt, ipa->hdr_table_addr);
+		ipa->hdr_table_virt = NULL;
+		ipa->hdr_table_addr = 0;
+		ipa->hdr_table_size = 0;
+	}
+	if (ipa->proc_ctx_virt) {
+		dma_free_coherent(dev, ipa->proc_ctx_size,
+				  ipa->proc_ctx_virt, ipa->proc_ctx_addr);
+		ipa->proc_ctx_virt = NULL;
+		ipa->proc_ctx_addr = 0;
+		ipa->proc_ctx_size = 0;
+	}
+	if (ipa->pipe_5_route_rule_virt) {
+		dma_free_coherent(dev, IPA_V2_ROUTE_RULE_SIZE,
+				  ipa->pipe_5_route_rule_virt,
+				  ipa->pipe_5_route_rule_addr);
+		ipa->pipe_5_route_rule_virt = NULL;
+		ipa->pipe_5_route_rule_addr = 0;
+	}
+	if (ipa->ap_route_rule_virt) {
+		dma_free_coherent(dev, IPA_AP_RULE_SIZE,
+				  ipa->ap_route_rule_virt,
+				  ipa->ap_route_rule_addr);
+		ipa->ap_route_rule_virt = NULL;
+		ipa->ap_route_rule_addr = 0;
+	}
+	if (ipa->route_table_virt) {
+		dma_free_coherent(dev, ipa->route_table_size,
+				  ipa->route_table_virt,
+				  ipa->route_table_addr);
+		ipa->route_table_virt = NULL;
+		ipa->route_table_addr = 0;
+		ipa->route_table_size = 0;
+	}
 
 	dma_free_coherent(dev, size, ipa->table_virt, ipa->table_addr);
 	ipa->table_addr = 0;
diff --git a/drivers/net/ipa/ipa_table.h b/drivers/net/ipa/ipa_table.h
index 16d4d15df9e9..2ad6f45da320 100644
--- a/drivers/net/ipa/ipa_table.h
+++ b/drivers/net/ipa/ipa_table.h
@@ -8,7 +8,14 @@
 
 #include <linux/types.h>
 
+#include "ipa_version.h"
+
 struct ipa;
+struct ipa_install_fltr_rule_req;
+
+/* The size of a filter or route table entry */
+#define IPA_TABLE_ENTRY_SIZE(version)	\
+	(IPA_IS_64BIT(version) ? sizeof(__le64) : sizeof(__le32))
 
 /**
  * ipa_filtered_valid() - Validate a filter table endpoint bitmap
@@ -38,6 +45,20 @@ void ipa_table_reset(struct ipa *ipa, bool modem);
  */
 int ipa_table_hash_flush(struct ipa *ipa);
 
+/**
+ * ipa_table_install_filter_rules() - Install modem filter rules
+ * @ipa:	IPA pointer
+ * @req:	Decoded INSTALL_FILTER_RULE request
+ *
+ * Install the filter rules sent by an IPA v2.x modem on the modem's
+ * TX pipe, and make sure every routing table entry the rules refer to
+ * has a rule that forwards matching packets to the AP.
+ *
+ * Return:	0 on success, or a negative error code
+ */
+int ipa_table_install_filter_rules(struct ipa *ipa,
+				   const struct ipa_install_fltr_rule_req *req);
+
 /**
  * ipa_table_setup() - Set up filter and route tables
  * @ipa:	IPA pointer

-- 
2.56.1

