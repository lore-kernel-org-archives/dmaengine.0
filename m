Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079464;
	b=wInUAwSEnxsjbXLcmigJkk2VXjMPi+8RDPJJZxXyfwb7BLB8rTJBtOO1JN3tDllRG28j
	 huIO2sFlPGloNhc3xR44u/DgN/Y/qnG8Iw7Oy++13pbQAUQXNJXQkQ2uYq52iqvCvEdOz
	 YgAwB9lju3it5aYVG4bJQ2EHRiH6jnQJrPOQ2inSjuBQLenbUZtaH3sZk8BBRk08c2s+w
	 rSoTkb3yfS14q12K8baDJgM9foNHrFaWQj5xc7n0otQ9qJxXo28CaM2J7CM1igNofIovd
	 QXmKTu5SmZZWFSPNabTcTqYhAYxmJfwJFr+Zk8agdBcXj0W2o8q6CXVxq62dWdTECyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079464;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P7H5eJ6btll9kIsNC21Hdq9Jz9qewYggF58AcvyrMYo=;
	b=xB1hz7obJamp4C2dnQMf3YB3pXb2dtCDe99Ve4jxZHHzT785CtDtr7U2tUzOqaepumoW
	 L4cx5hKtgoPPNKgka0z5/DpbotqeDZHITIngGbBHfNAYEuhtdXGnTqRrh+BsfVaJ70uI2
	 SKgvW17ehDFL7BC1rBlPLGdv5HppvmA5AWoeYAtwNRHyi9c5fj30eouxOBZmxRXRTKREJ
	 Mt7W1B8C/Moj5sIwelCJ+DhivQT9YxfU3oEdu4oleZ5k0L2WJfeddgXhhDbFi67leilZQ
	 hgYwiMDdNxxYCY/E8s9tbEQLzYGJoGfTF85wbsPYFSeTb0ajqXLTxUJeUFVy1UV7Ccg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VAhht7EC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FF2606A31A
	for <dmaengine@vger.kernel.org>; Thu, 24 Dec 2026 02:31:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VAhht7EC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AF631F000D9;
	Thu, 24 Dec 2026 02:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798079464;
	bh=P7H5eJ6btll9kIsNC21Hdq9Jz9qewYggF58AcvyrMYo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VAhht7ECvF5Ma0d2MzbyblbIDbTBzbyFiKAKnMCekC90bvkLo14UbUYQqP5tMJGmj
	 /ghWGDgzzP9v2+j1Zsu1hLO9swwEoYoKkvPZJhmEnpmJ4+K8s3eIpl58rFpFA9Yrdx
	 S0BDi0F1++lGMQt77SBxJamSYt+GG5eha+N77Z8VNejWkoEjLfXXPcffAy78SbwuGV
	 CvxCu6GAo6zsn5/8KDZXmBnMKWVPu9kJmo5kWeklKSjmSeuMB1t5MIN0vX686mGKMX
	 gQ1D9pu6ki/aQ+wfSAhw9RarelvkOSmku0pCtccyeCTyCT3R5E1tXGe/4KpEhj4D2y
	 hsKqIDJXppqYw==
Message-ID: <sashiko-outbox-286761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] dmaengine: ti: omap-dma: Restore errata i378
 workaround
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thomas Zhang" <zht_304@163.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261224021642.101863-1-zht_304@163.com>
References: <20261224021642.101863-1-zht_304@163.com>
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
Date: Thu, 24 Dec 2026 02:31:03 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dmaengine: omap-dma: i378 clears CCR_ENABLE after CSR and
  IRQSTATUS_L1
- [Medium] dmaengine: omap-dma: i378 clear skips i541, FIFO drain, and
  mb()
- [Medium] dmaengine: omap-dma: i378 cyclic clear breaks omap_dma_stop()
  teardown
--

commit ec93d4609011dff23d3813a438e87240167103ae
Author: Thomas Zhang <zht_304@163.com>

dmaengine: ti: omap-dma: Restore errata i378 workaround

