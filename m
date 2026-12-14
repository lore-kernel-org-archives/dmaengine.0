Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227442;
	b=MHNJtjsmIfiksgNNBoBIl40SStaiCoXQE40WAUlG7vY8NRB05SwbH1K5+r7LBKZDxJXI
	 KNW3d76WOggXcnaA97sFye03GczubLJfi34iEOOYkl69gYP2NZLYV/adqX8+7sMtlPYaP
	 J1hUnP7rItPqDDo7PPExCoTW+sM0TPIuCYQOEatEovY8jDkzl/wl3rhkdX0MJ0LuUFU7O
	 jSne6afSXfktvnNnGJ9s4QGKrNLAmrPBiRVlXHkimhlLHAvPVHYPR8RYnyGie2DMEIsiS
	 /j9T0AAzV0YEnTozMPQV6RrK10Lnb50qH2RZzYxXYzqY3dpJf3I7o4+A4Ow8U/XuikA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227442;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7WNOBDmYJ9ghuhRFLBnOp50U3S2OvxmcxcBxTmggpSw=;
	b=bjOnbYxaKLFaycW+lj4I424QyivHzlMV5qOO4BLkqEukBBcuvmwjBvmi6d4TLLOztSdU
	 oyzDWC4hzHrngfbdHXkg2BH/TlJJDxZlo6iqshX+M1kNQm4VUFKVwM/5E/jz901Z5k4ag
	 CAtkC0F9G7rsAXnpQ9y18Eu+tQiYp6MVRboxfGIWiznL76aftcxhseCFy5y6RaMfVjYb6
	 txaTd5XCIsjNTawHmD+vU7qNl1kPtTwkdileanIxEPOjeN2+kaShs0jbWdBrBVRF8IhbG
	 r20KgNJ1MHRHXUC+TvSIf0m/k5/Cq//AvESh7MnJoWl3OsAMT3ateVTiyh5sn71HgvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FR+caBoh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD77606A31D
	for <dmaengine@vger.kernel.org>; Mon, 14 Dec 2026 05:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FR+caBoh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6BD91F00936;
	Mon, 14 Dec 2026 05:50:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797227441;
	bh=7WNOBDmYJ9ghuhRFLBnOp50U3S2OvxmcxcBxTmggpSw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FR+caBohduwl1DOse1d75dJ3swJp4qwgb8yRx6/12J3RhAw7YJCwh+U6k8HAB17Io
	 uCqPhl8jJ4P+r+EYCsJ9E9H/21MYdnqJTfi3W2XINM4eAnuxIZTNeaU/IGW6zU6n9a
	 1aMmfEO4aFx/6nIkEDwucH4FpeuvAwzv7y7HAUSf9Kz4i88iGsRk7AhBRfQi0GmV3u
	 3+sPE798sR8TbezvSHhyl0hK1kRwx0Aag7OBn2vgz4fB/VGVlicOhqEmD8CgKC6tup
	 7/DtJESlk2Su2tBBGb2hcDavaKrzZeUGPgfTbyAslkx8W+5dadikFf+IL9KW8NAu9f
	 Vm+eXDCMAUp4g==
Message-ID: <sashiko-outbox-267858@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dmaengine: ti: omap-dma: Bring back errata i378
 workaround
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thomas Zhang" <zht_304@163.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261214053147.372439-1-zht_304@163.com>
References: <20261214053147.372439-1-zht_304@163.com>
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
Date: Mon, 14 Dec 2026 05:50:41 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dmaengine: ti: omap_dma_callback() skips errata i378 abort on
  cyclic transfers
- [Medium] dmaengine: ti: omap_dma_abort() omits FIFO drain, i541
  handling, and mb()
- [Medium] dmaengine: ti: IRQSTATUS_L1 cleared before omap_dma_abort()
  causes spurious IRQ
- [Low] dmaengine: ti: omap_dma_callback() leaves tx_result.residue zero
  on abort
--

commit b2fb5e4464d2268915da57b5738db0a57970a219
Author: Thomas Zhang <zht_304@163.com>

dmaengine: ti: omap-dma: Bring back errata i378 workaround

This commit adds omap_dma_abort() and calls it from omap_dma_callback()
on OMAP2_DMA_TRANS_ERR_IRQ when DMA_ERRATA_i378 is set, disabling the
channel and aborting the current descriptor before starting the next one.

> diff --git a/drivers/dma/ti/omap-dma.c b/drivers/dma/ti/omap-dma.c
> index 93b6a46820854..bfec6997d811d 100644
> --- a/drivers/dma/ti/omap-dma.c
> +++ b/drivers/dma/ti/omap-dma.c
> @@ -536,6 +536,18 @@ static int omap_dma_stop(struct omap_chan *c)
>  	return 0;
>  }
> =20
> +static void omap_dma_abort(struct omap_chan *c)
> +{
> +	uint32_t val;
> +
> +	val =3D omap_dma_chan_read(c, CCR);
> +	val &=3D ~CCR_ENABLE;
> +	omap_dma_chan_write(c, CCR, val);
> +
> +	omap_dma_chan_write(c, CICR, 0);
> +	c->running =3D false;
> +}

