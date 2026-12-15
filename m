Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376502;
	b=AZQpFh5xCG5NvV4zZE6idsYRGjNjveLz1o16A5NHURJ7iYrXFrawPZtxlSdMmHxtkUg4
	 ddhcIYdknv/LyxHmCu9v5VBIM+ynwnoKrYaPZyJE19kfc//CR3IDl47rJQ2IpC4pazA9Y
	 JchNNmDxppY5uu0X/2hxRhsbbsYHcK239YMA/cp7cEkwV6DdPwNhxUILyU1d1vo9gpl2p
	 gwpytirVAKzC6MlU+Z0JwbDGI8aKRERz7vTJIJzeIBPk810iFpRoS2cFbaCbYmhqZZswo
	 nX+tbsbHuJH5geYU8Yxp2EPZEJ3bmINeY0u/4htPRP9N1I1ePuIHjjFjgEiHX+TAQAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376502;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0XZaBi5Z4HDkiTaqxmOoUPcd3ALlmbkKOlmL+lsd/c0=;
	b=WI3YRJr4VFC5o8TUApa3hWlcFaF/mUBJyarX7ZaS5TkQ5nfCmErPERnkYsMNKMa1cz/k
	 lP/8h8HSdqn3eThHfQUAe9UI+KK0Mtu8/sohlov06SHiOzH7/HjlkThnEqyQGzrET46w2
	 wej/5APU+hmUmCVLQEuid2M2KZP3gDWvpZeGY1vWPeNGmLoshwoG+pUGJxXt/MQZWtcjb
	 L2kebfyi5acZlPe/Uis6Exlt4gk4czvu8R/PtLFkNGW/6+Gg7tTkAAVGqngj5zpwav2a3
	 UIcEZHVHWi9NpmRz7g9C71d3xTzg3sL9hsvXr4oMhbGU518RfK6H89QuuKOjpSU9c0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UB+BxwEd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B89606A31D;
	Tue, 15 Dec 2026 23:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UB+BxwEd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FD901F01566;
	Tue, 15 Dec 2026 23:15:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376502;
	bh=0XZaBi5Z4HDkiTaqxmOoUPcd3ALlmbkKOlmL+lsd/c0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UB+BxwEdc6AswT2dwMzaDO5MIG/9xQ0rzYoo1r9dc7uxdkQPHXQJUkaIApUIj2C+W
	 WSXyrjSSp6OmMYUvKq7fEq+d9hhM20oe0HpyJgpRttRhYl1hOdQsY7CEmIUusuaoAX
	 uaXjJsd4NdQWl7xeLEzStaCY4bG3aXIVXIAVCe3rceN8Tmx+dWzoFfDo3CCKwvtF8F
	 Ws8u5iSCD5AZGVrqOG8OpDJKBKs7fts2GQqBCGnjgaC4tA3tlEsOjFK+tLN8UL/b2U
	 602CeGrJE1JPQNdF60ED4KwHptwO9D/p1W9ZnpITcThjuwv5jzwW/GiZFUMNr9+E+n
	 6a4GNs5CViwpw==
Message-ID: <sashiko-outbox-271578@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/8] dmaengine: sun4i: retire interrupt state before
 channel reuse
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: dmaengine@vger.kernel.org, linux-sunxi@lists.linux.dev, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-7-e71a5e5a8994@gmail.com>
References: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
 <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-7-e71a5e5a8994@gmail.com>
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
Date: Tue, 15 Dec 2026 23:15:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dmaengine: sun4i: masked non-cyclic half bits add redundant
  IRQ lock and MMIO
- [Low] dmaengine: sun4i: unacknowledged masked pending bits force
  redundant IRQ pass
--

commit cd0aa1a62e8c0ecf30f3e739989578f8322fd101
Author: James Hilliard <james.hilliard1@gmail.com>

dmaengine: sun4i: retire interrupt state before channel reuse

This commit reworks sun4i-dma interrupt handling and physical channel
retirement so pending and enable bits are masked, cleared, and flushed
before a physical channel is made available for reuse.

> diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
> index 8363ecd04ba8e..0f3fe170749c9 100644
> --- a/drivers/dma/sun4i-dma.c
> +++ b/drivers/dma/sun4i-dma.c

[ ... ]

> @@ -1130,37 +1113,38 @@ static void sun4i_dma_issue_pending(struct dma_ch=
an *chan)
>  static irqreturn_t sun4i_dma_interrupt(int irq, void *dev_id)
>  {
>  	struct sun4i_dma_dev *priv =3D dev_id;
> +	void __iomem *pending =3D priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG;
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
> +	pendirq =3D readl_relaxed(pending);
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

[Severity: Medium]
Does reading the unmasked pending register cause sun4i_dma_interrupt() to do
redundant locking and MMIO on every non-cyclic completion?

find_and_use_pchan() leaves SUN4I_DMA_IRQ_HALF(i) disabled for non-cyclic
transfers, yet hardware still latches the half-transfer status bit before t=
he
end bit fires.  With pendirq unmasked, the loop visits that even bit first,
locks vchan->vc.lock, reads and writes pending, and does nothing.

It then re-locks vchan->vc.lock for the end bit, and release_pchans() clears
the same half bit a second time.  This adds an extra lock cycle and MMIO pa=
ir
per non-cyclic completion in hardirq context and delays cyclic DDMA audio
restarts behind lower-numbered NDMA channels.

Masking pendirq against enabled interrupts would avoid this overhead.

[ ... ]

> -	/* Writing 1 to the pending field will clear the pending interrupt */
> -	writel_relaxed(pendirq, priv->base + SUN4I_DMA_IRQ_PENDING_STATUS_REG);
> +	/* Retire completed channels together before dispatching more work. */
> +	if (end_irqs) {
> +		release_pchans(priv, end_irqs);

[ ... ]

>  	if (allow_mitigation) {
> -		pendirq =3D readl_relaxed(priv->base +
> -					SUN4I_DMA_IRQ_PENDING_STATUS_REG);
> +		pendirq =3D readl_relaxed(pending);
>  		if (pendirq) {
>  			allow_mitigation =3D 0;
>  			goto handle_pending;

[Severity: Low]
Can a lingering masked pending bit on a terminated channel force a redundant
second handle_pending pass on every later DMA interrupt?

Bits whose pchan->vchan is NULL are now skipped without being cleared.  If a
terminated channel latches a masked status bit after release_pchans() flush=
es
pending, that bit stays set until find_and_use_pchan() reuses the channel.

Because allow_mitigation reads the raw unmasked pending register, pendirq
stays non-zero and triggers a second handle_pending pass on every subsequent
DMA interrupt until that pchan is reallocated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-sun=
4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com?part=3D7
