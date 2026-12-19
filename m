Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679978;
	b=DHIo1PVwja8UQZo5j6mXh0suc0jaicqxlqUzc85trC5g5OC7ApvJY6/Ak1cb6ZWrOYdb
	 MxYw4CGlhhHoPBIsFqOt85/LwWDx61Zjpvl5q77BYGDZvsJTYIYyOIM5XS+YmQ39Wpb31
	 MdhYLy3YCqG3mZ50AbnAZK+7Tq2W0YKiWUIhQVwOXXpgM3O0yj1EhFUenGLZsSlOrbyQV
	 5CRB7IKsVspi738HJGjfmnLh7e4xQ3BcTkzcda0JR/Qmz46U7py/bJ32tYaytW9j3tiiT
	 puT4DZM//Zrf9UWcJ1UGWiq0ZJoIklWdE+7MJU2TPISO04IKgBperESXBbpTTuohsqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679978;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wc6ebhKBTKm1JXsXcBHawzkIuZi274WKkq0nKXw68T8=;
	b=VJiZFmlY87y63PS3cTi4yaC+GUZurHWcERDOp2izmcsxf08Z8LL56fOCDarLwh2t3afS
	 lThCjxol9RB+87zxl5LnKRlTZs7KhjHRJEV6z4uVP5HOBJTagv/dwetSaQ3La0tTkvEZE
	 uXQd+Gr0BWcjQenTr2AiWmHMCfGOJF+RrfxnWrY5bNkdnkjGBeqVSw1YwNzDntvhOTrV4
	 W/ZC4LddGMnPr8Lp/odYT/+7941Gs7DPQmQvAETTxpZfz1vhcXZfWz88dKP+3+m16mIUN
	 ujkbS+tercxCkqnVLN+dsBxzHgGIvZB43vdTtxaJdaDuThNa1ckdNtQEszvSZv8LvKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=by4ckvfy;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A26B4606A32F;
	Sat, 19 Dec 2026 11:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A26B4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=by4ckvfy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680094;
	bh=wc6ebhKBTKm1JXsXcBHawzkIuZi274WKkq0nKXw68T8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=by4ckvfy9MRNsort224ziVR1L7W1dtVtUm4bO8ohZAFslOdCxow8uA+yh8WpUElqg
	 NCu+41mibaL8/qxhYOTRWChD3foGBYINzRK+3XB+HsjI+z50hbSaC87wrkXR3Vy6pW
	 9YLKth482VY/IRSoc5Fn1Ipus0ZIhtt7mW9sgbh0cwvWWJPTC7ziMIobrpVfd7JRqn
	 Gw237IQ+TtPBNWym4kldcDBGc5Wt/45u38JcbYO+zrHcUkTuD37dEb2e6J+jpiRnPn
	 gUbaViSIKG3KqIzKybDyZrRnrz++Se724HS7XDjbPWUY6XEYsPGfcxYHTZGpbRTUMw
	 d6+1gtzf03hAQ==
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
Subject: [PATCH v9 12/15] dmaengine: arm-dma350: Add slave scatter-gather transfers
Date: Sat, 19 Dec 2026 19:31:09 +0800
Message-ID: <20261219113112.2900649-13-Jelly.Jia@cixtech.com>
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

Add peripheral SG transfers using hardware command linking. Linked
registers are updated individually while a command is fetched, so a
live link pointer and size counter need not describe the same segment.

Snapshot configuration for each prepared descriptor. Validate and map
the peripheral endpoint selected by the prep direction, and retain that
mapping until descriptor release. Limit the request count to the range
representable by the 8-bit trigger selector.

Insert an empty command between data commands to distinguish payload
loading from execution. Empty commands disable transfers and triggers,
leave address and size registers intact, and select the next payload.
Each payload restores its complete transfer configuration.

Use unique phase tags to identify the segment before sampling its
incrementing memory-side address. Calculate byte progress within that
segment and add cached suffix lengths, avoiding size-counter reload and
grouping-unit ambiguity. Handle an observed phase advance with a valid
boundary sample instead of returning cached residue or a query error.

