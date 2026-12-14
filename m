Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230599;
	b=SGwr9tgZ0giIKzeaV3k+zIEG8LIuo6d0jC5c2EEX53TLZ7P3Jb7zFdv+39KSzBXiIDHs
	 sJf3hI6nrjeOx18rqqu2y5tcMWLUD3rKWfSH/Ms/8wXd/dGGER910e+97dA9fpRJjp8zN
	 +MhLbeHG724Xuk1mregXt6onySUQ8hiO7U81mhqDPF+Olh68bgOoTccnsASbFpUlBiCW7
	 tvGbf7ZdI+uoxZ3GAW469/SZ44smCnJTS1Nau3F1z3kgK+eW3WZe5PCO1vOLnB478nKNL
	 uXbE5Nb62lQSYAB5NrofWjQgipqf6fR22xEpvPPo5mAhhRhY44cGO0l7VIFBPi6UwjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230599;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=//JwiqubkhGxXLIu+NCGKxz4poBAuGIxhQVWc4lagxc=;
	b=MgweFe4qi2fCpYEo8TQzBfJIORJIqVmCsB0Kgc0x+TUTy9kbcx80pbPvlxQjEhY0EoN4
	 0+vfQoDdIURXOdRAjdZ7mRYXN7ae3jDia9Ii8Fg4HMbq3fYcWi4m6iEIoyBU5noXRDi/N
	 ykPtENmpRNk/pP9bdxhDBIfOHKUQ89oFg1mbtUpRzH7NloQiEItQjKGrjF6WHvnRcrqnq
	 F96HJHl01fAAXh5jhbfF8x2ZjpNClNiThWJr5qsFxddOiE0ozOE0Rt6KwPTwxePBdtBiI
	 gvhTUJr3fr1E/fRu8Dk/669bOy/iyd/ckYm3QbqOe78nw8Ay5/m4emfBwzH+oakmRfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuiVrfUo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F6EE606A339;
	Mon, 14 Dec 2026 06:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZuiVrfUo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D201F01568;
	Mon, 14 Dec 2026 06:43:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230599;
	bh=//JwiqubkhGxXLIu+NCGKxz4poBAuGIxhQVWc4lagxc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZuiVrfUoR9x8f9bfr1dK3BRITpELGN7BMrCAw+QYd2aMroLMg0ccF3uRWKAxZUJ48
	 +KBBdPCKXxvSIBh+vjUCIGvVaMhuEuUtL+ejl2/0wCgZpS6XkcN/bn6cutvoY8ZEsk
	 UbrxymcuwsPFNh1Y2FXqORrryFdyg6EKNjM3a1VBk/dvlaD6aV8X7LnkuJWBPE8IVp
	 B7oo2r7p9plkc09yrgJn/bWxewap/JQnDaWBs7xDZ6lbguTDI1ra0GxwtMmwcn92vO
	 NXKZ+O0vBleq4vZkyVd17MHCXJM+xZBNMi8r4ZYBMuuPYBIxAILFfNUBub4ELKc/Je
	 l044qO22sB3qA==
Message-ID: <sashiko-outbox-267923@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shan-Chun Hung" <shanchun1218@gmail.com>, dmaengine@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261214062306.1936887-3-shanchun1218@gmail.com>
References: <20261214062306.1936887-1-shanchun1218@gmail.com>
 <20261214062306.1936887-3-shanchun1218@gmail.com>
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
Date: Mon, 14 Dec 2026 06:43:17 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] dmaengine: ma35d1-pdma: missing length checks in
  ma35d1_prep_dma_cyclic()
- [Medium] dmaengine: ma35d1-pdma: inverted probe and devm teardown
  order
- [Medium] dmaengine: ma35d1-pdma: silent cyclic abort without client
  notification
- [Medium] dmaengine: ma35d1-pdma: zero-length OOB write in
  memcpy/slave_sg prep
