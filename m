Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862549;
	b=VuoQ7+MnoPey/0kPaWkGgeKFlgAM710ZzJlKQjtm7cw/Hgij/Bz/eLeexUsvG7Zxj4MU
	 +UWI9LWuIWG984ntxaMaIpMp5tHiIXBWHsxQn7OO90cbCq0OQV6j2aV0nR4NtVsKHS+w0
	 jcoo7BrNRQZOeyO2uFwXICrI2XqlcR4wR4giJvtMO/fvRvdTfV+GwTg6nPbs9/+WdJWkT
	 FMVZ6G4UpbKE0MYJXImG7eK59W0WkCG4NCvoPcQE3iHTXUH6wKrEOKrfNZwmFF7ViF2w8
	 +W8hFTYveV5DvHf43Aw4fHbefD6K+UVelbx+u0vaY+VAQHdi1jSXnLUNdebIvjCwT+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862549;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9n9TC6iBvNlgHVOirZT/O7/g/2ryXcsNVY5IYdDexJ8=;
	b=2nyhxNRgptujVW0okPxfl/hWI71oX/5l8acpIwECAULxhjCI3ucG/1rKiQK/FneP6ErV
	 6v5uRiAnrI/qaBxyjY4pS+RAsQcmhch2oDMHmY0qfJ3Ps1n+N/L7SuVeTNjZYjIxJOoBi
	 aY0nVZmUzhUe4LZNXv5p6iAprE8ebLLGZii9VQyOAL7h81AhvAABMNxi+GxqtraS2Hvg+
	 gWiIKGC/xEgZ9hBBhrdT28UFrZJreYxUTcO+2wS8hYgyjXJ6vHGFgnRsp2IFGv6OjlNAY
	 lKwpBEdhFe48HjF2CgKB0k653L+ZxXruslQUE2DqA/wQTFFaHp9wsWamlGd+r0fs40w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GX9rG4bA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E7C606A327;
	Thu, 10 Dec 2026 00:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GX9rG4bA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF8411F0092B;
	Thu, 10 Dec 2026 00:29:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862549;
	bh=9n9TC6iBvNlgHVOirZT/O7/g/2ryXcsNVY5IYdDexJ8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GX9rG4bAUdzBpMM3UFY0hiK1fff4AUYTXHabZYuqhUP/dcDDukOb3EGotyWnLmokm
	 yKTsvGkmEOqrDERGBD1Yi+Ii+/AA09VtmJ3+KDsrwNQKHKN4YO0fypmISBi69S61AJ
	 fnFlfsUBdQEZKiX0RdM7eFFEs688iJOOmzo6yvmBtXwTIuNkc85AsPeZ2uCtiY3vmY
	 eu35tKJaKaUYUgTnHXIaRimgszhgmaTabrJKsaxGciOsRwNP6gX5pvw8A5e9ZxdyR5
	 4Sg8BbQPXE9RH0wsGGYTk3PyYVXx2COOFWltObY/qraWUPiDoZ8v9rH/KkBZqIlDco
	 hm9PXPe7/VIZw==
Message-ID: <sashiko-outbox-259915@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shan-Chun Hung" <shanchun1218@gmail.com>, dmaengine@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261210000342.1841100-3-shanchun1218@gmail.com>
References: <20261210000342.1841100-1-shanchun1218@gmail.com>
 <20261210000342.1841100-3-shanchun1218@gmail.com>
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
Date: Thu, 10 Dec 2026 00:29:08 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] dmaengine: ma35d1-pdma: missing irq_lock in
  ma35d1_issue_pending() causes UAF
- [Medium] dmaengine: ma35d1-pdma: broken probe and teardown order in
  ma35d1_pdma_probe()
- [Medium] dmaengine: ma35d1-pdma: missing hardware quiesce before
  devm_request_irq()
- [Medium] dmaengine: ma35d1-pdma: race between ma35d1_pdma_hw_disable()
  and IRQ handler
- [Medium] dmaengine: ma35d1-pdma: per-desc dma_alloc_coherent()
  exhausts atomic pool
