Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375360;
	b=lZ1Ytlpgqdkj4k/oSt8HkxInm5IZJu8Zl7sT6rpa9m9YryQ6FwaPHnwP6f/rIx/ySvva
	 tvwamdX1VyR+JNFgZz1kvyhHTOuY6yBf8FUPrR/nc3lgMKkSK3z8XONaz+A7Pn1LcEwUm
	 z/8797DWzk1OqbalfQ1eJff/uqxUaRDHWXpHAUmRmU6eRfy6cnza3XD/b7uSgR58Ub/Xs
	 oo1kDKGOb9NQo4pG8NJtfxxwhmfoHITAS8VvM7Sp3ikSmyGlAxuoyLZ3AgDuw0DcLI9vo
	 t2bKS8Vtd3f+rnN08zGazS/AaK2ONbnNpMAp0WsysDSTILJHla6oWA0UZJigHkg0sig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=7SQDdsEXyN3rCKPiRZRaxzdX8DpdUEg+x/JNBLZAqDs=;
	b=Sz/nCpn56wBKF6aSGrI03zNhBVcSUR6oQo473FNlcKfXViAad+mLxEj1lIC897PfLoMl
	 apxwDTvYmKB3fzxbhwOJNhJPLEur9ngYuKUUcxV9Wc81kTb311o38Uf3/SB5mMs+iWxK7
	 yFigEXhRC2yXrejk0NajZdj5BuIMlQw1/A3vKKEExDXn4H6Y4GJqYhf1G3DSGtIRbwjKN
	 trTLqrjuuAFvwIHGwss1hgoXVOrfUlLJLa4AdixnOqmJKMK7NQ6/03dYkqDYzRoJDUFKW
	 gHCb1vNqMuoEQ53bonWpktLbwd7u3xey2HNCFkWDmCVk6gJdnNUdbM48KVEewW7eKcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WKi0CztA;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C9560A2602
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 22:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1C9560A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WKi0CztA
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-57e47de950fso844148b6e.0
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 14:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375359; x=1797980159; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7SQDdsEXyN3rCKPiRZRaxzdX8DpdUEg+x/JNBLZAqDs=;
        b=WKi0CztA64SO2nWPgjzbYnUTiI1kigYj3JJdUADThekigM9RBWnFn+v7GhNdQQ3D8V
         Sg1IOscckSLRAbHM+u814YEOJw5SOG1RMzWD/YNzIMgm9IiuPdd7FaRymHtRoQPm0UX6
         7Z+OH396nfrDNM6Et40dRV2BSQdeTinjTK+SRctrEhO+rDLCxzS0/6ISpu735Jg0pjHq
         ++TzRipUhVnnbSw1KUO+LtUAu8Lr0jeKVQk7gtdmSM1yPeH9QPEgcgR7c0sD2gFRYJ9K
         rpQwM+xGC5nyKs+lL+XkGB6p+2bOqT/NSRJws42yyhb9Or+hg7UoYvdlZN6xk4rjfYpr
         GoFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375359; x=1797980159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7SQDdsEXyN3rCKPiRZRaxzdX8DpdUEg+x/JNBLZAqDs=;
        b=unzmDstjNoZzkCVTK0wXrvco1nT4NUJVDRgSJNByDPMyJOPWzfIx2l8ZQDXt0Q4WYV
         io3C73Dcx0FMneBstJqxL+JAYy9NrKyx9Lm/h00NJB1sNsw6Z4SIbM279pTAGrTzlQqj
         OE5aSIg8UCtrJDmYgH4pEV258Bt1mRv6Sc0dBiZBUcHC1ix6HS9yeQupKlC+2heJK+wL
         1Zr3ZMZRrR6oVv+tK0+0zX1C839997eWbfyGaBRs+D67Fds+uzfQXBo+P9a3+8+2es4A
         GRIyH3f+uUeKEDYw4jWl2Q4abPiycRg5642RoeinR4FKcP+/nWpOSYBPUZajuDk6AqJS
         40Rg==
X-Gm-Message-State: AB4q+uG0U9pXR1kNRkUwLguU8xbqrIebeGdusO/IIj59QtNZVuvyQ/Xb
	mLcnk5jNWUnZSedeqI03lzIwWAFjNkaf69jtVDGMfWS0+EVWv2c6NvhZ
