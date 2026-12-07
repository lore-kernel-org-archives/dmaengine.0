Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647609;
	b=Nnc8qMbN8C+YjndTN9I0FC2HIlrAkkL0ogdHlL/FKFbFXxzZRJVcx2jHMEw2h8KaG4wg
	 vYHTTKj2n5PZuCwWbW/B77KREqASTv53DK3K9kLMJPBb0wYbLRVG7zVkOyV/zWJAokysw
	 XN7Xk7PWqs7FQN9u6Dqpkk5FHGhQregcg5PZT/ksceGCsKTnfCCDyCX7DnHMSXU0mKGTj
	 0MqVVUkcmBdBajrFD9NucfrCVlYM+gEg3L+KZoq6UhUlH2e2Jwe7UogQXqOUroBmQw63m
	 T2wcWvUnuVXsVkHMa0VC93+mpc5SkgYhSm53cFBDTZJr2bg2qpg4dy2X3zPDXpAhPJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647609;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QxQCoGRdlL3GVUVUG7ug5nnVUoQrCqeJ7DAy8Lp/JW0=;
	b=fMB5bIPIqscCUHK/3UE+8EZLHQ5Ff7rsjXbgdnpiqHEZTg8V6AZqHChNH1FCpEGby4l6
	 2WAVRauUWha9JO/hfkfWS1T3fY4SalaSBPi5Cem2zZORZnN7F1gk9zXavBc1bDRELedUJ
	 Fb3iPN2tNxlUkPdkja0cIXhKlifz9HlaD7BYjnBmTYAtTi24QD7/YE9S8MRag1KAlmu5w
	 fopFwWOdWYW43a+z9oYZy4am6EI+OF67db5zvohaIA0vKcPMO2fv0ow0g3Q4VKQveIVTI
	 O3D9gMv7k/kPN7ZakUeQ+BHPTOx3cwnd9CXiv2lmRwhq6UN15tgrVwpKuLKvMoX//Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=hwlBaZtu;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=JCCMPKli;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AAE260A6F45;
	Mon,  7 Dec 2026 12:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AAE260A6F45
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=hwlBaZtu;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=JCCMPKli
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647605; bh=QxQCoGRdlL3GVUVUG7ug5nn
	VUoQrCqeJ7DAy8Lp/JW0=; b=hwlBaZtuoxIipGzmqcLTBJ+L1l8Zh8NSu+bwoeBqzGo7xlSM7s
	h+vdv0DP9qntnp/bWyAmven7oRugwy2RomBQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647605; bh=QxQCoGRdlL3GVUVUG7ug5nn
	VUoQrCqeJ7DAy8Lp/JW0=; b=JCCMPKliZRIHDLTLq+gMQebllSmI8ny0lh5nRCNCzEQbEYxwWK
	186ca0GjENn+5POefh/tVn0zpMfJUgGH5EWFKaWOjreeeFWa5h2mbTkJ6gvLWkWtWw94EI6loJ1
	ptf85/d3XVFjFfOHbb7LK0Qe1SWwuiMmo+AbNJfzSHsgl1KL0TqBZIRVVKeAvuGEydD9imyvKOX
	bN1pGNO7NmV5t3AnYVok832uBVd5rEpjSU+OdjANFt1N/xuAlEvtiI0eGYparwc5tTFr3gwd77g
	S2hz2vKrPB/xM16tq+A0NwAFpUX0Ijp8jk0cCwUh5UW+JikD9dxM/2+iqpEPbPXLFwA==;
Message-Instance: m=1; h=sha256:B7O0d0/M5HZ0myuZl6M7UrsEjJFj7nV+bmz8nkrU
	OAo=:6XmNTijK5qOLd6qkntayKf/JkiEt0c6ineLoYCjvM+Q=;
