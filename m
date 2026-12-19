Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679963;
	b=pezIqyBsEitpWyKzeyZS/3mtwHZXtlKZo/xFlMmUbytcDFe/ZMdqZAwlk8BNS8T+YJUj
	 ESvNwfD4/2WgJ/lPc0bu2nPGSRve/y+eZaTq4aFtJrgSGtGAE5YibixL8BeUKTMuE+jU3
	 TfejfH2nFtbp7FASvG0ge4y+eLnUsk8UWONgSuAQT2v4xkz4tYjwmaEBbNmaUGliHHpGh
	 zwOSEITuugONdqFS5NknL0n8+Xvrp3bIO845dSIXT1LLrrme7pztjy+sTCWwJC5nOSTA3
	 nl9VvxRfWNvrDXTCUlPffmeWI8Pgp5M9F1cTL4r7e5gg94JEHapUNBpuFVK5XQoZBmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679963;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z4X4jaEI8l6JjPmkT+IRJJr5xXDr7LLtYsrFgehdnjs=;
	b=ctatsKKpi/DUy3MOHY1xmqri2oAR6dLCwU2GQspNo/aLA5A9aSe+l7QFRymFNx8rkkLn
	 N8o9//rxyy8s4IyO15lKMQV3IZ7LVV4VIiflgPktWAEOlUTQWnpMoh1HpBMFpwsPnPatE
	 EpPnzRTKuNvPu78rQNs6Na51vF1GapRZmokItHlYoThrrCWwC6vtdQ7PzGToetf6C0oK4
	 mgldM8SGWCSnQt0Kcn2Q9Dsmo384AIJYnlGLvPZpd2cKT8S+vukhzYg7+Tkj2JRfpsvCS
	 yejmDRaOxahiAJ7Klr7USLviHPH1SeteasFr9dZSmkXSmTgDGmOUqzR4YZeZ12MLy+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=SVHxgG8n;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A863A606A339;
	Sat, 19 Dec 2026 11:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A863A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=SVHxgG8n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680081;
	bh=z4X4jaEI8l6JjPmkT+IRJJr5xXDr7LLtYsrFgehdnjs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=SVHxgG8ngyfbAyOFkW2lsttdQ6hJvsFd1tzflTQ59Z9XOPUAesoe9KL7xPyomQ0Z7
	 DHX6ATlV1mVjxexTGHDlxFvLST3sWGWqSbGXCEwxD2svGPyQGwZ1bG1Hxr1MUOVd6k
	 u0jg6tQtUH/h/6+d173dlJugdJ4ETxZP23vIwCeoyJDZf2X/5/14w8p61YXSxDnoE0
	 HM2dW8qNL82TDWh+uWPt2A9ByUlrMGLquXYC3u9BhL4eWrX4W19HzoqVNGcQ7C1LbS
	 qvJOs4K/OsDDbBVGXk5hzwVx0BNMGCuo9T24QVMbsbPoQaf12Bi3rUn96V4Y8nOEdB
	 TrOUNSfz/SNeA==
From: Jelly Jia <Jelly.Jia@cixtech.com>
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
	jelly.jia@cixtech.com,
	joakim.zhang@cixtech.com
Subject: [PATCH v9 10/15] dmaengine: arm-dma350: Add linked-command pool infrastructure
Date: Sat, 19 Dec 2026 19:31:07 +0800
Message-ID: <20261219113112.2900649-11-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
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

Hardware command fetches need DMA-coherent storage with the register
words in header order. Keep those commands separate from CPU-only
descriptor metadata and the first command loaded through registers.

Provide bounded per-channel command-pool allocation and matching release
for prepared descriptors. Keep partial-allocation unwind complete and
separate the logical transfer limit from hardware command storage.

Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 121 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 116 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 29a9a5e2414467fada00469a5d57dc74631b6384..ed8272be8615a3b398009e2b9ecc11501db0aa6b 100644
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
@@ -52,6 +57,9 @@
 /* Engineering wait budget, not a hardware response-time limit. */
 #define D350_STOP_TIMEOUT_US	10000
 
+/* Bound atomic preparation work and command metadata. */
+#define D350_MAX_CMDS		256
+
 #define CH_STATUS		0x04
 #define CH_STAT_RESUMEWAIT	BIT(21)
 #define CH_STAT_PAUSED		BIT(20)
