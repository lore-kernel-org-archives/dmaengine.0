Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245818;
	b=UQO712JvPjGQSlZ0mXvZdbZe9BMrKZKVcWlhwCKEmFiVghXYiPKqvKG7Dc55eVp2bBWZ
	 eDb+ruu2sH96NNWalzbRnISOofDqcT4az8llXXmamhWuPnu//oKzFMF6H7ULbksLfMRId
	 LXvk3UekrGiJtxp8QItuz5YmUf5ryJRMrnQYEabgf1FZ2hdQQh9K4uyOLZiwHQBtNRhev
	 JJCa0Q6/rSHAcNwMOUM+HoQRF+lf3DlMFTfFpp6aILUITgAQsV5jspczfqaVWx5i0ka+Z
	 TZKzOIp4Il52+68pmoG9JwpjXboDRHjMmK3go6touq5qbTrBE1lJFhtc36qolP1iZ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245818;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9O7ASVKl56i53rvcXLNrEJWY98i+V9JP/vd9URhJ0Xs=;
	b=r6zjZzmh/Py2F+LglP1pMuvjKOSPy9JLLtqNL2qAhTeyV2zWaEuYL/Csk4VJuLafj/wd
	 hR8cdpZ4KURAiMRuFbw3qtNFO8HFxXJl2G+o/xtpE60K12oD+uGn7wEAkmcCSlJTonf0d
	 zzGijsrk1lvY+fyDRVDAF+8PekoCSdby6gx6KpaUykCrgsevTnwE95u6ZudBRSmMFSZ2C
	 BwjRbvmCZ6JOlnxtd9c7Zi/O1qhmPilrzmpkPrDzCDyQKp1rONzMyUt8K9mQfNxtjqkr6
	 Yh1DqosnBwZCdS+Cm0FsZzKdNTJb4qaIMT/A33kVfsPZ5O9RZGSNbwfGY8xAK3OMrRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=GHdTdNGg;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B19606A687;
	Mon, 14 Dec 2026 10:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1B19606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=GHdTdNGg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245931;
	bh=9O7ASVKl56i53rvcXLNrEJWY98i+V9JP/vd9URhJ0Xs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GHdTdNGgu4jSW/+1LgcCa5FC+nSo0qDIktiQvg0lG/2ZkcoX3KqtvvkTxFdTlF0IA
	 I/kPlsOdt6Td4dNUUwaMs0Ui48P/5u0R19+naKbT3R56IvXd5yijLLpZpRQoB4Rp6m
	 KfCa7jZ+7yyhuaDivCmLM4aemyc4HEWGoKl1zxTR64SKqxzCIxx6XH2D0vXJUsyeQD
	 wJ8lNN61yBjeitbdb3Tif37dwCPoqUFTgrbv2Ff9V/Hgenj85AIrTFTUB89mJE5n8g
	 sdp84Al9g5cX4GjHR8AMcrDwc0e2gP5d9SaY39TDjWkj4zyqq5whDRJG06TrcqV79v
	 yNhO6AMs0HAAg==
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
Subject: [PATCH v8 13/15] dmaengine: arm-dma350: Add cyclic transfers
Date: Mon, 14 Dec 2026 18:56:30 +0800
Message-ID: <20261214105632.1938335-14-jelly.jia@cixtech.com>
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

Build a coherent command ring for a peripheral buffer and report period
completion through virt-dma cyclic callbacks. Derive residue from the
hardware link pointer instead of counting interrupts, since completions
can coalesce.

Validate period and buffer lengths before constructing the ring and
retain the descriptor's mapped peripheral configuration until release.
Terminate an errored cyclic descriptor without completing it as ordinary
queued work.

Link: https://lore.kernel.org/axMZG43wX_tu2Qu7@SMW015318/
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 152 ++++++++++++++++++++++++++++++++++++---
 1 file changed, 143 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index dea89099aa3f..2baa6b7a1dee 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -241,7 +241,10 @@ struct d350_desc {
 	struct d350_peripheral_config *config;
 	size_t ncmds;
 	size_t bytes;
+	size_t period_len;
+	size_t periods;
 	u8 tsz;
+	bool cyclic;
 	struct d350_hw_cmd cmds[] __counted_by(ncmds);
 };
 
