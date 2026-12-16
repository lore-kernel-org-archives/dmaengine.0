Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404888;
	b=fgKpqK7sS87yD2FWEKtoUOzLNz2BZFNgZs+Y79UHo5ZC0F+zm9k0fkouoNvgKmIpQbnX
	 eMp6te4ycKdsxLqFVg9wDrt55RcrBKnCG5kuujueZscW/E+uqoqjpbVAyUshEQ5km2a10
	 UL5vQnpgFCL1uQqye/OLG6VzqvefFTTge1jwZLr4nPAjm2Xe0+L12klGFz22GU4wfhSD0
	 0M1VCALys7QV26Eyb85499TeksOXQPtBBikiZi8MSyk8Ng3bNz6W8Wv3xbVjrKTNhtACP
	 eaLlFG34n3KsZTi3VOCVCG5YHWqzBy7bejn/Xc2NuhVvmDyjkDPHyzzgeRIGgK6fqDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404888;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oWisYrf+uwKRrL7iz4MCtHn/HTNM9N2GomGbCnG02LI=;
	b=QCOV9HVeIyhabOZRB/OEbVFumv3ziaLwFwBAH5QlEbMZjwuw7nm39S+wx96OyK6/wFCA
	 fCozwGpfpNJMT9JtL0ITX7ebAbobxIqBcmtWC7m1nL19wpgz3ru7uv/nyi35KiMoDtgCf
	 Q3WU+wVZoi88vT78C1JcloMTgE5EOYE4AkYqMGWkNYN3iSvEZuQE7/04mhWmpZduMZAgP
	 p1f3eDtJUqstsHMaOM89RgM1zVoQIMFntY4iPNkaMzypuzgPQMrzMTGGcMDs+hMVWk/BD
	 TKloPUIMF2+9BBTz6zTB2Jvr3eb/Vggckc+v5Ab/zmdRvw6cSDx46Sn2f6zAu9lUG9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYWpJwqu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 141A9606A320;
	Wed, 16 Dec 2026 07:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYWpJwqu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A23B1F01565;
	Wed, 16 Dec 2026 07:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797404887;
	bh=oWisYrf+uwKRrL7iz4MCtHn/HTNM9N2GomGbCnG02LI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eYWpJwqu+3q2lzVi1CZQ/GWrmQJZw16q9hQdmdW8EPHnRckIsn/LxubDDefvG2Jhy
	 P2KnZBhb/bkjvHH1C3WJEeuS4A9YmfDSq+V2peO7AUMUMqIVRN6H75Byzo/yVwyxDw
	 DmxOK+gndi9zfqSf++lt/325611pKZrp6JsBxRioUPOv8SjvCeGb3LTSNzK+YRwJ0p
	 foOhdOj9axYD4saQsiWcvoU5pB6Urhl2Z3+dJvPom6IGWufHd+ZZAA6vVTBTnimm4A
	 GNxmmBJAkpdp3yXoGRqphQxUrv+vFA61YR00EjfHoS+xuZhiDGYNVbxHIioMvLKeGy
	 vZ98st1oPWsag==
Message-ID: <sashiko-outbox-272354@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shan-Chun Hung" <shanchun1218@gmail.com>, dmaengine@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261216065049.2006988-3-shanchun1218@gmail.com>
References: <20261216065049.2006988-1-shanchun1218@gmail.com>
 <20261216065049.2006988-3-shanchun1218@gmail.com>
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
Date: Wed, 16 Dec 2026 07:08:07 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] dmaengine: ma35d1-pdma: missing length checks in
  ma35d1_prep_dma_cyclic()
- [Medium] dmaengine: ma35d1-pdma: inverted probe and devm teardown
  order
- [Medium] dmaengine: ma35d1-pdma: missing hardware quiesce before IRQ
  request
- [Medium] dmaengine: ma35d1-pdma: silent cyclic abort without client
  notification
- [Medium] dmaengine: ma35d1-pdma: zero-length OOB in desc alloc and
  prep callbacks
