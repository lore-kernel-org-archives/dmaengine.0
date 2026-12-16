Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399973;
	b=0HD9MZEF2gXIAZpbejLaBCdwX07rNz1wDuoQMakQwXpsPEp9kiMchSvqeD4GKX5sD3LQ
	 75flIJp7VAanX/6UOuV+qe9tEpcheS1mverDcelhyzNMdcTC0R401Bin/Qvpus9FakFNp
	 iWuEUF5cDM2TiZgSAgNT6dNmjzAQ6a8kDR6CRqFTlKfEvpvHhlzzETjh3ZNCo8yJYgVrK
	 afCY7kzPxe0EXkVSRtkjAWqK1NHRGAVb7Zug96yImNrPvdeGd/b6vrly3j7lozLH0RfwD
	 tLx90aIlZOc9+f5rxyqcu8iCJRSFJTZhUK/VH0fZsBcH33vbClgqgoXiO9DOtL4gWow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399973;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7ChvzaVVlWsH/YYBwTpV7DTxSxhDyEniTDEYPfWiC0k=;
	b=322AkhQSoAI23kH7N0ll7pYY85U5UpoUgOo2aetrtcLojp+8vJUKD+X9awwyVrhINWOo
	 IhcXyd+pipr0iz7zR2hOxrI40sBpWDSk4Q4xD/pqBVxAwtA/w2DFURsTttK2ln+aQiOLz
	 5QodD0FE7cUh8oLkDyUpunPMYB8DhMg0idx6THfrgz0tDfbd2VH/HgU/Zmc5gJjo5TDj0
	 QY7aFYjgRHmqyaY5sdpyPQVhJPt/n37dVcycnwgEYTzWN9HwFngqkJ0I2IWHKSyVOANEO
	 Vx138/u3ON+Sw36ZLE68TzA40IFQIPVFmZKuc2jeMw2HYMLATGL5SP38fVHABRUt7Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGFeZWZJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25816606A31D
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 05:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGFeZWZJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91D5C1F01566;
	Wed, 16 Dec 2026 05:46:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399972;
	bh=7ChvzaVVlWsH/YYBwTpV7DTxSxhDyEniTDEYPfWiC0k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nGFeZWZJiAQWxfVprb++HLV4svZDVHe99+77VmdEfb7CTfSaBDc45TCprsFkV0ScB
	 SuzGC+WacMxIyu+Zlr87RE5pRsyBr12jDnT8Qo2LkkkzOAw6//HI535aM+Z3KIRE9y
	 vAJGkEheN6Pl46pVOh8EsIUv2I8UCUG60X4ideaLZeOmvtsjnfGE8NFaNFBBr4ILfR
	 6EMpGdOuz3BZhcW3U+X4lIxDyu1m9CQec9SLqdkagW6BgYIOiOpugHDW2c2ohw7qRf
	 35nUxSoDbEnWT8q93VIWUswRR5WVO5gWmrP8fbXNSNTf6VRj9qLMH9K54RevDXr6L5
	 8VY6pTjEyKfgg==
Message-ID: <sashiko-outbox-272204@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 7/9] dmaengine: dw-axi-dmac: serialize interrupt
 status with channel reuse
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-7-ee1f07a2d5fc@gmail.com>
References: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
 <20261215-submit-dw-axi-dma-stop-pause-v1-v10-7-ee1f07a2d5fc@gmail.com>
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
Date: Wed, 16 Dec 2026 05:46:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: dw-axi-dmac: unconditional channel locking in
  dw_axi_dma_interrupt()
--

commit c77edca87f6414692fc58fe8a59993fae83373f9
Author: James Hilliard <james.hilliard1@gmail.com>

dmaengine: dw-axi-dmac: serialize interrupt status with channel reuse

This commit moves chan->vc.lock acquisition out of the completion and error
helpers into dw_axi_dma_interrupt() so channel interrupt status is read,
cleared, and processed under the lock. It also clears all channel interrupt
status on termination and initializes virtual channels before requesting IR=
Qs.

> diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma=
/dw-axi-dmac/dw-axi-dmac-platform.c
> index 3ea291e8a5530..61880143468a7 100644
> --- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> +++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c

[ ... ]

> @@ -1178,6 +1173,7 @@ static irqreturn_t dw_axi_dma_interrupt(int irq, vo=
id *dev_id)
>  	/* Poll, clear and process every channel interrupt status */
>  	for (i =3D 0; i < dw->hdata->nr_channels; i++) {
>  		chan =3D &dw->chan[i];
> +		spin_lock_irqsave(&chan->vc.lock, flags);
>  		status =3D axi_chan_irq_read(chan);
>  		/* Leave suspension status for the pause and resume paths. */
>  		status &=3D ~DWAXIDMAC_IRQ_SUSPENDED;
> @@ -1190,6 +1186,7 @@ static irqreturn_t dw_axi_dma_interrupt(int irq, vo=
id *dev_id)
>  			axi_chan_handle_err(chan, status);
>  		else if (status & DWAXIDMAC_IRQ_DMA_TRF)
>  			axi_chan_block_xfer_complete(chan);
> +		spin_unlock_irqrestore(&chan->vc.lock, flags);
>  	}
> =20
>  	/* Re-enable interrupts */

[Severity: Medium]
Can taking chan->vc.lock unconditionally for every channel here stall
dw_axi_dma_interrupt() behind unrelated channels?

dma_chan_terminate_all() holds chan->vc.lock across read_poll_timeout_atomi=
c()
for up to 50 ms in 1 ms steps. While that runs on one CPU, any completion on
another channel or shared IRQ spins in hardirq context on that lock with all
controller interrupts disabled.

This can stall unrelated active channels and shared-IRQ devices for tens of
milliseconds, and adds cross-channel lock contention on every interrupt.

Checking DMAC_INTSTATUS or peeking (axi_chan_irq_read(chan) &
~DWAXIDMAC_IRQ_SUSPENDED) before taking chan->vc.lock, then re-reading and
clearing status under the lock only when non-zero, would keep the same
serialization without locking non-pending channels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-dw-=
axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com?part=3D7
