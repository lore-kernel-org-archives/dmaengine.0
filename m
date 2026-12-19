Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665008;
	b=3L2wf99n421nFy3hkuA3aCuQs76LLEqviCP0zYjnbo47pBiTyoDnkRis8G5uamAEVzHq
	 t9CQlaooKVz1jOy+VRwbNkuKjqV3PQeoQgfMc2H8buPlZYSYXga6OeEy+JeLZcrOrvcYq
	 rM09Kbzj6D2ZHtIjae+c0gRub6q30zZFam+xoJQbJmdcFH7ReH7w1wEimivCJhi2n6D4t
	 oyGN3/UY+jok/Jd393MWZYpCocL+q2s1AE5Z7/ENrsX7RnA5DAkC8NUBrorhpB/BvsYRk
	 Ob1oLj5QCxEUVY9hqj5PZWaDk3LdVNiiXUpzPbKD8c79KeuGuV90WhKGIAoHEb1+Dpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ceTyuMZXGkBh8nAYd4skph3N5BLR7aepWaebQCT4kQs=;
	b=KBpVArXch7WdS824fc9nOAx4mLqtKexnl6adGKyRIwtQMVCqri8TDN5ifnpW863JH4Y7
	 AgqZ4NCLysue4pJqkHZdxFdDxWHIpJlJ9IlKPIVRcX7u/VU5PLqIGFmC6y4fwkhvWSS+U
	 +obHmrOtcw+OkpCBAQembUeccqqesVe4qUp0h3RSM/dxVd5Z+mxdp0Sm/F/kFggny7OQ2
	 WZaxuSkboLMKx3oXcHiVQxdKeKnzIe2bXH8rpl7v/7TmVepKL7F2be7VIv4hKfXaXq24p
	 jCQX75xDnhoqy3IWKWBnWFdWET75YfBaQlcBbpap5L/YEfGO1cp0VeLHQyKqt4b6CrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChYUom9j;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F25606A692
	for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 07:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36F25606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChYUom9j
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-866259bd6eeso1756697a34.0
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 23:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665006; x=1798269806; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ceTyuMZXGkBh8nAYd4skph3N5BLR7aepWaebQCT4kQs=;
        b=ChYUom9jfMNQsR3JAGir1MyfC3JDweGOnl7BC41UDq9ov38BX91Mh2Z6pjPxFQiN/z
         zcsjAc1unVoKyTyrKjLM+6D0KnxmiSuau+RpFqdUXTXmXzwb+bgHHfHwzoOnE7SUuxpR
         EgTdVhulc/Cd7S8kIitPugj0hd7ZDFpRHCV++e4D92+RhSsCPb6ECj/+FqcgCzmRJIeG
         ahhdJsWDOST0vrGxAQaeV3dSefIfx1sY5JPZJQJkb+TtKD/7axFwin5newNc/qYHk9DN
         ZqDzSvUeA70/zRFdwSTAF98jLRDQ6gC+TuFctRrjcRpY5clsvJ35P3pX2qxYvLHIz4JO
         DYRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665006; x=1798269806;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ceTyuMZXGkBh8nAYd4skph3N5BLR7aepWaebQCT4kQs=;
        b=uRyqKbHMnHY/1XgXL0OwS+LR5Hv2aQfDY70xIH6Ik76dNZq7/XbHH5D8MxVR5kTudY
         D3F7aOJbL0/zbwP01hE/peOCizEXtgdUAgOoYRgZsxN20IDfRF9ASnTaQOGbsneAsXPC
         dDlkWBBxozFoj2oIakid998nNB5tNLc3IRRZn7gzvZzVXqjcH7Yfa1lNA3b2A3u4srDy
         gHZVyFv7Xu2GS6P/MJomR5gGmDk/Obfw9EASgweAUx32gjN9dXCdHs43t+Ha0RtWBQF7
         7gpTXg9Ntg1gq17okRok4ofJuBhPc26pOvE7Z8l7dMbdmhlAgcqldMJd3qQl1WbnufYV
         XBxQ==
X-Gm-Message-State: AB4q+uGcwImTBudXc4Dvpyg7NMFLplSZJq8U6mxR0un+hnir2XKK9FFw
	PmDM689+EwxMvqjvS+2LZdDDPRYzGgbqryyKSCu9NmljUdzHjHH/3vUf
X-Gm-Gg: AZFdTZcgRzt/NMFP8PFxJPQyZCoetOXY6mdqZBJLZhTeU51rII2O2N7U+F2HweV3Uw6
	cZ3nYYxKz+8pHwVyYy7VdVeRf5tuqM3osKzTBjYpB4BzVAqwe2uQ64CMSVgS+AEO/kj1qcO/6Bl
	YY+kdZr0MEcFZxWlsne5MspFMofQBaRxKrwCEGbNv3/QANFHI1EO5bO//Mqekr2EL6jcO4JOB5F
	3F6KP/a/RUHaB7dX9khjnP+NlGbYbMrI80abTmViZNTBXdoPUTMUiiktRpdswg4uuzZ6J2LBbY8
	XwE5M7OVWoW9scmsenQW1Fauw5QeMa7jRsbPlf9U8vNWWcpOgpJFZKgajmjLkIbqIz4isJDGDH1
	RvL1mPx7SQgopaVux3pFyggR9PuLF6tcD3M3Ke7Uaic7tN7K+vkaMXufIdeOZU3dHSGuzZT0Zzw
	krbxdqItWdgZeksTfrk8YoYDwe4m2Zitq5+3Ue223MPySln0ZfARYlzbXwsH58BMjRNcQDI1Nbg
	3ge8MxFurCm6nfWr/wkxI0lZILAXEfldrX1ZIlk0hiP0fRJOr8V9kdcGuI2Q+I4Kbhs7Kp7ugOq
	l1zZ7hFJG7SwUKHd8UDt3pEoI+5pMM83W04u1ixeFNQeJliP0+JdLTb310P9J18nFE5ReaUfcqR
	lav6ZfeE/i/AZDMZ0SJ+P6LbbNSiT8R7zUFEWicgMKH90yM6AgbCBmbFDxnclIQ/qqNvAtQ5uey
	kxgU2zZSCiYp/1xt9Tf0m8zK6fFC8cJgpVuYgZnbac7SUZMyZjkOXoBF8c/ERqjqp9Dek00g/nQ
	z8=