Keep segment continuation entirely in hardware. Only the final payload
raises completion; intermediate commands neither require CPU restarts
nor complete the client's cookie. Zero residue alone is not completion.

On faults, report d350_desc_bytes(desc) as conservative residue for all
descriptors, including existing memcpy and memset transfers, rather than
using counters whose fault-state values are not guaranteed precise.

Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 410 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 391 insertions(+), 19 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 4585259f4e97b69041d72c1e1d689c57848ccc1d..4927f31fa4657d49d4be5c0aec47addcaf664b68 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -4,6 +4,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/bitops.h>
+#include <linux/bsearch.h>
 #include <linux/byteorder/generic.h>
 #include <linux/cache.h>
 #include <linux/cleanup.h>
@@ -20,6 +21,7 @@
 #include <linux/platform_device.h>
 #include <linux/scatterlist.h>
 #include <linux/slab.h>
+#include <linux/sort.h>
 
 #include "dmaengine.h"
 #include "virt-dma.h"
@@ -119,6 +121,10 @@
 #define CH_FILLVAL		0x38
 #define CH_SRCTRIGINCFG		0x4c
 #define CH_DESTRIGINCFG		0x50
+#define CH_TRIGINCFG_BLKSIZE	GENMASK(23, 16)
+#define CH_TRIGINCFG_MODE	GENMASK(11, 10)
+#define CH_TRIGINCFG_TYPE	GENMASK(9, 8)
+#define CH_TRIGINCFG_SEL	GENMASK(7, 0)
 #define CH_LINKATTR		0x70
 #define CH_LINK_SHAREATTR	GENMASK(9, 8)
 #define CH_LINK_MEMATTR		GENMASK(7, 0)
@@ -178,6 +184,18 @@ enum ch_ctrl_xtype {
 	CH_CTRL_XTYPE_FILL = 3
 };
 
