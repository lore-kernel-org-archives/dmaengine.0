Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323075;
	b=iFx0e+IB3HpB5CAIFuNkdJPXjCtw5gbW3P5PwIC7QcutnwfvR2FSH1JraAwv5YKqr2IC
	 vDk4hq29+Ml/8zJ/JpO+Aa+r7yQRuvDcx+k60gBusBaLYvqKi03Igs5N1d7Q34Kv4FyC3
	 MeJ6NcztuUZLa9ElYADyZx2x6aIklIyKlhVp/3ypaiXVRECu/qphwFVLxNTrULJagnFCV
	 lC93tFCW/NjzL4wM6TrzRcRbfY91S+tOOM7jiSt7g86zhMbC2uVD+f+b4le1Z8QUckS+3
	 1FKPaKOd5NV4N+Z0J62p8rKS1NrBRjUWxk5jLtLNKcJ+mN2P2wcSP5XFJlWzB1j9GJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323075;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=naOpCdjsnAfJ1RJez2fIcJWSXg3KIXHrBcrJaNBnoQM=;
	b=DHxGf5+a56qUGlzd6OYBogRo9whe4bgvn1jE4cftyAUQ49XA+/WzjedfJ89318d9YtRe
	 M+gtUEiYNi2A69soTVpeozigoaLpHpxCmSUtdwOd067IQz0ITg6cdLVlluyF/7qbObNBO
	 QjKW3CiEuGAijV+wSe0U7KS8vJsXUq5tpAcy0m9W1zuIEDnwmYV1IA8QCtI3RLs92KZYy
	 6XtjtDh1vPMKaJdSYXL49kcbO10l+P5tSn0Kzy+NlIRL9ToGp+UZJIX3tROnwVyHhc0PS
	 FfbC+jBNfi3MI5F0Q+a9ozfgzrET/AJfUrn40GhinVCqSvfUy0qyIzPL/RDhoknsDBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5ZVLeKQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC2A2606A31F
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 08:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5ZVLeKQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AD281F00936;
	Tue, 15 Dec 2026 08:24:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323075;
	bh=naOpCdjsnAfJ1RJez2fIcJWSXg3KIXHrBcrJaNBnoQM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M5ZVLeKQ3rbaV5yW9XfmfBNv2t68pd+jVzELLI5DrP+KU6PiNMuk1AYMy1p910/tN
	 gUgajbovL7XzWN45z2YLRv0jFaQEpqssK25xpZrwWkbP+OxyJKnY1v235+CrbIYWXO
	 fHTMwZhenJsiPXt9Nfmx3Lm8PEtjyGRvirAG/Pbg0VT36x5nA+0l05hKWG3dZ/wTkd
	 Zb6wojQDhImfSt0z4V5ajAAUKSlaBKkbM6yCLdPxCRg+RJqWYja2RV2ri8oMnLfuuV
	 /VBa3/WsSUdPppJlWTVT1M/k6XkxMrJbOsgM7ABp2rbN1RrH+AsGgPC43qiteW3sxx
	 CboyKnwbjRscw==
Message-ID: <sashiko-outbox-270196@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] dmaengine: ti: omap-dma: Bring back errata i378
 workaround
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thomas Zhang" <zht_304@163.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261215080558.479620-3-zht_304@163.com>
References: <20261214053147.372439-1-zht_304@163.com>
 <20261215080558.479620-1-zht_304@163.com>
 <20261215080558.479620-3-zht_304@163.com>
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
Date: Tue, 15 Dec 2026 08:24:34 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] dmaengine: omap-dma: omap_dma_abort() omits drain, i541, mb(),
  and link clear
- [Medium] dmaengine: omap-dma: stale IRQSTATUS_L1 re-latching before
  omap_dma_abort()
- [Medium] dmaengine: omap-dma: cyclic abort in omap_dma_callback()
  leaves broken state
- [Low] dmaengine: omap-dma: OMAP2_DMA_TRANS_ERR_IRQ abort gated on
  DMA_ERRATA_i378