- [Medium] dmaengine: ma35d1-pdma: missing little-endian conversion in
  ma35d1_sg
- [Medium] dmaengine: ma35d1-pdma: controller-wide irq_lock contention
  on DMA paths
- [Medium] dmaengine: ma35d1-pdma: missing channel quiesce on
  terminate/synchronize
- [Low] dmaengine: ma35d1-pdma: shift-out-of-bounds UB in
  ma35d1_slave_config()
- [Low] dmaengine: ma35d1-pdma: unnecessary dma_pool use for
  single-segment DMA
--

commit e2aec8db4230454ba373174e2b16bcf49f7f6a59
Author: Shan-Chun Hung <shanchun1218@gmail.com>

dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver

This commit adds a dmaengine driver for the Nuvoton MA35D1 PDMA controller,
supporting up to 10 channels for memory-to-memory, slave scatter-gather,
and cyclic transfers.

> diff --git a/drivers/dma/ma35d1-pdma.c b/drivers/dma/ma35d1-pdma.c
> new file mode 100644
> index 0000000000000..ffe6b55a9f2e5
> --- /dev/null
> +++ b/drivers/dma/ma35d1-pdma.c
> @@ -0,0 +1,659 @@

[ ... ]

> +struct ma35d1_sg {
> +	u32 ctl;
> +	u32 src;
> +	u32 dst;
> +	u32 next;
> +};

[Severity: Medium]
Should the fields of struct ma35d1_sg be __le32 instead of host-endian u32?

Hardware fetches these descriptors directly from coherent memory in
scatter-gather and cyclic modes, while single-segment transfers go through
writel() which byte-swaps to little-endian.  On a big-endian kernel (such
as ARM64 with CONFIG_CPU_BIG_ENDIAN), multi-segment and cyclic transfers
pass byte-swapped control words and DMA addresses to the PDMA engine.
Using __le32 with cpu_to_le32() on writes and le32_to_cpu() on the
single-segment writel() path fixes this.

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
> +
> +	if (ch->desc) {
> +		vchan_terminate_vdesc(&ch->desc->vd);
> +		ch->desc =3D NULL;
> +	}
> +
> +	vchan_get_all_descriptors(&ch->vc, &head);
> +	list_splice_tail(&head, &ch->vc.desc_terminated);
> +
> +	return 0;
> +}
> +
> +static void ma35d1_synchronize(struct dma_chan *chan)
> +{
> +	struct ma35d1_chan *ch =3D to_ma35d1_pdma_chan(chan);
> +
> +	synchronize_irq(ch->pdmadev->irq);
> +	vchan_synchronize(&ch->vc);
> +}

[Severity: Medium]
Can ma35d1_synchronize() free coherent descriptors back to pdmadev->pool
while the hardware channel is still active?

ma35d1_terminate_all() clears PDMA_CHCTL and PDMA_INTEN without clearing
PDMA_DSCT_CTL, asserting PDMA_CHRST, or waiting for in-flight transfers to
drain; ma35d1_pdma_setup_channel() itself checks PDMA_DSCT_CTL and defers
channel reset until the next transfer starts.  Because ma35d1_synchronize()
only calls synchronize_irq() and vchan_synchronize(), terminated descriptor
blocks and client buffers can be freed or reused while the controller is
still accessing them, violating the device_synchronize contract.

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
> +		dev_err(ch->dev, "invalid DMA width\n");
> +		return -EINVAL;
> +	}

[Severity: Low]
Can BIT(cfg->src_addr_width) and BIT(cfg->dst_addr_width) trigger
shift-out-of-bounds undefined behavior?

enum dma_slave_buswidth defines valid values of 32, 64, and 128 bytes,
which are >=3D BITS_PER_LONG on 32-bit and 64-bit builds and trigger UBSAN
shift-out-of-bounds reports when passed to dmaengine_slave_config().
Checking that the width is < BITS_PER_LONG or validating against 1, 2, and
4 bytes directly avoids this.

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