@@ -662,6 +665,59 @@ d350_prep_slave_sg(struct dma_chan *dchan, struct scatterlist *sgl,
 	return NULL;
 }
 
+static struct dma_async_tx_descriptor *
+d350_prep_dma_cyclic(struct dma_chan *dchan, dma_addr_t buf_addr,
+		     size_t buf_len, size_t period_len,
+		     enum dma_transfer_direction direction, unsigned long flags)
+{
+	struct d350_chan *dch = to_d350_chan(dchan);
+	struct d350_desc *desc;
+	dma_addr_t dev_dma_addr;
+	enum dma_slave_buswidth width;
+	size_t period;
+	u32 maxburst;
+
+	if (!buf_len || !period_len || buf_len % period_len ||
+	    buf_len > U32_MAX || !is_slave_direction(direction))
+		return NULL;
+
+	desc = kzalloc(struct_size(desc, cmds, buf_len / period_len), GFP_NOWAIT);
+	if (!desc)
+		return NULL;
+
+	desc->direction = direction;
+	if (d350_slave_params(dch, desc, &dev_dma_addr, &width, &maxburst))
+		goto err_free_desc;
+
+	if (!IS_ALIGNED(buf_addr | dev_dma_addr | period_len, width))
+		goto err_free_desc;
+
+	desc->bytes = buf_len;
+	desc->period_len = period_len;
+	desc->periods = buf_len / period_len;
+	desc->cyclic = true;
+
+	if (d350_alloc_cmds(dchan, desc, desc->periods))
+		goto err_free_desc;
+
+	for (period = 0; period < desc->periods; period++) {
+		dma_addr_t mem = buf_addr + period * period_len;
+		dma_addr_t next = desc->cmds[(period + 1) % desc->periods].dma;
+
+		d350_fill_slave_cmd(dch, desc, desc->cmds[period].cmd, mem,
+				    dev_dma_addr, period_len, true, next,
+				    direction, width, maxburst, CH_CTRL_DONETYPE_CMD);
+	}
+
+	return vchan_tx_prep(&dch->vc, &desc->vd, flags);
+
+err_free_desc:
+	d350_config_put(desc->config);
+	kfree(desc);
+
+	return NULL;
+}
+
 static struct dma_async_tx_descriptor *d350_prep_memcpy(struct dma_chan *chan,
 		dma_addr_t dest, dma_addr_t src, size_t len, unsigned long flags)
 {
@@ -908,6 +964,74 @@ static u32 d350_desc_bytes(struct d350_desc *desc)
 	return desc->bytes;
 }
 