- [Low] dmaengine: omap-dma: commit message omits new abort and cyclic
  halt behavior
- [Low] dmaengine: omap-dma: polled transfer errors reported as
  DMA_COMPLETE
--

commit 888d32c40701e8d970c18eebddb2123d044e035c
Author: Thomas Zhang <zht_304@163.com>

> dmaengine: ti: omap-dma: Bring back errata i378 workaround
>
> Errata i378 requires software to explicitly disable the channel
> after a transaction error. That workaround was lost when the IRQ
> handling moved into the dmaengine driver; DMA_ERRATA_i378 is still set
> up in arch/arm/mach-omap2/dma.c but has no consumer left.
> So bring it back.
>
> Fixes: 6ddeb6d84459 ("dmaengine: omap-dma: move IRQ handling to omap-dma")
>
> Signed-off-by: Thomas Zhang <zht_304@163.com>

[Severity: Low]
Does this commit message understate the behavioral changes?

The legacy handler removed in 755cbfd8cf89 ("ARM: OMAP2+: Drop sdma
interrupt handling for mach-omap2") only cleared CCR_ENABLE and still
invoked the channel callback.  This patch also adds DMA_TRANS_ABORTED
and residue reporting for non-cyclic transfers, silently halts cyclic
channels without notifying clients, and introduces a stripped-down
omap_dma_abort() helper instead of reusing omap_dma_stop().

> diff --git a/drivers/dma/ti/omap-dma.c b/drivers/dma/ti/omap-dma.c
> index 26103bde6a215..9a24c8ef97f38 100644
> --- a/drivers/dma/ti/omap-dma.c
> +++ b/drivers/dma/ti/omap-dma.c
> @@ -538,6 +538,18 @@ static int omap_dma_stop(struct omap_chan *c)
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

[Severity: High]
Can omap_dma_abort() cause DMA use-after-free or live register corruption
by returning before the channel finishes draining?

Unlike omap_dma_stop(), omap_dma_abort() only clears CCR_ENABLE and CICR
with relaxed writes.  It omits the DMA_ERRATA_i541 OCP_SYSCONFIG
DMA_IDLEMODE_NO_IDLE wrapper (needed on OMAP34xx CCR_TRIGGER_SRC channels
to avoid a standby hang during drain), omap_dma_drain_chan() to wait for
CCR_RD_ACTIVE | CCR_WR_ACTIVE to clear, mb(), and clearing
CLNK_CTRL_ENABLE_LNK on cyclic channels.

On non-cyclic transfers, omap_dma_callback() immediately calls
omap_dma_get_residue(), reprograms the channel via omap_dma_start_desc(),
and runs vchan_cookie_complete().  That allows vchan_complete() to return
linked-list t2_desc entries to od->desc_pool and lets the client unmap or
free its buffers while aborted sDMA transactions are still in flight.

On self-linked cyclic channels, leaving CLNK_CTRL_ENABLE_LNK armed can
also re-enable CCR_ENABLE if a block boundary finishes during drain.

[ ... ]

> @@ -614,19 +626,45 @@ static void omap_dma_callback(int ch, u16 status, v=
oid *data)

[ ... ]

> +	if (unlikely(status & OMAP2_DMA_TRANS_ERR_IRQ)) {
> +		dev_warn_ratelimited(c->vc.chan.device->dev,
> +			     "DMA error (csr 0x%04x) on channel %d\n",
> +			     status, ch);
> +		/*
> +		 * Errata i378: the channel is not disabled by the hardware after a
> +		 * transaction error, so make sure it is stopped before a new transfer
> +		 * gets programmed.
> +		 */
> +		if (od->plat->errata & DMA_ERRATA_i378) {
> +			omap_dma_abort(c);

[Severity: Medium]
Can a stale IRQSTATUS_L1 bit latched before omap_dma_abort() prematurely
complete the next queued descriptor?

omap_dma_irq() clears CSR and IRQSTATUS_L1 before calling
omap_dma_callback().  Because CCR_ENABLE and CICR are still active under
Errata i378 while omap_dma_callback() waits on c->vc.lock and logs via
dev_warn_ratelimited(), hardware can latch another interrupt into
IRQSTATUS_L1 before omap_dma_abort() disables the channel:

omap_dma_irq()
  omap_dma_get_csr(c)                /* clears CSR */
  omap_dma_glbl_write(IRQSTATUS_L1)  /* clears IRQSTATUS_L1 */
  omap_dma_callback()
    spin_lock_irqsave(&c->vc.lock)
    dev_warn_ratelimited(...)
    /* hw still active (i378): latches event in CSR and IRQSTATUS_L1 */
    omap_dma_abort(c)                /* clears CCR_ENABLE, CICR only */
    omap_dma_start_desc(c)           /* clears CSR, not IRQSTATUS_L1 */
  /* IRQ returns; pending IRQSTATUS_L1 immediately re-enters */
omap_dma_irq()
  csr =3D omap_dma_get_csr(c)          /* reads 0 */
  omap_dma_callback(..., 0, c)       <-- completes next desc early

Because omap_dma_callback() does not check completion bits in status,
status =3D=3D 0 falls through to the normal completion path and prematurely
completes the next descriptor or advances to the next SG entry (or fires
a spurious vchan_cyclic_callback() on a halted cyclic channel).  Clearing
CICR first and re-clearing CSR and IRQSTATUS_L1 after disabling the
channel would close this window.

> +			/* don't complete the cyclic descriptor */
> +			if (!c->cyclic) {
> +				d->vd.tx_result.result =3D DMA_TRANS_ABORTED;
> +				d->vd.tx_result.residue =3D omap_dma_get_residue(c, d);
> +				omap_dma_start_desc(c);
> +				vchan_cookie_complete(&d->vd);
> +			}

[Severity: Medium]
Does skipping completion on cyclic channels leave the channel state
inconsistent for tx_status, pause/resume, and teardown?

After omap_dma_abort(), the channel is stopped with CICR cleared, yet
c->desc stays non-NULL and no callback or error state is recorded.
omap_dma_tx_status() therefore continues returning DMA_IN_PROGRESS with a
frozen residue until an upper-layer timeout tears the stream down.

When omap_dma_terminate_all() or omap_dma_pause() later calls
omap_dma_stop(), the !(val & CCR_ENABLE) check returns -EINVAL early on
non-i541 and DMA_MEM_TO_DEV channels, skipping omap_dma_drain_chan(),
mb(), and clearing CLNK_CTRL_ENABLE_LNK.  On OMAP34xx DMA_DEV_TO_MEM
channels (DMA_ERRATA_i541 && val & CCR_TRIGGER_SRC), omap_dma_stop()
returns 0 instead, letting omap_dma_pause() and omap_dma_resume() restart
the aborted transfer.

[Severity: Low]
Does calling vchan_cookie_complete() on an aborted descriptor hide the
error from polled memcpy transfers?

omap_dma_prep_dma_memcpy() sets d->polled =3D true when DMA_PREP_INTERRUPT
is unset, but still enables CICR_TRANS_ERR_IE on OMAP2+.  Once
vchan_cookie_complete() advances chan->completed_cookie without a
callback_result handler, omap_dma_tx_status() and dma_sync_wait() return
DMA_COMPLETE with residue 0, discarding DMA_TRANS_ABORTED and the
computed residue.

> +			goto out;
>  		}
>  	}

[Severity: Low]
Should the descriptor abort and goto out be outside the DMA_ERRATA_i378
check?

Only explicitly clearing CCR_ENABLE is specific to Errata i378.  If
DMA_ERRATA_i378 is not set, a transaction error logs a warning and falls
through to the normal completion path (completing with DMA_TRANS_NOERROR
or starting the next SG entry); this is only masked because
arch/arm/mach-omap2/dma.c currently sets DMA_ERRATA_i378 unconditionally
on OMAP2+.  The OMAP2_DMA_TRANS_ERR_IRQ check is also not guarded by
!dma_omap1() even though BIT(8) is an OMAP2+ CSR bit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215080558.4796=
20-1-zht_304@163.com?part=3D2
