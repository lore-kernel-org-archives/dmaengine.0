Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245817;
	b=mbbUmQ7csYrIK1A0gN4pjqV6einkH+oJWMC+2WKfbztEdoAE5IVOhfU23Urc9zMhXlrP
	 PnYSWNbPoz65CkT8QZrKh5ezq9kXwy0rNxvgYLgHd/ml7h9HdYjLKA0h8S8pdNnB7ipzf
	 K//p0fLyXzyQPPki8QsvH5PjFTmIbVOlR6diiIroEYTl3P3qbUE433vF2Hl79geUh4dow
	 tc4o5A5QvvTqlAANEwSuRK1Q4L0RVrQ5sbD9o1O2fXGtnkeFdT+cJzVTaIz6A038LfkDl
	 BlTqJtkBFg45fXJfX/xAd2OcOodENE74pNx53l1K8Qvjp4+kA5o+NhJZDmqfJon8Lrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245817;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nr3Pvw3sX34nJvto6p1uTIxEiM9W1OQJfMUU3P0fc6s=;
	b=XxWs6tEUP91oSxpUrGBVzcN1MbGqeDU35bIvWmkKmaIyMDyxS3xSS6os0tsLt8gq/gA3
	 nvWR+rsnrc8nVbAXoCZg/cGIHyh8Xt5L6AMUoSdqrQVovKdacpPNRht31UsqR3sCrwFec
	 T4aa0fO1yJVoYEomUkBTv43HW05cR7q24aBcz2446NwIWqxh4bhqGau0XuEZlgKAjZCtB
	 bTdWzxxoN/Gljlq6AVelQ+lH+c26Tl8wUnvvr09GJ7Jl8n06mrqjQLR7QVDxJuq4N0RAm
	 /hV3Jr2zwBTxQ3yzRgCgz7dWVebttvXiOSOk96r6in+TAY/q6OLTGIPKKRlr/jdPfKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=S9pv2NHa;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D1560A2626;
	Mon, 14 Dec 2026 10:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D1560A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=S9pv2NHa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245928;
	bh=Nr3Pvw3sX34nJvto6p1uTIxEiM9W1OQJfMUU3P0fc6s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=S9pv2NHa0/C09lvVYnQY0LioznkU0JeAOVvLivuVoloNZZLYKX9M6fauvt1fsNuCi
	 Dbu4y7ExBDScAPNT82CWXhwaRV0ZP228a9nUFQVU6WSOPArLJoOUJ9NZ6sM/Xpk7bC
	 a5HqfrNOxvKRSM6NqHtywQMbVgipNLnodk/GtIS7ptqHkXyq8cTBW+MtB/MUEmrnIY
	 +HD9yy5/Miovnop2wOpqp/UUJAuGmbgX7lX1QX3KuEWnWTRtE47cwF7C9/NQDSZfC5
	 rPfCikpl3Eg5f431SqfxGqL3VkeLrO4otVP1t6wxBIHQESFixKYQlgVf7KezPyqVCe
	 /u3li0hmN+rtA==
From: Jelly Jia <jelly.jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jelly.jia@cixtech.com
Subject: [PATCH v8 10/15] dmaengine: arm-dma350: Add linked-command pool infrastructure
Date: Mon, 14 Dec 2026 18:56:27 +0800
Message-ID: <20261214105632.1938335-11-jelly.jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214105632.1938335-1-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Jelly Jia <Jelly.Jia@cixtech.com>

Peripheral command links are fetched by the DMA engine rather than
loaded only by the CPU. Describe their little-endian layout explicitly
and provide a coherent pool with cacheline-aligned allocations.

Embed the command-address metadata in a flexible descriptor array to
avoid a second metadata allocation. Keep CPU-loaded memcpy and memset
commands in native byte order. Hardware command buffers remain separate
coherent pool allocations.

This prepares allocation and release without advertising slave support.

Link: https://lore.kernel.org/axMZG43wX_tu2Qu7@SMW015318/
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 63 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 271e014d0a19..0144b6ed8f8d 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -3,14 +3,19 @@
 // Arm DMA-350 driver
 
 #include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/byteorder/generic.h>
+#include <linux/cache.h>
 #include <linux/cleanup.h>
 #include <linux/dma-mapping.h>
 #include <linux/dmaengine.h>
