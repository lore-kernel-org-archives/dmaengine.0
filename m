Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245817;
	b=05McF9NuBe5DKpq6DrVFRfLsHWwrTbdBpFwkbKDG6VZSo/lGbdUxKLaSQMNvZszYwVDV
	 L/KidnOP9U2dS4YzgDB4gWZnG4CvDh2uvKvJGNnZ6anRt1EYiigWXs3gf1qPrjJS8SHt7
	 8yQwvv7kMmGSDr2PexER4rJfYgWMJbDBNiYxO/YKWt46lXezxADbh4CVKvWSDKgqpmLU8
	 mCV67/gsl5+7T2n9J3M0zzkv22+lsZAIX4bM0NTuoDaJrtFXxTp2zyKcv1qX4B7mzGzYa
	 +78PZQ2i9nEwqqC6FyiaWiAhb2fN6zGDH4GyRdSCj3GJybZydNT+hoUJpfCuaRfewJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245817;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kh5iS5KzKkaKIvCYRbkfyLc7a+UYp/BQ2IhCxGNi0oo=;
	b=XzphDoyFL0Jm5R7zE3S80hMzTvw4ZW+Xk2zIkwTwm65eXjLMEZa1suPFoqMm2ALcvpD5
	 ZbEFiFL6yFNCgcQ2uLbqyGznX61LwtLCPO1fNCGQxwpeeIkkRyOWD3ggcZzu9uJtMx8Gu
	 8A4n3JaXDgVdKQHOM4XhugV4HzyQ8pyqlUOtTrnbcxroRQCAcoxWSuixVtLA6Bt6Ubt9P
	 WmIdQ4321OPgllc/cn29Oxudn9Jn3goIXlshbjoO5VhuuFxmT2LgpvMTZRAb0aZ+3DzB6
	 qOXTVtFfDXpNVe8/hv9dOQxlODEfnEWBKin/vClsUScO8T6hH4QuYlRrh8rq1hGTn6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=fE4k+m7M;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840E360A261F;
	Mon, 14 Dec 2026 10:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 840E360A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=fE4k+m7M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245929;
	bh=kh5iS5KzKkaKIvCYRbkfyLc7a+UYp/BQ2IhCxGNi0oo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=fE4k+m7M1OeUb+evnEKQuhuX5qmEqveeTHHdAtS5ChLl/u/vJU6z72fwnSrzfbqbH
	 7vZnJO0W0D9A1dNJcsyhsZ/rWO42Paoyk7QO9X8kTvtODjoV99ldJKYLkPhIwMbrga
	 smEXz3sPioAf1r4pW5o5MOcBmWI6YWn6CWW//LLWFpqfKrXD4PWmAgSmtKX1hZIhZ/
	 NGLuEon1snjJMXNOf7o00zG7NkIh+pAOyCtnvJUrTpxcmDtOsTEcKrT+XX4o9vs8oq
	 iWgly/ZWLpd00jmarPVLDaKKudf7UPwf69QMWCzjFjyE16pNzNaBQd/pRXDT4QOxmz
	 kvQudGmpDOcHw==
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
Subject: [PATCH v8 11/15] dmaengine: arm-dma350: Configure peripheral transfers
Date: Mon, 14 Dec 2026 18:56:28 +0800
Message-ID: <20261214105632.1938335-12-jelly.jia@cixtech.com>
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

DMA-350 channels differ in trigger and bus-width support. Validate slave
configuration against each channel and register an OF request-line
translator which considers only registered, trigger-capable channels.

Map peripheral resource addresses during device_config(), not on each
preparation. Retain the physical-to-DMA resource translation and keep a
reference to each mapped configuration while prepared descriptors use
it, so reconfiguration cannot invalidate their addresses.

Reject zero burst lengths for configured directions. Release mappings
on the last configuration reference, including failed setup and channel
release. Slave transfer callbacks are added in the following changes.

Link: https://lore.kernel.org/axMZG43wX_tu2Qu7@SMW015318/
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 208 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 208 insertions(+)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 0144b6ed8f8d..67a101bed236 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -12,9 +12,14 @@
 #include <linux/dmapool.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
+#include <linux/kref.h>
+#include <linux/limits.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/of_dma.h>
+#include <linux/overflow.h>
 #include <linux/platform_device.h>
+#include <linux/scatterlist.h>
 #include <linux/slab.h>
 
 #include "dmaengine.h"
@@ -202,12 +207,21 @@ struct d350_hw_cmd {
 	dma_addr_t dma;
 };
 