[Severity: Low]
Does ma35d1_desc_alloc() need to allocate from pdmadev->pool for
single-segment non-cyclic transfers?

In basic mode (d->sg_len =3D=3D 1 && !d->cyclic), ma35d1_pdma_start() progr=
ams
PDMA_DSCT_SA, PDMA_DSCT_DA, and PDMA_DSCT_CTL directly via writel() and
never hands d->sg[0].dma to hardware.  Allocating a coherent pool entry
anyway adds two controller-wide pool->lock spinlock acquisitions and
uncached coherent memory reads inside the IRQ-disabled start path.  Storing
single-segment parameters inline in struct ma35d1_desc and only allocating
from pdmadev->pool for scatter-gather or cyclic transfers avoids this
overhead.

> +	/* Cyclic transfers loop back to the first entry; others ignore it. */
> +	d->sg[sg_len - 1].hw->next =3D d->sg[0].dma;
> +
> +	return d;
> +}

[Severity: Medium]
Can sg_len =3D=3D 0 underflow sg_len - 1 here and cause an out-of-bounds
access?

Neither ma35d1_prep_dma_memcpy() (when len =3D=3D 0) nor ma35d1_prep_slave_=
sg()
(when sg_len =3D=3D 0) rejects zero-length transfers, and the dmaengine core
wrappers do not validate them either.  When sg_len is 0, sg_len - 1
underflows to 0xffffffffU and dereferences an out-of-bounds d->sg[] pointer
here as well as in the tail fixups of both prep callbacks.

In addition, ma35d1_prep_dma_memcpy() truncates the 64-bit
DIV_ROUND_UP_ULL() result into u32 sg_len, and ma35d1_prep_slave_sg() does
not check is_slave_direction(dir), so unsupported directions like
DMA_TRANS_NONE fall into the DMA_DEV_TO_MEM branch.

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
> +
> +	if (!width) {
> +		dev_err(ch->dev, "DMA width is not configured\n");
> +		return NULL;
> +	}
> +
> +	if (!IS_ALIGNED(dma_addr, width)) {
> +		dev_err(ch->dev, "Buffer address not aligned to DMA width\n");
> +		return NULL;
> +	}
> +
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

[Severity: High]
Can ma35d1_prep_dma_cyclic() read past d->sg[] or divide by zero on
unvalidated buf_len and period_len?

dmaengine_prep_dma_cyclic() forwards parameters directly to the driver.
When buf_len is not a multiple of period_len, sg_len =3D buf_len / period_l=
en
allocates floor(buf_len / period_len) entries while the loop runs
ceil(buf_len / period_len) iterations, dereferencing d->sg[sg_len].hw out
of bounds and corrupting slab memory.

In addition, period_len =3D=3D 0 divides by zero, buf_len < period_len pass=
es
sg_len =3D=3D 0 to ma35d1_desc_alloc() (underflowing sg_len - 1), and assig=
ning
buf_len / period_len to signed int sg_len can truncate.

period_len is also not validated against width or PDMA_MAX_CHAN_BEATS:
period_len < width underflows PDMA_TXCNT() to 65536 beats, exceeding
PDMA_MAX_CHAN_BEATS silently truncates, and period_len % width !=3D 0 drops
bytes.  Finally, is_slave_direction(dir) is not checked.

[ ... ]

> +static void ma35d1_issue_pending(struct dma_chan *chan)
> +{
> +	struct ma35d1_chan *ch =3D to_ma35d1_pdma_chan(chan);
> +
> +	guard(spinlock_irqsave)(&ch->pdmadev->irq_lock);
> +	guard(spinlock_irqsave)(&ch->vc.lock);
> +
> +	if (vchan_issue_pending(&ch->vc) && !ch->desc)
> +		ma35d1_pdma_start_desc(chan);
> +}

[Severity: Medium]
Does ma35d1_issue_pending() need to acquire the controller-wide irq_lock on
every submission?

