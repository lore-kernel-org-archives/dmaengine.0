Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375361;
	b=fpKAHsVssESOXf+BpRR6QbcQ2VBpEj4H5na9jr8QZjrRiEULZ3jMtKG0zEKQka+jihuU
	 91wUoklk4+lpAG7ST14/sMWmM00+PTaZzexKjBztlYSIl7t9WVYnLY/vta7gR1P3/DmJ6
	 Wsq6Jawo3wkNspnc4j3GLuyXt+a0osfY3HD5YVblNbEZ/hsQ6j+LpkGThOtlAE+quD9Qg
	 ZhAFYpP62n0HwWMW5LjBn7/jE401aRNd1e1t/OXN91Kk9sogp1lo32/L8SCiCNfD/C7Cd
	 5q/eReWSEgHHYBnkFmUK+KnudeeI4oje0niDpJ87kLNULpCDS9Gw7/HqIqRLzc3/dtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=RxFtvROjd8f6E35BBVNv7h57BbZWcxGM1+bCwTPy30o=;
	b=ecT/+4oNGvNE2QVsEk7USZ6+/rKqtNCNnQ/TC9yoA345uowjOtReJuryaKR56Tzk0vwb
	 eQ1N2zRCmL2PiNHgS3yPC2DtEbdvC0knE4E1yaN5vBnA1mlaTzxK+nRAbwPKTD9N89XaK
	 MT9e0ic9/z5oPnYEK3UaKuBPsS4G9cczLgalSwjZdDluC4HhZFViC1w+mfNVwwMhkMZki
	 H579TWyuGjaW4DP+kCdd8uptmUlyCNlKxqMe9ywZZfRuEG5LgkE9iwldnvvZlglxkzxy8
	 EkkphUWfJcXOrw1jVB2BpBmY3NBUlpKo+8IQEhPlBxJHhGAKsccPJ5iJn2ZCz0I/yhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WttHnhFk;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6177606A32E
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 22:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6177606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WttHnhFk
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-55650fe1f0dso811893b6e.2
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 14:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375359; x=1797980159; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxFtvROjd8f6E35BBVNv7h57BbZWcxGM1+bCwTPy30o=;
        b=WttHnhFkdu/TcCDW9vdaduWOZvXXEdZA+T46bcHNXD9o7GMA9iX+pMg8ZE3+eQilEn
         W7iWlkPr1o/oZ/IWDcuQo2MF8mbeVQ0abC9GdkRJhxkPRGEZlLMe3duwS5fGYnsiKzPR
         FclCP3lrDd5fvMDuh9RYrji8c5HBJ5bl+uQ90iUXYiBx+Gx5TqeVSacIoIBtiNW4Pnvp
         rLIMQ/Y954szA3GCYpPSnuQzprYljSHe/fy0EeM7LeT/tTHEa8oyVXlUHxKvpGFI+n1N
         a40rCQvMxsnsCFPm9r2oH4FRrHe8Xe680irltuXLTJa0NPO8yljgQZ7X6iPWLYM1MW73
         NySw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375359; x=1797980159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RxFtvROjd8f6E35BBVNv7h57BbZWcxGM1+bCwTPy30o=;
        b=rqopTE+O6XtQJD17RajsqCfMyYALDJ6o7jKU6OtsNEeeqVgce9qee1VencuGcmgKxu
         LyXmp/a8WxH8nyyoyVtFvay5yVxZc+IaSo+FD9OAJzQO6+1x785PYjtjGMrLtgimf+xz
         loNLzzWNY9WNv5+aUd9bX0vJfArda0QgZRyauqddisChOpSfSuN2fwT9vgRhA9Qebfpk
         sKrho/Msebn1uR0GLSbQJTtWeYF6Y37HwLAgHV3B99JAORrAgUpxvzj7IOTcmPoBqEPB
         2EhMUoDSEd4+vauPyXqt7qtUYNf+F/YUUDxuiCFt9jPda7UWitM9y0Yt7e9hPNfa2GyB
         5ZBA==
X-Gm-Message-State: AB4q+uEDEX7/Ee+b6jAMN8L6aPK1mURudzw5urjJ/0QH69nq6gQi7/9X
	Nv5ef2lFvluSQCypEnP6gfrU6Ul5knZqM20dvGFLALt1DJAgZgNAapOZ