+struct d350_peripheral_config {
+	struct kref ref;
+	struct device *dev;
+	struct dma_slave_config slave;
+	dma_addr_t src_dma;
+	dma_addr_t dst_dma;
+};
+
 struct d350_desc {
 	struct virt_dma_desc vd;
 	union {
 		u32 command[16];
 		struct d350_slave_cmd slave;
 	};
+	struct d350_peripheral_config *config;
 	size_t ncmds;
 	size_t bytes;
 	u8 tsz;
@@ -222,10 +236,12 @@ struct d350_chan {
 	enum dma_status status;
 	dma_cookie_t cookie;
 	u32 residue;
+	u32 req;
 	u8 tsz;
 	bool has_trig;
 	bool has_wrap;
 	bool coherent;
+	struct d350_peripheral_config *config;
 };
 
 struct d350 {
@@ -251,6 +267,28 @@ static inline struct d350_desc *to_d350_desc(struct virt_dma_desc *vd)
 	return container_of(vd, struct d350_desc, vd);
 }
 
+static void d350_config_release(struct kref *ref)
+{
+	struct d350_peripheral_config *config;
+	struct dma_slave_config *slave;
+
+	config = container_of(ref, struct d350_peripheral_config, ref);
+	slave = &config->slave;
+	if (slave->src_addr_width)
+		dma_unmap_resource(config->dev, config->src_dma,
+				   slave->src_addr_width, DMA_TO_DEVICE, 0);
+	if (slave->dst_addr_width)
+		dma_unmap_resource(config->dev, config->dst_dma,
+				   slave->dst_addr_width, DMA_FROM_DEVICE, 0);
+	kfree(config);
+}
+
+static void d350_config_put(struct d350_peripheral_config *config)
+{
+	if (config)
+		kref_put(&config->ref, d350_config_release);
+}
+
 static void d350_free_cmds(struct d350 *dmac, struct d350_desc *desc)
 {
 	size_t i;
@@ -267,10 +305,160 @@ static void d350_desc_free(struct virt_dma_desc *vd)
 	struct d350_desc *desc = to_d350_desc(vd);
 	struct d350 *dmac = d350_chan_to_dmac(to_d350_chan(vd->tx.chan));
 
+	d350_config_put(desc->config);
 	d350_free_cmds(dmac, desc);
 	kfree(desc);
 }
 
+static bool d350_buswidth_supported(u32 widths, enum dma_slave_buswidth width)
+{
+	return width < BITS_PER_TYPE(widths) && (widths & BIT(width));
+}
+
+static bool d350_slave_supported(struct d350_chan *dch)
+{
+	return dch->has_trig && d350_chan_to_dmac(dch)->nreq > 0;
+}
+
+static u32 d350_chan_widths(struct d350_chan *dch)
+{
+	struct dma_device *dma = dch->vc.chan.device;
+	u32 widths = dma->src_addr_widths | dma->dst_addr_widths;
+
+	return widths & GENMASK(min_t(unsigned int, BIT(dch->tsz),
+				     BITS_PER_TYPE(widths) - 1), 1);
+}
+
+static void d350_device_caps(struct dma_chan *chan, struct dma_slave_caps *caps)
+{
+	struct d350_chan *dch = to_d350_chan(chan);
+	u32 widths = d350_chan_widths(dch);
+
+	caps->src_addr_widths &= widths;
+	caps->dst_addr_widths &= widths;
+	if (!d350_slave_supported(dch))
+		caps->directions &= ~(BIT(DMA_MEM_TO_DEV) | BIT(DMA_DEV_TO_MEM));
+}
+
+static int d350_check_slave_config(struct d350_chan *dch,
+				   struct dma_slave_config *config)
+{
+	u32 maxburst = FIELD_MAX(CH_CFG_MAXBURSTLEN) + 1;
+	u32 widths = d350_chan_widths(dch);
+
+	if (!d350_slave_supported(dch))
+		return -EOPNOTSUPP;
+
+	/* The unused direction may leave its bus width unspecified. */
+	if ((config->src_addr_width != DMA_SLAVE_BUSWIDTH_UNDEFINED &&
+	     !d350_buswidth_supported(widths, config->src_addr_width)) ||
+	    (config->dst_addr_width != DMA_SLAVE_BUSWIDTH_UNDEFINED &&
+	     !d350_buswidth_supported(widths, config->dst_addr_width)))
+		return -EINVAL;
+
+	if (config->src_maxburst > maxburst ||
+	    config->dst_maxburst > maxburst)
+		return -EINVAL;
+	if ((config->src_addr_width && !config->src_maxburst) ||
+	    (config->dst_addr_width && !config->dst_maxburst))
+		return -EINVAL;
+
+	return 0;
+}
+
+static int d350_device_config(struct dma_chan *chan,
+			      struct dma_slave_config *config)
+{
+	struct d350_chan *dch = to_d350_chan(chan);
+	struct dma_device *dma = chan->device;
+	struct d350_peripheral_config *old;
+	struct d350_peripheral_config *new;
+	int ret;
+
+	ret = d350_check_slave_config(dch, config);
+	if (ret) {
+		dev_err(dma->dev, "invalid slave configuration\n");
+		return ret;
+	}
+
+	new = kzalloc_obj(*new, GFP_NOWAIT);
+	if (!new)
+		return -ENOMEM;
+	new->dev = dma->dev;
+	if (config->src_addr_width) {
+		new->src_dma = dma_map_resource(dma->dev, config->src_addr,
+						config->src_addr_width,
+						DMA_TO_DEVICE, 0);
+		if (dma_mapping_error(dma->dev, new->src_dma))
+			goto err_free_config;
+	}
+	if (config->dst_addr_width) {
+		new->dst_dma = dma_map_resource(dma->dev, config->dst_addr,
+						config->dst_addr_width,
+						DMA_FROM_DEVICE, 0);
+		if (dma_mapping_error(dma->dev, new->dst_dma))
+			goto err_unmap_src;
+	}
+	new->slave = *config;
+	kref_init(&new->ref);
+
+	/* Prepared descriptors retain the mappings of their configuration. */
+	scoped_guard(spinlock_irqsave, &dch->vc.lock) {
+		old = dch->config;
+		dch->config = new;
+	}
+	d350_config_put(old);
+
+	return 0;
+
+err_unmap_src:
+	if (config->src_addr_width)
+		dma_unmap_resource(dma->dev, new->src_dma,
+				   config->src_addr_width, DMA_TO_DEVICE, 0);
+err_free_config:
+	kfree(new);
+	return -ENOMEM;
+}
+
+static struct dma_chan *d350_of_xlate(struct of_phandle_args *dma_spec,
+				      struct of_dma *ofdma)
+{
+	struct d350 *dmac = ofdma->of_dma_data;
+	struct d350_chan *dch;
+	struct dma_chan *chan;
+	struct dma_chan *candidate;
+	u32 req;
+
+	if (dma_spec->args_count != 1) {
+		dev_err(dmac->dma.dev, "dma phandle must have one argument\n");
+		return NULL;
+	}
+
+	req = dma_spec->args[0];
+	if (req >= dmac->nreq) {
+		dev_err(dmac->dma.dev, "invalid DMA request %u, have %d\n",
+			req, dmac->nreq);
+		return NULL;
+	}
+
+	/* Only registered channels are eligible, including with a channel mask. */
+	list_for_each_entry(candidate, &dmac->dma.channels, device_node) {
+		dch = to_d350_chan(candidate);
+		if (!dch->has_trig)
+			continue;
+
+		chan = dma_get_slave_channel(candidate);
+		if (chan) {
+			dch->req = req;
+			return chan;
+		}
+	}
+
+	dev_err(dmac->dma.dev, "no free channel with trigger support\n");
+
+	return NULL;
+}
+
 static struct dma_async_tx_descriptor *d350_prep_memcpy(struct dma_chan *chan,
 		dma_addr_t dest, dma_addr_t src, size_t len, unsigned long flags)
 {
@@ -617,6 +805,7 @@ static int d350_alloc_chan_resources(struct dma_chan *chan)
 static void d350_free_chan_resources(struct dma_chan *chan)
 {
 	struct d350_chan *dch = to_d350_chan(chan);
+	struct d350_peripheral_config *config;
 
 	writel_relaxed(0, dch->base + CH_INTREN);
 	d350_terminate_all(chan);
@@ -625,6 +814,13 @@ static void d350_free_chan_resources(struct dma_chan *chan)
 	free_irq(dch->irq, dch);
 	vchan_synchronize(&dch->vc);
 	vchan_free_chan_resources(&dch->vc);
+
+	scoped_guard(spinlock_irqsave, &dch->vc.lock) {
+		dch->req = U32_MAX;
+		config = dch->config;
+		dch->config = NULL;
+	}
+	d350_config_put(config);
 }
 
 static int d350_probe(struct platform_device *pdev)
@@ -691,6 +887,8 @@ static int d350_probe(struct platform_device *pdev)
 	dmac->dma.device_synchronize = d350_synchronize;
 	dmac->dma.device_tx_status = d350_tx_status;
 	dmac->dma.device_issue_pending = d350_issue_pending;
+	dmac->dma.device_config = d350_device_config;
+	dmac->dma.device_caps = d350_device_caps;
 	INIT_LIST_HEAD(&dmac->dma.channels);
 
 	reg = readl_relaxed(base + DMANSECCTRL + NSEC_CTRL);
@@ -730,6 +928,8 @@ static int d350_probe(struct platform_device *pdev)
 		writel_relaxed(reg, dch->base + CH_LINKATTR);
 
 		dch->coherent = coherent;
+		/* Request line 0 is valid, so it cannot mean unconfigured. */
+		dch->req = U32_MAX;
 		dch->vc.desc_free = d350_desc_free;
 		vchan_init(&dch->vc, &dmac->dma);
 
@@ -746,6 +946,14 @@ static int d350_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to register DMA device\n");
 
+	if (dev->of_node) {
+		ret = devm_of_dma_controller_register(dev, dev->of_node,
+						      d350_of_xlate, dmac);
+		if (ret)
+			return dev_err_probe(dev, ret,
+					     "Failed to register OF DMA controller\n");
+	}
+
 	return 0;
 }
 
-- 
2.54.0