X-Received: by 2002:a05:6830:2b07:b0:864:45fb:119e with SMTP id 46e09a7af769-8664ba7a043mr844300a34.11.1797665006197;
        Fri, 18 Dec 2026 23:23:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:13 -0700
Subject: [PATCH v5 8/8] dmaengine: sun4i: limit IRQ redispatch to channels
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
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-8-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

After a non-cyclic transfer ends, the interrupt handler takes all 78
virtual channel locks to find work. With one completion and no other
work this costs 79 virtual channel lock acquisitions, including the
one to handle the interrupt itself.

Record failed physical channel claims under the device lock. When the
IRQ handler releases a batch, take the waiters and add the owners of
the completed channels. These owners still need to finish their cookies
or start their next segments. Visit the resulting bitmap in the same
order as the old scan. A single completion with no waiters now takes
just two virtual channel locks.

Take the bitmap under the same lock as allocation so a failed claim
cannot race with the IRQ snapshot. Leave the waiters in place on
termination, which does not dispatch work. Failed retries set their
bits again. Recheck work under the virtual channel lock as before,
so a stale bit after termination or a successful start is harmless.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 43 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 38 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 911d6e6fd315..cd88668b517d 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -230,6 +230,8 @@ struct sun4i_dma_dev {
 	void __iomem			*base;
 	struct clk			*clk;
 	int				irq;
+	/* Failed claims, separated by physical channel pool; protected by lock. */
+	DECLARE_BITMAP(waiting[2], SUN4I_DMA_NR_MAX_VCHANS);
 	spinlock_t			lock;
 	const struct sun4i_dma_config *cfg;
 	struct reset_control *rst;
@@ -348,15 +350,20 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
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
+			   unsigned long *retry)
 {
 	/* Each end bit is immediately above its half-transfer bit. */
 	u32 mask = end_irqs | (end_irqs >> 1);
+	unsigned long normal_irqs = GENMASK(2 * priv->cfg->ndma_nr_max_channels - 1, 0);
 	unsigned long flags;
 	u32 irqs;
 	int bit;
@@ -369,8 +376,30 @@ static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
 	/* Flush the whole batch before making any channel available. */
 	readl(priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
 
+	/* Only IRQ completion dispatches work. Failed retries queue again. */
+	if (retry) {
+		bitmap_zero(retry, SUN4I_DMA_NR_MAX_VCHANS);
+		if (end_irqs & normal_irqs) {
+			bitmap_or(retry, retry, priv->waiting[0],
+				  SUN4I_DMA_NR_MAX_VCHANS);
+			bitmap_zero(priv->waiting[0],
+				    SUN4I_DMA_NR_MAX_VCHANS);
+		}
+		if (end_irqs & ~normal_irqs) {
+			bitmap_or(retry, retry, priv->waiting[1],
+				  SUN4I_DMA_NR_MAX_VCHANS);
+			bitmap_zero(priv->waiting[1],
+				    SUN4I_DMA_NR_MAX_VCHANS);
+		}
+	}
+
 	for_each_set_bit(bit, &end_irqs, 32) {
-		WRITE_ONCE(priv->pchans[bit >> 1].vchan, NULL);
+		struct sun4i_dma_pchan *pchan = &priv->pchans[bit >> 1];
+
+		/* Finish the owner's cookie or start its next segment. */
+		if (retry)
+			__set_bit(pchan->vchan - priv->vchans, retry);
+		WRITE_ONCE(pchan->vchan, NULL);
 		clear_bit(bit >> 1, priv->pchans_used);
 	}
 
@@ -983,7 +1012,8 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 			writel(0, pchan->base + SUN4I_DDMA_CFG_REG);
 		else
 			writel(0, pchan->base + SUN4I_NDMA_CFG_REG);
-		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans));
+		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans),
+			       NULL);
 	}
 
 	/* Clear these so the vchan is usable again */
@@ -1190,9 +1220,12 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
 	/* Retire completed channels together before dispatching more work. */
 	if (end_irqs) {
-		release_pchans(priv, end_irqs);
+		DECLARE_BITMAP(retry, SUN4I_DMA_NR_MAX_VCHANS);
+
+		release_pchans(priv, end_irqs, retry);
 
-		for (i = 0; i < SUN4I_DMA_NR_MAX_VCHANS; i++) {
+		/* A waiter may have been terminated or started in the meantime. */
+		for_each_set_bit(i, retry, SUN4I_DMA_NR_MAX_VCHANS) {
 			vchan = &priv->vchans[i];
 			spin_lock(&vchan->vc.lock);
 			__execute_vchan_pending(priv, vchan);

-- 
2.53.0

