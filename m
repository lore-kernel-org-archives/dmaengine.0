Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679928;
	b=KsZetWqb6lIEQWGMVogTE2tvUgSg9IRoJuepDkaMrvuf7vl1oRfIgCvv1sY9ckTKzHOe
	 97KT93pWs3MwQYyhuSIDWQEfTXidauFhqkBkz1tOZQqx+ACQvoMMRj/fgwgsfv72aC7H5
	 ZLNwG24ZEslP4Fn6Aj4TSLUMLFCmPRRM9fcQPxJcPP0DFsBiGhMbypmyVTg7Sxq+u4W89
	 jtz6aJv2Q6FppjVYIkIncRYtKicKX19SxLfkqi7/OfYAVYJb4PjakPBFBPvTUTODXdAti
	 +pF2AVY7rAfsXEN0iK9A8HKrd44+KqJHgRIqxeJf1+j18Ip42YhnEuX/nQuVJMnMKCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679928;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jykLetB2BkslE+iwPPPtL8tbSuTPaCYA35UgFofkkqo=;
	b=ySI4HpdOLwaqxeDjwcZjE8Ufj12dn1PQKKipK+vchLS+n8eXORb7jjhqi/oXzHy9oI5/
	 WbslN/s5Q8YGzsQXCh3tdrj0zeKe9a+tb4PnvAuWntmDDONsc/Mo4ZC1Siq8ehO9Janwz
	 1bWIPJSssxLDLz1fYrB4NIMhMAwLplKsDVCK0v2bm7kW8r5hQbNkTQCy0YYQW2b2IDtLm
	 L6Jl2z+AMqzQf+vaGxzacFxs3VHRvVN3TUk5PPQ62+RUBQRqK1kSksQQN+gUaEnDaF02H
	 3nJhaEjpsRI1SwwIZurK97N+4GgUAPThWWULUjlpzM7RM+x+dKzsdy7ImUavU2JPD5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=NWkFxd1Q;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F73F606A332;
	Sat, 19 Dec 2026 11:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F73F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=NWkFxd1Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680043;
	bh=jykLetB2BkslE+iwPPPtL8tbSuTPaCYA35UgFofkkqo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=NWkFxd1QpdHpYfnqJZCqS2+/q7Mfl/Br9bKV9I2xmZffNaFKH1nDqwX27snLi5Gt5
	 WoruN8qRLhSnJGAs/E0t/UyAqe8iW3C8nvQhDzdoaBOgfAJ9P+hbbaWECPp4hLoU7r
	 fuOIhDKMffBwtoEmmcirju1FdQye8EY33pd/9+GeWF6gmum0vgl5GaFy2SZ9sKrent
	 Y/sQ+87tvk3gNADl3NSiGIz78Ty4tZtO7hiT6iXhTa8z+A/gl7sNy21HEUcTd1d349
	 bD7d1Tjb7kIVCXC0ZgWZucl4DznOOl0WSbOpHvVG78wOlDW+8bmPeOtzg9oI0VuCMk
	 yDLI7LvCwQDcQ==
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
Subject: [PATCH v9 05/15] dmaengine: arm-dma350: Serialize IRQ and termination state
Date: Sat, 19 Dec 2026 19:31:02 +0800
Message-ID: <20261219113112.2900649-6-Jelly.Jia@cixtech.com>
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

The interrupt handler samples status before locking and assumes an active
descriptor, while termination can detach that descriptor concurrently.
Completion can also leave a stale active pointer or overwrite the status of
a failed cookie with another transfer.

Pair status sampling and descriptor handling under the channel lock,
acknowledge only the W1C completion/error status, and detach completed
descriptors. Preserve errors until termination resets the channel state.
Wait for both ENABLECMD and STOPCMD to clear and synchronize the IRQ
before releasing terminated descriptors, including when channel resources
are freed. STOPCMD alone can read as zero when a stop request is ignored.
The initial 10 ms wait is an engineering warning threshold, not a hardware
bound. If it expires, warn and keep waiting with sleepable polling rather
than release resources that hardware may still access. An unresponsive
channel can therefore block synchronous termination or resource release
indefinitely.

Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 107 +++++++++++++++++++++++++++++++--------
 1 file changed, 87 insertions(+), 20 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 78253460d2419ac3db598e50481b911cdebe3cc9..4c9ddfe0ddfe529277fae78292e0fee440aa7061 100644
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
@@ -47,6 +48,9 @@
 #define CH_CMD_CLEAR		BIT(1)
 #define CH_CMD_ENABLE		BIT(0)
 
+/* Engineering wait budget, not a hardware response-time limit. */
+#define D350_STOP_TIMEOUT_US	10000
+
 #define CH_STATUS		0x04
 #define CH_STAT_RESUMEWAIT	BIT(21)
 #define CH_STAT_PAUSED		BIT(20)
@@ -351,8 +355,8 @@ static int d350_terminate_all(struct dma_chan *chan)
 		if (dch->status != DMA_ERROR)
 			vchan_terminate_vdesc(&dch->desc->vd);
 		dch->desc = NULL;
-		dch->status = DMA_COMPLETE;
 	}
+	dch->status = DMA_COMPLETE;
 	vchan_get_all_descriptors(&dch->vc, &list);
 	list_splice_tail(&list, &dch->vc.desc_terminated);
 	spin_unlock_irqrestore(&dch->vc.lock, flags);