DKIM2-Signature: i=1; m=1; t=1796647605; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,
	PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0
	QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtv
	bnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVs
	Lm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRk
	ZXZAbHVubi5jaD4=,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJu
	ZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdl
	ci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2
	Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:EJCuJTf89p84yF0p
	gIOM6o29mRCf1sWCkf+drWH2olkVgKJwLca0InVjBX6Ic0M7h6kX7/tKdUZtB3+JZ5WqBg==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAAwhL0Q=|v2-rsa-20261206:rsa-sha256:jHjZTH2dxmZ6TeeBAom4cXRXi3Xq
	GZhEQemLa7IJnNzC8zglixylb+DAEa2sUikY0sE6RgqJhW7wy4peHDXKIaxqR3tHIy5oYQ4R
	PpiE4Kb6vd6siTBHeO6zz4J1oTjuGEQFUy6Yo/aDetOTWRLBt2b+7gy8+BVVYquUOUQkZqXG
	NCqlyMBAAZXdd/uuyW0wFdTPIsT8kALqtniZLRxnTw/hSRvnXdoAVR4eV0tBZ03gtgacktUI
	kXNLNB30/yoODylboKmnbgvGPRnYKapxmDPVmmD5c7xjdCFF/CwG8g6m8uT1W9hLWg+Sa3fA
	5tKVmH+63ENXdQDQF77xKh9Rrw==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Mon, 07 Dec 2026 15:46:39 +0300
Subject: [PATCH 09/16] net: ipa: add support for IPA v2.x memory map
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
Message-Id: <20261207-qcom-ipa2-support-v1-9-b8c03d7f69d2@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647593; l=10938;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=6XmNTijK5qOLd6qkntayKf/JkiEt0c6ineLoYCjvM+Q=;
 b=4Xjh55Obb3QkP9xRZ6g6hCUXb7yBteR5hzm9ThIvcjlmwHLhINcL3o1jfkjXca4u3hsMYGIUW
 ILGqI3Kt+0IDpl76+EjPQN/n+qNob0AdCpLGHofKgROVoCRbPpEqIq7
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/ipa_mem.c | 147 +++++++++++++++++++++++++++++++++++++++-------
 drivers/net/ipa/ipa_mem.h |   9 +++
 2 files changed, 136 insertions(+), 20 deletions(-)

diff --git a/drivers/net/ipa/ipa_mem.c b/drivers/net/ipa/ipa_mem.c
index 887e7d5a94b4..c36e2da29940 100644
--- a/drivers/net/ipa/ipa_mem.c
+++ b/drivers/net/ipa/ipa_mem.c
@@ -51,7 +51,7 @@ ipa_mem_zero_region_add(struct ipa_trans *trans, enum ipa_mem_id mem_id)
 	const struct ipa_mem *mem = ipa_mem_find(ipa, mem_id);
 	dma_addr_t addr = ipa->zero_addr;
 
-	if (!mem->size)
+	if (!mem || !mem->size)
 		return;
 
 	ipa_cmd_dma_shared_mem_add(trans, mem->offset, mem->size, addr, true);
@@ -88,12 +88,19 @@ int ipa_mem_setup(struct ipa *ipa)
 	/* Get a transaction to define the header memory region and to zero
 	 * the processing context and modem memory regions.
 	 */
-	trans = ipa_cmd_trans_alloc(ipa, 4);
+	trans = ipa_cmd_trans_alloc(ipa,
+				    ipa->version <= IPA_VERSION_2_6L ? 6 : 4);
 	if (!trans) {
 		dev_err(ipa->dev, "no transaction for memory setup\n");
 		return -EBUSY;
 	}
 
+	/* IPA v2.x keeps a header table in system (DRAM) memory as well;
+	 * tell the hardware where it is before initializing local headers.
+	 */
+	if (ipa->version <= IPA_VERSION_2_6L)
+		ipa_cmd_hdr_init_system_add(trans, ipa->system_hdr_addr);
+
 	/* Initialize IPA-local header memory.  The AP header region, if
 	 * present, is contiguous with and follows the modem header region,
 	 * and they are initialized together.
@@ -109,10 +116,15 @@ int ipa_mem_setup(struct ipa *ipa)
 
 	ipa_mem_zero_region_add(trans, IPA_MEM_MODEM_PROC_CTX);
 	ipa_mem_zero_region_add(trans, IPA_MEM_AP_PROC_CTX);
+	ipa_mem_zero_region_add(trans, IPA_MEM_ZIP);
 	ipa_mem_zero_region_add(trans, IPA_MEM_MODEM);
 
 	ipa_trans_commit_wait(trans);
 
+	/* On IPA version <=2.6L (except 2.5) there is no PROC_CTX. */
+	if (ipa->version != IPA_VERSION_2_5 && ipa->version <= IPA_VERSION_2_6L)
+		return 0;
+
 	/* Tell the hardware where the processing context area is located */
 	mem = ipa_mem_find(ipa, IPA_MEM_MODEM_PROC_CTX);
 	offset = ipa->mem_offset + mem->offset;