X-Gm-Gg: AZFdTZe0vB+YBhqsmNOSBSoAQFu4ap7OMmMLFvbUfqeXgfz5EmkrTm/lW/epXhb8yTS
	JCvxjGHQBsBn5OjOd45lUJKoQH6oOJGuR5e5wsiwtnALi7uQyR5tyqkwMqfR1WEE1KLsCMx0gQt
	OkIT1s3NIGkw4WYOgHFXRyHYT5Fh0Of4l9AOFfqpry7Ne/WCe7TW93lTog7lHUvvN5o4D+/MxwA
	SgVwoAeGcur4gPija0jSssofKreT+JaKtK2hKLIb7lvY7t1niflvfSlAtAGeBXMJ+2Q9Jc92cvv
	B4OEa6NyvRRKaG/R6aGeMmesPjZm7AkFvbU50ljAHnWrQb3DDtqmolAZYF0TBm24kQ+YvpJ3L9P
	FthFRGhUg29n2cvVGyp7A5lnXglAZntO+wsmKD91eBUaYC3Cq23BIvS8EsdtafmPuTR7gqfIF5z
	WWyEbLGTY5RFJgj54Tn9f6xvCy1H4NCmTB4A5TJtPvqZufPudT3aOlma6WH5oNSsv+uqXy6hCGN
	3vP5bsbqPmk9O91DFuenuuvYFXMlnimZaxmhntGqX1t1C1mpFvywTK55z9jiRmn6tP6ww2I8034
	5U53uGeS0ja0UJzUuZvNPBPJBaEWsccpUo7xwcPMouUSo/ZHkNq/WW2sPRWrWMkH+M/4o/O7KMi
	uYGpg2YRZpuCg6H10doCCeru71nxzb70m2KO9Q/5n42B2d/SXX6xRfel7O6wQNwPVMyRBLTFQwg
	tZfAYlbE5olIcwJ0Hb3nPZcujUKzOFbqB6pk8rYZepvA8W03B3UVja9P9Ny2bnNPr2+CQcwV3se
	Rbp
X-Received: by 2002:a05:6808:4f07:b0:572:8a:59e8 with SMTP id 5614622812f47-582426894c5mr266841b6e.55.1797375358352;
        Tue, 15 Dec 2026 14:55:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:46 -0700
Subject: [PATCH v4 7/8] dmaengine: sun4i: retire interrupt state before
 channel reuse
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
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-7-e71a5e5a8994@gmail.com>
References: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
In-Reply-To: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When an IRQ handler samples pending status just before a physical
channel is terminated and reassigned, it can attribute the old event
to the new owner and complete the new transfer prematurely. Releasing
a completed channel before masking and clearing its interrupt state can
also let old cleanup disable interrupts for its replacement.

Recheck each pending bit under the owning virtual channel's lock.
Acknowledge half-transfer and cyclic end events under that lock.
Clear the cyclic end bit before programming the next transfer so a
late acknowledgment cannot clear its completion. These per-event
register reads and writes can delay audio DMA restart, especially
when several channels interrupt together. A cyclic-only pass no
longer needs to read and rewrite the interrupt enable register.

For non-cyclic completions, keep the physical channels reserved until
the end of the interrupt pass. Mask their half- and end-transfer
interrupts and clear their pending bits in one batch under the device
lock. Flush the write before releasing any channel for reuse. On
termination, stop the DMA and retire the channel the same way.

Claim and arm a physical channel only when a virtual channel has work
to start. Clear any masked status from its previous owner before
enabling interrupts for the new transfer. The enable-register read
also flushes the pending-bit clear. This avoids repeatedly claiming
and releasing idle channels during IRQ redispatch.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 151 +++++++++++++++++++-----------------------------
 1 file changed, 60 insertions(+), 91 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 8363ecd04ba8..0f3fe170749c 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -99,6 +99,8 @@
 /* General register offsets */
 #define SUN4I_DMA_IRQ_ENABLE_REG		0x0
 #define SUN4I_DMA_IRQ_PENDING_STATUS_REG	0x4
+#define SUN4I_DMA_IRQ_HALF(n)			BIT(2 * (n))
+#define SUN4I_DMA_IRQ_END(n)			BIT(2 * (n) + 1)
 
 /* Normal DMA register offsets */
 #define SUN4I_NDMA_CHANNEL_REG_BASE(n)		(0x100 + (n) * 0x20)
@@ -310,7 +312,8 @@ static void sun4i_dma_free_chan_resources(struct dma_chan *chan)
 }
 
 static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
