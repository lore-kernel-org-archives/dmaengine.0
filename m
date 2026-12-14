Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245818;
	b=u5pdCyhKvqY98UNuxjhcDDBDXg77hdtiJC39IS/Kq+oKhucb/OrPRJIVNrf8OENXkMsv
	 8bOgut3bsvcgjFJ9qgvBz6fLdCM1cVf8SQ3ACo6UW44+fj1JtpsmQwzc/guNWo0+hlgZH
	 xKD5GMyYNgy/TffjPieoqDWAB5VWKDrmjX1WIN7abuWENdABA/dvVFHGl9GV5ke8gJgSL
	 PCUqLOc97qklTsh2UdV8nohx+c8yNiqM25zHrKlX7UC+TRacsh9zN5Vsf8GJThSW5z1fn
	 TAwx3/ZMl1jc94OJ/Q2YjCWvVtCmOm2KACPeH8h51oznF0/ZS/6SRfziyemSwfoaSNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245818;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uX76pXl1XMU44XJZ46mhL9Z2VTLRYX33RmSaSzE62fo=;
	b=O3ZilePzpQpp9MPsYaX8td9EKImVPeGIvjur7PMmsNRpuTTdoLpOSH2IgxpZGs2TzpbL
	 /pw7DKTrujiJ8qGTqhlFGWVpfHf9TyC+ORCIdaS6p+q6tW+brdcWRgSnjelQERTTlFSLa
	 lQJxz5SX3QqUGqBT6rJ5DLnXcWCLtt5X25veP7K/m+5rMFRdtYIVs+q6vkYxOanYNljaS
	 PGFYhEjWVHNXm1xWdj1dTx1OUk8zMYap/7KbY1E94/3M3FOXSH/o6+jdN8Y5td4Pv4qlb
	 DNVugWoPCV2MeVZaCorUHhXo9I1/TIf/aQLPjV2K1VdGs0xE2F2ZsEDvmNiRYlq8uYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b="oPbH/L17";
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9793160A2637;
	Mon, 14 Dec 2026 10:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9793160A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=oPbH/L17
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245930;
	bh=uX76pXl1XMU44XJZ46mhL9Z2VTLRYX33RmSaSzE62fo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=oPbH/L17uolR0Gd1NnxNRER4xYwdhIpc+4u5cFT/dhu5TV8jQZQyB4QOfBl1E7w3e
	 E42pxd8tI+ELeI/L77566QV3N3W2tjjE0ZFGJDGZwjI7BgreKCv/2NRL2yR71ypM9K
	 7mDWgDmgdfpNn0nJXdsR9fDwgbhuyNKDLDzJiw3sx6XEdRoqLsj7U5qQbin8GIJVTF
	 yRmp2gZHv08L6pqoUJabbjFuKB3DIfHODVYdO5Oep9Z7HMjW3tdkd2Aqg3qcdIlUez
	 4vG3dr21SEJliE0izQpUPGYIvccpzkGiWAIyZrLPHf9N+K8ASmVaUpxKwXMogGRTYv
	 8Vu9DFu3JcqvA==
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
Subject: [PATCH v8 12/15] dmaengine: arm-dma350: Add slave scatter-gather transfers
Date: Mon, 14 Dec 2026 18:56:29 +0800
Message-ID: <20261214105632.1938335-13-jelly.jia@cixtech.com>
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

Add peripheral scatter-gather commands using the configured request,
bus width and burst length. Keep the first single-entry command embedded
in the descriptor and allocate linked commands from the coherent pool
for multi-entry transfers.

Retain the mapped configuration for each descriptor, validate alignment
and representable command lengths, and calculate residue from the
hardware link pointer and remaining transfer size. Load the initial
command through MMIO and publish links with the channel-enable writel.

Link: https://lore.kernel.org/axMZG43wX_tu2Qu7@SMW015318/
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 349 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 332 insertions(+), 17 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 67a101bed236..dea89099aa3f 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -116,6 +116,10 @@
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
@@ -175,6 +179,18 @@ enum ch_ctrl_xtype {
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
@@ -221,6 +237,7 @@ struct d350_desc {
 		u32 command[16];
 		struct d350_slave_cmd slave;
 	};
+	enum dma_transfer_direction direction;
 	struct d350_peripheral_config *config;
 	size_t ncmds;
 	size_t bytes;
@@ -310,6 +327,26 @@ static void d350_desc_free(struct virt_dma_desc *vd)
 	kfree(desc);
 }
 