@@ -152,6 +164,11 @@ static bool ipa_mem_id_valid(struct ipa *ipa, enum ipa_mem_id mem_id)
 	case IPA_MEM_END_MARKER:	/* pseudo region */
 		break;
 
+	case IPA_MEM_ZIP:
+		if (version != IPA_VERSION_2_6L)
+			return false;
+		break;
+
 	case IPA_MEM_STATS_TETHERING:
 	case IPA_MEM_STATS_DROP:
 		if (version < IPA_VERSION_4_0)
@@ -191,20 +208,25 @@ static bool ipa_mem_id_required(struct ipa *ipa, enum ipa_mem_id mem_id)
 	switch (mem_id) {
 	case IPA_MEM_UC_SHARED:
 	case IPA_MEM_UC_INFO:
-	case IPA_MEM_V4_FILTER_HASHED:
 	case IPA_MEM_V4_FILTER:
-	case IPA_MEM_V6_FILTER_HASHED:
 	case IPA_MEM_V6_FILTER:
-	case IPA_MEM_V4_ROUTE_HASHED:
 	case IPA_MEM_V4_ROUTE:
-	case IPA_MEM_V6_ROUTE_HASHED:
 	case IPA_MEM_V6_ROUTE:
 	case IPA_MEM_MODEM_HEADER:
-	case IPA_MEM_MODEM_PROC_CTX:
-	case IPA_MEM_AP_PROC_CTX:
 	case IPA_MEM_MODEM:
 		return true;
 
+	case IPA_MEM_V4_FILTER_HASHED:
+	case IPA_MEM_V6_FILTER_HASHED:
+	case IPA_MEM_V4_ROUTE_HASHED:
+	case IPA_MEM_V6_ROUTE_HASHED:
+		return ipa->version > IPA_VERSION_2_6L;
+
+	case IPA_MEM_MODEM_PROC_CTX:
+	case IPA_MEM_AP_PROC_CTX:
+		return ipa->version >= IPA_VERSION_3_0 ||
+		       ipa->version == IPA_VERSION_2_5;
+
 	case IPA_MEM_PDN_CONFIG:
 	case IPA_MEM_STATS_QUOTA_MODEM:
 		return ipa->version >= IPA_VERSION_4_0;
@@ -235,13 +257,17 @@ static bool ipa_mem_valid_one(struct ipa *ipa, const struct ipa_mem *mem)
 		return false;
 	}
 
-	/* Other than modem memory, sizes must be a multiple of 8 */
-	size_multiple = mem_id == IPA_MEM_MODEM ? 4 : 8;
+	/* Other than modem memory, sizes must be a multiple of 8 (or 4 on
+	 * IPA v2.x, whose table entries are 32 bits wide).
+	 */
+	size_multiple = mem_id == IPA_MEM_MODEM ||
+			ipa->version <= IPA_VERSION_2_6L ? 4 : 8;
 	if (mem->size % size_multiple)
 		dev_err(dev, "region %u size not a multiple of %u bytes\n",
 			mem_id, size_multiple);
-	else if (mem->offset % 8)
-		dev_err(dev, "region %u offset not 8-byte aligned\n", mem_id);
+	else if (mem->offset % size_multiple)
+		dev_err(dev, "region %u offset not %u-byte aligned\n",
+			mem_id, size_multiple);
 	else if (mem->offset < mem->canary_count * sizeof(__le32))
 		dev_err(dev, "region %u offset too small for %hu canaries\n",
 			mem_id, mem->canary_count);
@@ -333,11 +359,15 @@ int ipa_mem_config(struct ipa *ipa)
 	reg = ipa_reg(ipa, SHARED_MEM_SIZE);
 	val = ioread32(ipa->reg_virt + reg_offset(reg));
 
