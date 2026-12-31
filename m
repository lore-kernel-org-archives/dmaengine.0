Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733568;
	b=nuex+sDjgF9ncxRfCrK+UunQkfbQQ7FU6tcGKA1q/NLwHGQUFdFbowjBH3nj3yqFvhEr
	 bkM+R6VmJBOLRMHhppdrZK3SVUufxBsKfCj6kRST42aK2EEGHq+P7wYM8k3CqMNhbySeB
	 LqtBqFrH0IUOeip4es1G1lLn6mG5QBv7FHkGpafPwDWoi3BHmbl66GZ3UAbxQmZjQWrCP
	 ItbU8aKzxLQ0iMdmrRBxWRk7F2APsE0FaLYEz9is95DE2yUCdHLfZiDKPEKlyDEMjQann
	 6vu0o3Y6MSlTtn1gbpEeDysYpGTlcY0TcE2xz98munGkm4oVCTXSQI8+4OLwvPEUtdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=mEODtMrSDCKYaSDgwbIVWw3nkjlqpTpyuHC5cmvFV1s=;
	b=unKouNtBnzEGjAGvm91jTxlamZmlZA0s7kmeHLN8QwO158j7GcAM/DCXSM/xkrNf6KKv
	 6fybLtM1IO0jTEdbVI/3qRICgKeZmLdyymwsyjc/8PfdgwK6wA6cLpB96ZniK8SbKT7kW
	 WkUM1b4d7pYDLEEADpcGqnNL8LvB1ARCYiSnp6PkLA8nbEYaw73WOcEV9magfIO4QefBv
	 gSAJPKrCbfoETfYjQdmlFoKUkxu12n7MXJHg7mLJfdGPxqOTKqcGVym5YXrm+Uy+9mDIK
	 IEXd6YscznIsisqBcjLZrGuUHa4wTbHPYh+u0OfP8F1pICEqGUqPY0aWM/j8qxU02jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hg4qSGG4;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04396606A6A6
	for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 16:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04396606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hg4qSGG4
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86652a70a63so5395089a34.1
        for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 08:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733567; x=1799338367; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mEODtMrSDCKYaSDgwbIVWw3nkjlqpTpyuHC5cmvFV1s=;
        b=Hg4qSGG4iKepKzCzYO7F/EGASjBVQMWNA6laMo/fzsG0hC2kT73XUnXODCTy4fyPVw
         u7DVw3eZljN0is3Yyd0aUxqrqSRexNR3Te/tUlqWkC9aQMgm/G+AXgVSRyzWoiUxUkvL
         gOcNNFUbSxL0tGc21kTxJdy6c3jRncvAcGvy5ffKx8J1MYwoGhdZwvxVBufJkXmrg7vJ
         o/rnZVSTgxmNiQ/SHbMVIXVjlNq/9rBIjD9W8tBJeqFXkyPGwzk01yiKWwWXhyNJYr/V
         Td5k5tyXE7EjekgIFb6ulSFPiOjJDnD59+fWLr5ppYm9z74M6PGeYBCWsYtzzDQGGe14
         Lkiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733567; x=1799338367;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mEODtMrSDCKYaSDgwbIVWw3nkjlqpTpyuHC5cmvFV1s=;
        b=rbULtoK2M3NSuRv7+aMXD1gIh+eNt215YdjD0D+Q3E+Wz/DABmJAUzonJUY+87vQye
         UZBCcUw5sd1e0bas2kOKHrVHPw/xPlcVuFhgbGQuXyOljd2vlOOgppF8nnPrUtXFQgDd
         +ceUD2d0pDxFPg+qT21dwKqEpCNd9U8QK7r5VhXmYYDdAFkuj4K8F00T/3DQnPr+1Ox4
         Ywe8gXjB59LU3x7ixZbT+mrPu/Zx72dg8OZ4+6ewznahixFtX8FZc8uGaSivvbiBZyDw
         r8u9JhqpJYkyX5rqGImpa2fFvYveLTSf9+1S4nMYbWe2VgK20IxwARrKvsFFhEVUXKdD
         mniA==
X-Gm-Message-State: AB4q+uGNa/+L9KyuYR9QJczL6M9z3p9EX9MnbnRedgvPC1sP+AtB4LeP
	y6kNt/tyq03ZhJ5eyaIjKuwmOKNHI2H/z/blro1IB9dHPgI+7mImKrAxA1+r8Q==
