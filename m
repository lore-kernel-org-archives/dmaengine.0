Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937974;
	b=GdL8m5s/o6qejYr379GvbBDYecyuPknnXeY/I+HMkDmCyJCE0fdlMsLLwn0lNNMmbGZH
	 YJdKwaLLBeAq83XekJF7WGff1CuW+PwEuFwR/qx6sZGirWLRteboFCfT6oJ9TtJ6OgmT9
	 BOe2PXUkQwG7+TC43vo15QwxtFcXYeOl/U1Ewt1xH0MJ0lTPi7h4FghGpbcvSdH/tL1wL
	 u/GBY0drYjtqfP+iLIM1NZpj9rMsxfU/jrpMZyrVAbpO03EOrtLBHaLCIcxxDhifSACdW
	 JOFOnLxYYwwDm0hlfCOnqssgELlyYdsFP+SFehZJ2B4xf2AUa1MOLflESRW4pzl2QTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937974;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=P2ag4gjp7B3Q1+dkUFGsiEcD/q69jusGVcaXwutoKnE=;
	b=bvFmNnOyoW08QCNvnWoH+ezvTkv7jf0qoYeKbib9jnRglsWzEb3JZVvo634pBgNtJ5m5
	 qscTrkbTeVqcfVz/HyhP//U/HOrKfx0e/l5B0X+I/WxUcYDTDEZDplzekQxyhkaRqlfgg
	 eoXJw+OQHSf+QEWRAiSv1KJYXbwHwOrvuSHoFbJ6/9pIGuvZ2uAuEGCU1pIKcbbND09az
	 tzYqDgA9keCNND6INGNNesTzhXNbGidxOwfNp/c5OAwd4Rc6BpJiaNLFAQnoLanUNm3E9
	 XJ46CPfSuSuC3uFXCpRICqo8t1mKN1KDdKT5kg50ZFydsJhUGTACSUrUor04H6LdAhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=2SL01Ft1;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=F6TP3KjZ;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C59606A31A;
	Thu, 10 Dec 2026 21:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C59606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=2SL01Ft1;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=F6TP3KjZ
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937969; bh=P2ag4gjp7B3Q1+dkUFGsiEc
	D/q69jusGVcaXwutoKnE=; b=2SL01Ft1Dsac2G1l0EUHnGUUMVh2BJzMxwDBQGKrjKqY8ex2Or
	hmoQe/t/M0QHG6kl7ytuGuEAtOtIw0XnPJAg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937969; bh=P2ag4gjp7B3Q1+dkUFGsiEc
	D/q69jusGVcaXwutoKnE=; b=F6TP3KjZrAXHBhTvP8hbd4vtb+y+1nV0pIUTsUHihWne8XCreE
	vErtfD2XhXmhYfwwjDuYu4Wqj73XtvH1TRPrmkd87aQBqGspopy8nqOF0Iqo6gYdzNRhnn8B7SX
	zpuq499V7HvJzGIt50dmAY/N/AfffaEKWmQbvOtXmhGyQqcTZ4MGjPGomdumiXf3YRIx9NGHVfs
	IoBIyzUyQ7J6Bp6tRvt5tL5YxdHjwlRZCSsSIsqYFJ25tdUpmIyJAKi7ExRuMXILc0KxjG4C/EI
	LIhcKXxwVbs9BVxmEbw1P4ecxcyHNSHPa4Xp4oGfHIhimdMX5CGRInjg+Lc13mu1/7A==;
Message-Instance: m=1; h=sha256:prtiNOQGgzHHflGxFrp2uQ5yw+WOdL/ckc4BieiA
	cnU=:Ryr6BVuaumMprtHWD+xVMqXQ0DiaJpBdb8bBsFB4JL0=;
