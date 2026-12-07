Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647603;
	b=5pYkLwX3dBuDgvbpqBr42p3R2BSVOLI/oGqgp9iXSvchEud6Rld457f9B5IUAW0UM1v8
	 AV5c4zvBg0Gw1gM6BqlXFkAcTGdTfrWtLynlE0FTctBtRojAwOuGJ9ZitxKrGQUkPYSma
	 rYAk4Bfj2yyAUgwZOmHhKVcLHno/Uwud2yKmpHAkOLFeZQICdHYoXeM8XupiWRtgTcUWA
	 K0+E8cPYoSRJKrtOM+9K2LoEBi5S5VWQ0RFWEC5q73g6tHrDTMLq5ftrUOgWaCoRWEpk5
	 T/tQM16vK8OPzri3QH6ME11aCHzZNEP10fnfdepdK6zFqaYUN9+39R/DjQSPZbOiBGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647603;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aWlSgMJjSRM/KuEigWV9F+hEWPx7c9hTp9zVfl2BQUo=;
	b=VZPE2/LVHKNOvhs0GBMOYjNNSizyJlQL69+yJ/HX2fhvJ1RrDD4L9PQzssUaFZTY+Bhk
	 tG++gc3dFLAYyHl3Ip0eVHwcccsK7Kj+0OitzdP8tKdp4aa3jgXMHCCM13GpUXidc5wuV
	 lA/7kRt1JndVfuIMqGprkBPwk3+u3zpMapLZvMQ84XxPxKmfruKmMIxFfwGrsropCF9th
	 YNDP9ZTNBsFBKRRwFrGudAoGLwE+gkw198N61W5r+nX01SLP0ylzdfSZ2al3TsFy6g92T
	 ftjMUkFV+FzgdFSdpe2Su2qUGJ3aCPr+/qLZjoRUO2TZ0ZCYUfxRUHQewZu0VuRLqig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b="Ag1BX/hr";
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=evX5RE8f;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230BE60A3801;
	Mon,  7 Dec 2026 12:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 230BE60A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=Ag1BX/hr;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=evX5RE8f
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647599; bh=aWlSgMJjSRM/KuEigWV9F+h
	EWPx7c9hTp9zVfl2BQUo=; b=Ag1BX/hrXw1MEPmPrMUGgEKOAD/1QMjrZi32zV2H1RU58tO8bV
	9sMI4i81IGEAGS1JNrsAgp2WTxOBJ3p67ZBQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1796647599; bh=aWlSgMJjSRM/KuEigWV9F+h
	EWPx7c9hTp9zVfl2BQUo=; b=evX5RE8fZvtjpZ/wBSXJf6Xw0ytKvvx1lwPl/V+oMR/nV+r4ec
	dV7Y+2nXXbF/ANz2F35dkUMvGT+4FJVAhF0Dls5fm/4NUqdQChaZ+awmDBH2EEUIt3b4uuak5GP
	cMNx/mcekaABxBBZd1eJavTzmEBb3d9H6iQConXtYnotJ+cpego4eNOd+Qq7BfvyFRNk8ajPmdX
	QzLcf3kcJqm8MZ6kcv+8Iyf7j3FEf40P6EZoYbdSXX4h1PDVOdqnuOIrlu0DWCGKFu2S3hMEYLk
	SpU6tGCNW4HE/19bALG2Ln3GoFtt6Fs0ppbk/IJnVXVf/GBDBpEUP+aDH8EauIVlkhQ==;
Message-Instance: m=1; h=sha256:HLTZL8Hb+TN1IR/hbygMvHFVeGzYLPEBjJdNxEr4
	kvY=:hkoliAC4VoMGMAQaTTgn641GtpSudxMaATCGLr3tm58=;