[Severity: Medium]
Can omap_dma_abort() return while the channel still has active bursts or
FIFO data draining?

Unlike omap_dma_stop() right above it, omap_dma_abort() does not call
omap_dma_drain_chan(), omits the DMA_ERRATA_i541 NO_IDLE handling needed
on OMAP34xx source-triggered channels, clears CICR after CCR_ENABLE, and
skips mb() and CSR/CLNK_CTRL cleanup.

Because omap_dma_callback() immediately calls omap_dma_start_desc() and
vchan_cookie_complete(), the hardware can still access freed client DMA
buffers or linked-list t2_desc descriptors (DMA use-after-free) and
corrupt the newly programmed transfer.

Can this reuse omap_dma_stop() or share its drain and i541 handling?

[ ... ]

> @@ -612,19 +624,42 @@ static void omap_dma_callback(int ch, u16 status, v=
oid *data)
>  	struct omap_chan *c =3D data;
>  	struct omap_desc *d;
>  	unsigned long flags;
> +	struct omap_dmadev *od =3D to_omap_dma_dev(c->vc.chan.device);
> =20
>  	spin_lock_irqsave(&c->vc.lock, flags);
>  	d =3D c->desc;
> -	if (d) {
> -		if (c->cyclic) {
> -			vchan_cyclic_callback(&d->vd);
> -		} else if (d->using_ll || c->sgidx =3D=3D d->sglen) {
> +
> +	if (!d)
> +		goto out;
> +
> +	if (c->cyclic) {
> +		vchan_cyclic_callback(&d->vd);
> +	} else {
> +		if (unlikely(status & OMAP2_DMA_TRANS_ERR_IRQ)) {

[Severity: Medium]
Should the OMAP2_DMA_TRANS_ERR_IRQ check and errata i378 abort also run
for cyclic transfers?

omap_dma_prep_dma_cyclic() enables CICR_TRANS_ERR_IE and self-linking via
CLNK_CTRL_ENABLE_LNK on OMAP2+, where DMA_ERRATA_i378 applies to all
channels.  Because the error check is in the else branch, a transaction
error leaves the channel enabled and self-linked in hardware.

The client is then notified via vchan_cyclic_callback() with
DMA_TRANS_NOERROR as if a period completed normally.  Aborting a cyclic
channel will also need to clear CLNK_CTRL_ENABLE_LNK (as omap_dma_stop()
does) without freeing the descriptor via vchan_cookie_complete().

> +			dev_warn_ratelimited(c->vc.chan.device->dev,
> +				     "DMA error (csr 0x%04x) on channel %d\n",
> +				     status, ch);
> +			/*
> +			 * Errata i378: the channel is not disabled by the hardware after a
> +			 * transaction error, so make sure it is stopped before a new transfer
> +			 * gets programmed.
> +			 */
> +			if (od->plat->errata & DMA_ERRATA_i378) {
> +				omap_dma_abort(c);

[Severity: Medium]
Will clearing IRQSTATUS_L1 before omap_dma_abort() allow a spurious
interrupt to prematurely complete the next descriptor?

omap_dma_irq() clears CSR and IRQSTATUS_L1 before calling
omap_dma_callback(), while CCR_ENABLE and CICR are still set on an
errata-i378 channel, and dev_warn_ratelimited() runs before
omap_dma_abort():

<hardirq>                             sDMA
omap_dma_irq()
  omap_dma_get_csr(c)
  omap_dma_glbl_write(IRQSTATUS_L1)
  omap_dma_callback()
    dev_warn_ratelimited(...)
                                      raises another event on channel
                                      re-latches BIT(ch) in IRQSTATUS_L1
    omap_dma_abort(c)
    omap_dma_start_desc(c)            /* starts next descriptor d2 */
      omap_dma_clear_csr(c)           /* CSR cleared; IRQSTATUS_L1 stays */
omap_dma_irq() re-enters
  csr =3D omap_dma_get_csr(c)           /* reads 0 */
  omap_dma_callback(ch, 0, c)
    vchan_cookie_complete(&d2->vd)    <-- DMA use-after-free of d2

Because omap_dma_callback() does not check that a completion bit is set
in status, the csr =3D=3D 0 callback completes d2 while it is still running.
Clearing CSR and IRQSTATUS_L1 after stopping the channel (and before
omap_dma_start_desc()) avoids this.

> +				d->vd.tx_result.result =3D DMA_TRANS_ABORTED;
> +				omap_dma_start_desc(c);
> +				vchan_cookie_complete(&d->vd);

[Severity: Low]
Does this leave d->vd.tx_result.residue at 0 on an aborted transfer?

omap_dma_probe() advertises DMA_RESIDUE_GRANULARITY_BURST on OMAP2+, so
callback_result clients expect tx_result.residue to report untransferred
bytes.  Here it stays 0, and omap_dma_start_desc() overwrites the channel
position registers before vchan_cookie_complete() runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214053147.3724=
39-1-zht_304@163.com?part=3D1
