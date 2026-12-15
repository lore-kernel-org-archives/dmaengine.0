Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376316;
	b=uOyvAnWCFEH5Bo4qsgo4iP8ZA2kWtrZmdzTW01QM9yCOmcZU0l4lPEpFU9ZVGc/tV08J
	 x6gF/SE5tZi1fzOtXK36FhB/YjM1z0VLaLoSb10RiEJIVYN+S3hxbbFA0PKTzbHe7ToIo
	 6mXnrkT0XzTyAoEWYCRYMoEe/pSonuVTQbV1DByE75h+gtiCU562jEsrt+aiSFMrfNLLl
	 TZDO0orl8TyISeQ+qtTc5IQ3+r+eJJKtTRD2YXr8sx4kGMoZxslKCKisTtsZlWRIHM37c
	 J7Wg3v0eA1BDzebjzqsOnOD1z4pwI3Ozxco4cxWxHrIr1joNcitGl2tVWnd29wEreQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376316;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i4hO7GV77t95W0eeBcpq35PNXLS49K+0EeZ9TBNBOFQ=;
	b=GbkQqsx0+KbjPpLgqFsGSIcIloOooCXV23uxQ54R6Y/KMdeNEVkAWDrO/yjQKk/j5F1+
	 SBeGh3yhztJSPWP0W346frUMYVhsDFBtamwKAATcx3Vag0sNnW/dlI13CKxaqMkEOZzDG
	 e77ER/AyY1b5gytwgciwQabB7zDQVQJP5woG/mo9/EOWha/YKlLTYB6uWHh2DDjQlKhaU
	 RLK1fcajNp7scRAQ5mGevmb0LQ6p7zqx/2Oge/30dH9ArbKi9aroF4xJOG0r0moqi0kPd
	 1Yj8n44gtjVSvRbQjGSzzkvT+dzjpe7LOMzMzqvPlkFurR+1EllDeqgkypnaLZr/I5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LN1Ph31s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3962606A329;
	Tue, 15 Dec 2026 23:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LN1Ph31s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 334E61F00936;
	Tue, 15 Dec 2026 23:11:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376316;
	bh=i4hO7GV77t95W0eeBcpq35PNXLS49K+0EeZ9TBNBOFQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LN1Ph31sACUiB4jhvDrlDp55Xm0+KlGn++f2s+8FCNRQMfxDSyrGRYSePgYBZ+XyX
	 kkKEGJX54pkPZ2imJyj7zLOFWhAuLdwMBfl2QETVBUdvOoOQEC4u4xrkSTUqse3VCL
	 pQoeFcYjnrueWf9NXMWCke7s30m6NwAKR0So3zKJpWogK0HnPYWsYN/627TiM47iqi
	 F5/Yml2ngtcc5QgXZE3cZxkW8AGHoYTrhvOIs5B3TsohzzEg+DXCfmtwtDkAAGmLc/
	 HNipNtTMd+pfr5f2wPIzovFMtz16Wzxnsb74yARQYgKNdWDJloTxk091DWVUanu3Rn
	 1BWMqzENPv49g==
Message-ID: <sashiko-outbox-271570@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 8/8] dmaengine: sun4i: limit IRQ redispatch to
 channels needing service
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: dmaengine@vger.kernel.org, linux-sunxi@lists.linux.dev, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-8-e71a5e5a8994@gmail.com>
References: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
 <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-8-e71a5e5a8994@gmail.com>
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
Date: Tue, 15 Dec 2026 23:11:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: sun4i: shared waiting bitmap causes cross-pool IRQ
  retries
--

commit 6c98f46721eb571d00b5d9c53dcb766b8fbd28d8
Author: James Hilliard <james.hilliard1@gmail.com>

dmaengine: sun4i: limit IRQ redispatch to channels needing service

This commit records virtual channels that failed to claim a physical channel
in a bitmap and limits post-completion redispatch in sun4i_dma_interrupt() =
to
those waiters and the channels that just completed, instead of scanning all
virtual channels.

> diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
> index 0f3fe170749c9..0a5b27cd5c7ce 100644
> --- a/drivers/dma/sun4i-dma.c
> +++ b/drivers/dma/sun4i-dma.c

[ ... ]

> @@ -369,8 +374,19 @@ static void release_pchans(struct sun4i_dma_dev *pri=
v, unsigned long end_irqs)
>  	/* Flush the whole batch before making any channel available. */
>  	readl(priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
> =20
> +	/* Only IRQ completion dispatches work. Failed retries queue again. */
> +	if (retry) {
> +		bitmap_copy(retry, priv->waiting, SUN4I_DMA_NR_MAX_VCHANS);
> +		bitmap_zero(priv->waiting, SUN4I_DMA_NR_MAX_VCHANS);
> +	}

[Severity: Low]
Should priv->waiting be split between normal and dedicated channels?

find_and_use_pchan() allocates from disjoint normal and dedicated physical
channel pools based on vchan->is_dedicated, so freeing a channel in one pool
cannot satisfy waiters in the other.

When one pool is saturated (for example, all normal channels held by cyclic
audio), every non-cyclic completion in the other pool drains those waiters
into retry.  sun4i_dma_interrupt() then takes vchan->vc.lock and priv->lock
for each of them in hardirq context, scans the full pool, and re-sets them.

Tracking waiters in two bitmaps indexed by is_dedicated and draining only
the pool(s) released in end_irqs would avoid these futile hardirq retries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-sun=
4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com?part=3D8
