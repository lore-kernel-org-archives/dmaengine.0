Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245816;
	b=AIWwuPiH/fZb5BEkVimwJ0X2PG15FueY/v3V3D2j0ZwRm6eVmF/m3EwOe3OBDKI9Bbes
	 1uZvz7yJFuflgYGnUfyRAZFRK1bGrj5w/kO3nfhUqM2VonGBbie4CBv7HgIoFP6/NMXih
	 5OzJNJfHLMD0m1jYEHKpf/Yf8EoZ6OS9InOzhKKUqlSavbIA7GgDEWiGuP/zTt3SNLD1Q
	 Kd8rQJhP+5jb0pSv3Fi/isNHMKf/0zjUldkXQjwX0ok6jI2NNjuZicX8lzhTi0bl/UYCk
	 +mdHbnGBri4NAFxsQAAMa8mLVA9F4UYbBmrnbUb980OpEogf6/56tqpyKoI35XSO5Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245816;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QO6U7o6WvYxCKerht0G/0C417A2L28cBspjtf1dQQG4=;
	b=rB2QozwGQC2X5xOi5kTeQgN+Pk7fWJHJWXpEGbMXPW2C0OMY8E7y1jcy08O6x3uWE2bG
	 orD/a4Mn+lJ7u/U7dl92XSpexmjKPCoSJSTdw2KNL3Pj6/ihE+o8ZUpV+dJ/0S//YqtJX
	 yQUZ0oo1IkwDSfXO4vevXIEEdW0fxoXWLxRhrbQmca5ERSthuvdXD6wUgRdhwZv4HfIxr
	 Xazy/q3WKJAZ4XqpMqbkqLO7er4jB8ZgWR6u0hLzrxzAndjRddsl97IIcfshzVusfgxn1
	 TERSBRBreCpJBWWPpANfQcHEnBZqTt5zP26NVA8mcRWpAbMdZhJbPkimCpXsXf2c23g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=b6EpRWRA;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DFA3606A6AE;
	Mon, 14 Dec 2026 10:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DFA3606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=b6EpRWRA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245927;
	bh=QO6U7o6WvYxCKerht0G/0C417A2L28cBspjtf1dQQG4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=b6EpRWRAH6YGferHeO/kvVb75SpS0k1L9WFqTzlGvf7qZW6phvBEdbdxPbV5W8Dx7
	 4BlfS42bKR30fH6tbAB2CePtRbrNa/q3ty+mY9kHNjC84TSSjOfZdtmkYbNtETiSrI
	 2gyBSm5rGH0z02TvQ53Ph96MQgBt++9JQ6CpOiLt5QzqLjBCMQuF1KtavTj4B9LM01
	 FN4ODgM4FtfDfz4T7wef+If3ISjYzoxt4NmxFYVE9hq0unhuvC5zv8IEtJilFaU6nN
	 k5w5IxQofgsU963b3flDmjM7zxuC3iMyFBHtl2MJ9d5HDh29RGK3a5/Z0j69WeQmus
	 MOtAoS+h1+T7g==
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
Subject: [PATCH v8 09/15] dmaengine: arm-dma350: Use scoped channel locking
Date: Mon, 14 Dec 2026 18:56:26 +0800
Message-ID: <20261214105632.1938335-10-jelly.jia@cixtech.com>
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

Use scoped guards for the existing channel critical sections. Retain
their original boundaries and keep stop waits, IRQ synchronization and
descriptor cleanup outside the channel lock.

Separate this mechanical conversion from the IRQ serialization fix.

Link: https://lore.kernel.org/axMRXozTQlWY0Jbb@SMW015318/
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 63 ++++++++++++++++++----------------------
 1 file changed, 28 insertions(+), 35 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index a273c41053ff..271e014d0a19 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -3,6 +3,7 @@
 // Arm DMA-350 driver
 
 #include <linux/bitfield.h>
+#include <linux/cleanup.h>
 #include <linux/dma-mapping.h>
 #include <linux/dmaengine.h>
 #include <linux/io.h>
@@ -302,14 +303,13 @@ static struct dma_async_tx_descriptor *d350_prep_memset(struct dma_chan *chan,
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
@@ -317,14 +317,13 @@ static int d350_pause(struct dma_chan *chan)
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
@@ -350,10 +349,10 @@ static u32 d350_get_residue(struct d350_chan *dch)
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
 	vchan_get_all_descriptors(&dch->vc, &list);
 	list_splice_tail(&list, &dch->vc.desc_terminated);
 
-	spin_unlock_irqrestore(&dch->vc.lock, flags);
-
 	return 0;
 }
 
@@ -406,24 +403,26 @@ static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie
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
-	} else if ((vd = vchan_find_desc(&dch->vc, cookie))) {
-		residue = d350_desc_bytes(to_d350_desc(vd));
-	} else if (status == DMA_IN_PROGRESS) {
-		/* Somebody else terminated it? */
-		status = DMA_ERROR;
+	scoped_guard(spinlock_irqsave, &dch->vc.lock) {
+		if (cookie == dch->cookie) {
+			status = dch->status;
+			if (status == DMA_IN_PROGRESS || status == DMA_PAUSED)
+				dch->residue = d350_get_residue(dch);
+			residue = dch->residue;
+		} else {
+			vd = vchan_find_desc(&dch->vc, cookie);
+			if (vd) {
+				residue = d350_desc_bytes(to_d350_desc(vd));
+			} else if (status == DMA_IN_PROGRESS) {
+				/* Somebody else terminated it? */
+				status = DMA_ERROR;
+			}
+		}
 	}
-	spin_unlock_irqrestore(&dch->vc.lock, flags);
 
 	dma_set_residue(state, residue);
 	return status;
@@ -490,12 +489,11 @@ static void d350_start_next(struct d350_chan *dch)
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
@@ -509,14 +507,12 @@ static irqreturn_t d350_irq(int irq, void *data)
 	u32 errinfo = 0;
 
 	/* Keep the sampled status paired with the active descriptor. */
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
@@ -526,10 +522,8 @@ static irqreturn_t d350_irq(int irq, void *data)
 		       dch->base + CH_STATUS);
 
 	desc = dch->desc;
-	if (!desc) {
-		spin_unlock(&dch->vc.lock);
+	if (!desc)
 		return IRQ_HANDLED;
-	}
 
 	vd = &desc->vd;
 	if (irq_status & CH_STAT_INTR_ERR) {
@@ -554,8 +548,6 @@ static irqreturn_t d350_irq(int irq, void *data)
 		d350_start_next(dch);
 	}
 
-	spin_unlock(&dch->vc.lock);
-
 	return IRQ_HANDLED;
 }
 
@@ -564,6 +556,7 @@ static int d350_alloc_chan_resources(struct dma_chan *chan)
 	struct d350_chan *dch = to_d350_chan(chan);
 	int ret = request_irq(dch->irq, d350_irq, IRQF_SHARED,
 			      vchan_chan_name(&dch->vc), dch);
+
 	if (!ret)
 		writel_relaxed(CH_INTREN_DONE | CH_INTREN_ERR, dch->base + CH_INTREN);
 
-- 
2.54.0