- [Medium] dmaengine: ma35d1-pdma: OOB write on zero sg_len and u32
  truncation in prep
- [Medium] dmaengine: ma35d1-pdma: missing little-endian conversion in
  struct ma35d1_sg
- [Medium] dmaengine: ma35d1-pdma: missing hardware quiesce before
  devm_request_irq()
- [Medium] dmaengine: ma35d1-pdma: stale TDSTS/ABTSTS not cleared before
  enabling INTEN
- [Medium] dmaengine: ma35d1-pdma: terminate_all/synchronize fail to
  quiesce channel
- [Low] dmaengine: ma35d1-pdma: shift-out-of-bounds UB in
  ma35d1_slave_config()
- [Low] dmaengine: ma35d1-pdma: missing ddev.max_sg_burst cap
  advertisement
--

commit 644c9835e362165c5ae137d0ac00e8c21e7c80d0
Author: Shan-Chun Hung <shanchun1218@gmail.com>

dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver

This commit adds a dmaengine driver for the Nuvoton MA35D1 PDMA
controller, supporting up to 10 channels with memory-to-memory, slave
scatter-gather, and cyclic transfers.

> diff --git a/drivers/dma/ma35d1-pdma.c b/drivers/dma/ma35d1-pdma.c
> new file mode 100644
> index 0000000000000..4b6592be22eaf
> --- /dev/null
> +++ b/drivers/dma/ma35d1-pdma.c

[ ... ]

> +struct ma35d1_sg {
> +	u32 ctl;
> +	u32 src;
> +	u32 dst;
> +	u32 next;
> +};

[Severity: Medium]
Should the fields in struct ma35d1_sg use __le32 with cpu_to_le32()
conversions?

In ma35d1_pdma_start(), single-segment transfers go through writel() (which
converts host endianness to little-endian), but scatter-gather and cyclic
transfers pass d->dma_addr in PDMA_DSCT_NEXT so hardware fetches
struct ma35d1_sg directly from coherent RAM.  On a big-endian kernel, those
descriptors will be byte-swapped and DMA to corrupted addresses.

[ ... ]

