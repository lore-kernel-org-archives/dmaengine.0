Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380197;
	b=oZplx+i8NydRNrDwvOruk1k3m6gPn7LWgnJJChAneS93N22Avckl7ROk/gmu9gIGNse9
	 YWvpNUFQnWsnVJKOQAsvzT8wJ5qHjOWQTz7nnVknhXXQy1NvnM0z+Gb/iz+q+fQeT/d0t
	 xXEYMGE6tr+bW3VOovHTyPdlyjO8PygDgjZIfPHOColYOjbnuPzAuJexeTRGJl6EN5SY6
	 4WiVzqpETQyIV7Jqvn8xN94QzNhXIJ/buFryuambwrz5X+SWgOY8S8ZnHVF03VQkbDEGm
	 v5t7VPtsS6GCZifwyMwLGpJy8Yn1QX4/SpJBdg4+5Y6d86ZYOCWxmTVeqfaF3VXOfnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380197;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B3TsGzW+ztLLfuCckgttFSio7SQF56uRMrGZRLC9d+4=;
	b=l8cleCaLr231BfS7uIeGHfSU9WtQeZHF/TOeTeZ+I4QDDvNoeqvG/8M6vFvphz2G/8is
	 VZ+yujU6lO0jbXMxTpskPwxIyzjpizr1ip66qj4OVNbfVn1wNVLrQ9n5mwwKRDoP419P5
	 6Lm+Bm1/Ck5jkJA9o4t0vk0y+Vy/npMi9yxaqs7D/YVoQf1wpmX5DB7xM6HwWf17ghDGG
	 0JA/kqkhd+heJfKaCCa6VK/7r3i6fUpaL7FEOPrKNa6cdUSV1pQKwGbPHistFYvDjpz44
	 E2duBySmUlGJB8peMK7sPlFH0J4Jv/Eo95iuK5p7fKRKJvI45DFvfQl+SRuZN6pFbdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZsPz9WgK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34838606A327;
	Wed, 16 Dec 2026 00:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZsPz9WgK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 194421F0156A;
	Wed, 16 Dec 2026 00:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380196;
	bh=B3TsGzW+ztLLfuCckgttFSio7SQF56uRMrGZRLC9d+4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZsPz9WgKHsbvif56iMvLnoMYALDULZQd77TqYWuVEE+QzpfUwidkUg8fkR1iE5BDP
	 PAe06B4/ZT6fYeLIp6kqu5uoxEvckotHkEnDk0WidQOVhl+KbFVw6X1htzgah0YF2d
	 zjw1QtTTBSjSMGIfJ4h0L9ckSQqxM4o/PbauvlaiMD5vrfb6+Blp+SDpRlvssoz+3J
	 VrBIqqaWb96RhVpi7XR7r7/oXu/T7QCQmvH8FzRh+mN11Wt62H2EjmFaaIIlqlz/c2
	 kh0uA7Ya71+ijDMoopN1PUTL0Go/9qVCfam8M1spLieHde/+Qi+l0CGXGOVOcbzIUw
	 9NEhow0vSX6QQ==
Message-ID: <sashiko-outbox-271681@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 02/16] dmaengine: sun6i: use the channel pause enable
 bit
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: dmaengine@vger.kernel.org, linux-sunxi@lists.linux.dev, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-2-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
 <20261215-submit-sun6i-dma-lifetime-next-v1-v5-2-71b695390a7b@gmail.com>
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
Date: Wed, 16 Dec 2026 00:16:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dmaengine: sun6i: sticky DMA_CHAN_PAUSE stalls reassigned
  physical channels
- [Medium] dmaengine: sun6i: unlocked sun6i_dma_pause() races with
  channel reassignment
--

commit 37e7ab48a648f5f065b6780e155a3476b39535a9
Author: James Hilliard <james.hilliard1@gmail.com>

dmaengine: sun6i: use the channel pause enable bit

This commit changes DMA_CHAN_PAUSE_PAUSE from BIT(1) to BIT(0) so that
sun6i_dma_pause() writes the hardware pause enable bit instead of a
reserved bit.

> diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
> index 495bf2e239de7..a57f530c6f70c 100644
> --- a/drivers/dma/sun6i-dma.c
> +++ b/drivers/dma/sun6i-dma.c
> @@ -71,7 +71,7 @@
>  #define DMA_CHAN_ENABLE_STOP		0
> =20
>  #define DMA_CHAN_PAUSE		0x04
> -#define DMA_CHAN_PAUSE_PAUSE		BIT(1)
> +#define DMA_CHAN_PAUSE_PAUSE		BIT(0)
>  #define DMA_CHAN_PAUSE_RESUME		0
> =20
>  #define DMA_CHAN_LLI_ADDR	0x08

[Severity: Medium]
Can activating BIT(0) here leave DMA_CHAN_PAUSE latched on a released
physical channel and stall the next peripheral that reuses it?

When a transfer completes, sun6i_dma_interrupt() sets pchan->done and
schedules sdev->task while keeping vchan->phy attached.  If a client such
as serial8250_rx_dma_flush() calls dmaengine_pause() before
sun6i_dma_tasklet() runs, sun6i_dma_pause() writes BIT(0) to
DMA_CHAN_PAUSE.

sun6i_dma_tasklet() then detaches and frees pchan without writing
DMA_CHAN_PAUSE_RESUME, so the client's later sun6i_dma_terminate_all()
sees vchan->phy =3D=3D NULL and skips clearing it.  Because
sun6i_dma_start_desc() does not clear DMA_CHAN_PAUSE either, the next
virtual channel assigned to that pchan stalls until it times out.

This is fixed later in the series by commit "dmaengine: sun6i: track
paused virtual channels", so ordering this patch after it (or clearing
DMA_CHAN_PAUSE on channel release first) would avoid regressions during
bisect and in standalone stable backports.

[Severity: Medium]
With BIT(0) active, can the unlocked write in sun6i_dma_pause() race with
sun6i_dma_tasklet() and halt an unrelated channel?

sun6i_dma_pause() reads vchan->phy and writes DMA_CHAN_PAUSE without
holding sdev->lock or vchan->vc.lock:

CPU0                              CPU1
sun6i_dma_pause(vchanA)
  pchan =3D vchanA->phy
                                  sun6i_dma_tasklet()
                                    vchanA->phy =3D NULL
                                    pchan->vchan =3D NULL
                                    pchan->vchan =3D vchanB
                                    vchanB->phy =3D pchan
                                    sun6i_dma_start_desc(vchanB)
  writel(DMA_CHAN_PAUSE_PAUSE,
         pchan->base + DMA_CHAN_PAUSE)  <-- stalls vchanB

Because vchanA->phy is already NULL, vchanA's subsequent resume or
terminate will not clear DMA_CHAN_PAUSE, leaving vchanB stalled until it
times out.

This race is fixed later in the series by commit "dmaengine: sun6i:
serialize physical channel ownership", so ordering this change after it
would preserve bisectability and standalone stable backports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-sun=
6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com?part=3D2