DKIM2-Signature: i=1; m=1; t=1796647599; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGRhdmVtQGRhdmVtbG9mdC5uZXQ+,PHNpcmVlc2hrb2RhbGkx
	QGdtYWlsLmNvbT4=,PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFncm9zc0BrZXJuZWwub3JnPg==,
	PGFuZGVyc3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGVkdW1hemV0
	QGtlcm5lbC5vcmc+,PGVsZGVyQGtlcm5lbC5vcmc+,PEZyYW5rLkxpQGtlcm5lbC5vcmc+,PGtv
	bnJhZHliY2lvQGtlcm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PGt1YmFAa2VybmVs
	Lm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PHZrb3VsQGtlcm5lbC5vcmc+,PGFuZHJldytuZXRk
	ZXZAbHVubi5jaD4=,PHNldG90YXVAbWFpbmxpbmluZy5vcmc+,PHBhYmVuaUByZWRoYXQuY29t
	Pg==,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==,PGRtYWVuZ2luZUB2Z2VyLmtlcm5l
	bC5vcmc+,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2
	Z2VyLmtlcm5lbC5vcmc+,PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+; s=
	v2-ed25519-20261206:ed25519-sha256:wAvwNFkLUbYfo2ZRUZqearJcuKrO4sVCOZBhiasG
	jYgMu5ObIbAreboDomCinMsl8Y+IzYlwoA94nrTqEUytCA==|v2-mldsa44-20261206:
	mldsa44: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|
	v2-rsa-20261206:rsa-sha256:H+qVlFGr9Vf0QdoBERcnV9ttYMa7DGBmZrXGXdKoVShjyazQ
	quI04udEIfe3PhqKES2RNBS+B5pOVaUvsa9IhxK3pcSP+aIGBFUnLXDdsEW9a3e9P6LIBlVd
	vjca+LRL/apbSxmUgs9KXqiKO/8jyysAtOY2+u9G+V6sFx6LYe6+D7aSISERTbKHPFavjRw0
	5Agng3W2DoItXTjE0/FF3b2TtNsW9EM0LSTJbYw7c8ZkmZ/7fGLUQvfkeA+IunFrGNgIZLQM
	c3+htVi7H2u7cKh0nXW9syYCzxE2+ryUShYSeSZ9GO78yBImJAITEET1znVjXJsIqNoLcf/h
	2DpQTg==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Mon, 07 Dec 2026 15:46:34 +0300
Subject: [PATCH 04/16] dmaengine: qcom: bam_dma: add the IPA BAM
 configuration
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
Message-Id: <20261207-qcom-ipa2-support-v1-4-b8c03d7f69d2@mainlining.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647593; l=11961;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=hkoliAC4VoMGMAQaTTgn641GtpSudxMaATCGLr3tm58=;
 b=C1OwSjgmrKHptJ31IgT1RX6z9fGMAc9j3I9d4cBo/x1CIELvd2xTJYoRa6XN7qh4Eu8/FTeXa
 FJ+fowqbZ25Am5KkYObXmVCxKK9qkG91aUoU0o28D/dJLk6tLt8u+Ti
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

IPA v2.x uses BAM as its DMA transport, with the IPA BAM instance
configured the way the downstream SPS driver configures it: all
workarounds except BAM_FULL_PIPE, no local clock gating, and no
cache-miss error responses or cancelled-writeback messages.

Add a "qcom,ipa-bam" device tree property selecting that configuration,
plus "qcom,event-threshold" and "qcom,desc-threshold" properties for
the per-pipe event threshold and the global descriptor-count threshold.
The descriptor-count threshold is a global setting, so for the IPA BAM
do not let the per-channel slave maxburst overwrite it.

System-mode RX pipes use an interrupt descriptor rather than an
end-of-transfer descriptor, so use DESC_FLAG_INT instead of
DESC_FLAG_EOT for IPA RX transfers.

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
 drivers/dma/qcom/bam_dma.c       | 221 ++++++++++++++++++++++++++++-----------
 include/linux/dma/qcom_bam_dma.h |   4 +
 2 files changed, 163 insertions(+), 62 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index b273808864a7..77bc657c22cc 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -41,6 +41,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+
 #include <linux/scatterlist.h>
 #include <linux/slab.h>
 
@@ -309,6 +310,16 @@ static const struct reg_offset_data bam_v2_0_reg_info[] = {
 				 BAM_AU_ACCUMED |	\
 				 BAM_CMD_ENABLE)
 
