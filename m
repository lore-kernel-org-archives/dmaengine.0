Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679985;
	b=NHSLS7mAGAe3QQ2zyXzr6JJmsQhnn1A6wIJ7uTYGqbUSmOPQ5FJab4BDhyLJkksGVPmZ
	 ajCcB5tdWOunx04o/ktkkS939NlsjlvxTXuvxlr+spcNIOhRHZgwkVus4vPHG5v+6YnV/
	 d4KLYErOKUXfq8QlK4lkzWzbkySnuk2gWNpQ6CKxfigS+vShN9yDe4EADLI5eUFfsW27S
	 gESRkYJiX8AA98NjurX4VjRWnWGkU/HA0qtj/4AbxhXeMc/tdGL7EGL6FdR0yVqpM0kFP
	 ZLeoxb8AU159u+GsUiJ8ckz10y7pHJn3AH9vE1rx/kIb7ifv6VuL8rwxed+jlaA7+lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679985;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0FZEZjweeoQh/WzdaKZc5vp9hh71fywwHY47T+gfrx0=;
	b=V0W/SKGk2gqw2germE6ari0K0UJvuGwx0BMStPS5r55uaDc9tj9Uxvur9Gd0xuIdp61C
	 uShuMep/Shadg6d/Y2MKj2NLqfwz/yDQdpd2gbo5ujvVFZZsAT13xJfNMk/KbI51aJBAG
	 0b43f6PmoL1QyeoLNNMNR/Y15lnR76Cz66Im3AiPLXvrrDcTe8pBliykvY/qV7aA7iCIS
	 hNkDl/Xkr/GiuTBwEPEgAmGD7GXMgdpnQA2pC8FoRaIF/sbmwlpLTcPZjy16dbcRE7V8G
	 6bofJovZp0aaLO+KLMvMVu0H+LcRyThGV/F+Cu53I2MFVCOBDJNtX8QT9q+9A0wJb1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=cjX7UMVT;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C54606A32F;
	Sat, 19 Dec 2026 11:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C54606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=cjX7UMVT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680102;
	bh=0FZEZjweeoQh/WzdaKZc5vp9hh71fywwHY47T+gfrx0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=cjX7UMVTk0o3UWiTANd10rT7ZcafXhP6GP7nMXycwnlJeF8rjSZaIGHJbiYY4hCiB
	 gRjAz/xtnth53z6x55554hKhmF7Kar+ydpobC5fZ615EKSkE9DJL106lRIQW9RGoI5
	 AuP7wLlbjMVb+FkZ/l2u39bV1f1drHDl7qlGjyu+GTh4q9VNhIU5rht6qhT6NVs8HI
	 1RdWHLtTZA5TriuUpvKMhCNonusYJepu9ZnlgSdKUWcVGQrooAWpMfSgGiVf2R3mu+
	 HtEaoIbxcf7+D5sUPlUhnWw2L5zYdAEIXHc7ckPjGhzVVYNdLqCohV3wK7AAhuz/f7
	 oYvxbatCblnVw==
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
Subject: [PATCH v9 13/15] dmaengine: arm-dma350: Add cyclic transfers
Date: Sat, 19 Dec 2026 19:31:10 +0800
Message-ID: <20261219113112.2900649-14-Jelly.Jia@cixtech.com>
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

Build a bounded coherent peripheral command ring and retain its endpoint
mapping until release. Honor DMA_PREP_INTERRUPT for period notifications.

Derive the ring position from the incrementing memory-side address, not
from independently reloaded link and size registers or interrupt counts.
Require a continuous buffer and its one-past end in one 4 GiB window,
disable register reload and REGCLEAR, and reload sizes for each period.
Read a single address word and handle the end-pointer-to-base boundary
explicitly without a cached-residue fallback.

Keep hardware chaining active during position queries and leave error
reporting and descriptor lifetime separate from position calculation.

Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 119 +++++++++++++++++++++++++++++++++------
 1 file changed, 103 insertions(+), 16 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 4927f31fa4657d49d4be5c0aec47addcaf664b68..8df3b84bafeaae9e05099181534d9272e234b505 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -261,6 +261,8 @@ struct d350_desc {
 	size_t ncmds;
 	size_t bytes;
 	u8 tsz;
+	dma_addr_t buf_addr;
+	bool cyclic;
 	struct d350_hw_cmd cmds[] __counted_by(ncmds);
 };
 
@@ -702,6 +704,65 @@ d350_prep_slave_sg(struct dma_chan *dchan, struct scatterlist *sgl,
 	return NULL;
 }
 
