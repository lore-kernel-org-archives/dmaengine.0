Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245815;
	b=k0kbvZ0nyXYfPGIvdZyPYXML1qsJvXrv+7okuDr20bmI7nNJPBqe+uL9y5Orr+lDwzvE
	 cyy767nyRg7Ch/N3X6dlxVEzGeYTNoF+g3Ff1HmVoeSrUsntp2rvxXtq7SpPeKrmr/zXV
	 8HmIa78p0d7CicdFa7xHwLWwSP3/DkDGMWzIrp6M4zqfhRgJOicvLClpg0gW8YKcnDjGc
	 BUWByRwh7wPVvu7jCkHA5TVYL1BQ5stfyC4nc2uKkvfmHSoTqDFJK13K7Duy3V7t0Y9M5
	 IQgMbsukWTDFMB7SEBDrCB+UD7IMCRFAuasmd9mUVGzsDPveglQuX61wc6rNfoYwUPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245815;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TZDmMByXBwrJzk7pimgic0LgtbgaUnfHUZH5tI9DSAo=;
	b=Wkr182tD+Zk3+86n8VarbewbdCqT1GlMHedA9TM+SSX8rGg3aVTyaow6hOsRw42T1jhN
	 K8ST/AtWiJ5KVumy9rkKLWFl6JaoGp0TOAlvJ5eXvtfu/3A1oyZwSzFwyDwGf4V7pdBuI
	 dbvFHN5lXwR/ker8PM154H38X5E8Ew2JQdYCKGnaaWcIN9Jp1nEKQ2IWxRaNiGV1XaEbV
	 7NpZ6aUcNS0EUCVv6pju57whNgvqLqPKQP1/1KFisVj1W9fhMsK5WmtX/4lZJvG4IFKZE
	 +I084/FLEIqvmEE5DlS0ygCeOYVrOogxKCoo9foZsj7h0baim30GKeOI1atKaPDqzAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=BLIEK1pn;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB6A606A6B9;
	Mon, 14 Dec 2026 10:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDB6A606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=BLIEK1pn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245919;
	bh=TZDmMByXBwrJzk7pimgic0LgtbgaUnfHUZH5tI9DSAo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=BLIEK1pnrMaBAVsrn2+YQTzzGktgaY25OxCISUoyMYrPC1HmI84xIvVz7e4bcXkQW
	 ikm2E8pZCKInOjAANsSnNIitdcCKquQBBGAuGKdvxoFLjafsK6+Yj78NEwPU+afK2D
	 jy1IiRi6kNX0rbJdoV5ypYRgnLRNQnj3EAL8q+DJsSrcPBHenCYkGGKZu6CVAfUYn5
	 6+tnhXsfUw51eFogYVUuOeIIoylV06jGEr1Lldy879K3VoB/I+7G0KN2xNmm0VqmRp
	 klAEv20biWoDlbhA5lNneNZMd+kvHyJb4tJNVypycY92qQkh2Rl8WFslrEJQXAytT7
	 mud+Jr2uoi7UA==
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
Subject: [PATCH v8 05/15] dmaengine: arm-dma350: Serialize IRQ and termination state
Date: Mon, 14 Dec 2026 18:56:22 +0800
Message-ID: <20261214105632.1938335-6-jelly.jia@cixtech.com>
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

The interrupt handler samples status before locking and assumes an active
descriptor, while termination can detach that descriptor concurrently.
Completion can also leave a stale active pointer or overwrite the status of
a failed cookie with another transfer.

Pair status sampling and descriptor handling under the channel lock,
acknowledge only the W1C completion/error status, and detach completed
descriptors. Preserve errors until termination resets the channel state.
Use a bounded STOPCMD wait and synchronize the IRQ before releasing
terminated descriptors, including when channel resources are freed.

Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 86 +++++++++++++++++++++++++++++++---------
 1 file changed, 68 insertions(+), 18 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 78253460d241..cf3fa821b770 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -6,6 +6,7 @@
 #include <linux/dmaengine.h>
 #include <linux/dma-mapping.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/of.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
@@ -47,6 +48,8 @@
 #define CH_CMD_CLEAR		BIT(1)
 #define CH_CMD_ENABLE		BIT(0)
 
+#define D350_STOP_TIMEOUT_US	10000
+
 #define CH_STATUS		0x04
 #define CH_STAT_RESUMEWAIT	BIT(21)
 #define CH_STAT_PAUSED		BIT(20)
@@ -351,19 +354,39 @@ static int d350_terminate_all(struct dma_chan *chan)
 		if (dch->status != DMA_ERROR)
 			vchan_terminate_vdesc(&dch->desc->vd);
 		dch->desc = NULL;
-		dch->status = DMA_COMPLETE;
 	}
+	dch->status = DMA_COMPLETE;
 	vchan_get_all_descriptors(&dch->vc, &list);
 	list_splice_tail(&list, &dch->vc.desc_terminated);
+
 	spin_unlock_irqrestore(&dch->vc.lock, flags);
 
 	return 0;
 }
 