> +static int ma35d1_terminate_all(struct dma_chan *chan)
> +{
> +	struct ma35d1_chan *ch =3D to_ma35d1_pdma_chan(chan);
> +	LIST_HEAD(head);
> +
> +	guard(spinlock_irqsave)(&ch->pdmadev->irq_lock);
> +	guard(spinlock_irqsave)(&ch->vc.lock);
> +
> +	scoped_guard(spinlock_irqsave, &ch->pdmadev->reg_lock) {
> +		ma35d1_pdma_reg_clear(ch, PDMA_CHCTL, BIT(ch->id));
> +		ma35d1_pdma_reg_clear(ch, PDMA_INTEN, BIT(ch->id));
> +	}
> +
> +	writel(BIT(ch->id), ch->base + PDMA_TDSTS);
> +	writel(BIT(ch->id), ch->base + PDMA_ABTSTS);

[ ... ]

> +static void ma35d1_synchronize(struct dma_chan *chan)
> +{
> +	struct ma35d1_chan *ch =3D to_ma35d1_pdma_chan(chan);
> +
> +	synchronize_irq(ch->pdmadev->irq);
> +	vchan_synchronize(&ch->vc);
> +}

[Severity: Medium]
Does ma35d1_synchronize() guarantee the PDMA channel has actually stopped
accessing descriptor and client buffer memory before returning?

ma35d1_terminate_all() only clears PDMA_CHCTL and PDMA_INTEN without
clearing PDMA_DSCT_CTL, asserting PDMA_CHRST, or waiting for in-flight
transfers to halt; ma35d1_pdma_setup_channel() later checks for a non-zero
OPMODE and defers the channel reset until the next transfer starts.
Calling vchan_synchronize() immediately frees terminated descriptor blocks
back to the shared pdmadev->pool and lets clients unmap buffers while the
channel may still be active, violating the device_synchronize contract.

> +static void ma35d1_pdma_setup_channel(struct ma35d1_chan *ch)
> +{
> +	u32 offset, shift;
> +
> +	guard(spinlock_irqsave)(&ch->pdmadev->reg_lock);
> +
> +	if ((readl(ch->base + PDMA_CH_OFFSET(ch->id)) & GENMASK(1, 0)) !=3D 0) {
> +		u32 reg =3D readl(ch->base + PDMA_CHCTL);
> +
> +		writel(0, ch->base + PDMA_CH_OFFSET(ch->id));
> +
> +		/* Setting the channel bit in PDMA_CHCTL below clears the reset bit. */
> +		ma35d1_pdma_reg_set(ch, PDMA_CHRST, BIT(ch->id));
> +		writel(reg | BIT(ch->id), ch->base + PDMA_CHCTL);
> +	} else {
> +		writel(0, ch->base + PDMA_CH_OFFSET(ch->id));
> +		ma35d1_pdma_reg_set(ch, PDMA_CHCTL, BIT(ch->id));
> +	}
> +	ma35d1_pdma_reg_set(ch, PDMA_INTEN, BIT(ch->id));

[Severity: Medium]
Can a stale bit in PDMA_TDSTS or PDMA_ABTSTS fire immediately when
PDMA_INTEN is enabled here?

In ma35d1_pdma_interrupt(), a cyclic abort disables PDMA_CHCTL and
PDMA_INTEN after TDSTS and ABTSTS were already cleared, and in
ma35d1_terminate_all() a late in-flight completion can latch status while
PDMA_INTEN is masked.  Clearing BIT(ch->id) in PDMA_TDSTS and PDMA_ABTSTS
before setting PDMA_INTEN would prevent a stale flag from prematurely
completing or aborting the next descriptor.

[ ... ]

> +static int ma35d1_slave_config(struct dma_chan *chan, struct dma_slave_c=
onfig *cfg)
> +{
> +	struct ma35d1_chan *ch =3D to_ma35d1_pdma_chan(chan);
> +
> +	/* A width may be left unset when only one direction is used. */
> +	if ((cfg->src_addr_width && !(BIT(cfg->src_addr_width) & PDMA_SLAVE_BUS=
WIDTHS)) ||
> +	    (cfg->dst_addr_width && !(BIT(cfg->dst_addr_width) & PDMA_SLAVE_BUS=
WIDTHS))) {

[Severity: Low]
Can BIT(cfg->src_addr_width) or BIT(cfg->dst_addr_width) shift past
BITS_PER_LONG?

enum dma_slave_buswidth defines DMA_SLAVE_BUSWIDTH_64_BYTES (64) and
DMA_SLAVE_BUSWIDTH_128_BYTES (128), as well as 32 on 32-bit builds, so
passing one of those widths triggers shift-out-of-bounds undefined
behavior.  Checking the width against BITS_PER_LONG or matching the three
supported enum values directly avoids the out-of-range shift.

[ ... ]

> +static struct dma_async_tx_descriptor *
> +ma35d1_prep_dma_memcpy(struct dma_chan *chan, dma_addr_t dst, dma_addr_t=
 src,
> +		       size_t len, unsigned long tx_flags)
> +{
> +	struct ma35d1_chan *ch =3D to_ma35d1_pdma_chan(chan);
> +	u32 sg_len, width =3D 1;

[ ... ]

> +	sg_len =3D DIV_ROUND_UP_ULL(len, max_chunk);
> +	d =3D ma35d1_desc_alloc(ch, sg_len);
> +	if (!d)
> +		return NULL;
> +
> +	for (int i =3D 0; i < sg_len; i++) {
> +		size_t tlen =3D min(len, max_chunk);
> +
> +		d->sg[i].src =3D src;
> +		d->sg[i].dst =3D dst;
> +		d->sg[i].ctl =3D PDMA_WIDTH(width) | PDMA_TXCNT(tlen / width) | PDMA_T=
BINTDIS |
> +				PDMA_OP_SCATTER;
> +		d->sg[i].next =3D d->dma_addr + PDMA_CH_OFFSET(i + 1);
> +		src +=3D tlen;
> +		dst +=3D tlen;
> +		len -=3D tlen;
> +	}
> +	d->sg[sg_len - 1].ctl &=3D ~(PDMA_OP_MSK | PDMA_TBINTDIS);
> +	d->sg[sg_len - 1].ctl |=3D PDMA_OP_BASIC;

[Severity: Medium]
Can d->sg[sg_len - 1] write out of bounds when len is 0?

dmaengine_prep_dma_memcpy() does not reject len =3D=3D 0, and
ma35d1_desc_alloc() accepts sg_len =3D=3D 0, so the u32 subtraction
sg_len - 1 wraps to 0xFFFFFFFFU and performs a wild write past d->sg.
Also, assigning the 64-bit DIV_ROUND_UP_ULL(len, max_chunk) result to
u32 sg_len can truncate upper bits before the PDMA_MAX_SG check.

[ ... ]

> +static struct dma_async_tx_descriptor *
> +ma35d1_prep_slave_sg(struct dma_chan *chan, struct scatterlist *sgl,
> +		     u32 sg_len, enum dma_transfer_direction dir,
> +		     unsigned long tx_flags, void *context)
> +{
> +	struct ma35d1_chan *ch =3D to_ma35d1_pdma_chan(chan);
> +	struct scatterlist *sgent;
> +	struct ma35d1_desc *d;
> +	int i, width;
> +
> +	if (dir =3D=3D DMA_MEM_TO_DEV)
> +		width =3D ch->cfg.dst_addr_width;
> +	else
> +		width =3D ch->cfg.src_addr_width;

[ ... ]

> +	d =3D ma35d1_desc_alloc(ch, sg_len);
> +	if (!d)
> +		return NULL;
> +
> +	for_each_sg(sgl, sgent, sg_len, i) {
> +		if (dir =3D=3D DMA_MEM_TO_DEV) {
> +			d->sg[i].ctl =3D PDMA_WIDTH(width) | PDMA_DAFIX;
> +			d->sg[i].src =3D sg_dma_address(sgent);
> +			d->sg[i].dst =3D ch->cfg.dst_addr;
> +		} else {
> +			d->sg[i].ctl =3D PDMA_WIDTH(width) | PDMA_SAFIX;
> +			d->sg[i].src =3D ch->cfg.src_addr;
> +			d->sg[i].dst =3D sg_dma_address(sgent);
> +		}
> +		d->sg[i].ctl |=3D PDMA_TXCNT(sg_dma_len(sgent) / width) | PDMA_TBINTDI=
S |
> +				PDMA_TXTYPE | PDMA_OP_SCATTER;
> +		d->sg[i].next =3D d->dma_addr + PDMA_CH_OFFSET(i + 1);
> +	}
> +
> +	d->sg[sg_len - 1].ctl &=3D ~(PDMA_OP_MSK | PDMA_TBINTDIS);
> +	d->sg[sg_len - 1].ctl |=3D PDMA_OP_BASIC;

[Severity: Medium]
Can ma35d1_prep_slave_sg() also underflow d->sg[sg_len - 1] when sg_len
is 0, or accept non-slave directions?

dmaengine_prep_slave_sg() does not validate sg_len or dir before calling
into the driver, and ma35d1_desc_alloc() does not reject sg_len =3D=3D 0, so
d->sg[sg_len - 1] wraps to 0xFFFFFFFFU on an empty list.  In addition,
without an !is_slave_direction(dir) check, unsupported directions such as
DMA_TRANS_NONE fall into the else branch and program DMA_DEV_TO_MEM
descriptors.

[ ... ]

> +static struct dma_async_tx_descriptor *
> +ma35d1_prep_dma_cyclic(struct dma_chan *chan, dma_addr_t dma_addr, size_=
t buf_len,
> +		       size_t period_len, enum dma_transfer_direction dir,
> +		       unsigned long flags)
> +{
> +	struct ma35d1_chan *ch =3D to_ma35d1_pdma_chan(chan);
> +	struct ma35d1_desc *d;
> +	int sg_len, width;
> +
> +	if (dir =3D=3D DMA_MEM_TO_DEV)
> +		width =3D ch->cfg.dst_addr_width;
> +	else
> +		width =3D ch->cfg.src_addr_width;

[ ... ]

> +	sg_len =3D buf_len / period_len;
> +	d =3D ma35d1_desc_alloc(ch, sg_len);
> +	if (!d)
> +		return NULL;
> +
> +	/* Split the buffer into period size chunks. */
> +	for (size_t offset =3D 0, i =3D 0; offset < buf_len; offset +=3D period=
_len, i++) {
> +		if (dir =3D=3D DMA_MEM_TO_DEV) {
> +			d->sg[i].ctl =3D PDMA_WIDTH(width) | PDMA_TXCNT(period_len / width) |
> +					PDMA_DAFIX;
> +			d->sg[i].src =3D dma_addr + offset;
> +			d->sg[i].dst =3D ch->cfg.dst_addr;
> +		} else {
> +			d->sg[i].ctl =3D PDMA_WIDTH(width) | PDMA_TXCNT(period_len / width) |
> +					PDMA_SAFIX;
> +			d->sg[i].src =3D ch->cfg.src_addr;
> +			d->sg[i].dst =3D dma_addr + offset;
> +		}
> +		d->sg[i].ctl |=3D PDMA_TXTYPE | PDMA_OP_SCATTER;
> +		d->sg[i].next =3D d->dma_addr + PDMA_CH_OFFSET(i + 1);
> +	}
> +	d->sg[sg_len - 1].next =3D d->dma_addr;

[Severity: High]
Can ma35d1_prep_dma_cyclic() divide by zero or write out of bounds past
d->sg because buf_len and period_len are unvalidated?

dmaengine_prep_dma_cyclic() performs no parameter checks before calling
the driver.  If period_len is 0, buf_len / period_len divides by zero (on
ARM64 this evaluates to 0 and the loop advances offset by 0 while
incrementing i, overwriting coherent DMA memory until a fault).

Several other inputs also corrupt memory or hardware transfer counts:
when buf_len % period_len !=3D 0 and sg_len =3D=3D PDMA_MAX_SG, the loop ru=
ns
sg_len + 1 iterations and writes d->sg[32] past the 512-byte pool block;
when buf_len < period_len (or buf_len =3D=3D 0), sg_len is 0 and
d->sg[sg_len - 1].next writes before the pool block.

Assigning buf_len / period_len to int sg_len can truncate 64-bit size_t
and bypass PDMA_MAX_SG.  PDMA_TXCNT(period_len / width) underflows to
0xFFFF (65536 beats) when period_len < width, silently truncates when
period_len / width > PDMA_MAX_CHAN_BEATS, and drops tail bytes when
period_len % width !=3D 0.  Finally, unsupported directions fall into the
else branch instead of being rejected with !is_slave_direction(dir).

[ ... ]

> +		if (ch->desc) {
> +			if (test_bit(i, &abort) && ch->desc->cyclic) {
> +				spin_lock(&pdmadev->reg_lock);
> +				ma35d1_pdma_reg_clear(ch, PDMA_CHCTL, BIT(i));
> +				ma35d1_pdma_reg_clear(ch, PDMA_INTEN, BIT(i));
> +				spin_unlock(&pdmadev->reg_lock);
> +				vchan_terminate_vdesc(&ch->desc->vd);
> +				ch->desc =3D NULL;
> +			} else if (test_bit(i, &abort)) {
> +				ch->desc->vd.tx_result.result =3D DMA_TRANS_ABORTED;
> +				ma35d1_pdma_complete(ch);

[Severity: Medium]
Does an aborted cyclic transfer leave the client with no error
notification and DMA_IN_PROGRESS forever?

vchan_terminate_vdesc() only moves the descriptor onto
vc->desc_terminated without scheduling vc->task, invoking the client
callback, or completing the cookie.  Because device_tx_status is wired to
dma_cookie_status(), cyclic consumers like ALSA PCM keep seeing
DMA_IN_PROGRESS until an upper-layer timeout forces teardown.

[ ... ]

> +	rst =3D devm_reset_control_get_optional_exclusive_deasserted(dev, NULL);
> +	if (IS_ERR(rst))
> +		return dev_err_probe(dev, PTR_ERR(rst), "Failed to get reset\n");

[Severity: Medium]
Should ma35d1_pdma_probe() explicitly quiesce the PDMA registers before
requesting the IRQ?

devm_reset_control_get_optional_exclusive_deasserted() only deasserts
reset without pulsing it, and the resets DT property is optional.  If a
bootloader or kexec kernel left channels active in PDMA_CHCTL, interrupts
enabled in PDMA_INTEN, or flags latched in PDMA_TDSTS/PDMA_ABTSTS,
enabling the level-triggered IRQ without clearing those registers first
can leave stale DMA running and generating repeated interrupts.

[ ... ]

> +	pdmadev->ddev.dev =3D dev;
> +	pdmadev->ddev.copy_align =3D DMAENGINE_ALIGN_1_BYTE;
> +	pdmadev->ddev.src_addr_widths =3D PDMA_SLAVE_BUSWIDTHS;
> +	pdmadev->ddev.dst_addr_widths =3D PDMA_SLAVE_BUSWIDTHS;
> +	pdmadev->ddev.directions =3D BIT(DMA_MEM_TO_DEV) | BIT(DMA_DEV_TO_MEM) =
| BIT(DMA_MEM_TO_MEM);

[Severity: Low]
Should pdmadev->ddev.max_sg_burst be set to PDMA_MAX_SG?

Leaving max_sg_burst at 0 advertises unlimited scatter-gather entries via
dma_get_slave_caps(), while ma35d1_desc_alloc() rejects any transfer with
more than PDMA_MAX_SG (32) segments.

[ ... ]

> +	ret =3D devm_add_action_or_reset(dev, ma35d1_pdma_shutdown, pdmadev);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D dmaenginem_async_device_register(&pdmadev->ddev);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to register DMA device\n");
> +
> +	ret =3D devm_request_irq(dev, pdmadev->irq, ma35d1_pdma_interrupt, 0, p=
dev->name, pdmadev);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to request IRQ\n");
> +
> +	ret =3D devm_of_dma_controller_register(dev, node, ma35d1_of_xlate, pdm=
adev);

[Severity: Medium]
Is the devres registration order here inverted for both probe and
teardown?

During probe, dmaenginem_async_device_register() publishes DMA_MEMCPY
channels on dma_device_list before devm_request_irq() installs the
interrupt handler, allowing a concurrent memcpy client to start a transfer
with no ISR installed (or hit a WARN_ONCE in
__dma_async_device_channel_unregister() if devm_request_irq() fails).

On unbind or a late probe failure, LIFO devres teardown runs
devm_free_irq() and dma_async_device_unregister() (which unregisters
channel devices and frees per-CPU chan->local) before
ma35d1_pdma_shutdown() disables PDMA_CHCTL/PDMA_INTEN and kills each
channel's vc.task, letting active hardware transfers fire unhandled IRQs
and scheduled tasklets race with channel teardown.  Requesting the IRQ
before registering the DMA device and ordering hardware disable and
tasklet_kill() ahead of IRQ and channel teardown avoids both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214062306.1936=
887-1-shanchun1218@gmail.com?part=3D2