DKIM2-Signature: i=1; m=1; t=1796937969; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,
	PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0
	QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtv
	bnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVs
	Lm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRk
	ZXZAbHVubi5jaD4=,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJu
	ZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdl
	ci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2
	Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:YMWB9CIihLuAYdfR
	Yu9wyOrH7Ve9lebBD8X+DcFHIaa9YjpL192tYPAc/qMdulPZWeHlC1t5b0VG8P1NffM+Dg==|
	v2-mldsa44-20261206:mldsa44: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
	AAAAAAAAAAoZJjQ=|v2-rsa-20261206:rsa-sha256:m6MHPn9sq6wFfqTyCjZvlylOvHis
	0BGRHVUSGFJrR/sfjwORKN3xYNce7/1LHQbYslM+KtHoKHVYvxJCEAYr6JTOO3Sn91F+Wj+y
	kP1gXze9Rul/242mftMEQzVwoShSW0fQE41D+AT9WNHXLjro5OCq1DQSO3JAAg2uU75a7DRB
	DSduWxT1gzWD9J6YtEezt8OamkURfT+jBbyq0wB+YrsQBg7+JESuwe/Fw2HFCSJ/NZJYfaAC
	4tLtxF2LXZLifDOXlr08bxnUx5f8wXtsNiITxBEHEAaXSA5rdikphrZcju1vUbIq2KRwV9LJ
	5OY9ZEPh7wDeS8I37iWqpoxojA==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Fri, 11 Dec 2026 00:26:02 +0300
Subject: [PATCH v2 08/14] net: ipa: add support for IPA v2.x memory map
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
Message-Id: <20261211-qcom-ipa2-support-v2-8-262afa3b27bc@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796937958; l=17230;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=Ryr6BVuaumMprtHWD+xVMqXQ0DiaJpBdb8bBsFB4JL0=;
 b=4FB/lmxilLKo84wI4TruC2WkW8X+vneg/dIRMHY3MQ2aImmsLOymomBgjQfrTBfJEw0UvKJqK
 L1GryO91v9dAgnddR2ZBuL+s+devhLTOjzFit1LcE2HZJGGWyxuqzKU
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x keeps its system route/filter/header tables in system (DRAM)
memory and differs from later revisions in the shared-memory register
encoding, the set of required memory regions, and the absence of hashed
tables and (on v2.6L) the processing context area.  Add the v2.x
handling:

- Decode the SHARED_MEM_SIZE register fields in bytes rather than
  8-byte units, and validate region sizes and offsets as multiples of
  4 bytes (v2.x table entries are 32 bits wide) instead of 8.

- Use a 32-bit DMA mask on IPA versions without 64-bit addressing.

- Allocate the system (DRAM) header table early so its address is
  stable before setup, and tell the hardware where it is with the
  HDR_INIT_SYSTEM command before initializing local headers.

- Map the firmware-reserved IPA v2.x system table window into the
  device's IOMMU domain so the hardware can walk the system tables
  through the SMMU.  Only paging domains need the window (an identity
  domain leaves DMA untranslated), and it is mapped as individually
  mapped order-0 pages, since physical contiguity is not required and
  a high-order allocation can stall or fail on a fragmented system.

- The hashed filter and route tables exist only on v3.0+, and the
  processing context area does not exist on v2.6L; adjust the
  required-region and setup checks accordingly, and zero the v2.6L ZIP
  region.

- IPA v2.x may run without an IOMMU; when no IOMMU domain is present,
  access the SMEM region by physical address.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/net/ipa/ipa.h     |   6 +-
 drivers/net/ipa/ipa_mem.c | 236 +++++++++++++++++++++++++++++++++++++++++-----
 drivers/net/ipa/ipa_mem.h |   7 ++
 3 files changed, 220 insertions(+), 29 deletions(-)

diff --git a/drivers/net/ipa/ipa.h b/drivers/net/ipa/ipa.h
index 0c5cac1a00c0..563bc18c9aca 100644
--- a/drivers/net/ipa/ipa.h
+++ b/drivers/net/ipa/ipa.h
@@ -92,8 +92,8 @@ struct ipa_smp2p;
  * @system_hdr_addr:	DMA address of the IPA v2.x system header table
  * @system_hdr_virt:	Virtual address of the IPA v2.x system header table
  * @system_hdr_size:	Size (bytes) of the IPA v2.x system header table
- * @system_window_page:	Page for the zeroed window mapped at the IPA v2.x
- *			system table range
+ * @system_window_pages:	Pages for the zeroed window mapped at the IPA
+ *			v2.x system table range
  * @endpoint_count:	Number of defined bits in most bitmaps below
  * @available_count:	Number of defined bits in the available bitmap
  * @defined:		Bitmap of endpoints defined in config data