-	/* The fields in the register are in 8 byte units */
-	ipa->mem_offset = 8 * reg_decode(reg, MEM_BADDR, val);
-
-	/* Make sure the end is within the region's mapped space */
-	mem_size = 8 * reg_decode(reg, MEM_SIZE, val);
+	if (ipa->version <= IPA_VERSION_2_6L) {
+		/* On IPA v2.x the fields are in units of bytes */
+		ipa->mem_offset = reg_decode(reg, MEM_BADDR, val);
+		mem_size = reg_decode(reg, MEM_SIZE, val);
+	} else {
+		/* The fields in the register are in 8 byte units */
+		ipa->mem_offset = 8 * reg_decode(reg, MEM_BADDR, val);
+		mem_size = 8 * reg_decode(reg, MEM_SIZE, val);
+	}
 
 	/* If the sizes don't match, issue a warning */
 	if (ipa->mem_offset + mem_size < ipa->mem_size) {
@@ -357,10 +387,32 @@ int ipa_mem_config(struct ipa *ipa)
 	virt = dma_alloc_coherent(dev, IPA_MEM_MAX, &addr, GFP_KERNEL);
 	if (!virt)
 		return -ENOMEM;
+
 	ipa->zero_addr = addr;
 	ipa->zero_virt = virt;
 	ipa->zero_size = IPA_MEM_MAX;
 
+	/* IPA v2.x also keeps a header table in system (DRAM) memory; the
+	 * IPA needs to know where it is.  Allocate it now so the address is
+	 * stable before it is programmed during setup.
+	 */
+	if (ipa->version <= IPA_VERSION_2_6L) {
+		size_t size = IPA_SYSTEM_HDR_SIZE;
+
+		virt = dma_alloc_coherent(dev, size, &addr, GFP_KERNEL);
+		if (!virt) {
+			dma_free_coherent(dev, ipa->zero_size, ipa->zero_virt,
+					  ipa->zero_addr);
+			ipa->zero_size = 0;
+			return -ENOMEM;
+		}
+
+		memset(virt, 0, size);
+		ipa->system_hdr_addr = addr;
+		ipa->system_hdr_virt = virt;
+		ipa->system_hdr_size = size;
+	}
+
 	/* For each defined region, write "canary" values in the
 	 * space prior to the region's base address if indicated.
 	 */
@@ -402,6 +454,14 @@ void ipa_mem_deconfig(struct ipa *ipa)
 	ipa->zero_size = 0;
 	ipa->zero_virt = NULL;
 	ipa->zero_addr = 0;
+
+	if (ipa->system_hdr_size) {
+		dma_free_coherent(dev, ipa->system_hdr_size,
+				  ipa->system_hdr_virt, ipa->system_hdr_addr);
+		ipa->system_hdr_size = 0;
+		ipa->system_hdr_virt = NULL;
+		ipa->system_hdr_addr = 0;
+	}
 }
 
 /**
@@ -571,8 +631,14 @@ static int ipa_smem_init(struct ipa *ipa, size_t size)
 
 	domain = iommu_get_domain_for_dev(dev);
 	if (!domain) {
-		dev_err(dev, "no IOMMU domain found for SMEM\n");
-		return -EINVAL;
+		/* IPA v2.x has no IOMMU: access SMEM by physical address */
+		if (ipa->version > IPA_VERSION_2_6L) {
+			dev_err(dev, "no IOMMU domain found for SMEM\n");
+			return -EINVAL;
+		}
+		ipa->smem_iova = qcom_smem_virt_to_phys(virt);
+		ipa->smem_size = size;
+		return 0;
 	}
 
 	/* Align the address down and the size up to a page boundary */
@@ -637,12 +703,43 @@ int ipa_mem_init(struct ipa *ipa, struct platform_device *pdev,
 	if (!ipa_table_mem_valid(ipa, true))
 		return -EINVAL;
 
-	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(64));
+	ret = dma_set_mask_and_coherent(dev, IPA_IS_64BIT(ipa->version) ?
+					 DMA_BIT_MASK(64) : DMA_BIT_MASK(32));
 	if (ret) {
 		dev_err(dev, "error %d setting DMA mask\n", ret);
 		return ret;
 	}
 
