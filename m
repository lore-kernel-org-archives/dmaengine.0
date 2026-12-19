Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679956;
	b=Yawgj7CuDoviSApAN5j8HTukinMUpR6+vOGwGE8B0I8JOz0arycn4I6RcWGjeKQas8Gg
	 7NfTARrMJZchWnSgSiRCDPSx9qzr41V51lvvC/gMDwy9Mv7ZTaZrbxWbBoJCs8XavOkKg
	 jd567TKKRSzMapuDf6eyxIpAtpM9MSBmTFcmNxeGG5aCQl7YcLT0/TjuGDbynazVWxp9K
	 ZLCKdp0sHDg1XNmdehXGMpQBTV39lCvQl3OxSvvcpuHiCdV6zVdYZ6WOzUa1XLD0cbEol
	 aQIH0xptAy33OjEboEQB0+tS7qnAXzul/SOviejTrASAxf7WKZShqU5bXBmZzX4Egvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679956;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E440y+aq71WEWMrUVEnIgD2z+8hsUK7KYv2QVs244sA=;
	b=nWzP5L2mC2dtr+Sy8JKhq2Wq4n6sjPfkTAqjhMXG9gDljA8jxrxYFcQ4ljkq4Id9kiWN
	 HGEFJ4ntQjco/abBvm9Y5qjFdy7J8UctY/p3qbC6qu0g2yyYCAi0LVwKXxil+Q9+do4ZA
	 5DnilVstgXe0TaWZfzG0x9mTnxFGcRDJylX2aUSIR33f0Pd85Nj8X8IQWNXfpvAkNf5vl
	 BkwxRIH0xnnIIHgN4w7WB8k3tQaM66LaSsVMCnhIt5Kw+jPGM7iLh0BO7Jb1ErrBfw6c0
	 I+RTPLESAWg7nn1tbNqknB/kH7sQr3JcAyylxz0lR2/m2ZqyShb90JXrRKaWUp5ToLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=dW0ogFQr;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF43A606A32F;
	Sat, 19 Dec 2026 11:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF43A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=dW0ogFQr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680074;
	bh=E440y+aq71WEWMrUVEnIgD2z+8hsUK7KYv2QVs244sA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dW0ogFQriOppLLuXiPv/VaSgjPBS7qyreSLC53mZTPeoeMwop5AwVsm9uzKjjHcb6
	 UM7oNxz9MtAco6B14YjphkaHl9sVIUGgi2bGWBrv3HT6zCiDkxFg6gXQ5nblRyVMtP
	 btQCH0n1ilJSCEEQvCF+5ti1G/RtBW44/Epf03ubFkEHX9m4JPNEguJ9oHsswiD5ZB
	 XJhlPwMxYQsDtenxdGB5OOWTikbr7Bifm5z6Q+orqQkln3fRsLqbD94klusyEJc+73
	 UsEb0fSowLDZQXuy+Zk932RcTcPRxqcOv/5/dYusf/E8KS9zuhliKAWlZAoPcuYBsC
	 xtAwhwcDFMrYw==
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
Subject: [PATCH v9 09/15] dmaengine: arm-dma350: Use scoped channel locking
Date: Sat, 19 Dec 2026 19:31:06 +0800
Message-ID: <20261219113112.2900649-10-Jelly.Jia@cixtech.com>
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

Use scoped guards for the existing channel critical sections. Retain
their original boundaries and keep stop waits, IRQ synchronization and
descriptor cleanup outside the channel lock.

Separate this mechanical conversion from the IRQ serialization fix.

Link: https://lore.kernel.org/axMRXozTQlWY0Jbb@SMW015318/
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 63 +++++++++++++++++-----------------------
 1 file changed, 26 insertions(+), 37 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index b8b1bb1fb2f980febe489a6441753ec7e796a7b9..29a9a5e2414467fada00469a5d57dc74631b6384 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -3,6 +3,7 @@
 // Arm DMA-350 driver
 
 #include <linux/bitfield.h>
+#include <linux/cleanup.h>
 #include <linux/dma-mapping.h>
 #include <linux/dmaengine.h>
 #include <linux/io.h>
