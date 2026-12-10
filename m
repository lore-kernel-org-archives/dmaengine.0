Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937974;
	b=VqwSAk/tOvgslQ5fcP9Av8k77wRNURLQBoUrHj5FHy79Kkld3QPZpgYzMFiIW6EF4r58
	 14CYcGKXWuwaKClj9jCB+bzjJkHzWOC+Aaj3SqHpKaV3RfZWbb6OMRDOXAXjV0pN8mqwr
	 2otdVYLQ4jscmsFVPXULfq+P2nRNahG2kHxwLOqv+kI2RcR5480hZe61bz9T0aAnn94SL
	 HAJ1/FpAr4DvcKIfs6ft6aFuDCEBhgKVPZsHpNjo2xGyJ/oAY16xAV8jqAfbT/jvl3w0q
	 n4NACFFEpa32nt61k4A/kc8/OryflRgS3ca53r77a2es1K+8L4KuCnXNIwRZsr78GAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937974;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Dh5X5zbYCfEKVqv7V+7NGXZSqFqXL2+uzgRpoLTK1AE=;
	b=NdpEDYxj5FRudGOVYka66tOKRV0LzIvDZEgVQuwmEDFMrAn8DvqLfcdgE4Gr6PfAbDUl
	 nsGGUOK+pUaIs/00LV/EloLcXQGGW690nqDnqwPc/YU41cI1FcLdPeDZYevVZBw6S2TS/
	 4xgpim9Td1Fk6tJ4vIoCQJbDQ1OjcZPjLOHFM6Jbe7D0jqK1MalDAKEBisQO6hYkxZBop
	 NqMUTH0YrrkC1V+ydYruBLRiX/MFT1Ey2ZWVP6eTOC5mSo5p05Eau9MsJMT/UxHnqv6hD
	 ciCiiyobpkDWBJTV5mGcYSBdT8mGdRz5hQcQeHEBKqYcW7P4PSsCbtJJHf1OJDxWAhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=21rucL4H;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=AYUyTcL3;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E79D606A693;
	Thu, 10 Dec 2026 21:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E79D606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=21rucL4H;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=AYUyTcL3
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937964; bh=Dh5X5zbYCfEKVqv7V+7NGXZ
	SqFqXL2+uzgRpoLTK1AE=; b=21rucL4HjT8DFKpZ2UYCWJHFKCBNkMoiUJRQGWoESyA83+LnxY
	4/LvWwJ37thPaqdZP0YTJ4Jkb340TQ+vU1BQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796937964; bh=Dh5X5zbYCfEKVqv7V+7NGXZ
	SqFqXL2+uzgRpoLTK1AE=; b=AYUyTcL3v5IUMbAbjy50KDR/OEosjWsRV9DbAlAZnefL0I3eGl
	kWjTjoKFYiaj1hWgBZZfnTi6fltIqBfc+qBokzve+cjeNPsKgtJjLvYIY+1D6XkoJ+N6xewN/E9
	JmN9eN1W7cui8iMqdjNbWSq4VxqNn1ZQSLRM/+mFiHbIA1FIfCVpiXuZhgEdM5kHKjB1YlwAA8y
	YGkfNoJ2tXHQZOAVpdxZMEw+v7UfBePg8obk+lDfjWqMlp7FMU+ATdF/Gx7CtVM5H7nPbGmebYT
	K7Nl4LE0IyU2Gwz0fjMGawRr26anjlwF93PSHsOxj6etCCgG6EonWnvjjcI0m/337Zg==;
Message-Instance: m=1; h=sha256:9ltoS84OVrrwBx3dnqGrZAx5ah3LPEANBAuPY8AH
	BHQ=:ZvH39qw0E0s79Yd9lV29BZoYPu9ecAfnqGXUyIW0DiE=;
