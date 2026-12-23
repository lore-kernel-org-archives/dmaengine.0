Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012347;
	b=Qc7kAftLASWTi4VDD+49UJobCp4PymzCnSAlKCISknpKc7qK34046tvmlZK7IGCO12EZ
	 ckjRvT5VhGDtAQlZU+LpHpF7jzbN0yGeKCKuX3hN5iPVBC57vgtNmBom8m/SRh3VuNXsn
	 scQ7gx6aIrcyGVTw0kAuXcziVz3qcm6cLmjIx2Bi2Z94x/jjrMfYQ9JQ1dQaTu0+BH/G4
	 tg9G/7Q2bON4KH5VuzKUFxUlAatbTBkFDFZYtQdG2yllKzVw4jz+VB7hxek0y5l0DH386
	 mQRtx15gC9EbiKOmmRm5K+PGUJ9JSPvIJTHu4BoSMiotF4V+rnigGEItqNiizQcI+fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012347;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=db2MwCLPVA85jG4RxJWJuKQ9AedzMNDEQ9jCmWDuD+8=;
	b=L3fZJYPlZpYX4WxyucLNxVMMbqSZaQhqYXHkDdf8U4e0JwypOdn9RbSsp4ZICiwt65fR
	 YfFl5f4CTHXksBB7E8HBO1Y/L8GINMcFPKpFD5NQZ4IaBUqOjxTPhHRl3Bhv4vBujdoqx
	 1cMLBMI88EGVBiXU3/3tdfaRreij0rib78XFQZJ4cvbleceJRtWcB8Plz/tmqi94Vl72n
	 Z416uwsaLryrNGqk0aTSMM+L7QuhdleaKm1P2tsqMYfab3UkRD9azxvN4NX6ianTRVfV8
	 xqGtZgvMjc9N1ZMrhnT4KtsswmqP866nZ2ZPi9jA89Q9WlYOAS+NCIQWSJeD+caPsew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lO++wAKG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE697606A31A;
	Wed, 23 Dec 2026 07:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lO++wAKG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D2401F000D9;
	Wed, 23 Dec 2026 07:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798012346;
	bh=db2MwCLPVA85jG4RxJWJuKQ9AedzMNDEQ9jCmWDuD+8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lO++wAKGRd2RV0dCgCEUqpfRg2ByT69moFV3O5b900HdcQg7rVv8KCedmqD5Tte/c
	 Tf5t7zs6CxHPMWs8WaA6DhmZDF/GJjFH2uRp7G5jkbdtOYoGtZBiX1/jzQZbvETDYg
	 PbRKmcQsNaCg6HPm5tLN6SnT+mwAfXnq7SMxEcd8WXYBXr6xH16YL2eD/dXWhkVvnX
	 dHUe9lo1ZsL+4e4zSGzGa9w8auTfzksmJGVhaS/8FWN87FS6wAfGfxt0y0oqfpK/6Y
	 bwzuKeTC0E4Fpl6vh2S5zkI8UN/830plIkTzCS/maFT+kvgNVbcH//YgnsXpFfUTDl
	 6ETqVwIln5vsw==
Message-ID: <sashiko-outbox-285745@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shan-Chun Hung" <shanchun1218@gmail.com>, dmaengine@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261223073427.4053504-3-shanchun1218@gmail.com>
References: <20261223073427.4053504-1-shanchun1218@gmail.com>
 <20261223073427.4053504-3-shanchun1218@gmail.com>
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
Date: Wed, 23 Dec 2026 07:52:25 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] dmaengine: ma35d1-pdma: missing length checks in
  ma35d1_prep_dma_cyclic()
- [Medium] dmaengine: ma35d1-pdma: zero-length OOB in
  ma35d1_desc_alloc() and prep paths
- [Medium] dmaengine: ma35d1-pdma: inverted devm registration order in
  ma35d1_pdma_probe()
- [Medium] dmaengine: ma35d1-pdma: silent cyclic abort in
  ma35d1_pdma_interrupt()
- [Medium] dmaengine: ma35d1-pdma: missing channel quiesce on
  terminate/synchronize
- [Low] dmaengine: ma35d1-pdma: request =3D=3D 0 sentinel collision in xlate
  and slave prep
- [Low] dmaengine: ma35d1-pdma: missing is_slave_direction() checks in
  prep callbacks
--

commit d71bfed04994c1ffd0bf84f4e3fea07f0e491b86
Author: Shan-Chun Hung <shanchun1218@gmail.com>

dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver

This commit adds a dmaengine driver for the Nuvoton MA35D1 PDMA controller
supporting up to 10 channels with memory-to-memory, slave scatter-gather,
and cyclic transfers.