- [Medium] dmaengine: ma35d1-pdma: unsafe PDMA_CHRST reset in
  ma35d1_pdma_setup_channel()
- [Medium] dmaengine: ma35d1-pdma: dma_free_coherent() called from
  softirq tasklet
- [Medium] dmaengine: ma35d1-pdma: ma35d1_terminate_all() fails to
  quiesce channel
- [Medium] dmaengine: ma35d1-pdma: cyclic abort omits channel disable
  and error report
--

commit e7a3f2b3c31cd0e129dd84037be94470e4f4356a
Author: Shan-Chun Hung <shanchun1218@gmail.com>

dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver

This commit adds a dmaengine driver for the Nuvoton MA35D1 PDMA controller
supporting up to 10 channels for memory-to-memory, slave scatter-gather,
and cyclic transfers.

> diff --git a/drivers/dma/ma35d1-pdma.c b/drivers/dma/ma35d1-pdma.c
> new file mode 100644
> index 0000000000000..7a0b3ab62034e
> --- /dev/null
> +++ b/drivers/dma/ma35d1-pdma.c

[ ... ]

> +static void ma35d1_pdma_desc_free(struct virt_dma_desc *vd)
> +{
> +	struct ma35d1_desc *d =3D to_ma35d1_pdma_desc(vd);
> +
> +	dma_free_coherent(d->ch->dev, d->dma_len, d->sg, d->dma_addr);
> +	kfree(d);
> +}

[Severity: Medium]
Is it safe to call dma_free_coherent() from ma35d1_pdma_desc_free()?

vchan_complete() invokes vc->desc_free() from a softirq tasklet where
in_interrupt() is true, and dma_free_coherent() is not allowed in
interrupt context.  When a coherent allocation is vmalloc-remapped
instead of coming from the atomic pool (for example with a
restricted-dma-pool reserved-memory node under
CONFIG_DMA_RESTRICTED_POOL), dma_direct_free() calls vunmap() and hits
BUG_ON(in_interrupt()).

Allocating SG descriptors from a dma_pool and freeing them with
dma_pool_free(), or deferring dma_free_coherent() to a workqueue, avoids
this.

[ ... ]

> +	spin_lock_irqsave(&ch->pdmadev->reg_lock, pdmadev_flags);
> +	ma35d1_pdma_reg_clear(ch, PDMA_CHCTL, BIT(ch->id));
> +	spin_unlock_irqrestore(&ch->pdmadev->reg_lock, pdmadev_flags);
> +
> +	writel(BIT(ch->id), ch->base + PDMA_TDSTS);
> +	writel(BIT(ch->id), ch->base + PDMA_ABTSTS);

[ ... ]

> +static void ma35d1_synchronize(struct dma_chan *chan)
> +{
> +	struct ma35d1_chan *ch =3D to_ma35d1_pdma_chan(chan);
> +
> +	vchan_synchronize(&ch->vc);
> +}

[Severity: Medium]
Does ma35d1_terminate_all() fully stop the channel before
ma35d1_synchronize() frees the descriptors?

Clearing PDMA_CHCTL leaves PDMA_INTEN enabled and PDMA_DSCT_CTL non-zero
(as ma35d1_pdma_setup_channel() later checks before asserting PDMA_CHRST),
and ma35d1_synchronize() calls vchan_synchronize() without waiting for a
channel reset or calling synchronize_irq().  If a burst or SG fetch is
still in flight, dma_free_coherent() in vchan_synchronize() or client
unmaps after dmaengine_terminate_sync() can cause a DMA use-after-free,
and a trailing interrupt can still fire for the terminated transfer.

[ ... ]