+/*
+ * The IPA BAM is configured the way the downstream SPS driver configures
+ * it: all workarounds except BAM_FULL_PIPE, no local clock gating, and no
+ * cache-miss error responses or cancelled-writeback messages.
+ */
+#define BAM_CNFG_BITS_IPA		0xfffff7ff
+#define CACHE_MISS_ERR_RESP_EN		BIT(19)
+#define LOCAL_CLK_GATING		(BIT(17) | BIT(18))
+#define BAM_MESS_ONLY_CANCEL_WB		BIT(20)
+
 /* PIPE CTRL */
 #define P_EN			BIT(1)
 #define P_DIRECTION		BIT(3)
@@ -421,6 +432,9 @@ struct bam_device {
 	u32 ee;
 	bool controlled_remotely;
 	bool powered_remotely;
+	bool ipa_bam;
+	u32 event_threshold;
+	u32 desc_threshold;
 	u32 active_channels;
 
 	const struct reg_offset_data *layout;
@@ -468,16 +482,22 @@ static void bam_reset(struct bam_device *bdev)
 	/* make sure previous stores are visible before enabling BAM */
 	wmb();
 
+	if (bdev->ipa_bam)
+		val &= ~(CACHE_MISS_ERR_RESP_EN | LOCAL_CLK_GATING |
+			 BAM_MESS_ONLY_CANCEL_WB);
+
 	/* enable bam */
 	val |= BAM_EN;
 	writel_relaxed(val, bam_addr(bdev, 0, BAM_CTRL));
 
-	/* set descriptor threshold, start with 4 bytes */
-	writel_relaxed(DEFAULT_CNT_THRSHLD,
-			bam_addr(bdev, 0, BAM_DESC_CNT_TRSHLD));
+	/* set the descriptor count threshold */
+	writel_relaxed(bdev->desc_threshold,
+		       bam_addr(bdev, 0, BAM_DESC_CNT_TRSHLD));
 
-	/* Enable default set of h/w workarounds, ie all except BAM_FULL_PIPE */
-	writel_relaxed(BAM_CNFG_BITS_DEFAULT, bam_addr(bdev, 0, BAM_CNFG_BITS));
+	/* Enable the workarounds; IPA needs the SPS configuration */
+	writel_relaxed(bdev->ipa_bam ? BAM_CNFG_BITS_IPA :
+			BAM_CNFG_BITS_DEFAULT,
+			bam_addr(bdev, 0, BAM_CNFG_BITS));
 
 	/* enable irqs for errors */
 	writel_relaxed(BAM_ERROR_EN | BAM_HRESP_ERR_EN,
@@ -535,6 +555,12 @@ static void bam_chan_init_hw(struct bam_chan *bchan,
 	writel_relaxed(BAM_FIFO_SIZE,
 			bam_addr(bdev, bchan->id, BAM_P_FIFO_SIZES));
 
+	/* IPA uses the SPS event threshold on each system-mode pipe */
+	if (bdev->event_threshold)
+		writel_relaxed(bdev->event_threshold,
+			       bam_addr(bdev, bchan->id,
+					BAM_P_EVNT_GEN_TRSHLD));
+
 	/* enable the per pipe interrupts, enable EOT, ERR, and INT irqs */
 	writel_relaxed(P_DEFAULT_IRQS_EN,
 			bam_addr(bdev, bchan->id, BAM_P_IRQ_EN));
@@ -700,8 +726,17 @@ static struct dma_async_tx_descriptor *bam_prep_slave_sg(struct dma_chan *chan,
 	if (flags & DMA_PREP_FENCE)
 		async_desc->flags |= DESC_FLAG_NWD;
 
-	if (flags & DMA_PREP_INTERRUPT)
-		async_desc->flags |= DESC_FLAG_EOT;
+	if (flags & DMA_PREP_INTERRUPT) {
+		/*
+		 * SPS uses an interrupt descriptor (not an end-of-transfer
+		 * descriptor) for system-mode RX pipes.  TX and commands use
+		 * end-of-transfer.
+		 */
+		if (bdev->ipa_bam && direction == DMA_DEV_TO_MEM)
+			async_desc->flags |= DESC_FLAG_INT;
+		else
+			async_desc->flags |= DESC_FLAG_EOT;
+	}
 
 	async_desc->num_desc = num_alloc;
 	async_desc->curr_desc = async_desc->desc;
@@ -890,75 +925,106 @@ static void bam_update_rx_result(struct bam_chan *bchan,
 }
 
 /**
- * process_channel_irqs - processes the channel interrupts
- * @bdev: bam controller
- *
- * This function processes the channel interrupts
- *
+ * bam_chan_process_done - retire descriptors the hardware has finished with
+ * @bchan: BAM channel to process
  */
-static u32 process_channel_irqs(struct bam_device *bdev)
+static void bam_chan_process_done(struct bam_chan *bchan)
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
+	guard(spinlock_irqsave)(&bchan->vc.lock);
 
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
+	int ret;
+
+	if (!bchan->initialized)
+		return;
+
+	/* Register access requires the BAM clock, held via runtime PM */
+	ret = pm_runtime_get_sync(bdev->dev);
+	if (ret < 0)
+		return;
+
+	bam_chan_process_done(bchan);
+
+	pm_runtime_mark_last_busy(bdev->dev);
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
@@ -1065,7 +1131,12 @@ static void bam_apply_new_config(struct bam_chan *bchan,
 	struct bam_device *bdev = bchan->bdev;
 	u32 maxburst;
 
-	if (!bdev->controlled_remotely) {
+	/*
+	 * The descriptor-count threshold is a global BAM setting.  The IPA
+	 * BAM has a fixed value from its device tree configuration, so do
+	 * not let the per-channel slave maxburst overwrite it.
+	 */
+	if (!bdev->controlled_remotely && !bdev->ipa_bam) {
 		if (dir == DMA_DEV_TO_MEM)
 			maxburst = bchan->slave.src_maxburst;
 		else
@@ -1334,6 +1405,32 @@ static int bam_dma_probe(struct platform_device *pdev)
 		return ret;
 	}
 
+	bdev->ipa_bam = of_property_read_bool(pdev->dev.of_node,
+					      "qcom,ipa-bam");
+
+	ret = of_property_read_u32(pdev->dev.of_node, "qcom,event-threshold",
+				   &bdev->event_threshold);
+	if (ret)
+		bdev->event_threshold = 0;
+	if (bdev->event_threshold > 0xffff) {
+		dev_err(bdev->dev, "invalid event threshold\n");
+		return -EINVAL;
+	}
+
+	ret = of_property_read_u32(pdev->dev.of_node, "qcom,desc-threshold",
+				   &bdev->desc_threshold);
+	if (ret || !bdev->desc_threshold)
+		bdev->desc_threshold = DEFAULT_CNT_THRSHLD;
+	if (bdev->desc_threshold > 0xffff) {
+		dev_err(bdev->dev, "invalid descriptor threshold\n");
+		return -EINVAL;
+	}
+
+	if (bdev->ipa_bam)
+		dev_info(bdev->dev,
+			 "IPA BAM: desc threshold %u, event threshold %u\n",
+			 bdev->desc_threshold, bdev->event_threshold);
+
 	bdev->controlled_remotely = of_property_read_bool(pdev->dev.of_node,
 						"qcom,controlled-remotely");
 	bdev->powered_remotely = of_property_read_bool(pdev->dev.of_node,
diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_bam_dma.h
index 0f76b04c7584..0d99c2e436f1 100644
--- a/include/linux/dma/qcom_bam_dma.h
+++ b/include/linux/dma/qcom_bam_dma.h
@@ -9,6 +9,10 @@
 #include <asm/byteorder.h>
 #include <linux/bits.h>
 
+struct dma_chan;
+
+void bam_dma_poll(struct dma_chan *chan);
+
 /*
  * This data type corresponds to the native Command Element
  * supported by BAM DMA Engine.

-- 
2.56.1

