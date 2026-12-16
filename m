Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401755;
	b=ntpgPLZvlFVssmpa0neL6AdGr8TXz3sd+ILRNo6Z31t/7rW/sTF0Xh4xkIZu6eevnc1g
	 uuGF0yDpZjcR28tIbr9ZEuwZiTg0yz33aX7yJRPFWKnOGP4MrZsF9pAMfXZUb+Ty9haH8
	 I9dsIk0sWIpAAyr1moqXo6+BXwMhpEdz+PS2aqse5XdCP2UGNjcM1eTtAk/9MZBHP0lC+
	 URjKlILdpp72cQoxNRNuW3OUJH64c6d3/BSmvtWzxblEUTzvA9jeMmIe071Je7nW1wlHo
	 qI2OrOQKpdb3jIIDrZYzFog4cGWyybK+CUgN0qBnjGnCvDol1Jezh1w923gHESZIwQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401755;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=dyFxUYDVQvBqIjRPmOTfLXg0DuZwE212fsPbi4vQ9n4=;
	b=YWZTsPycd3AJ/TkIud2TN5A7t3bb/WQMN7gpKh5subiVql6bdoJLPJ65+LN9v5INsgYn
	 b6wMBaLNk8xULlikSyiRY03vDa8PGaUUQWK/pvYgPcnUrxVW+lHv0EMcc5KEwhw7XMJam
	 77AT297XeE2Z5txbdEBoK8AM8/EwuqhN5Vc7qtB7uDmz5hW6VCE05L2B/zXIwUAVxvysM
	 jQaiQ2e11HvXyQXvQ5P5A3L+/XHhTK/0ETZ6CJPcWQF80p7hInpUeLJdBc/PClZiMs3iP
	 WRwxzxD43d6hhgJ7nk6cCb77/rerCnPDDnz18pV1whKKxLG9sxM6S3N1oC131Vg0pYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XbGJM1Jb;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30EC6606A31D
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 06:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30EC6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XbGJM1Jb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Message-ID:MIME-Version:
	Content-Type; bh=dyFxUYDVQvBqIjRPmOTfLXg0DuZwE212fsPbi4vQ9n4=;
	b=XbGJM1Jbuudo9kLj0XY2ZqGm5rz6pA5pJin/IaPjNHLVlZJFY1NARMtZxL54+k
	VFILM6HQ2uMWq9T3N/qcxAvRlQ5XD8b4yiL6B0jWt7zMhypfK/mj2JxUuYDJ7fuU
	6PUgBw4ztUfyTSHbYVBCG1miOtKpQuqIypItjPC+kfk3k=
