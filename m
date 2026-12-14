Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246716;
	b=sqhRHmBnNtWLckPFawEwjbzJM/o5mruOD46Y17HKLZbU20nogqG438U0sNcfHe0ae8gE
	 PTlOmi4/CeOXewytczMP4Ro5cYyQiIfB6z6gTCCB/JhobHoE9MjVkpS9+ipTi2JQ6NeGP
	 y5ZEyZ8P75sPTz8KhAGaUXEH/HBB1lFt06vjQ/bvx/FfiENb0rfnQDezwAr4S9KBOZ5dg
	 DrNNk2OYUgaC9GGQdn1ZEJdmtBlTBt/L4ck7e2KU5GSdfJ5yr8jF9rzPLi1yIrsexBxS/
	 YGF19eHx2iS9vic4MHZo8X43ev9pJ2gEhcWKVGFiYjcrs1mqbLBjPxX6EFNoR3PqCuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ec+dKgH7RFAj/61XuJrj21SIATZHXI8lrrd4D7jMpSQ=;
	b=BZZtowkU2huy3R2hcwackKZpqLyTLNgPwGZ9lpki1VPtnuYM7hBJs+QlYSDPGNKOM9bS
	 /Qz+FEcqAAyiaotuiiAMqzMAwrAnkRPYQWMlBTbBZ62jAyvUdFDe/q/h/uaOzfOnLeMfb
	 Tzz0a5/6R4awu75dxtAJqFuZMuY82pTKTfUehZxlHrkpd97vrDhBG8m/2UXIKdl6eTZct
	 EPRiDQxW/3glMdqIvDe6vxNr7mY3ce86Mlnm1zGM3yr8aBeTMPsgxWHYSdE/jzEmtfclT
	 mT4WSSNCZNUjkmgWi8hVzVsczwG4t58W+PmMTS/4GBnbQj3/CL5qt5tGM1N/Gi3s65g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3ebcpIz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5FF9606A32E;
	Mon, 14 Dec 2026 11:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3ebcpIz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CC451F01563;
	Mon, 14 Dec 2026 11:11:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246716;
	bh=Ec+dKgH7RFAj/61XuJrj21SIATZHXI8lrrd4D7jMpSQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J3ebcpIzXdMT3xHzqZW92SuMXyscW60G6ytv/C0FtgfEjhrS2eA819qGvEnJ8ksjE
	 u7tggxoa1lmdG0sPgwq4trmbcyAY+LARihNBZs1Oul8TufdNJj3sb3z2EakqZPvn2b
	 n+1mwewo1G6YOba8wrKx/cnZIj1+Gd9YhUxCalLlqJz98ctKtsuZMk1pHLZWDr67WR
	 5BFoFqOY/pvOZKBuKb6+GEDhJpeWoQZMDmOtHNEZvo+tyKSAzJHhKeFLXvAxVzVFO5
	 n8U6yDCNG1F/0ofZAoIKved6VDB7gF9FFlotKkfAbI7Q/l+VBdiX5MnWzBOD+fRgtf
	 BN/xTkcZBquyQ==
Message-ID: <sashiko-outbox-268396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 05/15] dmaengine: arm-dma350: Serialize IRQ and
 termination state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jelly Jia" <jelly.jia@cixtech.com>
Cc: devicetree@vger.kernel.org, dmaengine@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261214105632.1938335-6-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
 <20261214105632.1938335-6-jelly.jia@cixtech.com>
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
Date: Mon, 14 Dec 2026 11:11:55 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dmaengine: arm-dma350: stale CH_STATUS bits survive
  d350_synchronize()
- [Medium] dmaengine: arm-dma350: CH_INTREN cleared without CH_STATUS
  clear on teardown
- [Medium] dmaengine: arm-dma350: unconditional vc.lock in shared-IRQ
  d350_irq()
--

commit fb131a05569b9b3e7731b3e9c3ed54293c25d8e9
Author: Jelly Jia <Jelly.Jia@cixtech.com>

dmaengine: arm-dma350: Serialize IRQ and termination state

This patch moves CH_STATUS sampling and descriptor completion in d350_irq()
under dch->vc.lock, preserves DMA_ERROR until termination, and adds a bound=
ed
STOPCMD wait and IRQ synchronization during channel synchronization and
teardown.

> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index 78253460d2419..cf3fa821b7701 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c

[ ... ]

>  static void d350_synchronize(struct dma_chan *chan)
>  {
>  	struct d350_chan *dch =3D to_d350_chan(chan);
> =20
> +	/* A stop timeout must not skip IRQ or callback synchronization. */
> +	d350_wait_for_stop(dch);
> +	synchronize_irq(dch->irq);
>  	vchan_synchronize(&dch->vc);
>  }

[Severity: Medium]
Can stale CH_STAT_DONE or CH_STAT_ERR bits survive d350_synchronize() and be
misattributed to the next transfer?

Neither d350_terminate_all(), d350_synchronize(), nor d350_start_next() cle=
ars
the W1C status bits in CH_STATUS.  Because __synchronize_hardirq() only wai=
ts
for an active or in-progress handler and not for an interrupt still pending=
 at
