Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797666033;
	b=EI7uOI/aKoqtLg6U2w3pzyV0MiUMldg/Nnbz3fNBFgSECISf6zirwOlmUmTFYc0ZAgm4
	 6s5CqtCZ7pf/eEIVOqAOCEk1RG6zGgsopGxTbLFI+Y3IhPGmFGciTW+fftDbHS00hs1h2
	 EdqHyW4ln0KHIErdrZfOJNFqsE+2U43t1gt1XzxPktgNJCkjlbEU6v9ogBsk8vWp1G5VO
	 yqxcD+UWTDGmWshs12DVkRoz6NVT5WW1ZCQ/9RKzSGv3IlwbaY+tEGT+tGo2UTND/CrUg
	 bOzebDczec5eFAt6ZvHsmpMYkUYLKE+UgApJhudExhMTRJdNZ/sQBfEKhA5TvOWJ4MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666033;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jizpmxKNnJ9gINoLQHe2RQWy3JEM2I88U/AmEsbJJx8=;
	b=aCfP4FNkIaGL2Vz5xzj4e2/n0ShMPh34UGoBo6euuZYfLVYyqDx3cAUormrJ0KIeG3h3
	 i9RN+9jeNNMfC0HGETm7wLbHwijhFqeUwxrZx6EWT/DO1sgRLxTX36nvpIAUaSwAfG62h
	 ZgZjn7Z3BcH4OVh/9/khIVQ2z1zfTu2j1Z+Qx+tIWouJ3GeP/yyBliO5C/sle9KuhW+Nz
	 Ywi5VM3i3NoP+qdpq8xNVfVXlEY8JNeeuUduSm5b3s5wjzSYQoXKc5WlvSKCmsBZHVQSy
	 zjXo4Ky4geDboPGrlbfhTVzkxy4V2VOE2GHcDXyvVlA0fNOHZrkxTBd/ddYkNpQeWXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgnHsQwg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1B6606A32F;
	Sat, 19 Dec 2026 07:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgnHsQwg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B15DC1F000D9;
	Sat, 19 Dec 2026 07:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797666032;
	bh=jizpmxKNnJ9gINoLQHe2RQWy3JEM2I88U/AmEsbJJx8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZgnHsQwgya3aaKf99MHhsRLuGnB3b2bAwiSTJbHcv2YPR4ZWprUsAnDw2SRSVWVV0
	 sHMV130EhZ+3LM/MtYNTYMiXwe49iYp+dJp3YaGlLpvPnqj2vY3Ez851FCA+4KGW6h
	 k6sEryqmwqcFftJ5qGa8UfbCzfad4kxFtHmflXbyJwFg1WmQSSJaVbL5EC0MoVjLvu
	 I5BrJJBkTuyY+N/QHgTARSe+zTnqN6V5PLXwpO3bhr0ZuwLaP+jL0KQyMT3rxmXtGt
	 IC12ETJYoL6esT2F0HcIkD0HNftrGaR/uvWrOxmRqPM9KmCpXQWyYyWrcYpHFMp/hO
	 ewkhcqhoLMFMg==
Message-ID: <sashiko-outbox-279193@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 8/8] dmaengine: sun4i: limit IRQ redispatch to
 channels needing service
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: dmaengine@vger.kernel.org, linux-sunxi@lists.linux.dev, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-8-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
 <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-8-7f67d9962409@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 07:40:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: sun4i: sun4i_dma_terminate_all() strands waiting
  vchans per pool
--

commit 9b07507213a908904bc319b7a1c72288e6df98ec
Author: James Hilliard <james.hilliard1@gmail.com>

dmaengine: sun4i: limit IRQ redispatch to channels needing service

This commit records virtual channels that fail to claim a physical channel
in per-pool waiting bitmaps, and changes sun4i_dma_interrupt() to dispatch
only those waiters and the owners of completed channels instead of scanning
all 78 virtual channels.

> diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
> index 911d6e6fd315c..cd88668b517d5 100644
> --- a/drivers/dma/sun4i-dma.c
> +++ b/drivers/dma/sun4i-dma.c

[ ... ]

> @@ -369,8 +376,30 @@ static void release_pchans(struct sun4i_dma_dev *pri=
v, unsigned long end_irqs)
>  	/* Flush the whole batch before making any channel available. */
>  	readl(priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
> =20
> +	/* Only IRQ completion dispatches work. Failed retries queue again. */
> +	if (retry) {
> +		bitmap_zero(retry, SUN4I_DMA_NR_MAX_VCHANS);
> +		if (end_irqs & normal_irqs) {
> +			bitmap_or(retry, retry, priv->waiting[0],
> +				  SUN4I_DMA_NR_MAX_VCHANS);
> +			bitmap_zero(priv->waiting[0],
> +				    SUN4I_DMA_NR_MAX_VCHANS);
> +		}
> +		if (end_irqs & ~normal_irqs) {
> +			bitmap_or(retry, retry, priv->waiting[1],
> +				  SUN4I_DMA_NR_MAX_VCHANS);
> +			bitmap_zero(priv->waiting[1],
> +				    SUN4I_DMA_NR_MAX_VCHANS);
> +		}
> +	}

[ ... ]

> @@ -983,7 +1012,8 @@ static int sun4i_dma_terminate_all(struct dma_chan *=
chan)
>  			writel(0, pchan->base + SUN4I_DDMA_CFG_REG);
>  		else
>  			writel(0, pchan->base + SUN4I_NDMA_CFG_REG);
> -		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans));
> +		release_pchans(priv, SUN4I_DMA_IRQ_END(pchan - priv->pchans),
> +			       NULL);
>  	}

[Severity: Medium]
Can passing NULL for retry here strand a waiting virtual channel in
priv->waiting[]?

When all physical channels in one pool are busy, a virtual channel that
fails find_and_use_pchan() is recorded in priv->waiting[pool].  If an active
channel in that pool is then stopped via sun4i_dma_terminate_all(), the
physical channel is freed without waking any waiters.

If the remaining busy channels in that pool are cyclic, they reuse their
physical channels without setting end_irqs, so that pool never retires.
Previously, any non-cyclic completion in the other pool scanned all 78
vchans and rescued the waiter; this regression leaves the transfer stalled.

Could sun4i_dma_terminate_all() snapshot the released pool's waiters into a
local retry bitmap (excluding the terminated vchan) and dispatch them with
__execute_vchan_pending() after dropping vchan->vc.lock?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-submit-sun=
4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com?part=3D8
