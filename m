Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557877;
	b=P8ZPtBwyb6CQGO7OFPe7HfFQ7P7FlBnIH96hXhS0MpxD/T4TSrjNttiZuoYJdUJBCy3w
	 nM5R7ekwti4njW2Le6xZLN/N8GCE9lH2Ni2zTD+r7rTAZeCCu8VvHWAU/WdJZZMki+Dtf
	 TN2kr0AkpN/lVilFhg7g2yRFNiZMoMgJ6IRsWbPlEDjl/b2/YiCQyun58vEP992bA0l8D
	 LAwVuu1CYI01tPha/DWzH/Cu4rgrhpczzZZ8mSLI3JduKUlcttuX5i/AsLnm/M5JdsOhe
	 mHNmgamWewslaxKRwoa62yzyyYm4IM6mFbZhuYN3sVi9RUkSsAxON5u8EizygfCSAxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557877;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gIcwpkZwIfvC0oCB4j0CKcjGGgHsepO6P5SUihQKmVQ=;
	b=PyrgYmpnwbLTuU4l9XLz28DdbgmQ/rXwGM2ZkuZs3Bq2jAZnraCAvttolDEpEQ2y7HSw
	 kQCWlHymH2gZ7gdqzBRuwRdly7DLdXaw++MK+4zCjKqnMwP3rE9TnDQTj/+x2vlQ8ImX2
	 g5Vl3jQHHdZ4Lk06peDFyamTzvd7ZBX0ellAJWpE34Wh6av8hC2EEpQru27mLrx6SR7xh
	 THePMCfC7pvsJzkZxk1F46fF4TU90SUxSPDQhlO0C153ifPAwmdXJgtmFU9PEynWm2NI6
	 m4h5E5wgLI7/aojjFSCouFEuwPaAM+bHGggI4QEt+IB+6KEdE2ZGuy1UjTjcQNCzgFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GToIB29K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 313F9606A31F
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GToIB29K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 924FC1F000D9;
	Tue, 29 Dec 2026 15:24:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798557876;
	bh=gIcwpkZwIfvC0oCB4j0CKcjGGgHsepO6P5SUihQKmVQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GToIB29Kp7ChI9ZGvL/HT1nUOJF1g4bKYW9z9LPDqTQH3mqXvK48W95W6cF0O4jvC
	 3/kGVbvi9cbFfQknvMGgU9pWseDfcRCJLmwpxBw970ZNVdSJTlXodIKXJyhsY/MHVb
	 U+khWCqpteVv9iyrvp2b6h2s6k9IxAdR/IoHQJL/9qLC7NPDA1yrpvNTSGQbm+kXmS
	 b/F1cEd5DglxL3WzogxApAJOPM40oX7FMQgBLamut1tUA5Oopo49iE8KHGIjiswA1H
	 Vlghtw8hRnSmZayplifKoWCRj/A/SwOEU+oIzvCUozb2WqIdIRCbuVphgdyoKmi/Wf
	 jqrRYfAuo6irg==
Message-ID: <sashiko-outbox-291724@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 22/29] dmaengine: zynqmp-dma: switch completion
 tasklet to dmaengine BH
Reply-To: sashiko-reviews@lists.linux.dev
To: "Allen Pais" <allen.lkml@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <855ec52ed8add146264594a849a34dff74b2b7d7.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
 <855ec52ed8add146264594a849a34dff74b2b7d7.1798555165.git.allen.lkml@gmail.com>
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
Date: Tue, 29 Dec 2026 15:24:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: zynqmp-dma: BH scheduled before chan->idle and
  chan->err update
--

commit 87ba8237d09df861ed942cea152112a943bea267
Author: Allen Pais <allen.lkml@gmail.com>

dmaengine: zynqmp-dma: switch completion tasklet to dmaengine BH

This commit replaces the per-channel tasklet in the ZynqMP DMA driver with
the shared dmaengine BH workqueue helpers.

> diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_=
dma.c
> index 3b7dfa53f9725..64ccab1cc0ee6 100644
> --- a/drivers/dma/xilinx/zynqmp_dma.c
> +++ b/drivers/dma/xilinx/zynqmp_dma.c

[ ... ]

> @@ -743,7 +741,7 @@ static irqreturn_t zynqmp_dma_irq_handler(int irq, vo=
id *data)
> =20
>  	writel(isr, chan->regs + ZYNQMP_DMA_ISR);
>  	if (status & ZYNQMP_DMA_INT_DONE) {
> -		tasklet_schedule(&chan->tasklet);
> +		dmaengine_schedule_bh(&chan->common);
>  		ret =3D IRQ_HANDLED;
>  	}
> =20
> @@ -752,7 +750,7 @@ static irqreturn_t zynqmp_dma_irq_handler(int irq, vo=
id *data)
> =20
>  	if (status & ZYNQMP_DMA_INT_ERR) {
>  		chan->err =3D true;
> -		tasklet_schedule(&chan->tasklet);
> +		dmaengine_schedule_bh(&chan->common);
>  		dev_err(chan->dev, "Channel %p has errors\n", chan);
>  		ret =3D IRQ_HANDLED;
>  	}

[Severity: Medium]
Can scheduling the BH here race with the chan->idle and chan->err updates
below it?

Previously, tasklet_schedule() queued the tasklet on the local CPU, so it
could not run until zynqmp_dma_irq_handler() returned.  With
dmaengine_schedule_bh(), queue_work() redirects chan->bh_work to another
CPU's BH pool if zynqmp_dma_do_tasklet() is already running there:

CPU0                              CPU1
                                  bh_worker()
                                    zynqmp_dma_do_tasklet() (earlier IRQ)
zynqmp_dma_irq_handler()
  dmaengine_schedule_bh()
    queue_work() -> CPU1 pool
                                  bh_worker()
                                    zynqmp_dma_do_tasklet()
                                      if (chan->idle)  <-- sees false
  if (status & ZYNQMP_DMA_DONE)
    chan->idle =3D true;

When CPU1 sees chan->idle as false, it skips zynqmp_dma_start_transfer(),
leaving queued transfers on chan->pending_list stalled with the hardware
idle and no BH or IRQ pending.  Similarly, if ZYNQMP_DMA_INT_ERR is also
set, CPU1 can see chan->err as false and skip zynqmp_dma_reset().

Updating chan->idle and chan->err under chan->lock before calling
dmaengine_schedule_bh() (and reading them under the same lock in
zynqmp_dma_do_tasklet()) would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798555165.gi=
t.allen.lkml@gmail.com?part=3D22