the interrupt controller, a completion or error latched before CH_CMD_STOP
halts the channel can outlive synchronize_irq() if the target CPU has local
IRQs masked:

CPU0                                    CPU1
----                                    ----
d350_terminate_all()
  writel_relaxed(CH_CMD_STOP, ...)
  dch->desc =3D NULL
  /* HW finishes before stop, latches CH_STAT_DONE */
                                        /* local IRQs masked; IRQ pending */
d350_synchronize()
  d350_wait_for_stop()
  synchronize_irq()  /* returns: IRQ not active */
d350_start_next()
  dch->desc =3D new_desc
  writel(CH_CMD_ENABLE, ...)
                                        /* local IRQs unmasked */
                                        d350_irq()
                                          readl(CH_STATUS) -> stale DONE
                                          vchan_cookie_complete(new_desc)
                                            <-- premature completion

Premature completion lets the client unmap or free its DMA buffers while
hardware is still transferring into them, causing DMA buffer use-after-free.
Clearing CH_STAT_DONE | CH_STAT_ERR after d350_wait_for_stop() and before
synchronize_irq() would prevent stale status from surviving synchronization.

[ ... ]

> @@ -469,17 +496,38 @@ static void d350_issue_pending(struct dma_chan *cha=
n)
>  static irqreturn_t d350_irq(int irq, void *data)
>  {
>  	struct d350_chan *dch =3D data;
> -	struct device *dev =3D dch->vc.chan.device->dev;
> -	struct virt_dma_desc *vd =3D &dch->desc->vd;
> +	struct virt_dma_desc *vd;
> +	struct d350_desc *desc;
> +	u32 residue;
>  	u32 ch_status;
> +	u32 irq_status;
> +	u32 errinfo =3D 0;
> +
> +	/* Keep the sampled status paired with the active descriptor. */
> +	spin_lock(&dch->vc.lock);
> =20
>  	ch_status =3D readl(dch->base + CH_STATUS);
> -	if (!ch_status)
> +	irq_status =3D ch_status & (CH_STAT_INTR_DONE | CH_STAT_INTR_ERR);
> +	if (!irq_status) {
> +		spin_unlock(&dch->vc.lock);
>  		return IRQ_NONE;
> +	}

[Severity: Medium]
Does acquiring dch->vc.lock before checking CH_STATUS introduce cross-chann=
el
spinlock contention on shared-IRQ controllers?

d350_alloc_chan_resources() registers d350_irq() with IRQF_SHARED, and in
arch/arm64/boot/dts/cix/sky1.dtsi all 8 channels share GIC_SPI 303.  Every
interrupt on one channel now takes vc.lock across an uncached MMIO readl() =
on
all other allocated channels, contending with callers such as
d350_issue_pending() -> d350_start_next() and delaying dispatch to the actu=
al
interrupting channel.

A lockless readl(dch->base + CH_STATUS) fast path returning IRQ_NONE when
neither CH_STAT_INTR_DONE nor CH_STAT_INTR_ERR is set, followed by re-readi=
ng
CH_STATUS under dch->vc.lock, would avoid locking non-interrupting channels
while keeping status and descriptor handling serialized.

[ ... ]

> @@ -524,7 +570,11 @@ static void d350_free_chan_resources(struct dma_chan=
 *chan)
>  	struct d350_chan *dch =3D to_d350_chan(chan);
> =20
>  	writel_relaxed(0, dch->base + CH_INTREN);
> +	d350_terminate_all(chan);
> +	d350_wait_for_stop(dch);
> +
>  	free_irq(dch->irq, dch);
> +	vchan_synchronize(&dch->vc);
>  	vchan_free_chan_resources(&dch->vc);
>  }

[Severity: Medium]
Can zeroing CH_INTREN before stopping the channel without clearing CH_STATUS
leave sticky CH_STAT_DONE or CH_STAT_ERR bits across channel reallocation?

Because d350_irq() now returns IRQ_NONE whenever the masked CH_STAT_INTR_*
bits read 0, any transfer that finishes or faults while stopping under
CH_CMD_STOP leaves raw CH_STAT_DONE or CH_STAT_ERR latched.  When
d350_alloc_chan_resources() later re-enables CH_INTREN without clearing
CH_STATUS, that stale status fires immediately and can prematurely complete=
 or
fail the next client's transfer.

On a shared level-triggered IRQ line, if an interrupt is already pending ju=
st
before CH_INTREN is cleared and remains unacknowledged when free_irq() unli=
nks
this channel, it can also cause an unhandled IRQ storm that disables the
shared line for the remaining channels.

Stopping the channel and waiting for CH_CMD_STOP to clear before zeroing
CH_INTREN, then clearing CH_STAT_DONE | CH_STAT_ERR before free_irq() (and
before enabling CH_INTREN in d350_alloc_chan_resources()), would avoid both
problems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214105632.1938=
335-1-jelly.jia@cixtech.com?part=3D5