DKIM2-Signature: i=1; m=1; t=1796937964; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,
	PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0
	QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtv
	bnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVs
	Lm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRk
	ZXZAbHVubi5jaD4=,PHBhYmVuaUByZWRoYXQuY29tPg==,PGRldmljZXRyZWVAdmdlci5rZXJu
	ZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+,PGxpbnV4LWFybS1tc21Admdl
	ci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2
	Z2VyLmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:n/606F5GKA0NVdD/
	x8UvymKHL2w7/ZrvgQuwy8r7vmoEbTEF+rt+m4IgHNrZUVCERNvaNc63+jlwrA21mUigAg==|
	v2-mldsa44-20261206:mldsa44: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
	8gAAAAAAABEnPUo=|v2-rsa-20261206:rsa-sha256:OIvf6VxWyWqSdtXcrvILofgR7Vq0
	8H1+ClEFYgsRF+JU/PlixNJx0hvXYadalUsooKC8fGwZ1IFlB4MXHIiQ8yhNuEichRr5oSYB
	MbiAiPLtThWf4qikK4WmVC/9pTT5JH5x1J+9UBjMdMXlB+WuF3gX7jSaLfTHe7VjWRo4wc31
	JvWA4pMWUMVa+1J08Ca2I0tB3y+BDwPW3ugnkriorv8m/Qo4h8PHkhvvOoZF0AW3+lkq8lty
	t0sdtR3s7/fRaZNC7BzxNXoHEcjB3nm/SqQH0awRdb1h86A0a5OwLd/oBOOCyvCGSXodJ4uT
	d5yZyMDWUh1vPvswmgKNnLoxFg==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Fri, 11 Dec 2026 00:25:58 +0300
Subject: [PATCH v2 04/14] dmaengine: qcom: bam_dma: add a runtime
 configuration API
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
Message-Id: <20261211-qcom-ipa2-support-v2-4-262afa3b27bc@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796937958; l=14496;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=ZvH39qw0E0s79Yd9lV29BZoYPu9ecAfnqGXUyIW0DiE=;
 b=dtc2pr85MJcaShJDVrnDjaA/hc8nsC0gvCDcfTqTkIJ7I1TNOdFsfkeeKdMElbLUkKE6Ht1nf
 C133ZWLxriLA1YcOVDnFj7cBbQam5NR17fI/uPhDXJv9Ryt3Cx+zKnM
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x uses BAM as its DMA transport, and its BAM instance needs a
configuration that differs from the BAM instances used by other DMA
clients: a reduced set of global workaround bits (no cache-miss error
responses, no local clock gating, no cancelled-writeback messages),
fixed per-pipe event and global descriptor-count thresholds, and
interrupt descriptors rather than end-of-transfer descriptors on RX.

Let the DMA client provide that configuration at runtime instead of
describing it in device tree: add bam_dma_set_config(), which a client
calls with the BAM_CTRL workaround bits to clear, the BAM_CNFG_BITS
value, the event and descriptor-count thresholds, and whether RX pipes
use interrupt descriptors.  The engine programs the registers as given
and stays agnostic of which client it serves; an instance that is never
configured keeps the previous defaults.  The descriptor-count threshold
is global, so once a client has fixed it the per-channel slave maxburst
no longer overwrites it.

Refactor the interrupt handling into bam_chan_process_done(), which
retires the descriptors a channel's hardware has finished with, and
export it to clients as bam_dma_poll(): some BAM instances never raise
their completion interrupt (the IPA BAM on some Qualcomm SoCs is one),
so clients can poll periodically to process finished descriptors and
complete their cookies.

Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/dma/qcom/bam_dma.c       | 265 ++++++++++++++++++++++++++++++---------
 include/linux/dma/qcom_bam_dma.h |  31 +++++
 2 files changed, 235 insertions(+), 61 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index d3db2c0978a8..d0314cf22f93 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -41,6 +41,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+
 #include <linux/scatterlist.h>
 #include <linux/slab.h>
 
