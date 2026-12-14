Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246904;
	b=uoa9rfcb8V/gfsV7JiKf0Jh2o5R8GhYaishbUnsQNbrQZi9mOXKKY8VBNsTxi54vzVXg
	 BEAENU0SAoJUnzAZ3etPyGJ3hNYexb0KS10dWU62dj1Et6F386RVD3GiI9AQr63OtXQKh
	 +VOzmwEwff3+oY5VGndAfJOY96W8w3ulkqa/R2dpsLysLpSinqB/fbce+d2OYapmAG84o
	 PuGpJl8ldkA0x80LY/hb4Sp2e/uDCteh+AE1uOPRNdtzVhLYCxT9kkoc1ZR7ZG33GvvEh
	 OZ3XWbcUDqRS5ZPSs3zdHw7u2yOVi3z+UIVsoyvCis4ziHxC/iw2LU9egFRRWxi1PKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246904;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=92H8hgi91FIfwwyxtp+Gi5x0cHye/xMoRX/Dpb6g4p4=;
	b=shNWGZSwK76LFCOqSgy6XDoFjeFjfGVEj+DNSp9Gmuw22GZ4uFiaUSK0/LrtbBtrJqhN
	 l3J9SqhVDY6LBmF8aQZdkk4mHfRFfiztbcePIkBAxRIaAFN4zV2Fn8Iy1ck5hmojB1sqI
	 QfQCuC6XLsQpzaj90O1wFPbBibZarw9TdcI8un0WH1SLyRI6a0O8GarVqIxkCGe1daisN
	 1xQtP4qhk4Oi8rbau+3fAsKBQNqmF202BOaPxgPXWSdXBxO4Rqbjazof8MP58s1WfeCw5
	 c7ksWBkFfw3yiwedjNZpQ4nPw4KG0kq9B4+TWfR8SYeubA/zcfM8lR905guyoFSs+IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnHZprxR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937E8606A6A3;
	Mon, 14 Dec 2026 11:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnHZprxR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1048E1F01565;
	Mon, 14 Dec 2026 11:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246904;
	bh=92H8hgi91FIfwwyxtp+Gi5x0cHye/xMoRX/Dpb6g4p4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RnHZprxRhxInFCLie0qaDyqktOxxy6hjfqghjJ2lex/TVIYCejVDYzPrKwrl9dv05
	 4qAUCdU581c/Es3Y1eOAtRJrVluel+4PG+55LFWCjHrpbX/oRm3f8CTDPkX2PsmUxW
	 k/saKf/CfJxs7Y/hywa+K0nyW0aVyX3iUSIPSHuV7sQGe/hC1pAU1HBckr7ze1Wusn
	 Y1ldFGV4HH5mYbaczoqO1PdrweMDvRcASMn0vunt0PNKS8mhtuwGwcdEvAGvdEDWI5
	 iBXYxN55Ngg2fmiGTTySlKp9E6/Z9sJV99qFEBljLkkaon+WXaUjIpZxdZQi8KP9Io
	 W8fXa60XASM5g==
Message-ID: <sashiko-outbox-268412@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 13/15] dmaengine: arm-dma350: Add cyclic transfers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jelly Jia" <jelly.jia@cixtech.com>
Cc: devicetree@vger.kernel.org, dmaengine@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261214105632.1938335-14-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
 <20261214105632.1938335-14-jelly.jia@cixtech.com>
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
Date: Mon, 14 Dec 2026 11:15:03 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] dmaengine: arm-dma350: d350_prep_dma_cyclic() ignores
  DMA_PREP_INTERRUPT
- [Medium] dmaengine: arm-dma350: d350_get_cyclic_residue() link-reload
  read race
- [Medium] dmaengine: arm-dma350: unbounded period count in
  d350_prep_dma_cyclic()
- [Medium] dmaengine: arm-dma350: O(periods) scan and redundant IRQ
  residue read
- [Low] dmaengine: arm-dma350: cyclic error vd->tx_result race and
  dropped result
--

commit 36a752b0410de6407c34a63e9b48b8b35315c510
Author: Jelly Jia <Jelly.Jia@cixtech.com>

dmaengine: arm-dma350: Add cyclic transfers

This commit adds cyclic peripheral DMA transfer support to the Arm DMA-350
driver by building a linked command ring and computing cyclic residue from
the hardware link pointer and transfer count registers.

Link: https://lore.kernel.org/axMZG43wX_tu2Qu7@SMW015318/

> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index dea89099aa3f6..2baa6b7a1dee1 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c

[ ... ]