> diff --git a/drivers/dma/ma35d1-pdma.c b/drivers/dma/ma35d1-pdma.c
> new file mode 100644
> index 0000000000000..b1d535235f458
> --- /dev/null
> +++ b/drivers/dma/ma35d1-pdma.c
> @@ -0,0 +1,662 @@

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
Can ma35d1_synchronize() free descriptors back to pdmadev->pool while the
DMA controller is still accessing them?

ma35d1_terminate_all() clears the channel bits in PDMA_CHCTL and
PDMA_INTEN without clearing PDMA_DSCT_CTL, asserting PDMA_CHRST, or
waiting for in-flight transactions to stop.  ma35d1_pdma_setup_channel()
checks for a non-zero OPMODE and only resets the channel when starting the
next transfer, which shows clearing PDMA_CHCTL alone leaves channel state
non-idle.

Calling vchan_synchronize() immediately returns terminated descriptors to
the shared DMA pool where another channel can reuse them, and lets callers
unmap client buffers before the hardware is quiescent, violating the
device_synchronize contract.  Should ma35d1_terminate_all() or
ma35d1_synchronize() reset the channel and wait for it to go idle before
freeing descriptors?

[ ... ]

> +static struct ma35d1_desc *ma35d1_desc_alloc(struct ma35d1_chan *ch, u32=
 sg_len)
> +{
> +	struct ma35d1_desc *d;
> +
> +	d =3D kzalloc_flex(*d, sg, sg_len, GFP_NOWAIT);
> +	if (!d)
> +		return NULL;
> +
> +	d->ch =3D ch;
> +	d->sg_len =3D sg_len;
> +
> +	for (int i =3D 0; i < sg_len; i++) {
> +		d->sg[i].hw =3D dma_pool_zalloc(ch->pdmadev->pool, GFP_NOWAIT, &d->sg[=
i].dma);
> +		if (!d->sg[i].hw) {
> +			ma35d1_pdma_desc_free(&d->vd);
> +			return NULL;
> +		}
> +
> +		if (i)
> +			d->sg[i - 1].hw->next =3D d->sg[i].dma;
> +	}
> +
> +	/* Cyclic transfers loop back to the first entry; others ignore it. */
> +	d->sg[sg_len - 1].hw->next =3D d->sg[0].dma;
> +
> +	return d;
> +}

[Severity: Medium]
Does d->sg[sg_len - 1] underflow when sg_len is zero?

Neither dmaengine_prep_dma_memcpy() nor dmaengine_prep_slave_sg() rejects
zero-length transfers (or a NULL sgl) in the dmaengine core.  If
ma35d1_prep_dma_memcpy() is called with len =3D=3D 0, or ma35d1_prep_slave_=
sg()
with sg_len =3D=3D 0, ma35d1_desc_alloc() allocates zero flexible-array ent=
ries
and evaluates d->sg[0xffffffffU].hw->next, dereferencing a wild pointer.
Both prep callbacks also index d->sg[sg_len - 1] afterwards.

In addition, ma35d1_prep_dma_memcpy() assigns 64-bit DIV_ROUND_UP_ULL(len,
max_chunk) to a u32 sg_len without checking for overflow or truncation, and
the loops in ma35d1_desc_alloc() and ma35d1_prep_dma_memcpy() use a signed
int index against u32 sg_len.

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

[Severity: Low]
Should ma35d1_prep_slave_sg() and ma35d1_prep_dma_cyclic() reject
directions that fail is_slave_direction(dir)?

Both callbacks only test dir =3D=3D DMA_MEM_TO_DEV and treat any other valu=
e,
such as DMA_DEV_TO_DEV or DMA_TRANS_NONE, as DMA_DEV_TO_MEM using
ch->cfg.src_addr instead of returning NULL.

[ ... ]

> +	sg_len =3D buf_len / period_len;
> +	d =3D ma35d1_desc_alloc(ch, sg_len);
> +	if (!d)
> +		return NULL;
> +
> +	d->cyclic =3D true;
> +
> +	/* Split the buffer into period size chunks. */
> +	for (size_t offset =3D 0, i =3D 0; offset < buf_len; offset +=3D period=
_len, i++) {
> +		struct ma35d1_sg *hw =3D d->sg[i].hw;
> +
> +		if (dir =3D=3D DMA_MEM_TO_DEV) {
> +			hw->ctl =3D PDMA_WIDTH(width) | PDMA_TXCNT(period_len / width) |
> +				  PDMA_DAFIX;
> +			hw->src =3D dma_addr + offset;
> +			hw->dst =3D ch->cfg.dst_addr;
> +		} else {
> +			hw->ctl =3D PDMA_WIDTH(width) | PDMA_TXCNT(period_len / width) |
> +				  PDMA_SAFIX;
> +			hw->src =3D ch->cfg.src_addr;
> +			hw->dst =3D dma_addr + offset;
> +		}
> +		hw->ctl |=3D PDMA_TXTYPE | PDMA_OP_SCATTER;
> +	}