@@ -420,6 +421,7 @@ struct bam_device {
 	u32 ee;
 	bool controlled_remotely;
 	bool powered_remotely;
+	struct bam_dma_config config;
 	u32 active_channels;
 
 	const struct reg_offset_data *layout;
@@ -467,16 +469,20 @@ static void bam_reset(struct bam_device *bdev)
 	/* make sure previous stores are visible before enabling BAM */
 	wmb();
 
+	if (bdev->config.ctrl_clr)
+		val &= ~bdev->config.ctrl_clr;
+
 	/* enable bam */
 	val |= BAM_EN;
 	writel_relaxed(val, bam_addr(bdev, 0, BAM_CTRL));
 
-	/* set descriptor threshold, start with 4 bytes */
-	writel_relaxed(DEFAULT_CNT_THRSHLD,
-			bam_addr(bdev, 0, BAM_DESC_CNT_TRSHLD));
+	/* set the descriptor count threshold */
+	writel_relaxed(bdev->config.desc_threshold ?: DEFAULT_CNT_THRSHLD,
+		       bam_addr(bdev, 0, BAM_DESC_CNT_TRSHLD));
 
-	/* Enable default set of h/w workarounds, ie all except BAM_FULL_PIPE */
-	writel_relaxed(BAM_CNFG_BITS_DEFAULT, bam_addr(bdev, 0, BAM_CNFG_BITS));
+	/* Enable the workaround bits the client configured */
+	writel_relaxed(bdev->config.cnfg_bits ?: BAM_CNFG_BITS_DEFAULT,
+			bam_addr(bdev, 0, BAM_CNFG_BITS));
 
 	/* enable irqs for errors */
 	writel_relaxed(BAM_ERROR_EN | BAM_HRESP_ERR_EN,
@@ -486,6 +492,49 @@ static void bam_reset(struct bam_device *bdev)
 	writel_relaxed(BAM_IRQ_MSK, bam_addr(bdev, 0, BAM_IRQ_SRCS_MSK_EE));
 }
 
+/**
+ * bam_dma_set_config() - configure a BAM instance at runtime
+ * @dma_dev:	the dma_device of the BAM instance to configure
+ * @config:	configuration values; zero fields keep the defaults
+ *
+ * A DMA client that needs a non-default hardware configuration calls this
+ * before queuing transfers.  The engine programs the registers as given
+ * and stays agnostic of which client it serves.  It is safe to call after
+ * the instance has already been reset; the values are re-applied.
+ */
+int bam_dma_set_config(struct dma_device *dma_dev,
+		       const struct bam_dma_config *config)
+{
+	struct bam_device *bdev = container_of(dma_dev, struct bam_device,
+					       common);
+	u32 val;
+	int ret;
+
+	if (config->desc_threshold > 0xffff ||
+	    config->event_threshold > 0xffff)
+		return -EINVAL;
+
+	ret = pm_runtime_resume_and_get(bdev->dev);
+	if (ret < 0)
+		return ret;
+
+	bdev->config = *config;
+
+	val = readl_relaxed(bam_addr(bdev, 0, BAM_CTRL));
+	val &= ~bdev->config.ctrl_clr;
+	writel_relaxed(val, bam_addr(bdev, 0, BAM_CTRL));
+
+	writel_relaxed(bdev->config.desc_threshold ?: DEFAULT_CNT_THRSHLD,
+		       bam_addr(bdev, 0, BAM_DESC_CNT_TRSHLD));
+	writel_relaxed(bdev->config.cnfg_bits ?: BAM_CNFG_BITS_DEFAULT,
+		       bam_addr(bdev, 0, BAM_CNFG_BITS));
+
+	pm_runtime_put_autosuspend(bdev->dev);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(bam_dma_set_config);
+
 /**
  * bam_reset_channel - Reset individual BAM DMA channel
  * @bchan: bam channel
@@ -534,6 +583,12 @@ static void bam_chan_init_hw(struct bam_chan *bchan,
 	writel_relaxed(BAM_FIFO_SIZE,
 			bam_addr(bdev, bchan->id, BAM_P_FIFO_SIZES));
 
+	/* Program the client-configured event threshold on each pipe */
+	if (bdev->config.event_threshold)
+		writel_relaxed(bdev->config.event_threshold,
+			       bam_addr(bdev, bchan->id,
+					BAM_P_EVNT_GEN_TRSHLD));
+
 	/* enable the per pipe interrupts, enable EOT, ERR, and INT irqs */
 	writel_relaxed(P_DEFAULT_IRQS_EN,
 			bam_addr(bdev, bchan->id, BAM_P_IRQ_EN));
@@ -699,8 +754,17 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
 	if (flags & DMA_PREP_FENCE)
 		async_desc->flags |= DESC_FLAG_NWD;
 
-	if (flags & DMA_PREP_INTERRUPT)
-		async_desc->flags |= DESC_FLAG_EOT;
+	if (flags & DMA_PREP_INTERRUPT) {
+		/*
+		 * A client may configure RX pipes to use an interrupt
+		 * descriptor instead of an end-of-transfer one; TX and
+		 * commands always use end-of-transfer.
+		 */
+		if (bdev->config.rx_int_desc && direction == DMA_DEV_TO_MEM)
+			async_desc->flags |= DESC_FLAG_INT;
+		else
+			async_desc->flags |= DESC_FLAG_EOT;
+	}
 
 	async_desc->num_desc = num_alloc;
 	async_desc->curr_desc = async_desc->desc;
@@ -887,75 +951,149 @@ static void bam_update_rx_result(struct bam_chan *bchan,
 }
 
 /**
- * process_channel_irqs - processes the channel interrupts
- * @bdev: bam controller
- *
- * This function processes the channel interrupts
+ * bam_chan_process_done_locked - retire descriptors the hardware has finished with
+ * @bchan: BAM channel to process
  *
+ * The channel lock must be held, and register access requires the BAM
+ * clock to be enabled (runtime PM).
  */
-static u32 process_channel_irqs(struct bam_device *bdev)
+static void bam_chan_process_done_locked(struct bam_chan *bchan)
 {
-	u32 i, srcs, pipe_stts, offset, avail;
+	struct bam_device *bdev = bchan->bdev;
+	u32 pipe_stts, offset, avail;
 	struct bam_async_desc *async_desc, *tmp;
+	u32 i = bchan->id;
 
-	srcs = readl_relaxed(bam_addr(bdev, 0, BAM_IRQ_SRCS_EE));
+	/* clear pipe irq */
+	pipe_stts = readl_relaxed(bam_addr(bdev, i, BAM_P_IRQ_STTS));
 
-	/* return early if no pipe/channel interrupts are present */
-	if (!(srcs & P_IRQ))
-		return srcs;
+	writel_relaxed(pipe_stts, bam_addr(bdev, i, BAM_P_IRQ_CLR));
 
-	for (i = 0; i < bdev->num_channels; i++) {
-		struct bam_chan *bchan = &bdev->channels[i];
+	if (!bchan->initialized)
+		return;
 
-		if (!(srcs & BIT(i)))
-			continue;
+	offset = readl_relaxed(bam_addr(bdev, i, BAM_P_SW_OFSTS)) &
+			       P_SW_OFSTS_MASK;
+	offset /= sizeof(struct bam_desc_hw);
 
-		/* clear pipe irq */
-		pipe_stts = readl_relaxed(bam_addr(bdev, i, BAM_P_IRQ_STTS));
+	/* Number of bytes available to read */
+	avail = CIRC_CNT(offset, bchan->head, MAX_DESCRIPTORS + 1);
 
-		writel_relaxed(pipe_stts, bam_addr(bdev, i, BAM_P_IRQ_CLR));
+	if (offset < bchan->head)
+		avail--;
 
-		guard(spinlock_irqsave)(&bchan->vc.lock);
+	list_for_each_entry_safe(async_desc, tmp,
+				 &bchan->desc_list, desc_node) {
+		/* Not enough data to read */
+		if (avail < async_desc->xfer_len)
+			break;
 
-		offset = readl_relaxed(bam_addr(bdev, i, BAM_P_SW_OFSTS)) &
-				       P_SW_OFSTS_MASK;
-		offset /= sizeof(struct bam_desc_hw);
+		bam_update_rx_result(bchan, async_desc);
 
-		/* Number of bytes available to read */
-		avail = CIRC_CNT(offset, bchan->head, MAX_DESCRIPTORS + 1);
+		/* manage FIFO */
+		bchan->head += async_desc->xfer_len;
+		bchan->head %= MAX_DESCRIPTORS;
 
-		if (offset < bchan->head)
-			avail--;
+		async_desc->num_desc -= async_desc->xfer_len;
+		async_desc->curr_desc += async_desc->xfer_len;
+		avail -= async_desc->xfer_len;
 
-		list_for_each_entry_safe(async_desc, tmp,
-					 &bchan->desc_list, desc_node) {
-			/* Not enough data to read */
-			if (avail < async_desc->xfer_len)
-				break;
-
-			bam_update_rx_result(bchan, async_desc);
-
-			/* manage FIFO */
-			bchan->head += async_desc->xfer_len;
-			bchan->head %= MAX_DESCRIPTORS;
-
-			async_desc->num_desc -= async_desc->xfer_len;
-			async_desc->curr_desc += async_desc->xfer_len;
-			avail -= async_desc->xfer_len;
-
-			/*
-			 * if complete, process cookie. Otherwise
-			 * push back to front of desc_issued so that
-			 * it gets restarted by the tasklet
-			 */
-			if (!async_desc->num_desc) {
-				vchan_cookie_complete(&async_desc->vd);
-			} else {
-				list_add(&async_desc->vd.node,
-					 &bchan->vc.desc_issued);
-			}
-			list_del(&async_desc->desc_node);
+		/*
+		 * if complete, process cookie. Otherwise
+		 * push back to front of desc_issued so that
+		 * it gets restarted by the tasklet
+		 */
+		if (!async_desc->num_desc) {
+			vchan_cookie_complete(&async_desc->vd);
+		} else {
+			list_add(&async_desc->vd.node,
+				 &bchan->vc.desc_issued);
 		}
+		list_del(&async_desc->desc_node);
+	}
+}
+
+/**
+ * bam_chan_process_done - retire descriptors the hardware has finished with
+ * @bchan: BAM channel to process
+ */
+static void bam_chan_process_done(struct bam_chan *bchan)
+{
+	guard(spinlock_irqsave)(&bchan->vc.lock);
+
+	bam_chan_process_done_locked(bchan);
+}
+
+/**
+ * bam_dma_poll() - retire completed descriptors without an interrupt
+ * @chan: BAM DMA channel
+ *
+ * Some BAM instances never raise their completion interrupt (the IPA BAM
+ * on some Qualcomm SoCs is one).  Clients can call this periodically to
+ * process finished descriptors and complete their cookies.
+ */
+void bam_dma_poll(struct dma_chan *chan)
+{
+	struct bam_chan *bchan = to_bam_chan(chan);
+	struct bam_device *bdev = bchan->bdev;
+	unsigned long flags;
+	bool work;
+	int ret;
+
+	spin_lock_irqsave(&bchan->vc.lock, flags);
+
+	/*
+	 * Don't wake the device for a channel with neither descriptors in
+	 * flight nor transfers queued.
+	 */
+	work = bchan->initialized &&
+	       (!list_empty(&bchan->desc_list) ||
+		!list_empty(&bchan->vc.desc_issued));
+
+	spin_unlock_irqrestore(&bchan->vc.lock, flags);
+
+	if (!work)
+		return;
+
+	/* Register access requires the BAM clock, held via runtime PM */
+	ret = pm_runtime_resume_and_get(bdev->dev);
+	if (ret < 0)
+		return;
+
+	spin_lock_irqsave(&bchan->vc.lock, flags);
+
+	bam_chan_process_done_locked(bchan);
+
+	/*
+	 * Descriptors split across FIFO batches, and transfers queued
+	 * while the channel was busy, are started by the tasklet; on a
+	 * channel without completion interrupts nothing else schedules
+	 * it.
+	 */
+	work = !list_empty(&bchan->vc.desc_issued);
+
+	spin_unlock_irqrestore(&bchan->vc.lock, flags);
+
+	if (work)
+		tasklet_schedule(&bdev->task);
+
+	pm_runtime_put_autosuspend(bdev->dev);
+}
+EXPORT_SYMBOL_GPL(bam_dma_poll);
+
+static u32 process_channel_irqs(struct bam_device *bdev)
+{
+	u32 i, srcs;
+
+	srcs = readl_relaxed(bam_addr(bdev, 0, BAM_IRQ_SRCS_EE));
+
+	/* return early if no pipe/channel interrupts are present */
+	if (!(srcs & P_IRQ))
+		return srcs;
+
+	for (i = 0; i < bdev->num_channels; i++) {
+		if (srcs & BIT(i))
+			bam_chan_process_done(&bdev->channels[i]);
 	}
 
 	return srcs;
@@ -1062,7 +1200,12 @@ static void bam_apply_new_config(struct bam_chan *bchan,
 	struct bam_device *bdev = bchan->bdev;
 	u32 maxburst;
 
-	if (!bdev->controlled_remotely) {
+	/*
+	 * The descriptor-count threshold is a global BAM setting.  A client
+	 * that fixed it at runtime via bam_dma_set_config() owns that value,
+	 * so do not let the per-channel slave maxburst overwrite it.
+	 */
+	if (!bdev->controlled_remotely && !bdev->config.desc_threshold) {
 		if (dir == DMA_DEV_TO_MEM)
 			maxburst = bchan->slave.src_maxburst;
 		else
diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
index 97e136a8d59a..e16a921a1ad0 100644
--- a/include/linux/dma/qcom_bam_dma.h
+++ b/include/linux/dma/qcom_bam_dma.h
@@ -10,6 +10,37 @@
 #include <linux/bits.h>
 #include <linux/dmaengine.h>
 
+struct dma_chan;
+struct dma_device;
+
+void bam_dma_poll(struct dma_chan *chan);
+
+/*
+ * BAM_CTRL workaround bits, for clients that configure a BAM instance at
+ * runtime via bam_dma_set_config().
+ */
+#define BAM_DMA_CTRL_LOCAL_CLK_GATING	   (BIT(17) | BIT(18))
+#define BAM_DMA_CTRL_CACHE_MISS_ERR_RESP	   BIT(19)
+#define BAM_DMA_CTRL_MESS_ONLY_CANCEL_WB	   BIT(20)
+
+/*
+ * Runtime configuration for a BAM instance.  A DMA client that needs a
+ * non-default hardware configuration fills this in and hands it to
+ * bam_dma_set_config() before queuing transfers; the engine applies the
+ * values as given and stays agnostic of which client it serves.  Fields
+ * left at zero keep the engine or hardware defaults.
+ */
+struct bam_dma_config {
+	u32 ctrl_clr;		/* bits to clear from BAM_CTRL workaround field */
+	u32 cnfg_bits;		/* BAM_CNFG_BITS value (0 = engine default) */
+	u32 desc_threshold;	/* BAM_DESC_CNT_TRSHLD (0 = engine default) */
+	u32 event_threshold;	/* per-pipe BAM_P_EVNT_GEN_TRSHLD (0 = hw default) */
+	bool rx_int_desc;	/* RX pipes use interrupt descriptors, not EOT */
+};
+
+int bam_dma_set_config(struct dma_device *dma_dev,
+		       const struct bam_dma_config *config);
+
 /*
  * This data type corresponds to the native Command Element
  * supported by BAM DMA Engine.

-- 
2.56.1