> @@ -662,6 +665,59 @@ d350_prep_slave_sg(struct dma_chan *dchan, struct sc=
atterlist *sgl,
>  	return NULL;
>  }
> =20
> +static struct dma_async_tx_descriptor *
> +d350_prep_dma_cyclic(struct dma_chan *dchan, dma_addr_t buf_addr,
> +		     size_t buf_len, size_t period_len,
> +		     enum dma_transfer_direction direction, unsigned long flags)
> +{
> +	struct d350_chan *dch =3D to_d350_chan(dchan);
> +	struct d350_desc *desc;
> +	dma_addr_t dev_dma_addr;
> +	enum dma_slave_buswidth width;
> +	size_t period;
> +	u32 maxburst;
> +
> +	if (!buf_len || !period_len || buf_len % period_len ||
> +	    buf_len > U32_MAX || !is_slave_direction(direction))
> +		return NULL;
> +
> +	desc =3D kzalloc(struct_size(desc, cmds, buf_len / period_len), GFP_NOW=
AIT);
> +	if (!desc)
> +		return NULL;
> +
> +	desc->direction =3D direction;
> +	if (d350_slave_params(dch, desc, &dev_dma_addr, &width, &maxburst))
> +		goto err_free_desc;
> +
> +	if (!IS_ALIGNED(buf_addr | dev_dma_addr | period_len, width))
> +		goto err_free_desc;
> +
> +	desc->bytes =3D buf_len;
> +	desc->period_len =3D period_len;
> +	desc->periods =3D buf_len / period_len;
> +	desc->cyclic =3D true;
> +
> +	if (d350_alloc_cmds(dchan, desc, desc->periods))
> +		goto err_free_desc;

[Severity: Medium]
Should d350_prep_dma_cyclic() bound the period count before allocating
desc and the command ring?

dmaengine_pcm_set_runtime_hwparams() leaves periods_max at UINT_MAX and
buffer_bytes_max at SIZE_MAX, so ALSA userspace can pass a large buffer
with small periods into dmaengine_prep_dma_cyclic().  When
struct_size(desc, cmds, buf_len / period_len) exceeds KMALLOC_MAX_SIZE,
kzalloc(..., GFP_NOWAIT) without __GFP_NOWARN triggers WARN_ON_ONCE_GFP()
in ___kmalloc_large_node().  Even smaller period counts run large atomic
dma_pool_alloc() loops and long IRQ-disabled scans in
d350_get_cyclic_residue().

Enforcing an upper bound on periods (and validating d350_slave_params()
and alignment before allocating desc) would avoid both.

> +	for (period =3D 0; period < desc->periods; period++) {
> +		dma_addr_t mem =3D buf_addr + period * period_len;
> +		dma_addr_t next =3D desc->cmds[(period + 1) % desc->periods].dma;
> +
> +		d350_fill_slave_cmd(dch, desc, desc->cmds[period].cmd, mem,
> +				    dev_dma_addr, period_len, true, next,
> +				    direction, width, maxburst, CH_CTRL_DONETYPE_CMD);
> +	}

[Severity: Medium]
Does this ignore DMA_PREP_INTERRUPT by hardcoding CH_CTRL_DONETYPE_CMD?

Callers such as dmaengine_pcm_prepare_and_submit() omit DMA_PREP_INTERRUPT
when no_period_wakeup is enabled while still setting desc->callback.
Because d350_alloc_chan_resources() always enables CH_INTREN_DONE and
d350_irq() unconditionally calls vchan_cyclic_callback(), every period
still triggers a hardware DONE interrupt and client wakeup.  Selecting
CH_CTRL_DONETYPE_NONE when DMA_PREP_INTERRUPT is clear would suppress
period interrupts while keeping residue queries and CH_INTREN_ERR working.

[ ... ]

> @@ -908,6 +964,74 @@ static u32 d350_desc_bytes(struct d350_desc *desc)
>  	return desc->bytes;
>  }
> =20
> +static u32 d350_get_cyclic_residue(struct d350_chan *dch)
> +{

[ ... ]

> +	do {
> +		linkaddrhi =3D readl_relaxed(dch->base + CH_LINKADDRHI);
> +		linkaddr =3D readl_relaxed(dch->base + CH_LINKADDR);
> +		hi_new =3D readl_relaxed(dch->base + CH_LINKADDRHI);
> +		if (linkaddrhi !=3D hi_new)
> +			continue;
> +
> +		xsizehi =3D readl_relaxed(dch->base + CH_XSIZEHI);
> +		xsize =3D readl_relaxed(dch->base + CH_XSIZE);
> +		hi_new =3D readl_relaxed(dch->base + CH_XSIZEHI);
> +		if (xsizehi !=3D hi_new)
> +			continue;
> +
> +		/* Retry if the link changed while reading the remaining size. */
> +		lo_new =3D readl_relaxed(dch->base + CH_LINKADDR);
> +		hi_new =3D readl_relaxed(dch->base + CH_LINKADDRHI);
> +		if (linkaddrhi !=3D hi_new || linkaddr !=3D lo_new)
> +			continue;
> +
> +		next_cmd =3D (linkaddr & ~CH_LINKADDR_EN) |
> +			   ((u64)linkaddrhi << 32);
> +		for (next =3D 0; next < desc->periods; next++)
> +			if (next_cmd =3D=3D desc->cmds[next].dma)
> +				break;
> +		if (next =3D=3D desc->periods)
> +			continue;
> +
> +		remaining =3D FIELD_GET(CH_XY_DES, xsize) |
> +			    ((u64)FIELD_GET(CH_XY_DES, xsizehi) << 16);
> +		remaining <<=3D desc->tsz;
> +		if (remaining > desc->period_len)
> +			continue;
> +
> +		period =3D next ? next - 1 : desc->periods - 1;
> +		return desc->bytes - (period + 1) * desc->period_len + remaining;
> +	} while (--retries);

[Severity: Medium]
Can d350_get_cyclic_residue() pair the old period index with the newly
reloaded CH_XSIZE during a linked-command fetch?

In d350_fill_slave_cmd(), LINK_XSIZE and LINK_XSIZEHI precede four
configuration words and LINK_LINKADDR/LINK_LINKADDRHI.  When period P
finishes and d350_irq() queries residue while hardware loads command
P + 1, CH_XSIZE/CH_XSIZEHI may already be reloaded to period_len before
CH_LINKADDR/CH_LINKADDRHI update.  Both stability checks pass, period
still resolves to P, and the returned residue is inflated by a full
period_len, making the reported DMA position jump backwards.

For periods where (period_len >> desc->tsz) >=3D 65536, reading between the
LINK_XSIZE and LINK_XSIZEHI reloads can also observe xsizehi =3D=3D 0 with =
the
new xsize and drop the upper 16 bits of remaining.

[ ... ]

> @@ -1082,18 +1206,26 @@ static irqreturn_t d350_irq(int irq, void *data)
>  		else
>  			vd->tx_result.result =3D DMA_TRANS_ABORTED;
> =20
> -		residue =3D d350_get_sg_residue(dch);
> +		residue =3D d350_get_active_residue(dch);
>  		vd->tx_result.residue =3D residue;
>  		dch->status =3D DMA_ERROR;
>  		dch->residue =3D residue;
>  		dch->desc =3D NULL;
> -		vchan_cookie_complete(vd);
> +		if (desc->cyclic)
> +			vchan_terminate_vdesc(vd);
> +		else
> +			vchan_cookie_complete(vd);

[Severity: Low]
Can writing vd->tx_result for an errored cyclic descriptor race with
vchan_complete()?

vchan_terminate_vdesc() moves vd to desc_terminated without scheduling
vc->task, so vd->tx_result is never delivered for cyclic errors.  At the
same time, a prior period callback already dequeued in vchan_complete()
reads vd->tx_result outside vc->lock:

CPU0 (vchan_complete)             CPU1 (d350_irq)
spin_lock_irq(&vc->lock)
vd =3D vc->cyclic
vc->cyclic =3D NULL
spin_unlock_irq(&vc->lock)
                                  guard(spinlock)(&dch->vc.lock)
                                  vd->tx_result.result =3D ...
dmaengine_desc_callback_invoke    vd->tx_result.residue =3D ...  <-- data r=
ace
  (&cb, &vd->tx_result)

If a cyclic client uses callback_result, it can observe a torn result and
residue.  Only populating vd->tx_result for non-cyclic descriptors avoids
both the dead write and the data race.

>  	} else {
> -		dch->status =3D DMA_COMPLETE;
> -		dch->residue =3D 0;
> -		dch->desc =3D NULL;
> -		vchan_cookie_complete(vd);
> -		d350_start_next(dch);
> +		if (desc->cyclic) {
> +			dch->residue =3D d350_get_cyclic_residue(dch);
> +			vchan_cyclic_callback(vd);
> +		} else {
> +			dch->status =3D DMA_COMPLETE;
> +			dch->residue =3D 0;
> +			dch->desc =3D NULL;
> +			vchan_cookie_complete(vd);
> +			d350_start_next(dch);
> +		}
>  	}

[Severity: Medium]
Is calling d350_get_cyclic_residue() in d350_irq() redundant on every
period completion?

Each call runs 8 to 24 MMIO reads and an O(periods) linear scan from
index 0 under hardirq dch->vc.lock, because dma_pool_alloc() allocates
each period command separately.  When the cyclic callback queries status
(for example via snd_pcm_period_elapsed() -> d350_tx_status()),
d350_tx_status() immediately recomputes and overwrites dch->residue while
the channel is DMA_IN_PROGRESS or DMA_PAUSED.  Skipping the residue read
in hardirq (and caching the last period index for the scan) avoids
doubling per-period MMIO and lock-hold overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214105632.1938=
335-1-jelly.jia@cixtech.com?part=3D13