> +	if ((readl(ch->base + PDMA_CH_OFFSET(ch->id)) & GENMASK(1, 0)) !=3D 0) {
> +		reg =3D readl(ch->base + PDMA_CHCTL);
> +		writel(0, ch->base + PDMA_CH_OFFSET(ch->id));
> +		ma35d1_pdma_reg_set(ch, PDMA_CHRST, BIT(ch->id));
> +		writel(reg | BIT(ch->id), ch->base + PDMA_CHCTL);
> +	} else {

[Severity: Medium]
Can this read-modify-write on PDMA_CHRST re-trigger a reset on another
channel?

PDMA_CHRST is a shared write-1-to-reset, auto-clearing register; if
another channel's reset bit is still set when ma35d1_pdma_reg_set() reads
it, writing it back re-triggers or extends that channel's reset.

Also, PDMA_CHCTL is restored immediately without polling PDMA_CHRST until
BIT(ch->id) clears, so the subsequent register writes can race with the
ongoing reset.  Writing BIT(ch->id) directly with writel() and polling
with readl_poll_timeout_atomic() before re-enabling PDMA_CHCTL avoids
both.

[ ... ]

> +	d->sg_len =3D sg_len;
> +	d->dma_len =3D sizeof(*d->sg) * sg_len;
> +	d->sg =3D dma_alloc_coherent(ch->dev, d->dma_len, &d->dma_addr, GFP_NOW=
AIT);

[Severity: Medium]
Will calling dma_alloc_coherent() with GFP_NOWAIT for every descriptor
exhaust the atomic coherent pool?

On non-coherent arm64 platforms like MA35D1, each allocation is rounded up
to a full 4 KiB page from the 128 KiB global atomic pool and zeroed
uncached, even though each struct ma35d1_sg is 16 bytes and single-segment
non-cyclic transfers in ma35d1_pdma_start() never use d->dma_addr.  Under
concurrent transfers across the SoC's PDMA channels, this can exhaust or
permanently expand the atomic pool and cause descriptor preparation to
fail.

Using a dma_pool for scatter-gather nodes and keeping single-segment
transfers inline in struct ma35d1_desc avoids both the overhead and pool
exhaustion.

[ ... ]

> +static void ma35d1_issue_pending(struct dma_chan *chan)
> +{
> +	struct ma35d1_chan *ch =3D to_ma35d1_pdma_chan(chan);
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&ch->vc.lock, flags);
> +
> +	if (vchan_issue_pending(&ch->vc) && !ch->desc)
> +		ma35d1_pdma_start_desc(chan);
> +
> +	spin_unlock_irqrestore(&ch->vc.lock, flags);
> +}

[Severity: High]
Can ma35d1_issue_pending() race with ma35d1_pdma_interrupt() because it
does not take pdmadev->irq_lock?

ma35d1_pdma_interrupt() snapshots and clears PDMA_TDSTS/PDMA_ABTSTS under
irq_lock before taking ch->vc.lock per channel.  If a stale status bit
for channel i is latched while ch->desc is NULL (for example right after
ma35d1_terminate_all()), another CPU can start a new descriptor in that
window:

CPU0                              CPU1
ma35d1_pdma_interrupt()
  spin_lock(&pdmadev->irq_lock)
  done =3D readl(PDMA_TDSTS)        /* stale bit i set */
  writel(done, PDMA_TDSTS)
                                  ma35d1_issue_pending()
                                    spin_lock(&ch->vc.lock)
                                    ch->desc =3D new_desc
                                    ma35d1_pdma_start(ch)
                                    spin_unlock(&ch->vc.lock)
  spin_lock(&ch->vc.lock)
  ma35d1_pdma_complete(ch)        <-- completes active new_desc

vchan_complete() then notifies the client and frees new_desc->sg via
dma_free_coherent() while hardware is still transferring new_desc, causing
a DMA use-after-free.  Taking pdmadev->irq_lock before ch->vc.lock in
ma35d1_issue_pending() matches ma35d1_terminate_all() and closes the gap.

[ ... ]