ma35d1_pdma_interrupt() holds pdmadev->irq_lock across the entire
multi-channel completion loop, including ma35d1_pdma_setup_channel() and
ma35d1_pdma_start() MMIO programming.  Taking irq_lock unconditionally in
ma35d1_issue_pending() forces unrelated channels to spin with local IRQs
disabled even when ch->desc is already active and no hardware access is
needed.

[ ... ]

> +	for_each_set_bit(i, &pending, PDMA_MAX_CHANS) {
> +		struct ma35d1_chan *ch =3D &pdmadev->channels[i];
> +
> +		guard(spinlock_irqsave)(&ch->vc.lock);
> +
> +		if (!ch->desc)
> +			continue;
> +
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
> +		} else if (ch->desc->cyclic) {
> +			vchan_cyclic_callback(&ch->desc->vd);
> +		} else {
> +			ma35d1_pdma_complete(ch);
> +		}
> +	}

[Severity: Medium]
Does an aborted cyclic transfer ever notify its client or report an error?

vchan_terminate_vdesc() only moves the descriptor to vc->desc_terminated
without setting tx_result.result, scheduling vc->task, or updating the
completed cookie.  Because device_tx_status is dma_cookie_status(), cyclic
clients such as ALSA PCM keep seeing DMA_IN_PROGRESS and receive no error
callback, stalling until an upper-layer timeout triggers teardown.

[ ... ]

> +static int ma35d1_pdma_probe(struct platform_device *pdev)
> +{
> +	struct device *dev =3D &pdev->dev;
> +	struct device_node *node =3D dev->of_node;
> +	struct ma35d1_pdmadev *pdmadev;
> +	struct reset_control *rst;
> +	void __iomem *reg_base;
> +	struct clk *pdma_clk;
> +	int ret;
> +
> +	pdma_clk =3D devm_clk_get_enabled(dev, NULL);
> +	if (IS_ERR(pdma_clk))
> +		return dev_err_probe(dev, PTR_ERR(pdma_clk), "Failed to get clk\n");
> +
> +	rst =3D devm_reset_control_get_optional_exclusive_deasserted(dev, NULL);
> +	if (IS_ERR(rst))
> +		return dev_err_probe(dev, PTR_ERR(rst), "Failed to get reset\n");

[Severity: Medium]
Should ma35d1_pdma_probe() quiesce the controller registers before
requesting the IRQ?

devm_reset_control_get_optional_exclusive_deasserted() only deasserts the
reset line without pulsing it, and the resets property is optional.  If a
bootloader or kexec leaves a channel enabled in PDMA_CHCTL or interrupts
enabled in PDMA_INTEN, ma35d1_pdma_interrupt() skips channels with a NULL
ch->desc without disabling them, allowing stale transfers to keep running
and generating interrupts.  Clearing PDMA_CHCTL, PDMA_INTEN, PDMA_TDSTS,
and PDMA_ABTSTS before devm_request_irq() prevents this.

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
> +	if (ret)
> +		return dev_err_probe(dev, ret, "of_dma_controller_register failed\n");

[Severity: Medium]
Is the devm registration order here inverted for both probe and teardown?

dmaenginem_async_device_register() publishes DMA_MEMCPY channels on
dma_device_list before devm_request_irq() installs the interrupt handler,
so a concurrent client can start a transfer with no ISR registered and miss
completion interrupts.

On unbind or if devm_of_dma_controller_register() fails, LIFO devm teardown
also runs free_irq() and dma_async_device_unregister() (freeing per-CPU
chan->local) before ma35d1_pdma_shutdown() disables PDMA_CHCTL/PDMA_INTEN
and kills scheduled vchan tasklets.  Requesting the IRQ before registering
the DMA device, and disabling hardware and killing tasklets before freeing
channels and the pool, keeps both orders safe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216065049.2006=
988-1-shanchun1218@gmail.com?part=3D2