+enum ch_trigincfg_mode {
+	CH_TRIGINCFG_MODE_COMMAND = 0,
+	CH_TRIGINCFG_MODE_DMA_FC = 2,
+	CH_TRIGINCFG_MODE_PERIPH_FC = 3
+};
+
+enum ch_trigincfg_type {
+	CH_TRIGINCFG_TYPE_SW = 0,
+	CH_TRIGINCFG_TYPE_HW = 2,
+	CH_TRIGINCFG_TYPE_INTERNAL = 3
+};
+
 enum ch_cfg_shareattr {
 	SHAREATTR_NSH = 0,
 	SHAREATTR_OSH = 2,
@@ -212,11 +230,20 @@ struct d350_bridge_cmd {
 	__le64 link_addr;
 } __packed;
 
+struct d350_phase {
+	u32 tag;
+	u16 step;
+	u16 index;
+};
+
 struct d350_hw_cmd {
 	struct d350_slave_cmd *cmd;
 	dma_addr_t dma;
 	struct d350_bridge_cmd *bridge;
 	dma_addr_t bridge_dma;
+	dma_addr_t mem;
+	u32 len;
+	u32 residue;
 };
 
 struct d350_desc {
@@ -229,6 +256,8 @@ struct d350_desc {
 	struct dma_slave_config config;
 	dma_addr_t dev_addr;
 	bool mapped;
+	struct d350_phase *phases;
+	size_t nphases;
 	size_t ncmds;
 	size_t bytes;
 	u8 tsz;
@@ -350,9 +379,15 @@ static void d350_desc_free(struct virt_dma_desc *vd)
 
 	d350_unmap_peripheral(dch, desc);
 	d350_free_cmds(dch, desc);
+	kfree(desc->phases);
 	kfree(desc);
 }
 
+static bool d350_buswidth_supported(u32 widths, enum dma_slave_buswidth width)
+{
+	return width < BITS_PER_TYPE(widths) && (widths & BIT(width));
+}
+
 static bool d350_slave_supported(struct d350_chan *dch)
 {
 	return dch->has_trig && d350_chan_to_dmac(dch)->nreq > 0;
@@ -439,6 +474,234 @@ static struct dma_chan *d350_of_xlate(struct of_phandle_args *dma_spec,
 	return NULL;
 }
 
+static u32 d350_device_transcfg(u32 maxburst)
+{
+	return FIELD_PREP(CH_CFG_MAXBURSTLEN, maxburst - 1) |
+	       FIELD_PREP(CH_CFG_SHAREATTR, SHAREATTR_OSH) |
+	       FIELD_PREP(CH_CFG_MEMATTR, MEMATTR_DEVICE);
+}
+
+static int d350_slave_params(struct d350_chan *dch,
+			     struct d350_desc *desc, dma_addr_t *dev_dma_addr,
+			     enum dma_slave_buswidth *width, u32 *maxburst)
+{
+	struct dma_slave_config *config = &desc->config;
+	struct device *dev = dch->vc.chan.device->dev;
+	bool tx = desc->direction == DMA_MEM_TO_DEV;
+	phys_addr_t addr;
+	u32 window;
+
+	scoped_guard(spinlock_irqsave, &dch->vc.lock) {
+		if (!dch->configured)
+			return -EINVAL;
+		*config = dch->config;
+	}
+
+	if (dch->req >= d350_chan_to_dmac(dch)->nreq)
+		return -EINVAL;
+
+	*width = tx ? config->dst_addr_width : config->src_addr_width;
+	*maxburst = tx ? config->dst_maxburst : config->src_maxburst;
+	addr = tx ? config->dst_addr : config->src_addr;
+	window = tx ? config->dst_port_window_size : config->src_port_window_size;
+	if (!d350_buswidth_supported(d350_chan_widths(dch), *width) ||
+	    !*maxburst || *maxburst > FIELD_MAX(CH_CFG_MAXBURSTLEN) + 1)
+		return -EINVAL;
+	if (window)
+		return -EOPNOTSUPP;
+
+	desc->dev_addr = dma_map_resource(dev, addr, *width,
+					  tx ? DMA_FROM_DEVICE : DMA_TO_DEVICE, 0);
+	if (dma_mapping_error(dev, desc->dev_addr))
+		return -ENOMEM;
+
+	desc->mapped = true;
+	*dev_dma_addr = desc->dev_addr;
+
+	return 0;
+}
+
+static void d350_fill_slave_cmd(struct d350_chan *dch, struct d350_desc *desc,
+				struct d350_slave_cmd *cmd,
+				dma_addr_t mem, dma_addr_t dev_dma_addr,
+				size_t len, bool link, dma_addr_t link_addr,
+				enum dma_transfer_direction direction,
+				enum dma_slave_buswidth width, u32 maxburst,
+				enum ch_ctrl_donetype donetype)
+{
+	bool mem_to_dev = direction == DMA_MEM_TO_DEV;
+	dma_addr_t src_addr = mem_to_dev ? mem : dev_dma_addr;
+	dma_addr_t dst_addr = mem_to_dev ? dev_dma_addr : mem;
+	u16 xsize;
+	u16 xsizehi;
+	u32 devcfg;
+	u32 memcfg;
+	u32 trigcfg;
+	u32 header;
+	u32 ctrl;
+
+	desc->tsz = __ffs(width);
+	xsize = lower_16_bits(len >> desc->tsz);
+	xsizehi = upper_16_bits(len >> desc->tsz);
+	devcfg = d350_device_transcfg(maxburst);
+	memcfg = dch->coherent ? TRANSCFG_WB : TRANSCFG_NC;
+
+	trigcfg = FIELD_PREP(CH_TRIGINCFG_BLKSIZE, maxburst - 1) |
+		  FIELD_PREP(CH_TRIGINCFG_MODE, CH_TRIGINCFG_MODE_DMA_FC) |
+		  FIELD_PREP(CH_TRIGINCFG_TYPE, CH_TRIGINCFG_TYPE_HW) |
+		  FIELD_PREP(CH_TRIGINCFG_SEL, dch->req);
+
+	header = LINK_CTRL | LINK_SRCADDR | LINK_SRCADDRHI | LINK_DESADDR |
+		 LINK_DESADDRHI | LINK_XSIZE | LINK_XSIZEHI | LINK_SRCTRANSCFG |
+		 LINK_DESTRANSCFG | LINK_XADDRINC | LINK_LINKADDR |
+		 LINK_LINKADDRHI |
+		 (mem_to_dev ? LINK_DESTRIGINCFG : LINK_SRCTRIGINCFG);
+	ctrl = (mem_to_dev ? CH_CTRL_USEDESTRIGIN : CH_CTRL_USESRCTRIGIN) |
+	       FIELD_PREP(CH_CTRL_TRANSIZE, desc->tsz) |
+	       FIELD_PREP(CH_CTRL_XTYPE, CH_CTRL_XTYPE_CONTINUE) |
+	       FIELD_PREP(CH_CTRL_DONETYPE, donetype);
+
+	cmd->header = cpu_to_le32(header);
+	cmd->ctrl = cpu_to_le32(ctrl);
+	cmd->src_addr = cpu_to_le64(src_addr);
+	cmd->dst_addr = cpu_to_le64(dst_addr);
+	cmd->xsize = cpu_to_le32(FIELD_PREP(CH_XY_SRC, xsize) |
+			       FIELD_PREP(CH_XY_DES, xsize));
+	cmd->xsizehi = cpu_to_le32(FIELD_PREP(CH_XY_SRC, xsizehi) |
+				 FIELD_PREP(CH_XY_DES, xsizehi));
+	cmd->src_transcfg = cpu_to_le32(mem_to_dev ? memcfg : devcfg);
+	cmd->dst_transcfg = cpu_to_le32(mem_to_dev ? devcfg : memcfg);
+	cmd->xaddrinc = cpu_to_le32(mem_to_dev ?
+		FIELD_PREP(CH_XY_SRC, 1) : FIELD_PREP(CH_XY_DES, 1));
+	cmd->trigincfg = cpu_to_le32(trigcfg);
+	cmd->link_addr = cpu_to_le64(link_addr | (link ? CH_LINKADDR_EN : 0));
+}
+
+static int d350_phase_cmp(const void *a, const void *b)
+{
+	const struct d350_phase *pa = a;
+	const struct d350_phase *pb = b;
+
+	return (pa->tag > pb->tag) - (pa->tag < pb->tag);
+}
+
+static int d350_build_phases(struct d350_desc *desc)
+{
+	size_t i;
+	size_t n = 0;
+
+	desc->nphases = 2 * desc->ncmds - 1;
+	desc->phases = kmalloc_array(desc->nphases, sizeof(*desc->phases),
+				     GFP_NOWAIT);
+	if (!desc->phases)
+		return -ENOMEM;
+
+	for (i = 0; i < desc->ncmds; i++) {
+		struct d350_hw_cmd *hw = &desc->cmds[i];
+
+		if (i) {
+			desc->phases[n++] = (struct d350_phase) {
+				.tag = lower_32_bits(hw->dma) | CH_LINKADDR_EN,
+				.step = 2 * i,
+				.index = i,
+			};
+		}
+		desc->phases[n++] = (struct d350_phase) {
+			.tag = hw->bridge ?
+				lower_32_bits(hw->bridge_dma) | CH_LINKADDR_EN : 0,
+			.step = 2 * i + 1,
+			.index = i,
+		};
+	}
+
+	/* Use one atomic APB word and reject low-word aliases. */
+	sort(desc->phases, desc->nphases, sizeof(*desc->phases),
+	     d350_phase_cmp, NULL);
+	for (i = 1; i < desc->nphases; i++) {
+		if (desc->phases[i - 1].tag == desc->phases[i].tag)
+			return -EINVAL;
+	}
+
+	return 0;
+}
+
+static struct dma_async_tx_descriptor *
+d350_prep_slave_sg(struct dma_chan *dchan, struct scatterlist *sgl,
+		   unsigned int sg_len,
+		   enum dma_transfer_direction direction,
+		   unsigned long flags, void *context)
+{
+	struct d350_chan *dch = to_d350_chan(dchan);
+	struct d350_desc setup = { .direction = direction };
+	enum dma_slave_buswidth width;
+	struct d350_desc *desc;
+	dma_addr_t dev_dma_addr;
+	struct scatterlist *sg;
+	size_t bytes = 0;
+	u32 maxburst;
+	unsigned int i;
+
+	if (!is_slave_direction(direction) || !sg_len || sg_len > D350_MAX_CMDS)
+		return NULL;
+	if (d350_slave_params(dch, &setup, &dev_dma_addr, &width, &maxburst))
+		return NULL;
+
+	for_each_sg(sgl, sg, sg_len, i) {
+		size_t len = sg_dma_len(sg);
+
+		if (!len || (len >> __ffs(width)) > U32_MAX ||
+		    !IS_ALIGNED(len | sg_dma_address(sg) | dev_dma_addr, width) ||
+		    check_add_overflow(bytes, len, &bytes) || bytes > U32_MAX)
+			goto err_unmap;
+	}
+
+	desc = d350_alloc_desc(dch, sg_len, false);
+	if (!desc)
+		goto err_unmap;
+	desc->direction = direction;
+	desc->config = setup.config;
+	desc->dev_addr = setup.dev_addr;
+	desc->mapped = true;
+	desc->bytes = bytes;
+
+	for_each_sg(sgl, sg, sg_len, i) {
+		struct d350_hw_cmd *hw = &desc->cmds[i];
+		struct d350_slave_cmd *cmd = i ? hw->cmd : &desc->slave;
+		size_t len = sg_dma_len(sg);
+		bool link = i + 1 < sg_len;
+
+		bytes -= len;
+		hw->mem = sg_dma_address(sg);
+		hw->len = len;
+		hw->residue = bytes;
+		d350_fill_slave_cmd(dch, desc, cmd, hw->mem, dev_dma_addr,
+				    len, link, link ? hw->bridge_dma : 0,
+				    direction, width, maxburst, link ?
+				    CH_CTRL_DONETYPE_NONE : CH_CTRL_DONETYPE_CMD);
+		if (link) {
+			dma_addr_t next = desc->cmds[i + 1].dma;
+
+			/* No transfer, trigger, count update, or extra DONE event. */
+			hw->bridge->header = cpu_to_le32(LINK_CTRL |
+					LINK_LINKADDR | LINK_LINKADDRHI);
+			hw->bridge->ctrl = 0;
+			hw->bridge->link_addr = cpu_to_le64(next | CH_LINKADDR_EN);
+		}
+	}
+	if (d350_build_phases(desc))
+		goto err_free;
+
+	return vchan_tx_prep(&dch->vc, &desc->vd, flags);
+
+err_free:
+	d350_free_cmds(dch, desc);
+	kfree(desc->phases);
+	kfree(desc);
+err_unmap:
+	d350_unmap_peripheral(dch, &setup);
+	return NULL;
+}
+
 static struct dma_async_tx_descriptor *d350_prep_memcpy(struct dma_chan *chan,
 		dma_addr_t dest, dma_addr_t src, size_t len, unsigned long flags)
 {
@@ -565,6 +828,54 @@ static u32 d350_get_residue(struct d350_chan *dch)
 	return res << dch->desc->tsz;
 }
 
+static const struct d350_phase *d350_read_phase(struct d350_chan *dch)
+{
+	struct d350_desc *desc = dch->desc;
+	struct d350_phase key = { .tag = readl(dch->base + CH_LINKADDR) };
+
+	return bsearch(&key, desc->phases, desc->nphases,
+		       sizeof(*desc->phases), d350_phase_cmp);
+}
+
+static bool d350_get_sg_residue(struct d350_chan *dch, u32 *residue)
+{
+	struct d350_desc *desc = dch->desc;
+	const struct d350_phase *before;
+	const struct d350_phase *after;
+	const struct d350_hw_cmd *hw;
+	u32 reg = desc->direction == DMA_MEM_TO_DEV ? CH_SRCADDR : CH_DESADDR;
+	u32 offset;
+
+	before = d350_read_phase(dch);
+	if (!before)
+		return false;
+	hw = &desc->cmds[before->index];
+	/* PRE: the payload is still loading and cannot yet have transferred. */
+	if (!(before->step & 1)) {
+		*residue = hw->len + hw->residue;
+		return true;
+	}
+
+	/* Ordered reads bracket a memory-side AR/AW address with phase tags. */
+	offset = readl(dch->base + reg) - lower_32_bits(hw->mem);
+	after = d350_read_phase(dch);
+	if (!after || after->step < before->step)
+		return false;
+	if (after != before) {
+		/* A later payload's start was crossed inside this read window. */
+		hw = &desc->cmds[after->index];
+		*residue = hw->len + hw->residue;
+		return true;
+	}
+
+	/* Each segment is shorter than 4 GiB, even when its address crosses it. */
+	if (offset > hw->len)
+		return false;
+	*residue = hw->len - offset + hw->residue;
+
+	return true;
+}
+
 static int d350_terminate_all(struct dma_chan *chan)
 {
 	struct d350_chan *dch = to_d350_chan(chan);
@@ -623,6 +934,15 @@ static u32 d350_desc_bytes(struct d350_desc *desc)
 	return desc->bytes;
 }
 
+static bool d350_get_active_residue(struct d350_chan *dch, u32 *residue)
+{
+	if (dch->desc->ncmds)
+		return d350_get_sg_residue(dch, residue);
+
+	*residue = d350_get_residue(dch);
+	return true;
+}
+
 static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie,
 				      struct dma_tx_state *state)
 {
@@ -636,9 +956,13 @@ static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie
 	scoped_guard(spinlock_irqsave, &dch->vc.lock) {
 		if (cookie == dch->cookie) {
 			status = dch->status;
-			if (status == DMA_IN_PROGRESS || status == DMA_PAUSED)
-				dch->residue = d350_get_residue(dch);
 			residue = dch->residue;
+			if ((status == DMA_IN_PROGRESS || status == DMA_PAUSED) &&
+			    !d350_get_active_residue(dch, &residue)) {
+				/* Invalid samples violate the prepared-chain contract. */
+				status = DMA_ERROR;
+				residue = d350_desc_bytes(dch->desc);
+			}
 		} else {
 			vd = vchan_find_queued_desc(&dch->vc, cookie);
 			if (vd) {
@@ -654,22 +978,10 @@ static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie
 	return status;
 }
 
-static void d350_start_next(struct d350_chan *dch)
+static void d350_load_mem_cmd(struct d350_chan *dch)
 {
-	u32 hdr, *reg;
-
-	/* Preserve the failed cookie's status until the channel is terminated. */
-	if (dch->status == DMA_ERROR)
-		return;
-
-	dch->desc = to_d350_desc(vchan_next_desc(&dch->vc));
-	if (!dch->desc)
-		return;
-
-	list_del(&dch->desc->vd.node);
-	dch->status = DMA_IN_PROGRESS;
-	dch->cookie = dch->desc->vd.tx.cookie;
-	dch->residue = d350_desc_bytes(dch->desc);
+	u32 *reg;
+	u32 hdr;
 
 	hdr = dch->desc->command[0];
 	reg = &dch->desc->command[1];
@@ -708,7 +1020,58 @@ static void d350_start_next(struct d350_chan *dch)
 		writel_relaxed(*reg++, dch->base + CH_LINKADDR);
 	if (hdr & LINK_LINKADDRHI)
 		writel_relaxed(*reg++, dch->base + CH_LINKADDRHI);
+}
+
+static void d350_write_addr(struct d350_chan *dch, u32 reg, u64 addr)
+{
+	writel_relaxed(lower_32_bits(addr), dch->base + reg);
+	writel_relaxed(upper_32_bits(addr), dch->base + reg + sizeof(u32));
+}
+
+static void d350_load_slave_cmd(struct d350_chan *dch)
+{
+	struct d350_desc *desc = dch->desc;
+	const struct d350_slave_cmd *cmd = &desc->slave;
+	u32 trig_reg;
+
+	trig_reg = desc->direction == DMA_MEM_TO_DEV ?
+		   CH_DESTRIGINCFG : CH_SRCTRIGINCFG;
+
+	writel_relaxed(le32_to_cpu(cmd->ctrl), dch->base + CH_CTRL);
+	d350_write_addr(dch, CH_SRCADDR, le64_to_cpu(cmd->src_addr));
+	d350_write_addr(dch, CH_DESADDR, le64_to_cpu(cmd->dst_addr));
+	writel_relaxed(le32_to_cpu(cmd->xsize), dch->base + CH_XSIZE);
+	writel_relaxed(le32_to_cpu(cmd->xsizehi), dch->base + CH_XSIZEHI);
+	writel_relaxed(le32_to_cpu(cmd->src_transcfg), dch->base + CH_SRCTRANSCFG);
+	writel_relaxed(le32_to_cpu(cmd->dst_transcfg), dch->base + CH_DESTRANSCFG);
+	writel_relaxed(le32_to_cpu(cmd->xaddrinc), dch->base + CH_XADDRINC);
+	writel_relaxed(le32_to_cpu(cmd->trigincfg), dch->base + trig_reg);
+	d350_write_addr(dch, CH_LINKADDR, le64_to_cpu(cmd->link_addr));
+}
+
+static void d350_start_next(struct d350_chan *dch)
+{
+	/* Preserve the failed cookie's status until the channel is terminated. */
+	if (dch->status == DMA_ERROR)
+		return;
+
+	dch->desc = to_d350_desc(vchan_next_desc(&dch->vc));
+	if (!dch->desc)
+		return;
 
+	list_del(&dch->desc->vd.node);
+	dch->status = DMA_IN_PROGRESS;
+	dch->cookie = dch->desc->vd.tx.cookie;
+	dch->residue = d350_desc_bytes(dch->desc);
+
+	if (is_slave_direction(dch->desc->direction))
+		d350_load_slave_cmd(dch);
+	else
+		d350_load_mem_cmd(dch);
+
+	/* Publish the coherent chain before hardware can fetch its first link. */
+	dma_wmb();
+	/* ENABLE also clears the previous command's DONE and ERR flags. */
 	writel(CH_CMD_ENABLE, dch->base + CH_CMD);
 }
 
@@ -765,7 +1128,8 @@ static irqreturn_t d350_irq(int irq, void *data)
 		else
 			vd->tx_result.result = DMA_TRANS_ABORTED;
 
-		residue = d350_get_residue(dch);
+		/* Fault state has no guaranteed precise residue. */
+		residue = d350_desc_bytes(desc);
 		vd->tx_result.residue = residue;
 		dch->status = DMA_ERROR;
 		dch->residue = residue;
@@ -852,7 +1216,8 @@ static int d350_probe(struct platform_device *pdev)
 	dmac->nchan = nchan;
 
 	reg = readl_relaxed(base + DMAINFO + DMA_BUILDCFG1);
-	dmac->nreq = FIELD_GET(DMA_CFG_NUM_TRIGGER_IN, reg);
+	dmac->nreq = min_t(u32, FIELD_GET(DMA_CFG_NUM_TRIGGER_IN, reg),
+			   FIELD_MAX(CH_TRIGINCFG_SEL) + 1);
 
 	dev_dbg(dev, "DMA-350 r%dp%d with %d channels, %d requests\n", r, p, dmac->nchan, dmac->nreq);
 
@@ -868,6 +1233,7 @@ static int d350_probe(struct platform_device *pdev)
 	dmac->dma.device_free_chan_resources = d350_free_chan_resources;
 	dma_cap_set(DMA_MEMCPY, dmac->dma.cap_mask);
 	dmac->dma.device_prep_dma_memcpy = d350_prep_memcpy;
+	dmac->dma.device_prep_slave_sg = d350_prep_slave_sg;
 	dmac->dma.device_pause = d350_pause;
 	dmac->dma.device_resume = d350_resume;
 	dmac->dma.device_terminate_all = d350_terminate_all;
@@ -925,6 +1291,12 @@ static int d350_probe(struct platform_device *pdev)
 
 		dch->vc.desc_free = d350_desc_free;
 		vchan_init(&dch->vc, &dmac->dma);
+
+		if (d350_slave_supported(dch)) {
+			dma_cap_set(DMA_SLAVE, dmac->dma.cap_mask);
+			dmac->dma.directions |= BIT(DMA_MEM_TO_DEV) |
+						BIT(DMA_DEV_TO_MEM);
+		}
 	}
 
 	if (memset) {
-- 
2.54.0