> +		if (ch->desc) {
> +			if (test_bit(i, &abort) && ch->desc->cyclic) {
> +				vchan_terminate_vdesc(&ch->desc->vd);
> +				ch->desc =3D NULL;
> +			} else if (test_bit(i, &abort)) {
> +				ch->desc->vd.tx_result.result =3D DMA_TRANS_ABORTED;
> +				ma35d1_pdma_complete(ch);

[Severity: Medium]
Should a cyclic abort also disable the channel and report the error to the
client?

Unlike ma35d1_terminate_all(), this branch leaves PDMA_CHCTL and
PDMA_INTEN enabled, so if hardware does not halt the channel on target
abort the circular SG ring can keep running DMA after ch->desc is cleared.
In addition, vchan_terminate_vdesc() does not invoke a callback or advance
the cookie, and device_tx_status uses plain dma_cookie_status(), so cyclic
clients keep seeing DMA_IN_PROGRESS while period callbacks silently stop.

[ ... ]

> +static void ma35d1_pdma_hw_disable(void *data)
> +{
> +	struct ma35d1_pdmadev *pdmadev =3D data;
> +	void __iomem *base =3D pdmadev->channels[0].base;
> +
> +	writel(0, base + PDMA_INTEN);
> +	synchronize_irq(pdmadev->irq);
> +	writel(0, base + PDMA_CHCTL);
> +	writel(0, base + PDMA_INTEN);
> +}

[Severity: Medium]
Can an in-flight ma35d1_pdma_interrupt() re-enable PDMA_CHCTL and
PDMA_INTEN while ma35d1_pdma_hw_disable() is running?

Because ma35d1_pdma_hw_disable() runs before devm_free_irq() and calls
synchronize_irq() without disabling the IRQ line or taking reg_lock, a
channel with queued descriptors can chain into the next transfer:

CPU0                              CPU1
ma35d1_pdma_hw_disable()          ma35d1_pdma_interrupt()
  writel(0, PDMA_INTEN)             ma35d1_pdma_complete(ch)
                                      ma35d1_pdma_setup_channel()
                                        /* re-enables CHCTL & INTEN */
                                      ma35d1_pdma_start(ch) /* D2 */
  synchronize_irq() returns
  writel(0, PDMA_CHCTL)           <hardirq: D2 completes>
  writel(0, PDMA_INTEN)           ma35d1_pdma_interrupt()
returns                             ma35d1_pdma_setup_channel()
                                    ma35d1_pdma_start(ch) /* D3 */
                                      <-- DMA active after hw_disable

Hardware DMA can remain active across free_irq(), iounmap(), and clock
disable.  Disabling or freeing the IRQ before clearing PDMA_CHCTL and
PDMA_INTEN closes this race.

[ ... ]

> +	rst =3D devm_reset_control_get_optional_exclusive_deasserted(dev, NULL);
> +	if (IS_ERR(rst))
> +		return dev_err_probe(dev, PTR_ERR(rst), "Failed to get reset\n");

[Severity: Medium]
Should ma35d1_pdma_probe() quiesce the hardware registers before calling
devm_request_irq()?

The optional reset control is only deasserted, not pulsed, and the probe
path never clears PDMA_CHCTL, PDMA_INTEN, PDMA_TDSTS, or PDMA_ABTSTS
before requesting the IRQ.  If a bootloader or kexec kernel left a channel
active or status bits pending, devm_request_irq() can immediately fire
spurious or continuous interrupts or leave stale DMA transfers running.

[ ... ]

> +	ret =3D devm_add_action_or_reset(dev, ma35d1_pdma_tasklet_kill, pdmadev=
);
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
> +	ret =3D devm_add_action_or_reset(dev, ma35d1_pdma_hw_disable, pdmadev);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D devm_of_dma_controller_register(dev, node, ma35d1_of_xlate, pdm=
adev);

[Severity: Medium]
Is this devres registration order inverted for both probe and teardown?

dmaenginem_async_device_register() immediately publishes DMA_MEMCPY
channels on dma_device_list before devm_request_irq() installs the
handler.  On unbind or late probe failure, LIFO teardown then runs
ma35d1_pdma_hw_disable() and devm_free_irq() while channels are still
registered, so a concurrent DMA_MEMCPY client can acquire a channel and
re-enable PDMA_CHCTL and PDMA_INTEN right before iounmap() and clock
disable.

In addition, ma35d1_pdma_tasklet_kill() runs after
dma_async_device_unregister(), allowing scheduled vchan_complete()
tasklets to run concurrently with or after channel teardown.  Registering
the IRQ, hardware disable, and tasklet kill before
dmaenginem_async_device_register() fixes both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210000342.1841=
100-1-shanchun1218@gmail.com?part=3D2