-						  struct sun4i_dma_vchan *vchan)
+						  struct sun4i_dma_vchan *vchan,
+						  bool half)
 {
 	struct sun4i_dma_pchan *pchan = NULL, *pchans = priv->pchans;
 	unsigned long flags;
@@ -330,9 +333,19 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 
 	spin_lock_irqsave(&priv->lock, flags);
 	for_each_clear_bit_from(i, priv->pchans_used, max) {
+		u32 mask = SUN4I_DMA_IRQ_HALF(i) | SUN4I_DMA_IRQ_END(i);
+		u32 irqs;
+
 		pchan = &pchans[i];
 		WRITE_ONCE(pchan->vchan, vchan);
 		set_bit(i, priv->pchans_used);
+
+		/* The enable read also flushes the pending status write. */
+		writel_relaxed(mask, priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
+		irqs = readl(priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
+		irqs &= ~mask;
+		irqs |= half ? mask : SUN4I_DMA_IRQ_END(i);
+		writel_relaxed(irqs, priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
 		break;
 	}
 	spin_unlock_irqrestore(&priv->lock, flags);
@@ -340,16 +353,26 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 	return pchan;
 }
 
-static void release_pchan(struct sun4i_dma_dev *priv,
-			  struct sun4i_dma_pchan *pchan)
+static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
 {
+	/* Each end bit is immediately above its half-transfer bit. */
+	u32 mask = end_irqs | (end_irqs >> 1);
 	unsigned long flags;
-	int nr = pchan - priv->pchans;
+	u32 irqs;
+	int bit;
 
 	spin_lock_irqsave(&priv->lock, flags);
 
-	WRITE_ONCE(pchan->vchan, NULL);
-	clear_bit(nr, priv->pchans_used);
+	irqs = readl_relaxed(priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
+	writel_relaxed(irqs & ~mask, priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
+	writel_relaxed(mask, priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
+	/* Flush the whole batch before making any channel available. */
+	readl(priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
+
+	for_each_set_bit(bit, &end_irqs, 32) {
+		WRITE_ONCE(priv->pchans[bit >> 1].vchan, NULL);
+		clear_bit(bit >> 1, priv->pchans_used);
+	}
 
 	spin_unlock_irqrestore(&priv->lock, flags);
 }
@@ -375,33 +398,6 @@ static void configure_pchan(struct sun4i_dma_pchan *pchan,
 	}
 }
 
-static void set_pchan_interrupt(struct sun4i_dma_dev *priv,
-				struct sun4i_dma_pchan *pchan,
-				int half, int end)
-{
-	u32 reg;
-	int pchan_number = pchan - priv->pchans;
-	unsigned long flags;
-
-	spin_lock_irqsave(&priv->lock, flags);
-
-	reg = readl_relaxed(priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
-
-	if (half)
-		reg |= BIT(pchan_number * 2);
-	else
-		reg &= ~BIT(pchan_number * 2);
-
-	if (end)
-		reg |= BIT(pchan_number * 2 + 1);
-	else
-		reg &= ~BIT(pchan_number * 2 + 1);
-
-	writel_relaxed(reg, priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
-
-	spin_unlock_irqrestore(&priv->lock, flags);
-}
-
 /*
  * Execute pending operations on a vchan
  *
@@ -418,15 +414,9 @@ static int __execute_vchan_pending(struct sun4i_dma_dev *priv,
 	struct sun4i_dma_contract *contract = NULL;
 	struct sun4i_dma_pchan *pchan;
 	struct virt_dma_desc *vd;
-	int ret;
 
 	lockdep_assert_held(&vchan->vc.lock);
 
-	/* We need a pchan to do anything, so secure one if available */
-	pchan = find_and_use_pchan(priv, vchan);
-	if (!pchan)
-		return -EBUSY;
-
 	/*
 	 * Channel endpoints must not be repeated, so if this vchan
 	 * has already submitted some work, we can't do anything else
@@ -434,8 +424,7 @@ static int __execute_vchan_pending(struct sun4i_dma_dev *priv,
 	if (vchan->processing) {
 		dev_dbg(vchan_chan_dev(&vchan->vc),
 			"processing something to this endpoint already\n");
-		ret = -EBUSY;
-		goto release_pchan;
+		return -EBUSY;
 	}
 
 	do {
@@ -444,8 +433,7 @@ static int __execute_vchan_pending(struct sun4i_dma_dev *priv,
 		if (!vd) {
 			dev_dbg(vchan_chan_dev(&vchan->vc),
 				"No pending contract found");
-			ret = 0;
-			goto release_pchan;
+			return 0;
 		}
 
 		contract = to_sun4i_dma_contract(vd);
@@ -458,24 +446,20 @@ static int __execute_vchan_pending(struct sun4i_dma_dev *priv,
 		}
 	} while (list_empty(&contract->demands));
 
+	/* Only claim and arm a channel once there is work to start. */
+	pchan = find_and_use_pchan(priv, vchan, contract->use_half_int);
+	if (!pchan)
+		return -EBUSY;
+
 	/* Now find out what we need to do */
 	promise = list_first_entry(&contract->demands,
 				   struct sun4i_dma_promise, list);
 	vchan->processing = promise;
-
-	/* ... and make it reality */
-	if (promise) {
-		vchan->contract = contract;
-		vchan->pchan = pchan;
-		set_pchan_interrupt(priv, pchan, contract->use_half_int, 1);
-		configure_pchan(pchan, promise);
-	}
+	vchan->contract = contract;
+	vchan->pchan = pchan;
+	configure_pchan(pchan, promise);
 
 	return 0;
-
-release_pchan:
-	release_pchan(priv, pchan);
-	return ret;
 }
 
 static int sanitize_config(struct dma_slave_config *sconfig,
@@ -999,8 +983,7 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 			writel(0, pchan->base + SUN4I_DDMA_CFG_REG);
 		else
 			writel(0, pchan->base + SUN4I_NDMA_CFG_REG);
-		set_pchan_interrupt(priv, pchan, 0, 0);
-		release_pchan(priv, pchan);
+		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans));
 	}
 
 	/* Clear these so the vchan is usable again */
@@ -1130,37 +1113,38 @@ static void sun4i_dma_issue_pending(struct dma_chan *chan)
 static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 {
 	struct sun4i_dma_dev *priv = dev_id;
+	void __iomem *pending = priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG;
 	struct sun4i_dma_pchan *pchans = priv->pchans, *pchan;
 	struct sun4i_dma_vchan *vchan;
 	struct sun4i_dma_contract *contract;
 	struct sun4i_dma_promise *promise;
-	unsigned long pendirq, irqs, disableirqs;
-	int bit, i, free_room, allow_mitigation = 1;
+	unsigned long pendirq, end_irqs;
+	int bit, i, allow_mitigation = 1;
 
-	pendirq = readl_relaxed(priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
+	pendirq = readl_relaxed(pending);
 
 handle_pending:
+	end_irqs = 0;
 
-	disableirqs = 0;
-	free_room = 0;
-
-	for_each_set_bit(bit, &pendirq, 32) {
+	for_each_set_bit(bit, &pendirq, 2 * priv->cfg->dma_nr_max_channels) {
 		pchan = &pchans[bit >> 1];
 		vchan = READ_ONCE(pchan->vchan);
 		if (!vchan) /* a terminated channel may still interrupt */
 			continue;
 
 		spin_lock(&vchan->vc.lock);
-		if (vchan->pchan != pchan || !vchan->processing) {
+		/* The channel may have been reused since pendirq was sampled. */
+		if (vchan->pchan != pchan || !vchan->processing ||
+		    !(readl_relaxed(pending) & BIT(bit))) {
 			spin_unlock(&vchan->vc.lock);
 			continue;
 		}
 		contract = vchan->contract;
+		/* Non-cyclic ends are acknowledged during channel retirement. */
+		if (!(bit & 1) || contract->is_cyclic)
+			writel_relaxed(BIT(bit), pending);
 
-		/*
-		 * Disable the IRQ and free the pchan if it's an end
-		 * interrupt (odd bit)
-		 */
+		/* End interrupts occupy the odd bits. */
 		if (bit & 1) {
 			/*
 			 * Move the promise into the completed list now that
@@ -1191,35 +1175,21 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 				vchan->processing = NULL;
 				vchan->pchan = NULL;
 
-				free_room = 1;
-				disableirqs |= BIT(bit);
-				release_pchan(priv, pchan);
+				/* Keep the pchan reserved until the batch is retired. */
+				end_irqs |= BIT(bit);
 			}
 		} else {
-			/* Half done interrupt */
+			/* Non-cyclic transfers leave half interrupts disabled. */
 			if (contract->is_cyclic)
 				vchan_cyclic_callback(&contract->vd);
-			else
-				disableirqs |= BIT(bit);
 		}
 		spin_unlock(&vchan->vc.lock);
 	}
 
-	/* Disable the IRQs for events we handled */
-	spin_lock(&priv->lock);
-	irqs = readl_relaxed(priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
-	writel_relaxed(irqs & ~disableirqs,
-		       priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
-	spin_unlock(&priv->lock);
-
-	/* Writing 1 to the pending field will clear the pending interrupt */
-	writel_relaxed(pendirq, priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
+	/* Retire completed channels together before dispatching more work. */
+	if (end_irqs) {
+		release_pchans(priv, end_irqs);
 
-	/*
-	 * If a pchan was freed, we may be able to schedule something else,
-	 * so have a look around
-	 */
-	if (free_room) {
 		for (i = 0; i < SUN4I_DMA_NR_MAX_VCHANS; i++) {
 			vchan = &priv->vchans[i];
 			spin_lock(&vchan->vc.lock);
@@ -1233,8 +1203,7 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 	 * to avoid a too long a loop
 	 */
 	if (allow_mitigation) {
-		pendirq = readl_relaxed(priv->base +
-					SUN4I_DMA_IRQ_PENDING_STATUS_REG);
+		pendirq = readl_relaxed(pending);
 		if (pendirq) {
 			allow_mitigation = 0;
 			goto handle_pending;

-- 
2.53.0

