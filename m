Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400111;
	b=ekF+LmShHpKeMlmqVmNM/TRKoD27nfgVLXxGGr+i/mSoxZdQJsVPOl3InzdkcniktN++
	 VE+EwKqWVT29ziPI67obhNMPPFmmIO5mlZaS1X1HOLmpMdgJZFycdW0hgw2mBek6YlgYm
	 kaqb5P5Q/ejvWlcpvyIMvuXCPJd41uPsJL7tKiVmiojDUofBYubisf5h/7Rz24dmQOONi
	 sjAnreo/3G6dhtWFdN8aS4/ul6URBPJvr/otBXRS3toaRYiLOPFKXO9fnw5Ae3xoxeE17
	 TOz0hmz025ZJ+PkfsrTo2v4gsWiRSJ7U5hpIritX1ivNS0gIH29eaL9VDXOJVj9U/JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400111;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qBjUFLEuP59qXcL4Yq/Wmpshk2zDDKjVXRtL4TtW/HE=;
	b=P6KU2IyiWFjB8KhUQwUmdmVCCMMfiT5Mqf8IiiW5bujy57jC+WLyEkfPvol5jv7elfYF
	 zPgkXM7F34/7bK1M2fdILuZ34S3jp8I3ldjcqOeSMEKVIzNYZi6bMVghzaMg2Ri3HsfqJ
	 uFcXczpQrHQKWJHoFnOiKHav1BD5H3Q6WY8NdqaTTWJnRF8sDRGf5Gv4AcBU8Y4epeg5o
	 1Sa1clM6VdaFYpV4Ep0PortACjyqVT9HgY8n6tjhVxg/xK5Obnh0MxK7MgFShDaQIWN2e
	 idnxdH2+pfKQZsVwt+IeUQJscKL+62lHgB9LGHYVXH5b0QAd1VjwrwDa3qIPV6YZI1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWXNUiO+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20E9606A322
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 05:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWXNUiO+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55F601F00936;
	Wed, 16 Dec 2026 05:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400110;
	bh=qBjUFLEuP59qXcL4Yq/Wmpshk2zDDKjVXRtL4TtW/HE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AWXNUiO+ZLgrmdNBBAjjyObEhJxneq8s7tFUCPb1jaQf3wEiFOI6nEAR2MAE5wfvF
	 SyqminH6nWB5H6ULbrbBXKpDw86T9t8WbgmejJ1zpqPI+Dnzv42xFWCLGP3tXikEdL
	 zWbYNNAlH74ryazMFaXLjhVpfa2kpzpmjhb/PQY4CpBs/deUysquqPcHvG7ccAxjtR
	 CbVLQy81zIvZdF4GyZ452Qm0mTevR5ZC7Wtxbi06oA7v0WuSceZxFgnro8ukpGspKY
	 eKKihCnizY6SvfNrNenIamsBiuWS3zZ1QRsF+PCIS5N3gUSm71G2J6hyR3Q9PIB9nN
	 lodfdyogLS96w==
Message-ID: <sashiko-outbox-272208@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 9/9] dmaengine: dw-axi-dmac: guard shared IRQs
 across the controller lifetime
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-9-ee1f07a2d5fc@gmail.com>
References: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
 <20261215-submit-dw-axi-dma-stop-pause-v1-v10-9-ee1f07a2d5fc@gmail.com>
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
Date: Wed, 16 Dec 2026 05:48:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dmaengine: dw-axi-dmac: global irq_lock contention in
  dw_axi_dma_interrupt()
- [Low] dmaengine: dw-axi-dmac: false sharing between irq_lock and MMIO
  pointers
--

commit cfad489bb72337d8f83c33218b9167e75fb1d078
Author: James Hilliard <james.hilliard1@gmail.com>

dmaengine: dw-axi-dmac: guard shared IRQs across the controller lifetime

This commit serializes the global interrupt mask and handler readiness
under a new chip->irq_lock spinlock, delays IRQ registration until after
hardware initialization, and drains IRQs before powering down the
controller.

Link: https://lore.kernel.org/r/sashiko-outbox-219846@kernel.org/

> diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma=
/dw-axi-dmac/dw-axi-dmac-platform.c
> index 676b6a277600c..92ab4953243d1 100644
> --- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> +++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c

[ ... ]

> @@ -1167,8 +1168,11 @@ static irqreturn_t dw_axi_dma_interrupt(int irq, v=
oid *dev_id)
> =20
>  	u32 status, i;
> =20
> -	/* Disable DMAC interrupts. We'll enable them after processing channels=
 */
> -	axi_dma_irq_disable(chip);
> +	scoped_guard(spinlock_irqsave, &chip->irq_lock) {
> +		if (!chip->irq_ready)
> +			return IRQ_NONE;
> +		axi_dma_irq_disable(chip);
> +	}
> =20
>  	/* Poll, clear and process every channel interrupt status */
>  	for (i =3D 0; i < dw->hdata->nr_channels; i++) {
> @@ -1189,8 +1193,10 @@ static irqreturn_t dw_axi_dma_interrupt(int irq, v=
oid *dev_id)
>  		spin_unlock_irqrestore(&chan->vc.lock, flags);
>  	}
> =20
> -	/* Re-enable interrupts */
> -	axi_dma_irq_enable(chip);
> +	scoped_guard(spinlock_irqsave, &chip->irq_lock) {
> +		if (chip->irq_ready)
> +			axi_dma_irq_enable(chip);
> +	}
> =20
>  	return IRQ_HANDLED;
>  }

[Severity: Medium]
Can acquiring chip->irq_lock twice per interrupt cause contention on
multi-IRQ controllers?

axi_req_irqs() binds up to DMAC_MAX_CHANNELS per-channel IRQs to this
handler and the same chip->irq_lock.  Both sections hold the lock across
uncached DMAC_CFG read-modify-writes in axi_dma_irq_disable() and
axi_dma_irq_enable(), serializing concurrent channel IRQs across CPUs.

When the controller is runtime-suspended on a shared IRQ line, every peer
interrupt also acquires chip->irq_lock just to check !chip->irq_ready,
where a lockless fast-path check could avoid the lock.

[ ... ]

> diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h b/drivers/dma/dw-axi-d=
mac/dw-axi-dmac.h
> index b18c9880711a1..80e4632c0d552 100644
> --- a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
> +++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h

[ ... ]

> @@ -70,6 +71,8 @@ struct dw_axi_dma {
>  struct axi_dma_chip {
>  	struct device		*dev;
>  	int			irq[DMAC_MAX_CHANNELS];
> +	spinlock_t		irq_lock; /* Protects irq_ready and the global IRQ mask. */
> +	bool			irq_ready;
>  	void __iomem		*regs;
>  	void __iomem		*apb_regs;
>  	struct clk_bulk_data	clks[2];

[Severity: Low]
Does placing irq_lock right before regs and apb_regs introduce cacheline
false sharing?

irq_lock sits in the same 64-byte cacheline as the read-only regs and
apb_regs MMIO base pointers on both 32-bit and 64-bit targets.  Every
dw_axi_dma_interrupt() dirties irq_lock while other CPUs concurrently read
chip->regs and chip->apb_regs to manage other channels.

Moving irq_lock and irq_ready to their own cacheline (for example, at the
end of struct axi_dma_chip with ____cacheline_aligned_in_smp) would avoid
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-dw-=
axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com?part=3D9