@@ -192,7 +192,7 @@ struct ipa {
 	size_t system_hdr_size;
 
 	/* Zeroed window mapped at the v2.x system table range */
-	struct page *system_window_page;
+	struct page **system_window_pages;
 
 	/* Bitmaps indicating endpoint state */
 	u32 endpoint_count;
diff --git a/drivers/net/ipa/ipa_mem.c b/drivers/net/ipa/ipa_mem.c
index 9a98dd6fee0c..7db211a1c134 100644
--- a/drivers/net/ipa/ipa_mem.c
+++ b/drivers/net/ipa/ipa_mem.c
@@ -51,7 +51,7 @@ ipa_mem_zero_region_add(struct ipa_trans *trans, enum ipa_mem_id mem_id)
 	const struct ipa_mem *mem = ipa_mem_find(ipa, mem_id);
 	dma_addr_t addr = ipa->zero_addr;
 
-	if (!mem->size)
+	if (!mem || !mem->size)
 		return;
 
 	ipa_cmd_dma_shared_mem_add(trans, mem->offset, mem->size, addr, true);
@@ -89,12 +89,19 @@ int ipa_mem_setup(struct ipa *ipa)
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
@@ -110,12 +117,17 @@ int ipa_mem_setup(struct ipa *ipa)
 
 	ipa_mem_zero_region_add(trans, IPA_MEM_MODEM_PROC_CTX);
 	ipa_mem_zero_region_add(trans, IPA_MEM_AP_PROC_CTX);
+	ipa_mem_zero_region_add(trans, IPA_MEM_ZIP);
 	ipa_mem_zero_region_add(trans, IPA_MEM_MODEM);
 
 	ret = ipa_trans_commit_wait(trans);
 	if (ret)
 		return ret;
 
+	/* On IPA version <=2.6L (except 2.5) there is no PROC_CTX. */
+	if (ipa->version != IPA_VERSION_2_5 && ipa->version <= IPA_VERSION_2_6L)
+		return 0;
+
 	/* Tell the hardware where the processing context area is located */
 	mem = ipa_mem_find(ipa, IPA_MEM_MODEM_PROC_CTX);
 	offset = ipa->mem_offset + mem->offset;
@@ -155,6 +167,11 @@ static bool ipa_mem_id_valid(struct ipa *ipa, enum ipa_mem_id mem_id)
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
@@ -194,20 +211,25 @@ static bool ipa_mem_id_required(struct ipa *ipa, enum ipa_mem_id mem_id)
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
@@ -226,6 +248,7 @@ static bool ipa_mem_valid_one(struct ipa *ipa, const struct ipa_mem *mem)
 	enum ipa_mem_id mem_id = mem->id;
 	struct device *dev = ipa->dev;
 	u16 size_multiple;
+	u16 offset_multiple;
 
 	/* Make sure the memory region is valid for this version of IPA */
 	if (!ipa_mem_id_valid(ipa, mem_id)) {
@@ -238,13 +261,23 @@ static bool ipa_mem_valid_one(struct ipa *ipa, const struct ipa_mem *mem)
 		return false;
 	}
 
-	/* Other than modem memory, sizes must be a multiple of 8 */
-	size_multiple = mem_id == IPA_MEM_MODEM ? 4 : 8;
+	/* Other than modem memory, sizes must be a multiple of 8 (or 4 on
+	 * IPA v2.x, whose table entries are 32 bits wide).
+	 */
+	size_multiple = mem_id == IPA_MEM_MODEM ||
+			ipa->version <= IPA_VERSION_2_6L ? 4 : 8;
+
+	/* Offsets must be 4-byte aligned on IPA v2.x and 8-byte aligned
+	 * otherwise, including for modem memory.
+	 */
+	offset_multiple = ipa->version <= IPA_VERSION_2_6L ? 4 : 8;
+
 	if (mem->size % size_multiple)
 		dev_err(dev, "region %u size not a multiple of %u bytes\n",
 			mem_id, size_multiple);
-	else if (mem->offset % 8)
-		dev_err(dev, "region %u offset not 8-byte aligned\n", mem_id);
+	else if (mem->offset % offset_multiple)
+		dev_err(dev, "region %u offset not %u-byte aligned\n",
+			mem_id, offset_multiple);
 	else if (mem->offset < mem->canary_count * sizeof(__le32))
 		dev_err(dev, "region %u offset too small for %hu canaries\n",
 			mem_id, mem->canary_count);
@@ -336,11 +369,15 @@ int ipa_mem_config(struct ipa *ipa)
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
@@ -360,10 +397,32 @@ int ipa_mem_config(struct ipa *ipa)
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
@@ -391,7 +450,7 @@ int ipa_mem_config(struct ipa *ipa)
 	return 0;
 
 err_dma_free:
-	dma_free_coherent(dev, IPA_MEM_MAX, ipa->zero_virt, ipa->zero_addr);
+	ipa_mem_deconfig(ipa);
 
 	return -EINVAL;
 }