@@ -303,14 +304,13 @@ static struct dma_async_tx_descriptor *d350_prep_memset(struct dma_chan *chan,
 static int d350_pause(struct dma_chan *chan)
 {
 	struct d350_chan *dch = to_d350_chan(chan);
-	unsigned long flags;
 
-	spin_lock_irqsave(&dch->vc.lock, flags);
+	guard(spinlock_irqsave)(&dch->vc.lock);
+
 	if (dch->status == DMA_IN_PROGRESS) {
 		writel_relaxed(CH_CMD_PAUSE, dch->base + CH_CMD);
 		dch->status = DMA_PAUSED;
 	}
-	spin_unlock_irqrestore(&dch->vc.lock, flags);
 
 	return 0;
 }
@@ -318,14 +318,13 @@ static int d350_pause(struct dma_chan *chan)
 static int d350_resume(struct dma_chan *chan)
 {
 	struct d350_chan *dch = to_d350_chan(chan);
-	unsigned long flags;
 
-	spin_lock_irqsave(&dch->vc.lock, flags);
+	guard(spinlock_irqsave)(&dch->vc.lock);
+
 	if (dch->status == DMA_PAUSED) {
 		writel_relaxed(CH_CMD_RESUME, dch->base + CH_CMD);
 		dch->status = DMA_IN_PROGRESS;
 	}
-	spin_unlock_irqrestore(&dch->vc.lock, flags);
 
 	return 0;
 }
@@ -351,10 +350,10 @@ static u32 d350_get_residue(struct d350_chan *dch)
 static int d350_terminate_all(struct dma_chan *chan)
 {
 	struct d350_chan *dch = to_d350_chan(chan);
-	unsigned long flags;
 	LIST_HEAD(list);
 
-	spin_lock_irqsave(&dch->vc.lock, flags);
+	guard(spinlock_irqsave)(&dch->vc.lock);
+
 	writel_relaxed(CH_CMD_STOP, dch->base + CH_CMD);
 	if (dch->desc) {
 		if (dch->status != DMA_ERROR)
@@ -364,8 +363,6 @@ static int d350_terminate_all(struct dma_chan *chan)
 	dch->status = DMA_COMPLETE;
 	vchan_get_all_descriptors(&dch->vc, &list);
 	list_splice_tail(&list, &dch->vc.desc_terminated);
-	spin_unlock_irqrestore(&dch->vc.lock, flags);
-
 	return 0;
 }
 
@@ -414,27 +411,26 @@ static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie
 	struct d350_chan *dch = to_d350_chan(chan);
 	struct virt_dma_desc *vd;
 	enum dma_status status;
-	unsigned long flags;
 	u32 residue = 0;
 
 	status = dma_cookie_status(chan, cookie, state);
 
-	spin_lock_irqsave(&dch->vc.lock, flags);
-	if (cookie == dch->cookie) {
-		status = dch->status;
-		if (status == DMA_IN_PROGRESS || status == DMA_PAUSED)
-			dch->residue = d350_get_residue(dch);
-		residue = dch->residue;
-	} else {
-		vd = vchan_find_queued_desc(&dch->vc, cookie);
-		if (vd) {
-			residue = d350_desc_bytes(to_d350_desc(vd));
-		} else if (status == DMA_IN_PROGRESS) {
-			/* Somebody else terminated it? */
-			status = DMA_ERROR;
+	scoped_guard(spinlock_irqsave, &dch->vc.lock) {
+		if (cookie == dch->cookie) {
+			status = dch->status;
+			if (status == DMA_IN_PROGRESS || status == DMA_PAUSED)
+				dch->residue = d350_get_residue(dch);
+			residue = dch->residue;
+		} else {
+			vd = vchan_find_queued_desc(&dch->vc, cookie);
+			if (vd) {
+				residue = d350_desc_bytes(to_d350_desc(vd));
+			} else if (status == DMA_IN_PROGRESS) {
+				/* Somebody else terminated it? */
+				status = DMA_ERROR;
+			}
 		}
 	}
-	spin_unlock_irqrestore(&dch->vc.lock, flags);
 
 	dma_set_residue(state, residue);
 	return status;
@@ -501,12 +497,11 @@ static void d350_start_next(struct d350_chan *dch)
 static void d350_issue_pending(struct dma_chan *chan)
 {
 	struct d350_chan *dch = to_d350_chan(chan);
-	unsigned long flags;
 
-	spin_lock_irqsave(&dch->vc.lock, flags);
+	guard(spinlock_irqsave)(&dch->vc.lock);
+
 	if (vchan_issue_pending(&dch->vc) && !dch->desc)
 		d350_start_next(dch);
-	spin_unlock_irqrestore(&dch->vc.lock, flags);
 }
 
 static irqreturn_t d350_irq(int irq, void *data)
@@ -525,14 +520,12 @@ static irqreturn_t d350_irq(int irq, void *data)
 		return IRQ_NONE;
 
 	/* Re-read status under the lock before associating a descriptor. */
-	spin_lock(&dch->vc.lock);
+	guard(spinlock)(&dch->vc.lock);
 
 	ch_status = readl(dch->base + CH_STATUS);
 	irq_status = ch_status & (CH_STAT_INTR_DONE | CH_STAT_INTR_ERR);
-	if (!irq_status) {
-		spin_unlock(&dch->vc.lock);
+	if (!irq_status)
 		return IRQ_NONE;
-	}
 
 	/* INTR bits are read-only; clearing W1C STAT_ERR also clears ERRINFO. */
 	if (irq_status & CH_STAT_INTR_ERR)
@@ -542,10 +535,8 @@ static irqreturn_t d350_irq(int irq, void *data)
 		       dch->base + CH_STATUS);
 
 	desc = dch->desc;
-	if (!desc) {
-		spin_unlock(&dch->vc.lock);
+	if (!desc)
 		return IRQ_HANDLED;
-	}
 
 	vd = &desc->vd;
 	if (irq_status & CH_STAT_INTR_ERR) {
@@ -570,8 +561,6 @@ static irqreturn_t d350_irq(int irq, void *data)
 		d350_start_next(dch);
 	}
 
-	spin_unlock(&dch->vc.lock);
-
 	return IRQ_HANDLED;
 }
 
-- 
2.54.0