@@ -178,11 +186,45 @@ enum ch_cfg_memattr {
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
+/* An empty command changes only CTRL and the next-command pointer. */
+struct d350_bridge_cmd {
+	__le32 header;
+	__le32 ctrl;
+	__le64 link_addr;
+} __packed;
+
+struct d350_hw_cmd {
+	struct d350_slave_cmd *cmd;
+	dma_addr_t dma;
+	struct d350_bridge_cmd *bridge;
+	dma_addr_t bridge_dma;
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
@@ -197,6 +239,7 @@ struct d350_chan {
 	bool has_trig;
 	bool has_wrap;
 	bool coherent;
+	struct dma_pool *cmd_pool;
 };
 
 struct d350 {
@@ -211,14 +254,76 @@ static inline struct d350_chan *to_d350_chan(struct dma_chan *chan)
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
 
+static void d350_free_cmds(struct d350_chan *dch, struct d350_desc *desc)
+{
+	size_t i;
+
+	for (i = 0; i < desc->ncmds; i++) {
+		if (desc->cmds[i].cmd)
+			dma_pool_free(dch->cmd_pool, desc->cmds[i].cmd,
+				      desc->cmds[i].dma);
+		if (desc->cmds[i].bridge)
+			dma_pool_free(dch->cmd_pool, desc->cmds[i].bridge,
+				      desc->cmds[i].bridge_dma);
+	}
+}
+
+static struct d350_desc *d350_alloc_desc(struct d350_chan *dch,
+					 size_t ncmds, bool ring)
+{
+	struct d350_desc *desc;
+	size_t i;
+
+	if (ncmds > D350_MAX_CMDS)
+		return NULL;
+
+	desc = kzalloc_flex(*desc, cmds, ncmds, GFP_NOWAIT);
+	if (!desc)
+		return NULL;
+	desc->ncmds = ncmds;
+	for (i = 0; i < ncmds; i++) {
+		struct d350_hw_cmd *hw = &desc->cmds[i];
+
+		/* The first linear command is loaded directly from CPU memory. */
+		if (ring || i) {
+			hw->cmd = dma_pool_alloc(dch->cmd_pool, GFP_NOWAIT,
+						 &hw->dma);
+			if (!hw->cmd)
+				goto err_free;
+		}
+		if (!ring && i + 1 < ncmds) {
+			hw->bridge = dma_pool_alloc(dch->cmd_pool, GFP_NOWAIT,
+						    &hw->bridge_dma);
+			if (!hw->bridge)
+				goto err_free;
+		}
+	}
+
+	return desc;
+
+err_free:
+	d350_free_cmds(dch, desc);
+	kfree(desc);
+	return NULL;
+}
+
 static void d350_desc_free(struct virt_dma_desc *vd)
 {
-	kfree(to_d350_desc(vd));
+	struct d350_desc *desc = to_d350_desc(vd);
+	struct d350_chan *dch = to_d350_chan(vd->tx.chan);
+
+	d350_free_cmds(dch, desc);
+	kfree(desc);
 }
 
 static struct dma_async_tx_descriptor *d350_prep_memcpy(struct dma_chan *chan,
@@ -230,7 +335,7 @@ static struct dma_async_tx_descriptor *d350_prep_memcpy(struct dma_chan *chan,
 	u16 xsizehi;
 	u32 *cmd;
 
-	desc = kzalloc_obj(*desc, GFP_NOWAIT);
+	desc = d350_alloc_desc(dch, 0, false);
 	if (!desc)
 		return NULL;
 
@@ -271,7 +376,7 @@ static struct dma_async_tx_descriptor *d350_prep_memset(struct dma_chan *chan,
 	u16 xsizehi;
 	u32 *cmd;
 
-	desc = kzalloc_obj(*desc, GFP_NOWAIT);
+	desc = d350_alloc_desc(dch, 0, false);
 	if (!desc)
 		return NULL;
 
@@ -657,7 +762,7 @@ static int d350_probe(struct platform_device *pdev)
 	writel_relaxed(reg | INTREN_ANYCHINTR_EN,
 		       base + DMANSECCTRL + NSEC_CTRL);
 
-	/* Would be nice to have per-channel caps for this... */
+	/* Advertise memset only if every usable channel supports wrap. */
 	memset = true;
 	for (int i = 0; i < nchan; i++) {
 		struct d350_chan *dch = &dmac->channels[i];
@@ -690,6 +795,12 @@ static int d350_probe(struct platform_device *pdev)
 		writel_relaxed(reg, dch->base + CH_LINKATTR);
 
 		dch->coherent = coherent;
+		dch->cmd_pool = dmam_pool_create("dma350-cmd", dev,
+						 sizeof(struct d350_slave_cmd),
+						 SMP_CACHE_BYTES, 0);
+		if (!dch->cmd_pool)
+			return -ENOMEM;
+
 		dch->vc.desc_free = d350_desc_free;
 		vchan_init(&dch->vc, &dmac->dma);
 	}
-- 
2.54.0