This commit restores the OMAP2+ erratum i378 workaround by clearing
CCR_ENABLE and c->running in omap_dma_callback() when
OMAP2_DMA_TRANS_ERR_IRQ is reported.

Link: https://www.ti.com/lit/er/swpz009q/swpz009q.pdf#page=3D27

> diff --git a/drivers/dma/ti/omap-dma.c b/drivers/dma/ti/omap-dma.c
> index 93b6a46820854..153ebcfd771f3 100644
> --- a/drivers/dma/ti/omap-dma.c
> +++ b/drivers/dma/ti/omap-dma.c
> @@ -610,10 +610,21 @@ static void omap_dma_start_desc(struct omap_chan *c)
>  static void omap_dma_callback(int ch, u16 status, void *data)
>  {
>  	struct omap_chan *c =3D data;
> +	struct omap_dmadev *od =3D to_omap_dma_dev(c->vc.chan.device);
>  	struct omap_desc *d;
>  	unsigned long flags;
> =20
>  	spin_lock_irqsave(&c->vc.lock, flags);
> +
> +	/* Erratum i378: disable the channel after a transaction error. */
> +	if (unlikely(status & OMAP2_DMA_TRANS_ERR_IRQ) &&
> +	    (od->plat->errata & DMA_ERRATA_i378)) {
> +		u32 ccr =3D omap_dma_chan_read(c, CCR);
> +
> +		omap_dma_chan_write(c, CCR, ccr & ~CCR_ENABLE);
> +		c->running =3D false;
> +	}
> +
>  	d =3D c->desc;
>  	if (d) {
>  		if (c->cyclic) {

[Severity: Medium]
Can clearing CCR_ENABLE here, after omap_dma_irq() has already cleared CSR
and IRQSTATUS_L1, allow a re-latched interrupt to trigger a duplicate
omap_dma_callback()?

omap_dma_irq() clears CSR via omap_dma_get_csr() and clears IRQSTATUS_L1
before calling omap_dma_callback(), which then waits on c->vc.lock before
disabling the channel.  While CCR_ENABLE is still set, the faulting channel
can re-assert CSR and IRQSTATUS_L1.

If omap_dma_callback() then starts the next segment or descriptor,
omap_dma_start() clears CSR without clearing IRQSTATUS_L1, so omap_dma_irq()
re-enters and invokes omap_dma_callback() a second time (even with csr =3D=
=3D 0),
prematurely advancing c->sgidx or completing the next descriptor.  Clearing
CCR_ENABLE before clearing CSR and IRQSTATUS_L1 (or clearing both status
registers again after disabling the channel) would avoid this.

[Severity: Medium]
Does clearing CCR_ENABLE directly here skip the DMA_ERRATA_i541 handling,
FIFO drain, and mb() that omap_dma_stop() performs when disabling an active
channel?

DMA_ERRATA_i378 is set on all OMAP2+ SoCs.  Without omap_dma_drain_chan()
and mb(), falling through to vchan_cookie_complete() lets
omap_dma_desc_free() free active t2_desc descriptors and lets clients unmap
buffers while the FIFO is still draining.

On OMAP34xx source-synchronized channels this also bypasses DMA_ERRATA_i541
standby avoidance, and omap_dma_busy() only checks CCR_ENABLE, so cluster PM
idle can proceed while CCR_RD_ACTIVE or CCR_WR_ACTIVE remain set.

[Severity: Medium]
On cyclic channels, does clearing CCR_ENABLE here break later teardown in
omap_dma_stop()?

After this path runs, c->desc remains set, c->paused is false, and
CLNK_CTRL_ENABLE_LNK stays armed.  A later omap_dma_stop() sees
!(val & CCR_ENABLE) and returns -EINVAL early, skipping
omap_dma_drain_chan(), mb(), and clearing CLNK_CTRL_ENABLE_LNK.

omap_dma_terminate_all() ignores that -EINVAL and frees descriptors while
self-linking stays armed without a FIFO drain.  omap_dma_pause() returns
-EINVAL after omap_dma_stop() has already zeroed CICR, leaving c->paused
false.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224021642.1018=
63-1-zht_304@163.com?part=3D1