X-Gm-Gg: AZFdTZfF0slg0pc7I5sUmudyqudRqZ1Me9d1aCap8ycQ9LrKo7oD9VactzhonF6kMwB
	PB/wJ7KdZHb8by654NuS4ZLKw/Mx2/H5noqiyqOjOyhvd5jM2sbSPPB23uQXXfEmZCAiBhzmszc
	nS9ySwx9a0TA5XNvoVhNd3vpOcygDNk/+/h+in4Qq7NH5nGVDZXodApk9xBbbrRjUzGAfUrDS/h
	8RfpLuzZylF+WtjBmpTAfL5jGOBnD4EcqRe2n8xpTT/EaSxqxmSh6r/+ZXr2Gt6MevshlG26QdQ
	NlkvNPh7QqdnkDTZCMYNTqR+E5JZSvA6qudPqSBcynDC6+cxGg/CPRBDmDtPj7cTIc0Mkae7KV/
	D71sJqW+QHWLCBHX3xo5C43cwRnjOHfP0cbD3YqprFsYAa5AN9WxcKXWHTJFbGg9ZtcZfTPikNb
	CKfJYKeZ8MxvXGUryb1RP5WsZY2Ilsqlp0y5F2GOFK68c4TQmmj8bXY2bG5JZoKFU0+ogmG5EHe
	w48fFHOHT+JN0gkOg/YKaq5A4sccIrEBfGZ41iSE8p+ZNSnt0LFn0j6S4jo7nC8evzHqYCp87DT
	aeYWaQqrLhbgvwSYt5A9RsGGvaod8cA1OzfhFNObD0Yupx7/bFBdNNtsxYtZktJnowAoVZYIQsF
	332LhP9d83AP8oYnlo8M+tgReupUFI183PVbZ8c1sx1ZfPJX7fIcAlcY2JamOx+lXsc4Ko1StRw
	1NA2FynYNxe7xv3mQ7Nas106wuDZSJXiyPAVawKFrL011U24BoPfBReilRS1PTYCiS/vG9MgIgQ
	nr/
X-Received: by 2002:a05:6830:680b:b0:868:8849:320d with SMTP id 46e09a7af769-868884935edmr4012630a34.27.1798733566866;
        Thu, 31 Dec 2026 08:12:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:37 -0700
Subject: [PATCH v7 8/8] dmaengine: sun4i: limit IRQ redispatch to channels
 needing service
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
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-8-3f2a538ef0fa@gmail.com>
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
In-Reply-To: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When a transfer is terminated while another virtual channel waits
for its physical channel, the waiter can remain stalled: termination
releases the slot but no completion interrupt follows to dispatch it.
Dispatch waiters after dropping the terminating channel lock. Exclude
the terminated owner, whose queued work has been discarded.

After a non-cyclic transfer ends, the interrupt handler takes all 78
virtual channel locks to find work. With one completion and no other
work this costs 79 virtual channel lock acquisitions, including the
one to handle the interrupt itself.

Record failed physical channel claims under the device lock, with a
separate bitmap for each pool. While retiring channels, snapshot their
completed owners and the waiters in the released pools under that same
lock. Visit the combined candidates in the original ascending index
order so a higher-index owner with more work cannot repeatedly reclaim
the slot ahead of an existing lower-index waiter. Still service completed
owners when their pool is full, to finish their cookies or queue their
next segments. A completion without waiters takes two virtual channel
locks and no additional device lock to check empty waiter pools.

Use the same dispatcher after IRQ retirement and termination. Select a
waiter under the device lock only while its pool has a free physical
channel. Leave unvisited waiters registered and visit each candidate at
most once per pass. Drop the device lock before taking the candidate's
virtual channel lock. A competing allocator can consume the slot; a
failed claim registers the waiter again, while a successful claim
removes its waiting bit.

Clear waiting bits on cancellation and resource release. Recheck live
membership before selecting a snapshot entry and its pool after taking
the channel lock, since a canceled waiter can have been reassigned.
Protect OF endpoint and pool assignment with that same lock. Skip shared
waiter cleanup when no issued descriptor remains, so termination after
a completed transfer does not take the device lock.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 136 +++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 122 insertions(+), 14 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 1e70b19cbbee..8e6d04934bcb 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -230,11 +230,18 @@ struct sun4i_dma_dev {
 	void __iomem			*base;
 	struct clk			*clk;
 	int				irq;
+	/* Failed claims, separated by physical channel pool; protected by lock. */
+	DECLARE_BITMAP(waiting[2], SUN4I_DMA_NR_MAX_VCHANS);
 	spinlock_t			lock;
 	const struct sun4i_dma_config *cfg;
 	struct reset_control *rst;
 };
 
+struct sun4i_dma_released {
+	DECLARE_BITMAP(completed, SUN4I_DMA_NR_MAX_VCHANS);
+	DECLARE_BITMAP(waiting[2], SUN4I_DMA_NR_MAX_VCHANS);
+};
+
 static struct sun4i_dma_dev *to_sun4i_dma_dev(struct dma_device *dev)
 {
 	return container_of(dev, struct sun4i_dma_dev, slave);
@@ -304,10 +311,32 @@ static void sun4i_dma_synchronize(struct dma_chan *chan)
 	vchan_synchronize(&vchan->vc);
 }
 