@@ -405,6 +464,14 @@ void ipa_mem_deconfig(struct ipa *ipa)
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
@@ -584,8 +651,14 @@ static int ipa_smem_init(struct ipa *ipa, size_t size)
 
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
@@ -610,6 +683,9 @@ static void ipa_smem_exit(struct ipa *ipa)
 	struct device *dev = ipa->dev;
 	struct iommu_domain *domain;
 
+	if (!ipa->smem_size)
+		return;	/* SMEM memory not used */
+
 	domain = iommu_get_domain_for_dev(dev);
 	if (domain) {
 		size_t size;
@@ -618,15 +694,41 @@ static void ipa_smem_exit(struct ipa *ipa)
 		if (size != ipa->smem_size)
 			dev_warn(dev, "unmapped %zu SMEM bytes, expected %zu\n",
 				 size, ipa->smem_size);
-
-	} else {
-		dev_err(dev, "couldn't get IPA IOMMU domain for SMEM\n");
 	}
 
+	/* On IPA v2.x without an IOMMU the region is accessed by physical
+	 * address; there is nothing to unmap.
+	 */
+
 	ipa->smem_size = 0;
 	ipa->smem_iova = 0;
 }
 
+/* Release the IPA v2.x system window mapping, if present */
+static void ipa_mem_window_exit(struct ipa *ipa)
+{
+	struct device *dev = ipa->dev;
+	struct iommu_domain *domain;
+	size_t npages = SZ_1M >> PAGE_SHIFT;
+	size_t n;
+
+	if (!ipa->system_window_pages)
+		return;
+
+	domain = iommu_get_domain_for_dev(dev);
+	if (domain) {
+		for (n = 0; n < npages; n++)
+			iommu_unmap(domain, IPA_V2_SYSTEM_WINDOW +
+				    (n << PAGE_SHIFT), PAGE_SIZE);
+	}
+
+	for (n = 0; n < npages; n++)
+		__free_pages(ipa->system_window_pages[n], 0);
+
+	kfree(ipa->system_window_pages);
+	ipa->system_window_pages = NULL;
+}
+
 /* Perform memory region-related initialization */
 int ipa_mem_init(struct ipa *ipa, struct platform_device *pdev,
 		 const struct ipa_mem_data *mem_data)