+#include <linux/dmapool.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/slab.h>
 
 #include "dmaengine.h"
 #include "virt-dma.h"
@@ -177,11 +182,36 @@ enum ch_cfg_memattr {
 	MEMATTR_WB = 0xff
 };
 
+/* Register-update words in the order selected by the slave header. */
+struct d350_slave_cmd {
+	__le32 header;
+	__le32 ctrl;
+	__le64 src_addr;
+	__le64 dst_addr;
+	__le32 xsize;
+	__le32 xsizehi;
+	__le32 src_transcfg;
+	__le32 dst_transcfg;
+	__le32 xaddrinc;
+	__le32 trigincfg;
+	__le64 link_addr;
+} __packed;
+
+struct d350_hw_cmd {
+	struct d350_slave_cmd *cmd;
+	dma_addr_t dma;
+};
+
 struct d350_desc {
 	struct virt_dma_desc vd;
-	u32 command[16];
+	union {
+		u32 command[16];
+		struct d350_slave_cmd slave;
+	};
+	size_t ncmds;
 	size_t bytes;
 	u8 tsz;
+	struct d350_hw_cmd cmds[] __counted_by(ncmds);
 };
 
 struct d350_chan {
@@ -200,6 +230,7 @@ struct d350_chan {
 
 struct d350 {
 	struct dma_device dma;
+	struct dma_pool *cmd_pool;
 	int nchan;
 	int nreq;
 	struct d350_chan channels[] __counted_by(nchan);
@@ -210,14 +241,34 @@ static inline struct d350_chan *to_d350_chan(struct dma_chan *chan)
 	return container_of(chan, struct d350_chan, vc.chan);
 }
 
+static inline struct d350 *d350_chan_to_dmac(struct d350_chan *dch)
+{
+	return container_of(dch->vc.chan.device, struct d350, dma);
+}
+
 static inline struct d350_desc *to_d350_desc(struct virt_dma_desc *vd)
 {
 	return container_of(vd, struct d350_desc, vd);
 }
 
+static void d350_free_cmds(struct d350 *dmac, struct d350_desc *desc)
+{
+	size_t i;
+
+	for (i = 0; i < desc->ncmds; i++) {
+		if (desc->cmds[i].cmd)
+			dma_pool_free(dmac->cmd_pool, desc->cmds[i].cmd,
+				      desc->cmds[i].dma);
+	}
+}
+
 static void d350_desc_free(struct virt_dma_desc *vd)
 {
-	kfree(to_d350_desc(vd));
+	struct d350_desc *desc = to_d350_desc(vd);
+	struct d350 *dmac = d350_chan_to_dmac(to_d350_chan(vd->tx.chan));
+
+	d350_free_cmds(dmac, desc);
+	kfree(desc);
 }
 
 static struct dma_async_tx_descriptor *d350_prep_memcpy(struct dma_chan *chan,
@@ -611,6 +662,11 @@ static int d350_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	dmac->nchan = nchan;
+	dmac->cmd_pool = dmam_pool_create("dma350-cmd", dev,
+					  sizeof(struct d350_slave_cmd),
+					  SMP_CACHE_BYTES, 0);
+	if (!dmac->cmd_pool)
+		return -ENOMEM;
 
 	reg = readl_relaxed(base + DMAINFO + DMA_BUILDCFG1);
 	dmac->nreq = FIELD_GET(DMA_CFG_NUM_TRIGGER_IN, reg);
@@ -641,7 +697,7 @@ static int d350_probe(struct platform_device *pdev)
 	writel_relaxed(reg | INTREN_ANYCHINTR_EN,
 		       base + DMANSECCTRL + NSEC_CTRL);
 
-	/* Would be nice to have per-channel caps for this... */
+	/* Advertise memset only if every usable channel supports wrap. */
 	memset = true;
 	for (int i = 0; i < nchan; i++) {
 		struct d350_chan *dch = &dmac->channels[i];
@@ -676,6 +732,7 @@ static int d350_probe(struct platform_device *pdev)
 		dch->coherent = coherent;
 		dch->vc.desc_free = d350_desc_free;
 		vchan_init(&dch->vc, &dmac->dma);
+
 	}
 
 	if (memset) {
-- 
2.54.0