+static struct dma_async_tx_descriptor *
+d350_prep_dma_cyclic(struct dma_chan *dchan, dma_addr_t buf_addr,
+		     size_t buf_len, size_t period_len,
+		     enum dma_transfer_direction direction, unsigned long flags)
+{
+	struct d350_chan *dch = to_d350_chan(dchan);
+	struct d350_desc setup = { .direction = direction };
+	struct d350_desc *desc;
+	enum dma_slave_buswidth width;
+	enum ch_ctrl_donetype donetype;
+	dma_addr_t dev_dma_addr;
+	dma_addr_t end;
+	size_t periods;
+	size_t period;
+	u32 maxburst;
+
+	if (!buf_len || !period_len || buf_len % period_len ||
+	    buf_len > U32_MAX || !is_slave_direction(direction))
+		return NULL;
+	periods = buf_len / period_len;
+	if (periods > D350_MAX_CMDS ||
+	    check_add_overflow(buf_addr, (dma_addr_t)buf_len, &end) ||
+	    upper_32_bits(buf_addr) != upper_32_bits(end))
+		return NULL;
+	if (d350_slave_params(dch, &setup, &dev_dma_addr, &width, &maxburst))
+		return NULL;
+	if (!IS_ALIGNED(buf_addr | dev_dma_addr | period_len, width))
+		goto err_unmap;
+
+	desc = d350_alloc_desc(dch, periods, true);
+	if (!desc)
+		goto err_unmap;
+	desc->direction = direction;
+	desc->config = setup.config;
+	desc->dev_addr = setup.dev_addr;
+	desc->mapped = true;
+	desc->bytes = buf_len;
+	desc->cyclic = true;
+	desc->buf_addr = buf_addr;
+	donetype = flags & DMA_PREP_INTERRUPT ?
+		CH_CTRL_DONETYPE_CMD : CH_CTRL_DONETYPE_NONE;
+
+	for (period = 0; period < periods; period++) {
+		dma_addr_t mem = buf_addr + period * period_len;
+		dma_addr_t next = desc->cmds[(period + 1) % periods].dma;
+
+		d350_fill_slave_cmd(dch, desc, desc->cmds[period].cmd, mem,
+				    dev_dma_addr, period_len, true, next,
+				    direction, width, maxburst, donetype);
+	}
+	desc->slave = *desc->cmds[0].cmd;
+
+	return vchan_tx_prep(&dch->vc, &desc->vd, flags);
+
+err_unmap:
+	d350_unmap_peripheral(dch, &setup);
+	return NULL;
+}
+
 static struct dma_async_tx_descriptor *d350_prep_memcpy(struct dma_chan *chan,
 		dma_addr_t dest, dma_addr_t src, size_t len, unsigned long flags)
 {
@@ -934,8 +995,24 @@ static u32 d350_desc_bytes(struct d350_desc *desc)
 	return desc->bytes;
 }
 
+static bool d350_get_cyclic_residue(struct d350_chan *dch, u32 *residue)
+{
+	struct d350_desc *desc = dch->desc;
+	u32 reg = desc->direction == DMA_MEM_TO_DEV ? CH_SRCADDR : CH_DESADDR;
+	u32 offset;
+
+	/* Preparation keeps the whole buffer, including its end, in one window. */
+	offset = readl(dch->base + reg) - lower_32_bits(desc->buf_addr);
+	if (offset > desc->bytes)
+		return false;
+	*residue = desc->bytes - offset;
+	return true;
+}
+
 static bool d350_get_active_residue(struct d350_chan *dch, u32 *residue)
 {
+	if (dch->desc->cyclic)
+		return d350_get_cyclic_residue(dch, residue);
 	if (dch->desc->ncmds)
 		return d350_get_sg_residue(dch, residue);
 
@@ -1090,7 +1167,7 @@ static irqreturn_t d350_irq(int irq, void *data)
 	struct d350_chan *dch = data;
 	struct virt_dma_desc *vd;
 	struct d350_desc *desc;
-	u32 residue;
+	u32 residue = 0;
 	u32 ch_status;
 	u32 irq_status;
 	u32 errinfo = 0;
@@ -1121,26 +1198,34 @@ static irqreturn_t d350_irq(int irq, void *data)
 
 	vd = &desc->vd;
 	if (irq_status & CH_STAT_INTR_ERR) {
-		if (errinfo & (CH_ERRINFO_AXIRDPOISERR | CH_ERRINFO_AXIRDRESPERR))
-			vd->tx_result.result = DMA_TRANS_READ_FAILED;
-		else if (errinfo & CH_ERRINFO_AXIWRRESPERR)
-			vd->tx_result.result = DMA_TRANS_WRITE_FAILED;
-		else
-			vd->tx_result.result = DMA_TRANS_ABORTED;
-
-		/* Fault state has no guaranteed precise residue. */
+		/* Fault/forced-writeback state has no guaranteed precise residue. */
 		residue = d350_desc_bytes(desc);
-		vd->tx_result.residue = residue;
+		if (!desc->cyclic) {
+			if (errinfo & (CH_ERRINFO_AXIRDPOISERR | CH_ERRINFO_AXIRDRESPERR))
+				vd->tx_result.result = DMA_TRANS_READ_FAILED;
+			else if (errinfo & CH_ERRINFO_AXIWRRESPERR)
+				vd->tx_result.result = DMA_TRANS_WRITE_FAILED;
+			else
+				vd->tx_result.result = DMA_TRANS_ABORTED;
+			vd->tx_result.residue = residue;
+		}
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
@@ -1234,6 +1319,7 @@ static int d350_probe(struct platform_device *pdev)
 	dma_cap_set(DMA_MEMCPY, dmac->dma.cap_mask);
 	dmac->dma.device_prep_dma_memcpy = d350_prep_memcpy;
 	dmac->dma.device_prep_slave_sg = d350_prep_slave_sg;
+	dmac->dma.device_prep_dma_cyclic = d350_prep_dma_cyclic;
 	dmac->dma.device_pause = d350_pause;
 	dmac->dma.device_resume = d350_resume;
 	dmac->dma.device_terminate_all = d350_terminate_all;
@@ -1294,6 +1380,7 @@ static int d350_probe(struct platform_device *pdev)
 
 		if (d350_slave_supported(dch)) {
 			dma_cap_set(DMA_SLAVE, dmac->dma.cap_mask);
+			dma_cap_set(DMA_CYCLIC, dmac->dma.cap_mask);
 			dmac->dma.directions |= BIT(DMA_MEM_TO_DEV) |
 						BIT(DMA_DEV_TO_MEM);
 		}
-- 
2.54.0