Received: from thomas-vm (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDnL6d3LCJrWGAuOw--.29286S2;
	Wed, 16 Dec 2026 14:15:21 +0800 (CST)
Date: Wed, 16 Dec 2026 14:15:19 +0800
From: Thomas Zhang <zht_304@163.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: vigneshr@ti.com, vkoul@kernel.org, Frank.Li@kernel.org, 
	tony@atomide.com, dmaengine@vger.kernel.org
Subject: Re: [PATCH v2 2/2] dmaengine: ti: omap-dma: Bring back errata i378
 workaround
Message-ID: <ayImxuMTaRdXXzUa@thomas-vm>
Mail-Followup-To: Frank Li <Frank.li@oss.nxp.com>, vigneshr@ti.com, 
	vkoul@kernel.org, Frank.Li@kernel.org, tony@atomide.com, dmaengine@vger.kernel.org
References: <20261214053147.372439-1-zht_304@163.com>
 <20261215080558.479620-1-zht_304@163.com>
 <20261215080558.479620-3-zht_304@163.com>
 <ayFf9PoNmg54vVc_@SMW015318>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayFf9PoNmg54vVc_@SMW015318>
X-CM-TRANSID:_____wDnL6d3LCJrWGAuOw--.29286S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZw1rArW3uF4xGw4DKw43Awb_yoW5try7pF
	Zrtayaka1jqF13Xa12qr4jqF1Ykw4ftFyjkr48Ja47A3s8Zrn7Wa45Ka4j9r4DA34xuryI
	vF4jy3srCr4qkrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uxl1PUUUUU=
X-CM-SenderInfo: 52kwsjiqu6il2tof0z/xtbC6hqMUGsiLHo8cwAA38

On Tue, Dec 15, 2026 at 09:42:44AM -0600, Frank Li wrote:
> On Tue, Dec 15, 2026 at 04:05:58PM +0800, Thomas Zhang wrote:
> > Errata i378 requires software to explicitly disable the channel
> > after a transaction error. That workaround was lost when the IRQ
> > handling moved into the dmaengine driver; DMA_ERRATA_i378 is still set
> > up in arch/arm/mach-omap2/dma.c but has no consumer left.
> > So bring it back.
> >
> > Fixes: 6ddeb6d84459 ("dmaengine: omap-dma: move IRQ handling to omap-dma")
> >
> > Signed-off-by: Thomas Zhang <zht_304@163.com>
> > ---
> >  drivers/dma/ti/omap-dma.c | 54 +++++++++++++++++++++++++++++++++------
> >  1 file changed, 46 insertions(+), 8 deletions(-)
> >
> > diff --git a/drivers/dma/ti/omap-dma.c b/drivers/dma/ti/omap-dma.c
> > index 26103bde6a21..9a24c8ef97f3 100644
> > --- a/drivers/dma/ti/omap-dma.c
> > +++ b/drivers/dma/ti/omap-dma.c
> > @@ -538,6 +538,18 @@ static int omap_dma_stop(struct omap_chan *c)
> >  	return 0;
> >  }
> >
> > +static void omap_dma_abort(struct omap_chan *c)
> > +{
> > +	uint32_t val;
> > +
> > +	val = omap_dma_chan_read(c, CCR);
> > +	val &= ~CCR_ENABLE;
> > +	omap_dma_chan_write(c, CCR, val);
> > +
> > +	omap_dma_chan_write(c, CICR, 0);
> > +	c->running = false;
> > +}
> > +
> >  static void omap_dma_start_sg(struct omap_chan *c, struct omap_desc *d)
> >  {
> >  	struct omap_sg *sg = d->sg + c->sgidx;
> > @@ -614,19 +626,45 @@ static void omap_dma_callback(int ch, u16 status, void *data)
> >  	struct omap_chan *c = data;
> >  	struct omap_desc *d;
> >  	unsigned long flags;
> > +	struct omap_dmadev *od = to_omap_dma_dev(c->vc.chan.device);
> >
> >  	spin_lock_irqsave(&c->vc.lock, flags);
> >  	d = c->desc;
> > -	if (d) {
> > -		if (c->cyclic) {
> > -			vchan_cyclic_callback(&d->vd);
> > -		} else if (d->using_ll || c->sgidx == d->sglen) {
> > -			omap_dma_start_desc(c);
> > -			vchan_cookie_complete(&d->vd);
> > -		} else {
> > -			omap_dma_start_sg(c, d);
> > +
> > +	if (!d)
> > +		goto out;
> > +
> > +	if (unlikely(status & OMAP2_DMA_TRANS_ERR_IRQ)) {
> > +		dev_warn_ratelimited(c->vc.chan.device->dev,
> > +			     "DMA error (csr 0x%04x) on channel %d\n",
> > +			     status, ch);
> > +		/*
> > +		 * Errata i378: the channel is not disabled by the hardware after a
> > +		 * transaction error, so make sure it is stopped before a new transfer
> > +		 * gets programmed.
> > +		 */
> > +		if (od->plat->errata & DMA_ERRATA_i378) {
> > +			omap_dma_abort(c);
> > +			/* don't complete the cyclic descriptor */
> > +			if (!c->cyclic) {
> > +				d->vd.tx_result.result = DMA_TRANS_ABORTED;
> > +				d->vd.tx_result.residue = omap_dma_get_residue(c, d);
> > +				omap_dma_start_desc(c);
> > +				vchan_cookie_complete(&d->vd);
> > +			}
> > +			goto out;
> 
> Not call vchan_cyclic_callback() and restart DMA, if err happen at cyclic,
> does cyclic silence stopped, or hardware can continue?
> 
> Frank
> 


Cyclic will silence stopped as we already disable the channel. so don't
call the period callback on purpose, to expect the dma client could 
detect it and restart the dma request. Or driver shoud restart the cyclic
itself?  What's the preferred way in cyclic dmaengine api design?

> >  		}
> >  	}
> > +
> > +	if (c->cyclic) {
> > +		vchan_cyclic_callback(&d->vd);
> > +	} else if (d->using_ll || c->sgidx == d->sglen) {
> > +		omap_dma_start_desc(c);
> > +		vchan_cookie_complete(&d->vd);
> > +	} else {
> > +		omap_dma_start_sg(c, d);
> > +	}
> > +out:
> >  	spin_unlock_irqrestore(&c->vc.lock, flags);
> >  }
> >
> > --
> > 2.53.0
> >