+	/* IPA v2.x keeps its system route/filter/header tables in DRAM at
+	 * a fixed, firmware-reserved address range.  The hardware walks
+	 * them during setup and at run time, so the range must be mapped
+	 * even though the driver does not own its contents.  Map a zeroed
+	 * window covering it.
+	 */
+	if (ipa->version <= IPA_VERSION_2_6L) {
+		struct iommu_domain *domain = iommu_get_domain_for_dev(dev);
+		struct page *page;
+
+		if (domain) {
+			size_t size = SZ_1M;
+			phys_addr_t phys;
+
+			page = alloc_pages(GFP_KERNEL | __GFP_ZERO |
+					   __GFP_DMA32, get_order(size));
+			if (!page)
+				return -ENOMEM;
+
+			phys = page_to_phys(page);
+			if (iommu_map(domain, IPA_V2_SYSTEM_WINDOW, phys, size,
+				      IOMMU_READ | IOMMU_WRITE, GFP_KERNEL)) {
+				__free_pages(page, get_order(size));
+				return -ENOMEM;
+			}
+
+			ipa->system_window_page = page;
+		}
+	}
+
 	res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "ipa-shared");
 	if (!res) {
 		dev_err(dev,
@@ -699,6 +796,16 @@ int ipa_mem_init(struct ipa *ipa, struct platform_device *pdev,
 /* Inverse of ipa_mem_init() */
 void ipa_mem_exit(struct ipa *ipa)
 {
+	if (ipa->system_window_page) {
+		struct device *dev = ipa->dev;
+		struct iommu_domain *domain = iommu_get_domain_for_dev(dev);
+
+		if (domain)
+			iommu_unmap(domain, IPA_V2_SYSTEM_WINDOW, SZ_1M);
+		__free_pages(ipa->system_window_page, get_order(SZ_1M));
+		ipa->system_window_page = NULL;
+	}
+
 	ipa_smem_exit(ipa);
 	ipa_imem_exit(ipa);
 	memunmap(ipa->mem_virt);
diff --git a/drivers/net/ipa/ipa_mem.h b/drivers/net/ipa/ipa_mem.h
index b25babade787..b2e78d8b6ab0 100644
--- a/drivers/net/ipa/ipa_mem.h
+++ b/drivers/net/ipa/ipa_mem.h
@@ -45,14 +45,22 @@ struct ipa_mem_data;
 /* The maximum allowed size for any memory region */
 #define IPA_MEM_MAX	(2 * PAGE_SIZE)
 
+/* Size of the IPA v2.x system (DRAM) header table */
+#define IPA_SYSTEM_HDR_SIZE	2048
+
+/* Base of the firmware-reserved IPA v2.x system table window in DRAM */
+#define IPA_V2_SYSTEM_WINDOW	0xfd900000
+
 /* IPA-resident memory region ids */
 enum ipa_mem_id {
 	IPA_MEM_UC_SHARED,		/* 0 canaries */
 	IPA_MEM_UC_INFO,		/* 0 canaries */
 	IPA_MEM_V4_FILTER_HASHED,	/* 2 canaries */
 	IPA_MEM_V4_FILTER,		/* 2 canaries */
+	IPA_MEM_V4_FILTER_AP,		/* 2 canaries (IPA v2.0) */
 	IPA_MEM_V6_FILTER_HASHED,	/* 2 canaries */
 	IPA_MEM_V6_FILTER,		/* 2 canaries */
+	IPA_MEM_V6_FILTER_AP,		/* 0 canaries (IPA v2.0) */
 	IPA_MEM_V4_ROUTE_HASHED,	/* 2 canaries */
 	IPA_MEM_V4_ROUTE,		/* 2 canaries */
 	IPA_MEM_V6_ROUTE_HASHED,	/* 2 canaries */
@@ -61,6 +69,7 @@ enum ipa_mem_id {
 	IPA_MEM_AP_HEADER,		/* 0 canaries, optional */
 	IPA_MEM_MODEM_PROC_CTX,		/* 2 canaries */
 	IPA_MEM_AP_PROC_CTX,		/* 0 canaries */
+	IPA_MEM_ZIP,			/* 1 canary (IPA v2.6L) */
 	IPA_MEM_MODEM,			/* 0/2 canaries */
 	IPA_MEM_UC_EVENT_RING,		/* 1 canary, optional */
 	IPA_MEM_PDN_CONFIG,		/* 0/2 canaries (IPA v4.0+) */

-- 
2.56.1