+static u32 d350_get_cyclic_residue(struct d350_chan *dch)
+{
+	struct d350_desc *desc = dch->desc;
+	size_t period;
+	size_t next;
+	u32 linkaddr;
+	u32 linkaddrhi;
+	u32 xsize;
+	u32 xsizehi;
+	u32 hi_new;
+	u32 lo_new;
+	u64 next_cmd;
+	u64 remaining;
+	int retries = 3;
+
+	/*
+	 * Locate the current period from the next command's address rather than
+	 * counting interrupts, since multiple period completions may share a
+	 * pending DONE interrupt.
+	 */
+	do {
+		linkaddrhi = readl_relaxed(dch->base + CH_LINKADDRHI);
+		linkaddr = readl_relaxed(dch->base + CH_LINKADDR);
+		hi_new = readl_relaxed(dch->base + CH_LINKADDRHI);
+		if (linkaddrhi != hi_new)
+			continue;
+
+		xsizehi = readl_relaxed(dch->base + CH_XSIZEHI);
+		xsize = readl_relaxed(dch->base + CH_XSIZE);
+		hi_new = readl_relaxed(dch->base + CH_XSIZEHI);
+		if (xsizehi != hi_new)
+			continue;
+
+		/* Retry if the link changed while reading the remaining size. */
+		lo_new = readl_relaxed(dch->base + CH_LINKADDR);
+		hi_new = readl_relaxed(dch->base + CH_LINKADDRHI);
+		if (linkaddrhi != hi_new || linkaddr != lo_new)
+			continue;
+
+		next_cmd = (linkaddr & ~CH_LINKADDR_EN) |
+			   ((u64)linkaddrhi << 32);
+		for (next = 0; next < desc->periods; next++)
+			if (next_cmd == desc->cmds[next].dma)
+				break;
+		if (next == desc->periods)
+			continue;
+
+		remaining = FIELD_GET(CH_XY_DES, xsize) |
+			    ((u64)FIELD_GET(CH_XY_DES, xsizehi) << 16);
+		remaining <<= desc->tsz;
+		if (remaining > desc->period_len)
+			continue;
+
+		period = next ? next - 1 : desc->periods - 1;
+		return desc->bytes - (period + 1) * desc->period_len + remaining;
+	} while (--retries);
+
+	return dch->residue;
+}
+
+static u32 d350_get_active_residue(struct d350_chan *dch)
+{
+	if (dch->desc->cyclic)
+		return d350_get_cyclic_residue(dch);
+
+	return d350_get_sg_residue(dch);
+}
+
 static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie,
 				      struct dma_tx_state *state)
 {
@@ -922,7 +1046,7 @@ static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie
 		if (cookie == dch->cookie) {
 			status = dch->status;
 			if (status == DMA_IN_PROGRESS || status == DMA_PAUSED)
-				dch->residue = d350_get_sg_residue(dch);
+				dch->residue = d350_get_active_residue(dch);
 			residue = dch->residue;
 		} else {
 			vd = vchan_find_desc(&dch->vc, cookie);
@@ -1049,7 +1173,7 @@ static irqreturn_t d350_irq(int irq, void *data)
 	struct d350_chan *dch = data;
 	struct virt_dma_desc *vd;
 	struct d350_desc *desc;
-	u32 residue;
+	u32 residue = 0;
 	u32 ch_status;
 	u32 irq_status;
 	u32 errinfo = 0;
@@ -1082,18 +1206,26 @@ static irqreturn_t d350_irq(int irq, void *data)
 		else
 			vd->tx_result.result = DMA_TRANS_ABORTED;
 
-		residue = d350_get_sg_residue(dch);
+		residue = d350_get_active_residue(dch);
 		vd->tx_result.residue = residue;
 		dch->status = DMA_ERROR;
 		dch->residue = residue;
 		dch->desc = NULL;
-		vchan_cookie_complete(vd);
+		if (desc->cyclic)
+			vchan_terminate_vdesc(vd);
+		else
+			vchan_cookie_complete(vd);
 	} else {
-		dch->status = DMA_COMPLETE;
-		dch->residue = 0;
-		dch->desc = NULL;
-		vchan_cookie_complete(vd);
-		d350_start_next(dch);
+		if (desc->cyclic) {
+			dch->residue = d350_get_cyclic_residue(dch);
+			vchan_cyclic_callback(vd);
+		} else {
+			dch->status = DMA_COMPLETE;
+			dch->residue = 0;
+			dch->desc = NULL;
+			vchan_cookie_complete(vd);
+			d350_start_next(dch);
+		}
 	}
 
 	return IRQ_HANDLED;
@@ -1191,6 +1323,7 @@ static int d350_probe(struct platform_device *pdev)
 	dma_cap_set(DMA_MEMCPY, dmac->dma.cap_mask);
 	dmac->dma.device_prep_dma_memcpy = d350_prep_memcpy;
 	dmac->dma.device_prep_slave_sg = d350_prep_slave_sg;
+	dmac->dma.device_prep_dma_cyclic = d350_prep_dma_cyclic;
 	dmac->dma.device_pause = d350_pause;
 	dmac->dma.device_resume = d350_resume;
 	dmac->dma.device_terminate_all = d350_terminate_all;
@@ -1245,6 +1378,7 @@ static int d350_probe(struct platform_device *pdev)
 
 		if (d350_slave_supported(dch)) {
 			dma_cap_set(DMA_SLAVE, dmac->dma.cap_mask);
+			dma_cap_set(DMA_CYCLIC, dmac->dma.cap_mask);
 			dmac->dma.directions |= BIT(DMA_MEM_TO_DEV) |
 						BIT(DMA_DEV_TO_MEM);
 		}
-- 
2.54.0