+static int d350_wait_for_stop(struct d350_chan *dch)
+{
+	u32 cmd;
+	int ret;
+
+	/* STOPCMD clears only after the channel has stopped using commands. */
+	ret = readl_poll_timeout(dch->base + CH_CMD, cmd,
+				 !(cmd & CH_CMD_STOP), 10,
+				 D350_STOP_TIMEOUT_US);
+	if (ret)
+		dev_warn(dch->vc.chan.device->dev,
+			 "channel %d failed to stop\n", dch->vc.chan.chan_id);
+
+	return ret;
+}
+
 static void d350_synchronize(struct dma_chan *chan)
 {
 	struct d350_chan *dch = to_d350_chan(chan);
 
+	/* A stop timeout must not skip IRQ or callback synchronization. */
+	d350_wait_for_stop(dch);
+	synchronize_irq(dch->irq);
 	vchan_synchronize(&dch->vc);
 }
 
@@ -405,6 +428,10 @@ static void d350_start_next(struct d350_chan *dch)
 {
 	u32 hdr, *reg;
 
+	/* Preserve the failed cookie's status until the channel is terminated. */
+	if (dch->status == DMA_ERROR)
+		return;
+
 	dch->desc = to_d350_desc(vchan_next_desc(&dch->vc));
 	if (!dch->desc)
 		return;
@@ -469,17 +496,38 @@ static void d350_issue_pending(struct dma_chan *chan)
 static irqreturn_t d350_irq(int irq, void *data)
 {
 	struct d350_chan *dch = data;
-	struct device *dev = dch->vc.chan.device->dev;
-	struct virt_dma_desc *vd = &dch->desc->vd;
+	struct virt_dma_desc *vd;
+	struct d350_desc *desc;
+	u32 residue;
 	u32 ch_status;
+	u32 irq_status;
+	u32 errinfo = 0;
+
+	/* Keep the sampled status paired with the active descriptor. */
+	spin_lock(&dch->vc.lock);
 
 	ch_status = readl(dch->base + CH_STATUS);
-	if (!ch_status)
+	irq_status = ch_status & (CH_STAT_INTR_DONE | CH_STAT_INTR_ERR);
+	if (!irq_status) {
+		spin_unlock(&dch->vc.lock);
 		return IRQ_NONE;
+	}
+
+	/* INTR bits are read-only; clearing W1C STAT_ERR also clears ERRINFO. */
+	if (irq_status & CH_STAT_INTR_ERR)
+		errinfo = readl_relaxed(dch->base + CH_ERRINFO);
 
-	if (ch_status & CH_STAT_INTR_ERR) {
-		u32 errinfo = readl_relaxed(dch->base + CH_ERRINFO);
+	writel_relaxed(ch_status & (CH_STAT_DONE | CH_STAT_ERR),
+		       dch->base + CH_STATUS);
+
+	desc = dch->desc;
+	if (!desc) {
+		spin_unlock(&dch->vc.lock);
+		return IRQ_HANDLED;
+	}
 
+	vd = &desc->vd;
+	if (irq_status & CH_STAT_INTR_ERR) {
 		if (errinfo & (CH_ERRINFO_AXIRDPOISERR | CH_ERRINFO_AXIRDRESPERR))
 			vd->tx_result.result = DMA_TRANS_READ_FAILED;
 		else if (errinfo & CH_ERRINFO_AXIWRRESPERR)
@@ -487,22 +535,20 @@ static irqreturn_t d350_irq(int irq, void *data)
 		else
 			vd->tx_result.result = DMA_TRANS_ABORTED;
 
-		vd->tx_result.residue = d350_get_residue(dch);
-	} else if (!(ch_status & CH_STAT_INTR_DONE)) {
-		dev_warn(dev, "Unexpected IRQ source? 0x%08x\n", ch_status);
-	}
-	writel_relaxed(ch_status, dch->base + CH_STATUS);
-
-	spin_lock(&dch->vc.lock);
-	vchan_cookie_complete(vd);
-	if (ch_status & CH_STAT_INTR_DONE) {
+		residue = d350_get_residue(dch);
+		vd->tx_result.residue = residue;
+		dch->status = DMA_ERROR;
+		dch->residue = residue;
+		dch->desc = NULL;
+		vchan_cookie_complete(vd);
+	} else {
 		dch->status = DMA_COMPLETE;
 		dch->residue = 0;
+		dch->desc = NULL;
+		vchan_cookie_complete(vd);
 		d350_start_next(dch);
-	} else {
-		dch->status = DMA_ERROR;
-		dch->residue = vd->tx_result.residue;
 	}
+
 	spin_unlock(&dch->vc.lock);
 
 	return IRQ_HANDLED;
@@ -524,7 +570,11 @@ static void d350_free_chan_resources(struct dma_chan *chan)
 	struct d350_chan *dch = to_d350_chan(chan);
 
 	writel_relaxed(0, dch->base + CH_INTREN);
+	d350_terminate_all(chan);
+	d350_wait_for_stop(dch);
+
 	free_irq(dch->irq, dch);
+	vchan_synchronize(&dch->vc);
 	vchan_free_chan_resources(&dch->vc);
 }
 
-- 
2.54.0

