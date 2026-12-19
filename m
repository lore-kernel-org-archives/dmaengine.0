Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665980;
	b=aDCsmaqPOii0mXY+xGdQInXalnuA7p2fmbrcRg1QO/q3N4mnGP51lSBSsYFrSSjZTaud
	 eCzEx/R+sWpPVnm23VRvYX9B3jwT9jsrOkNbzRtvcbGwZKACH5l9XKYXtR+otAs6xdHs6
	 H9fksQogq3nmft2lv7O2mRaFwTzjHD5il6XND/BROY+Jzt7evKeEQCgpYWndtNr5os0oR
	 KPvirHLpyAwI05etkAA0eXpIxlKgx9yyThVrUS7QrQvmEqrGdHEzVTfplrNZtcSxZJ2ps
	 NuyRaO1CVPv8tIky7PlVC9q9B1qnKwUm/0YYduFatVfOXL2/SnPY0qNArixvSwc6cvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665980;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SgxXnRwHPriry/RZBkrY01bdXMqkN0Z2iaxgXVcp0bo=;
	b=HsH++80ve+RIZepBvT2tUTT5vQbclnZWHiA0Bu0Sj3c7sZ6OHBv2IlYqvhiNFiNjXoa3
	 6oshIMBDaeec68e9DMGwaAcOX50K+E7rQdIaesntiQMPhOWsvri80Rhrs/EtZ5j7RK95o
	 z3uyd7C6vPPwgKxpqXH+u/z/jCingh2oQ9AHPNdsQXaFQOn18E4gsmKGTFFs6mvx3ejmf
	 Tu1odWSK1e7vHIYyuQkwAWeOxaMThGG03X+a/2KJCUygEozOtMSDPpUWp7WJMbbVGXAQ5
	 Jqcjn/+iRFOliNrQyJ55aG4XDcLpy9Qgv5UecLKvcHPoGjj5rCA2kVhbY/i6YgnxJ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBoYRxcN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75432606A331;
	Sat, 19 Dec 2026 07:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBoYRxcN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AFB91F000DA;
	Sat, 19 Dec 2026 07:39:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797665980;
	bh=SgxXnRwHPriry/RZBkrY01bdXMqkN0Z2iaxgXVcp0bo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DBoYRxcNB8j8jYQOQgOmsJetTMA1deMjEzzsXmpR6zMzjzTGrVKq26JdSpFOETt2Q
	 gAAljuvkZmkXYZdUfKjE8P7VeZqxP1Bn3gXbE3JGbRZLcSQ8rhBW7szvBqkgVO5ren
	 SuGE1MaoBhotMf+z0mbk9H7K4XEf4xp1YpFYn2cS8Pt/YVcQdyfoXG2Qfdvk3DHK6W
	 t0LDlRBZTqBcqoTASRRyNrphdKj6alyPfru6EPyQTnVDzyfPrMuwSE4qElPBJAv/Ux
	 F9UYDolSR9zuO1DMa92cOGMiaEj9EzkLFvD9GbvHk8mQf/s73tgkees0FRWdU/9EAb
	 gT5svczZmXfkw==
Message-ID: <sashiko-outbox-279192@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 7/8] dmaengine: sun4i: retire interrupt state before
 channel reuse
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: dmaengine@vger.kernel.org, linux-sunxi@lists.linux.dev, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-7-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
 <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-7-7f67d9962409@gmail.com>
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
Date: Sat, 19 Dec 2026 07:39:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: sun4i: spurious half-IRQ cyclic callback in
  sun4i_dma_interrupt()
--

commit 3f78455eb76f5e87a6d7ff02f78f20863d9a2ded
Author: James Hilliard <james.hilliard1@gmail.com>

dmaengine: sun4i: retire interrupt state before channel reuse

This commit reworks interrupt acknowledgment and physical channel retirement
in the sun4i DMA driver so that channels are masked, cleared, and flushed
before reuse, and rechecks pending bits under the owning virtual channel
lock.

> diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
> index 8363ecd04ba8e..911d6e6fd315c 100644
> --- a/drivers/dma/sun4i-dma.c
> +++ b/drivers/dma/sun4i-dma.c

[ ... ]