+static int d350_alloc_cmds(struct dma_chan *dchan, struct d350_desc *desc,
+			   size_t ncmds)
+{
+	struct d350 *dmac = d350_chan_to_dmac(to_d350_chan(dchan));
+	size_t i;
+
+	desc->ncmds = ncmds;
+	for (i = 0; i < ncmds; i++) {
+		desc->cmds[i].cmd = dma_pool_alloc(dmac->cmd_pool, GFP_NOWAIT,
+						   &desc->cmds[i].dma);
+		if (!desc->cmds[i].cmd) {
+			d350_free_cmds(dmac, desc);
+			desc->ncmds = 0;
+			return -ENOMEM;
+		}
+	}
+
+	return 0;
+}
+
 static bool d350_buswidth_supported(u32 widths, enum dma_slave_buswidth width)
 {
 	return width < BITS_PER_TYPE(widths) && (widths & BIT(width));
@@ -459,6 +496,172 @@ static struct dma_chan *d350_of_xlate(struct of_phandle_args *dma_spec,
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
+	struct dma_slave_config *config;
+
+	scoped_guard(spinlock_irqsave, &dch->vc.lock) {
+		desc->config = dch->config;
+		if (desc->config)
+			kref_get(&desc->config->ref);
+	}
+
+	if (!desc->config || dch->req >= d350_chan_to_dmac(dch)->nreq)
+		return -EINVAL;
+	config = &desc->config->slave;
+
+	if (desc->direction == DMA_MEM_TO_DEV) {
+		*dev_dma_addr = desc->config->dst_dma;
+		*width = config->dst_addr_width;
+		*maxburst = config->dst_maxburst;
+	} else if (desc->direction == DMA_DEV_TO_MEM) {
+		*dev_dma_addr = desc->config->src_dma;
+		*width = config->src_addr_width;
+		*maxburst = config->src_maxburst;
+	} else {
+		return -EINVAL;
+	}
+
+	return *width && *maxburst ? 0 : -EINVAL;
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
+		  FIELD_PREP(CH_TRIGINCFG_MODE, CH_TRIGINCFG_MODE_PERIPH_FC) |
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
+static struct dma_async_tx_descriptor *
+d350_prep_slave_sg(struct dma_chan *dchan, struct scatterlist *sgl,
+		   unsigned int sg_len,
+		   enum dma_transfer_direction direction,
+		   unsigned long flags, void *context)
+{
+	struct d350_chan *dch = to_d350_chan(dchan);
+	enum dma_slave_buswidth width;
+	struct d350_desc *desc;
+	dma_addr_t dev_dma_addr;
+	dma_addr_t mem;
+	struct scatterlist *sg;
+	u32 maxburst;
+	size_t len;
+	int i;
+
+	if (unlikely(!is_slave_direction(direction) || !sg_len))
+		return NULL;
+
+	desc = kzalloc(struct_size(desc, cmds, sg_len > 1 ? sg_len : 0),
+		       GFP_NOWAIT);
+	if (!desc)
+		return NULL;
+
+	desc->direction = direction;
+	if (d350_slave_params(dch, desc, &dev_dma_addr, &width, &maxburst))
+		goto err_free_desc;
+
+	if (sg_len > 1 && d350_alloc_cmds(dchan, desc, sg_len))
+		goto err_free_desc;
+
+	for_each_sg(sgl, sg, sg_len, i) {
+		enum ch_ctrl_donetype donetype = CH_CTRL_DONETYPE_CMD;
+		dma_addr_t link_addr = 0;
+		bool link = false;
+		struct d350_slave_cmd *cmd = &desc->slave;
+
+		mem = sg_dma_address(sg);
+		len = sg_dma_len(sg);
+		if (!len || (len >> __ffs(width)) > U32_MAX ||
+		    !IS_ALIGNED(len | mem | dev_dma_addr, width))
+			goto err_free_cmds;
+
+		if (sg_len > 1) {
+			cmd = desc->cmds[i].cmd;
+			if (i < sg_len - 1) {
+				link = true;
+				link_addr = desc->cmds[i + 1].dma;
+				donetype = CH_CTRL_DONETYPE_NONE;
+			}
+		}
+
+		if (check_add_overflow(desc->bytes, len, &desc->bytes) ||
+		    desc->bytes > U32_MAX)
+			goto err_free_cmds;
+
+		d350_fill_slave_cmd(dch, desc, cmd, mem, dev_dma_addr, len,
+				    link, link_addr, direction, width, maxburst,
+				    donetype);
+	}
+
+	return vchan_tx_prep(&dch->vc, &desc->vd, flags);
+
+err_free_cmds:
+	d350_free_cmds(d350_chan_to_dmac(dch), desc);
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
@@ -585,6 +788,75 @@ static u32 d350_get_residue(struct d350_chan *dch)
 	return res << dch->desc->tsz;
 }
 
+static u32 d350_get_sg_residue(struct d350_chan *dch)
+{
+	struct d350_desc *desc = dch->desc;
+	size_t cmd = 0;
+	size_t i;
+	u32 linkaddr;
+	u32 linkaddrhi;
+	u32 hi_new;
+	u32 lo_new;
+	u32 residue;
+	u64 next_cmd;
+	int retries = 3;
+
+	if (!desc->ncmds)
+		return d350_get_residue(dch);
+
+	/*
+	 * CH_LINKADDR points at the next command. Match it against the command
+	 * array to find the command currently executing, then add every later
+	 * command which has not started yet.
+	 */
+	/* The channel may step the link pointer between the two reads */
+	hi_new = readl_relaxed(dch->base + CH_LINKADDRHI);
+	do {
+		linkaddrhi = hi_new;
+		linkaddr = readl_relaxed(dch->base + CH_LINKADDR);
+		hi_new = readl_relaxed(dch->base + CH_LINKADDRHI);
+	} while (linkaddrhi != hi_new && --retries);
+
+	next_cmd = (linkaddr & ~CH_LINKADDR_EN) | ((u64)linkaddrhi << 32);
+
+	if (!next_cmd) {
+		cmd = desc->ncmds - 1;
+	} else {
+		for (i = 1; i < desc->ncmds; i++) {
+			if (next_cmd == desc->cmds[i].dma) {
+				cmd = i - 1;
+				break;
+			}
+		}
+		if (i == desc->ncmds)
+			return dch->residue;
+	}
+
+	residue = d350_get_residue(dch);
+
+	/*
+	 * If the channel stepped to the next command while CH_XSIZE was read,
+	 * the size belongs to the command which just finished and the sum below
+	 * would count the bytes left in it twice. Keep the residue from the last
+	 * completion in that case.
+	 */
+	hi_new = readl_relaxed(dch->base + CH_LINKADDRHI);
+	lo_new = readl_relaxed(dch->base + CH_LINKADDR);
+	if (hi_new != linkaddrhi || lo_new != linkaddr)
+		return dch->residue;
+
+	for (i = cmd + 1; i < desc->ncmds; i++) {
+		const struct d350_slave_cmd *cmd = desc->cmds[i].cmd;
+		u32 count;
+
+		count = FIELD_GET(CH_XY_DES, le32_to_cpu(cmd->xsize));
+		count |= FIELD_GET(CH_XY_DES, le32_to_cpu(cmd->xsizehi)) << 16;
+		residue += (u64)count << desc->tsz;
+	}
+
+	return residue;
+}
+
 static int d350_terminate_all(struct dma_chan *chan)
 {
 	struct d350_chan *dch = to_d350_chan(chan);
@@ -650,7 +922,7 @@ static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie
 		if (cookie == dch->cookie) {
 			status = dch->status;
 			if (status == DMA_IN_PROGRESS || status == DMA_PAUSED)
-				dch->residue = d350_get_residue(dch);
+				dch->residue = d350_get_sg_residue(dch);
 			residue = dch->residue;
 		} else {
 			vd = vchan_find_desc(&dch->vc, cookie);
@@ -667,22 +939,10 @@ static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie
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
@@ -721,6 +981,55 @@ static void d350_start_next(struct d350_chan *dch)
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
+	const struct d350_slave_cmd *cmd;
+	u32 trig_reg;
+
+	cmd = desc->ncmds ? desc->cmds[0].cmd : &desc->slave;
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
+
+	list_del(&dch->desc->vd.node);
+	dch->status = DMA_IN_PROGRESS;
+	dch->cookie = dch->desc->vd.tx.cookie;
+	dch->residue = d350_desc_bytes(dch->desc);
+
+	if (is_slave_direction(dch->desc->direction))
+		d350_load_slave_cmd(dch);
+	else
+		d350_load_mem_cmd(dch);
 
 	writel(CH_CMD_ENABLE, dch->base + CH_CMD);
 }
@@ -773,7 +1082,7 @@ static irqreturn_t d350_irq(int irq, void *data)
 		else
 			vd->tx_result.result = DMA_TRANS_ABORTED;
 
-		residue = d350_get_residue(dch);
+		residue = d350_get_sg_residue(dch);
 		vd->tx_result.residue = residue;
 		dch->status = DMA_ERROR;
 		dch->residue = residue;
@@ -881,6 +1190,7 @@ static int d350_probe(struct platform_device *pdev)
 	dmac->dma.device_free_chan_resources = d350_free_chan_resources;
 	dma_cap_set(DMA_MEMCPY, dmac->dma.cap_mask);
 	dmac->dma.device_prep_dma_memcpy = d350_prep_memcpy;
+	dmac->dma.device_prep_slave_sg = d350_prep_slave_sg;
 	dmac->dma.device_pause = d350_pause;
 	dmac->dma.device_resume = d350_resume;
 	dmac->dma.device_terminate_all = d350_terminate_all;
@@ -933,6 +1243,11 @@ static int d350_probe(struct platform_device *pdev)
 		dch->vc.desc_free = d350_desc_free;
 		vchan_init(&dch->vc, &dmac->dma);
 
+		if (d350_slave_supported(dch)) {
+			dma_cap_set(DMA_SLAVE, dmac->dma.cap_mask);
+			dmac->dma.directions |= BIT(DMA_MEM_TO_DEV) |
+						BIT(DMA_DEV_TO_MEM);
+		}
 	}
 
 	if (memset) {
-- 
2.54.0