@@ -650,23 +752,102 @@ int ipa_mem_init(struct ipa *ipa, struct platform_device *pdev,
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
+	 * window covering it, one order-0 page at a time: the hardware
+	 * accesses the range through the IOMMU, so the pages need not be
+	 * physically contiguous, and a high-order allocation can stall or
+	 * fail on a fragmented system.
+	 *
+	 * Note that the device tree should reserve this range in the
+	 * domain's IOVA allocator (a reserved-memory node with an
+	 * iommu-addresses property referencing this device, as the
+	 * sdm630 DTS provides); without that reservation a later
+	 * DMA-API mapping could be handed an overlapping IOVA.  The
+	 * zeroed pages also rely on the IPA's DMA path being coherent,
+	 * since no explicit cache maintenance can be done without a
+	 * DMA-API mapping.
+	 */
+	if (ipa->version <= IPA_VERSION_2_6L) {
+		struct iommu_domain *domain = iommu_get_domain_for_dev(dev);
+		size_t size = SZ_1M;
+		size_t npages = size >> PAGE_SHIFT;
+		struct page **pages;
+		size_t n;
+
+		/* An identity domain leaves DMA untranslated, so there is
+		 * nothing to map; a blocking domain cannot do DMA at all.
+		 * Only a paging domain needs the window.
+		 */
+		if (domain && (domain->type & __IOMMU_DOMAIN_PAGING)) {
+			pages = kmalloc_array(npages, sizeof(*pages),
+					      GFP_KERNEL);
+			if (!pages)
+				return -ENOMEM;
+
+			for (n = 0; n < npages; n++) {
+				struct page *page;
+
+				page = alloc_pages(GFP_KERNEL | __GFP_ZERO,
+						   0);
+				if (!page)
+					break;
+
+				if (iommu_map(domain,
+					      IPA_V2_SYSTEM_WINDOW +
+					      (n << PAGE_SHIFT),
+					      page_to_phys(page), PAGE_SIZE,
+					      IOMMU_READ | IOMMU_WRITE,
+					      GFP_KERNEL)) {
+					__free_pages(page, 0);
+					break;
+				}
+
+				pages[n] = page;
+			}
+
+			if (n < npages) {
+				/* Undo the partial window */
+				size_t m;
+
+				for (m = 0; m < n; m++) {
+					iommu_unmap(domain,
+						    IPA_V2_SYSTEM_WINDOW +
+						    (m << PAGE_SHIFT),
+						    PAGE_SIZE);
+					__free_pages(pages[m], 0);
+				}
+
+				kfree(pages);
+				return -ENOMEM;
+			}
+
+			ipa->system_window_pages = pages;
+		}
+	}
+
 	res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "ipa-shared");
 	if (!res) {
 		dev_err(dev,
 			"DT error getting \"ipa-shared\" memory property\n");
-		return -ENODEV;
+		ret = -ENODEV;
+		goto err_window;
 	}
 
 	ipa->mem_virt = memremap(res->start, resource_size(res), MEMREMAP_WC);
 	if (!ipa->mem_virt) {
 		dev_err(dev, "unable to remap \"ipa-shared\" memory\n");
-		return -ENOMEM;
+		ret = -ENOMEM;
+		goto err_window;
 	}
 
 	ipa->mem_addr = res->start;
@@ -705,6 +886,8 @@ int ipa_mem_init(struct ipa *ipa, struct platform_device *pdev,
 	ipa_imem_exit(ipa);
 err_unmap:
 	memunmap(ipa->mem_virt);
+err_window:
+	ipa_mem_window_exit(ipa);
 
 	return ret;
 }
@@ -712,6 +895,7 @@ int ipa_mem_init(struct ipa *ipa, struct platform_device *pdev,
 /* Inverse of ipa_mem_init() */
 void ipa_mem_exit(struct ipa *ipa)
 {
+	ipa_mem_window_exit(ipa);
 	ipa_smem_exit(ipa);
 	ipa_imem_exit(ipa);
 	memunmap(ipa->mem_virt);
diff --git a/drivers/net/ipa/ipa_mem.h b/drivers/net/ipa/ipa_mem.h
index b25babade787..f032e0a1557d 100644
--- a/drivers/net/ipa/ipa_mem.h
+++ b/drivers/net/ipa/ipa_mem.h
@@ -45,6 +45,12 @@ struct ipa_mem_data;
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
@@ -61,6 +67,7 @@ enum ipa_mem_id {
 	IPA_MEM_AP_HEADER,		/* 0 canaries, optional */
 	IPA_MEM_MODEM_PROC_CTX,		/* 2 canaries */
 	IPA_MEM_AP_PROC_CTX,		/* 0 canaries */
+	IPA_MEM_ZIP,			/* 1 canary (IPA v2.6L) */
 	IPA_MEM_MODEM,			/* 0/2 canaries */
 	IPA_MEM_UC_EVENT_RING,		/* 1 canary, optional */
 	IPA_MEM_PDN_CONFIG,		/* 0/2 canaries (IPA v4.0+) */

-- 
2.56.1