X-Gm-Gg: AZFdTZcjCa0ZeWEIruBGsnBkjIly7F2q4MU07Ui1LGJoMTriQA8dmRJ3uFszj4qok1O
	epIVPyOTGgyBOrin/u63DSjogx0926Zsz5FM5BjBC25WMUWDT6ndGpiarT87tt+gNpzjsMlsBaV
	hNMg6V4Q9yHBE1YkNE1r2TcsCg1q1uoFRmcnf4DP4q5dh0EUDUhjzKDmT4uQQLXtok37gbmXShb
	3oiV6cdq56VLgrYY5MixQTHscDv/MHU/jCj5EOrBLmYUpKspXizPZyR62IKRXTJKQ13Kgm2Dwrq
	VVVR+2XySvdKg9a0/cKVqqBRHgwINkEocuVIsqr3AEF80uqdWT4SFyt9Ng9K9ymPvnEPt2EdK2n
	RziyylfSSzKk2yLWAZhhjDqWaCW5dBVL5+9o+o1zunIfR7y4DqYkCLH93M60xmLiHG8GNOeSolZ
	ahvGw3fVdGVnvR6Dxi0avnsqUAzsRNChLKFySgobRZtnke6bLoICCWsvFQsaZN9ZoTz7dCR/91x
	P//KP4t/1FCbuxrE4WWA+4Vp407qifiORQaepccvFyXkbgEQSNjH33EEqod/GNqiRlOX+F4jjHX
	Rvo4ExYNbXDJhHjp2AEW5dzGrmDKVGsGPi3B0LzzhDJnaljX0zoQfYeBlWjaqkijrBGut6SmK1f
	fS9hzYSgSCfbv6m35wyMPt9PMIiQsGJ6L3kaj69o0pFf9F2DZlfYPnzlhaU5bbP6a3O+KvyD2Ve
	2bTx02dexEQDvHJYqRGBhivvUNz3nnddl7l0Q6GNvKZh+f0lWNdn7+HwTWQCwXb9rfSI/USBs7/
	bO/
X-Received: by 2002:a05:6808:301e:b0:53b:30cf:ba6e with SMTP id 5614622812f47-582422f3265mr340456b6e.1.1797375359634;
        Tue, 15 Dec 2026 14:55:59 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:59 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:47 -0700
Subject: [PATCH v4 8/8] dmaengine: sun4i: limit IRQ redispatch to channels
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
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-8-e71a5e5a8994@gmail.com>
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
 drivers/dma/sun4i-dma.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 0f3fe170749c..0a5b27cd5c7c 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -230,6 +230,8 @@ struct sun4i_dma_dev {
 	void __iomem			*base;
 	struct clk			*clk;
 	int				irq;
+	/* Failed physical channel claims, protected by lock. */
+	DECLARE_BITMAP(waiting, SUN4I_DMA_NR_MAX_VCHANS);
 	spinlock_t			lock;
 	const struct sun4i_dma_config *cfg;
 	struct reset_control *rst;
@@ -348,12 +350,15 @@ static struct sun4i_dma_pchan *find_and_use_pchan(struct sun4i_dma_dev *priv,
 		writel_relaxed(irqs, priv->base + SUN4I_DMA_IRQ_ENABLE_REG);
 		break;
 	}
+	if (!pchan)
+		__set_bit(vchan - priv->vchans, priv->waiting);
 	spin_unlock_irqrestore(&priv->lock, flags);
 
 	return pchan;
 }
 
-static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
+static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs,
+			   unsigned long *retry)
 {
 	/* Each end bit is immediately above its half-transfer bit. */
 	u32 mask = end_irqs | (end_irqs >> 1);
@@ -369,8 +374,19 @@ static void release_pchans(struct sun4i_dma_dev *priv, unsigned long end_irqs)
 	/* Flush the whole batch before making any channel available. */
 	readl(priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
 
+	/* Only IRQ completion dispatches work. Failed retries queue again. */
+	if (retry) {
+		bitmap_copy(retry, priv->waiting, SUN4I_DMA_NR_MAX_VCHANS);
+		bitmap_zero(priv->waiting, SUN4I_DMA_NR_MAX_VCHANS);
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
 
@@ -983,7 +999,8 @@ static int sun4i_dma_terminate_all(struct dma_chan *chan)
 			writel(0, pchan->base + SUN4I_DDMA_CFG_REG);
 		else
 			writel(0, pchan->base + SUN4I_NDMA_CFG_REG);
-		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans));
+		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans),
+			       NULL);
 	}
 
 	/* Clear these so the vchan is usable again */
@@ -1188,9 +1205,12 @@ static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
 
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