> @@ -1130,37 +1113,40 @@ static void sun4i_dma_issue_pending(struct dma_ch=
an *chan)
>  static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
>  {
>  	struct sun4i_dma_dev *priv =3D dev_id;
> +	void __iomem *pending =3D priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG;
> +	void __iomem *enable =3D priv->base + SUN4I_DMA_IRQ_ENABLE_REG;
>  	struct sun4i_dma_pchan *pchans =3D priv->pchans, *pchan;
>  	struct sun4i_dma_vchan *vchan;
>  	struct sun4i_dma_contract *contract;
>  	struct sun4i_dma_promise *promise;
> -	unsigned long pendirq, irqs, disableirqs;
> -	int bit, i, free_room, allow_mitigation =3D 1;
> +	unsigned long pendirq, end_irqs;
> +	int bit, i, allow_mitigation =3D 1;
> =20
> -	pendirq =3D readl_relaxed(priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG=
);
> +	/* Disabled status bits are cleared when their channel is next armed. */
> +	pendirq =3D readl_relaxed(pending) & readl_relaxed(enable);
> =20
>  handle_pending:
> +	end_irqs =3D 0;
> =20
> -	disableirqs =3D 0;
> -	free_room =3D 0;
> -
> -	for_each_set_bit(bit, &pendirq, 32) {
> +	for_each_set_bit(bit, &pendirq, 2 * priv->cfg->dma_nr_max_channels) {
>  		pchan =3D &pchans[bit >> 1];
>  		vchan =3D READ_ONCE(pchan->vchan);
>  		if (!vchan) /* a terminated channel may still interrupt */
>  			continue;
> =20
>  		spin_lock(&vchan->vc.lock);
> -		if (vchan->pchan !=3D pchan || !vchan->processing) {
> +		/* The channel may have been reused since pendirq was sampled. */
> +		if (vchan->pchan !=3D pchan || !vchan->processing ||
> +		    !(readl_relaxed(pending) & BIT(bit))) {
>  			spin_unlock(&vchan->vc.lock);
>  			continue;
>  		}
>  		contract =3D vchan->contract;
> +		/* Non-cyclic ends are acknowledged during channel retirement. */
> +		if (!(bit & 1) || contract->is_cyclic)
> +			writel_relaxed(BIT(bit), pending);

[ ... ]

>  		} else {
> -			/* Half done interrupt */
> +			/* Non-cyclic transfers leave half interrupts disabled. */
>  			if (contract->is_cyclic)
>  				vchan_cyclic_callback(&contract->vd);
> -			else
> -				disableirqs |=3D BIT(bit);
>  		}
>  		spin_unlock(&vchan->vc.lock);
>  	}

[Severity: Medium]
Can this fire a spurious vchan_cyclic_callback() on a reused NDMA channel
whose cyclic contract has use_half_int cleared?

In sun4i_dma_prep_dma_cyclic(), a normal DMA cyclic transfer with
period_len > SUN4I_NDMA_MAX_SEG_SIZE / 2 sets contract->is_cyclic =3D 1 whi=
le
leaving contract->use_half_int =3D 0, so find_and_use_pchan() leaves its
half-transfer interrupt disabled.  Because the controller still latches
masked half-transfer status bits in SUN4I_DMA_IRQ_PENDING_STATUS_REG and
pendirq is sampled without holding priv->lock, a half-transfer bit from an
earlier owner can be misattributed after reuse:

CPU0                                CPU1
sun4i_dma_interrupt()
  pendirq =3D pending & enable
  (half bit set for vchanA)
                                    sun4i_dma_terminate_all(vchanA)
                                      release_pchans()
                                    __execute_vchan_pending(vchanB)
                                      find_and_use_pchan(..., half=3D0)
                                      (vchanB passes midpoint;
                                       pending half bit latches)
  vchan =3D READ_ONCE(pchan->vchan)
  spin_lock(&vchanB->vc.lock)
  pending & BIT(bit) is still set
  if (contract->is_cyclic)
    vchan_cyclic_callback()  <-- premature half-period callback

Because the reuse check only re-reads the raw pending register and the
even-bit branch tests contract->is_cyclic instead of contract->use_half_int,
vchanB receives a premature callback halfway through a single-period
transfer, corrupting period accounting for clients such as ALSA PCM.  Also,
the comment "Non-cyclic transfers leave half interrupts disabled." is
inaccurate because these large-period NDMA cyclic transfers leave them
disabled as well.

Rejecting even bits when !contract->use_half_int under vchan->vc.lock (and
testing contract->use_half_int in the half-transfer branch) would close
this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-submit-sun=
4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com?part=3D7