[Severity: High]
Can this loop overflow d->sg[] and program invalid transfer counts when
buf_len or period_len is not validated?

dmaengine_prep_dma_cyclic() in include/linux/dmaengine.h does not validate
buf_len or period_len before calling into the driver.  When buf_len is not
a multiple of period_len, sg_len =3D buf_len / period_len allocates
floor(buf_len / period_len) entries while the loop runs ceil(buf_len /
period_len) iterations, reading d->sg[sg_len].hw out of bounds and writing
through it.

Several other unchecked inputs also break here: period_len =3D=3D 0 divides=
 by
zero; buf_len =3D=3D 0 or buf_len < period_len passes sg_len =3D=3D 0 to
ma35d1_desc_alloc(); and buf_len / period_len can truncate when assigned to
signed int sg_len.

In addition, PDMA_TXCNT(period_len / width) underflows to 0xffff (65536
beats) when period_len < width, silently drops upper bits when
period_len / width exceeds PDMA_MAX_CHAN_BEATS, and silently truncates
transfers while misaligning later periods when period_len is not a multiple
of width.

[ ... ]

> +	chan_id =3D dma_spec->args[0];
> +	reqsel =3D dma_spec->args[1];
> +	if (chan_id >=3D PDMA_MAX_CHANS || reqsel > GENMASK(7, 0))
> +		return NULL;
> +
> +	chan =3D dma_get_slave_channel(&pdmadev->channels[chan_id].vc.chan);
> +	if (chan)
> +		pdmadev->channels[chan_id].request =3D reqsel;

[Severity: Low]
Does accepting reqsel =3D=3D 0 here collide with the driver's memory-to-mem=
ory
sentinel?

ma35d1_pdma_start() treats ch->request =3D=3D 0 as an unbound memory-to-mem=
ory
channel and writes PDMA_SWREQ.  Because ma35d1_of_xlate() allows reqsel =3D=
=3D
0 and neither ma35d1_prep_slave_sg() nor ma35d1_prep_dma_cyclic() rejects
ch->request =3D=3D 0, a DT specifier with request 0 or a slave channel
allocated via dma_request_channel() without of_xlate will be driven by
software requests instead of peripheral handshaking.

[ ... ]

> +		if (test_bit(i, &abort) && ch->desc->cyclic) {
> +			scoped_guard(spinlock, &pdmadev->reg_lock) {
> +				ma35d1_pdma_reg_clear(ch, PDMA_CHCTL, BIT(i));
> +				ma35d1_pdma_reg_clear(ch, PDMA_INTEN, BIT(i));
> +			}
> +			vchan_terminate_vdesc(&ch->desc->vd);
> +			ch->desc =3D NULL;
> +		} else if (test_bit(i, &abort)) {
> +			ch->desc->vd.tx_result.result =3D DMA_TRANS_ABORTED;
> +			ma35d1_pdma_complete(ch);

[Severity: Medium]
Does a cyclic transfer abort stall the client without reporting an error?

Unlike the non-cyclic abort path right below it, this branch calls
vchan_terminate_vdesc() without setting DMA_TRANS_ABORTED, scheduling
vc.task to notify the client, or updating the completed cookie.  Because
device_tx_status is wired directly to dma_cookie_status(), callers keep
seeing DMA_IN_PROGRESS indefinitely after hardware has stopped, and the
descriptor stays unfreed on vc.desc_terminated until an explicit
synchronize or channel release.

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
Is this devm registration order inverted for both probe and teardown?

During probe, dmaenginem_async_device_register() publishes DMA_MEMCPY
channels before devm_request_irq() installs ma35d1_pdma_interrupt(), so a
client can start a transfer with no IRQ handler registered (and a
devm_request_irq() failure would then unregister channels while in use).

On unbind or if devm_of_dma_controller_register() fails, devm LIFO teardown
runs free_irq() while channels and PDMA_CHCTL/PDMA_INTEN are still active,
then runs dma_async_device_unregister() (freeing per-CPU chan->local)
before ma35d1_pdma_shutdown() stops hardware and kills the vc.task
tasklets.  Requesting the IRQ before dmaenginem_async_device_register() and
ensuring hardware is stopped and tasklets are killed before unregistering
the DMA device would avoid both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223073427.4053=
504-1-shanchun1218@gmail.com?part=3D2