@@ -360,10 +364,37 @@ static int d350_terminate_all(struct dma_chan *chan)
 	return 0;
 }
 
+static void d350_wait_for_stop(struct d350_chan *dch)
+{
+	u32 cmd;
+	int ret;
+
+	/*
+	 * STOPCMD can read as zero when a stop request is ignored. ENABLECMD
+	 * must also be clear before old descriptors and mappings can be freed.
+	 * The initial timeout only triggers a warning; keep waiting rather than
+	 * returning while hardware may still access those resources.
+	 */
+	ret = readl_poll_timeout(dch->base + CH_CMD, cmd,
+				 !(cmd & (CH_CMD_ENABLE | CH_CMD_STOP)),
+				 10, D350_STOP_TIMEOUT_US);
+	if (ret) {
+		dev_warn(dch->vc.chan.device->dev,
+			 "channel %d stop delayed (CMD=%#x); waiting for hardware\n",
+			 dch->vc.chan.chan_id, cmd);
+		readl_poll_timeout(dch->base + CH_CMD, cmd,
+				   !(cmd & (CH_CMD_ENABLE | CH_CMD_STOP)),
+				   1000, 0);
+	}
+}
+
 static void d350_synchronize(struct dma_chan *chan)
 {
 	struct d350_chan *dch = to_d350_chan(chan);
 
+	/* Wait for hardware before synchronizing IRQs and callbacks. */
+	d350_wait_for_stop(dch);
+	synchronize_irq(dch->irq);
 	vchan_synchronize(&dch->vc);
 }
 
@@ -405,6 +436,10 @@ static void d350_start_next(struct d350_chan *dch)
 {
 	u32 hdr, *reg;
 
+	/* Preserve the failed cookie's status until the channel is terminated. */
+	if (dch->status == DMA_ERROR)
+		return;
+
 	dch->desc = to_d350_desc(vchan_next_desc(&dch->vc));
 	if (!dch->desc)
 		return;
@@ -469,17 +504,43 @@ static void d350_issue_pending(struct dma_chan *chan)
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
+	/* Avoid contending on channels which did not raise this shared IRQ. */
+	if (!(readl(dch->base + CH_STATUS) &
+	      (CH_STAT_INTR_DONE | CH_STAT_INTR_ERR)))
+		return IRQ_NONE;
+
+	/* Re-read status under the lock before associating a descriptor. */
+	spin_lock(&dch->vc.lock);
 
 	ch_status = readl(dch->base + CH_STATUS);
-	if (!ch_status)
+	irq_status = ch_status & (CH_STAT_INTR_DONE | CH_STAT_INTR_ERR);
+	if (!irq_status) {
+		spin_unlock(&dch->vc.lock);
 		return IRQ_NONE;
+	}
 
-	if (ch_status & CH_STAT_INTR_ERR) {
-		u32 errinfo = readl_relaxed(dch->base + CH_ERRINFO);
+	/* INTR bits are read-only; clearing W1C STAT_ERR also clears ERRINFO. */
+	if (irq_status & CH_STAT_INTR_ERR)
+		errinfo = readl_relaxed(dch->base + CH_ERRINFO);
 
+	writel_relaxed(ch_status & (CH_STAT_DONE | CH_STAT_ERR),
+		       dch->base + CH_STATUS);
+
+	desc = dch->desc;
+	if (!desc) {
+		spin_unlock(&dch->vc.lock);
+		return IRQ_HANDLED;
+	}
+
+	vd = &desc->vd;
+	if (irq_status & CH_STAT_INTR_ERR) {
 		if (errinfo & (CH_ERRINFO_AXIRDPOISERR | CH_ERRINFO_AXIRDRESPERR))
 			vd->tx_result.result = DMA_TRANS_READ_FAILED;
 		else if (errinfo & CH_ERRINFO_AXIWRRESPERR)
@@ -487,22 +548,20 @@ static irqreturn_t d350_irq(int irq, void *data)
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
@@ -511,8 +570,11 @@ static irqreturn_t d350_irq(int irq, void *data)
 static int d350_alloc_chan_resources(struct dma_chan *chan)
 {
 	struct d350_chan *dch = to_d350_chan(chan);
-	int ret = request_irq(dch->irq, d350_irq, IRQF_SHARED,
-			      vchan_chan_name(&dch->vc), dch);
+	int ret;
+
+	writel(CH_STAT_DONE | CH_STAT_ERR, dch->base + CH_STATUS);
+	ret = request_irq(dch->irq, d350_irq, IRQF_SHARED,
+			  vchan_chan_name(&dch->vc), dch);
 	if (!ret)
 		writel_relaxed(CH_INTREN_DONE | CH_INTREN_ERR, dch->base + CH_INTREN);
 
@@ -524,7 +586,12 @@ static void d350_free_chan_resources(struct dma_chan *chan)
 	struct d350_chan *dch = to_d350_chan(chan);
 
 	writel_relaxed(0, dch->base + CH_INTREN);
+	d350_terminate_all(chan);
+	d350_wait_for_stop(dch);
+
+	writel(CH_STAT_DONE | CH_STAT_ERR, dch->base + CH_STATUS);
 	free_irq(dch->irq, dch);
+	vchan_synchronize(&dch->vc);
 	vchan_free_chan_resources(&dch->vc);
 }
 
-- 
2.54.0