+static void sun4i_dma_clear_waiter(struct sun4i_dma_dev *priv,
+				   struct sun4i_dma_vchan *vchan)
+{
+	unsigned long flags;
+	int i = vchan - priv->vchans;
+
+	lockdep_assert_held(&vchan->vc.lock);
+	/* Only issued work can be waiting for a physical channel. */
+	if (!vchan_next_desc(&vchan->vc))
+		return;
+
+	spin_lock_irqsave(&priv->lock, flags);
+	__clear_bit(i, priv->waiting[0]);
+	__clear_bit(i, priv->waiting[1]);
+	spin_unlock_irqrestore(&priv->lock, flags);
+}
+
 static void sun4i_dma_free_chan_resources(struct dma_chan *chan)
 {
+	struct sun4i_dma_dev *priv = to_sun4i_dma_dev(chan->device);
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
+	unsigned long flags;
 
+	spin_lock_irqsave(&vchan->vc.lock, flags);
+	sun4i_dma_clear_waiter(priv, vchan);
+	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 	vchan_free_chan_resources(&vchan->vc);
 }
 
@@ -339,6 +368,8 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 		pchan = &pchans[i];
 		WRITE_ONCE(pchan->vchan, vchan);
 		set_bit(i, priv->pchans_used);
+		__clear_bit(vchan - priv->vchans,
+			    priv->waiting[!!vchan->is_dedicated]);
 
 		/* The enable read also flushes the pending status write. */
 		writel_relaxed(mask, priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
@@ -348,18 +379,22 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 		writel_relaxed(irqs, priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
 		break;
 	}
+	if (!pchan)
+		__set_bit(vchan - priv->vchans,
+			  priv->waiting[!!vchan->is_dedicated]);
 	spin_unlock_irqrestore(&priv->lock, flags);
 
 	return pchan;
 }
 
-static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
+static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs,
+			   struct sun4i_dma_released *released)
 {
 	/* Each end bit is immediately above its half-transfer bit. */
 	u32 mask = end_irqs | (end_irqs >> 1);
-	unsigned long flags;
+	unsigned long flags, pools = 0;
 	u32 irqs;
-	int bit;
+	int bit, pool;
 
 	spin_lock_irqsave(&priv->lock, flags);
 
@@ -369,11 +404,25 @@ static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
 	/* Flush the whole batch before making any channel available. */
 	readl(priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
 
+	bitmap_zero(released->completed, SUN4I_DMA_NR_MAX_VCHANS);
+	bitmap_zero(released->waiting[0], SUN4I_DMA_NR_MAX_VCHANS);
+	bitmap_zero(released->waiting[1], SUN4I_DMA_NR_MAX_VCHANS);
+
 	for_each_set_bit(bit, &end_irqs, 32) {
-		WRITE_ONCE(priv->pchans[bit >> 1].vchan, NULL);
+		struct sun4i_dma_pchan *pchan = &priv->pchans[bit >> 1];
+
+		/* Finish the owner's cookie or start its next segment. */
+		__set_bit(pchan->vchan - priv->vchans, released->completed);
+		pools |= BIT(!!pchan->is_dedicated);
+		WRITE_ONCE(pchan->vchan, NULL);
 		clear_bit(bit >> 1, priv->pchans_used);
 	}
 
+	/* Snapshot only pools with newly available capacity; keep waiters live. */
+	for_each_set_bit(pool, &pools, 2)
+		bitmap_copy(released->waiting[pool], priv->waiting[pool],
+			    SUN4I_DMA_NR_MAX_VCHANS);
+
 	spin_unlock_irqrestore(&priv->lock, flags);
 }
 
@@ -462,6 +511,55 @@ static int __execute_vchan_pending(struct sun4i_dma_dev *priv,
 	return 0;
 }
 
+static void sun4i_dma_dispatch(struct sun4i_dma_dev *priv,
+			       struct sun4i_dma_released *released)
+{
+	struct sun4i_dma_vchan *vchan;
+	DECLARE_BITMAP(candidates, SUN4I_DMA_NR_MAX_VCHANS);
+	unsigned long flags;
+	unsigned int full = 0;
+	int i;
+
+	bitmap_or(candidates, released->waiting[0], released->waiting[1],
+		  SUN4I_DMA_NR_MAX_VCHANS);
+	bitmap_or(candidates, candidates, released->completed,
+		  SUN4I_DMA_NR_MAX_VCHANS);
+
+	/* Preserve index ordering between waiting and completed channels. */
+	for_each_set_bit(i, candidates, SUN4I_DMA_NR_MAX_VCHANS) {
+		bool completed = test_bit(i, released->completed);
+		int pool = test_bit(i, released->waiting[1]);
+
+		/* Completed cookies must be retired even when their pool is full. */
+		if (!completed) {
+			int first = pool ? priv->cfg->ndma_nr_max_channels : 0;
+			int max = pool ? priv->cfg->dma_nr_max_channels :
+					 priv->cfg->ndma_nr_max_channels;
+
+			if (full & BIT(pool))
+				continue;
+			spin_lock_irqsave(&priv->lock, flags);
+			if (!test_bit(i, priv->waiting[pool])) {
+				spin_unlock_irqrestore(&priv->lock, flags);
+				continue;
+			}
+			if (find_next_zero_bit(priv->pchans_used, max, first) == max) {
+				full |= BIT(pool);
+				spin_unlock_irqrestore(&priv->lock, flags);
+				continue;
+			}
+			__clear_bit(i, priv->waiting[pool]);
+			spin_unlock_irqrestore(&priv->lock, flags);
+		}
+		vchan = &priv->vchans[i];
+		spin_lock_irqsave(&vchan->vc.lock, flags);
+		/* A cancelled waiter may have been reassigned to the other pool. */
+		if (completed || vchan->is_dedicated == pool)
+			__execute_vchan_pending(priv, vchan);
+		spin_unlock_irqrestore(&vchan->vc.lock, flags);
+	}
+}
+
 static int sanitize_config(struct dma_slave_config *sconfig,
 			   enum dma_transfer_direction direction)
 {
@@ -966,6 +1064,7 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
 	struct virt_dma_desc *retained = NULL;
 	struct sun4i_dma_pchan *pchan;
+	struct sun4i_dma_released released;
 	unsigned long flags;
 	LIST_HEAD(head);
 
@@ -983,7 +1082,15 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 			writel(0, pchan->base + SUN4I_DDMA_CFG_REG);
 		else
 			writel(0, pchan->base + SUN4I_NDMA_CFG_REG);
-		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans));
+		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans),
+			       &released);
+		/*
+		 * Termination discards this owner's work, but may free a slot
+		 * needed by another virtual channel in the same pool.
+		 */
+		__clear_bit(vchan - priv->vchans, released.completed);
+	} else {
+		sun4i_dma_clear_waiter(priv, vchan);
 	}
 
 	/* Clear these so the vchan is usable again */
@@ -999,6 +1106,8 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 	vchan_terminate_engine_owned_descriptors(&vchan->vc, &head);
 	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 	vchan_dma_desc_free_list(&vchan->vc, &head);
+	if (pchan)
+		sun4i_dma_dispatch(priv, &released);
 
 	return 0;
 }
@@ -1019,6 +1128,7 @@ static struct dma_chan *sun4i_dma_of_xlate(struct of_phandle_args *dma_spec,
 	struct sun4i_dma_dev *priv = ofdma->of_dma_data;
 	struct sun4i_dma_vchan *vchan;
 	struct dma_chan *chan;
+	unsigned long flags;
 	u8 is_dedicated = dma_spec->args[0];
 	u8 endpoint = dma_spec->args[1];
 
@@ -1035,10 +1145,12 @@ static struct dma_chan *sun4i_dma_of_xlate(struct of_phandle_args *dma_spec,
 	if (!chan)
 		return NULL;
 
-	/* Assign the endpoint to the vchan */
+	/* Serialize reassignment with a dispatcher holding an old snapshot. */
 	vchan = to_sun4i_dma_vchan(chan);
+	spin_lock_irqsave(&vchan->vc.lock, flags);
 	vchan->is_dedicated = is_dedicated;
 	vchan->endpoint = endpoint;
+	spin_unlock_irqrestore(&vchan->vc.lock, flags);
 
 	return chan;
 }
@@ -1124,7 +1236,7 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 	struct sun4i_dma_contract *contract;
 	struct sun4i_dma_promise *promise;
 	unsigned long pendirq, end_irqs;
-	int bit, i, allow_mitigation = 1;
+	int bit, allow_mitigation = 1;
 
 	/* Disabled status bits are cleared when their channel is next armed. */
 	pendirq = readl_relaxed(pending) & readl_relaxed(enable);
@@ -1194,14 +1306,10 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
 	/* Retire completed channels together before dispatching more work. */
 	if (end_irqs) {
-		release_pchans(priv, end_irqs);
+		struct sun4i_dma_released released;
 
-		for (i = 0; i < SUN4I_DMA_NR_MAX_VCHANS; i++) {
-			vchan = &priv->vchans[i];
-			spin_lock(&vchan->vc.lock);
-			__execute_vchan_pending(priv, vchan);
-			spin_unlock(&vchan->vc.lock);
-		}
+		release_pchans(priv, end_irqs, &released);
+		sun4i_dma_dispatch(priv, &released);
 	}
 
 	/*

-- 
2.53.0

