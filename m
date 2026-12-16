Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400258;
	b=zyRyCwbSQvD3BGYrrHt8DWtyETGiSHsvi6kqQzdUJxcp/HaoQnfKCBJMvcUbt4AHPjd0
	 UDFMXCBu1mXoZu6qGE0aYrDb9Z4FGXPedES53ZhNy/n/AOUgiQtZr/HS36Fqw5qnZNfZt
	 CPPNsj81X0fKdhCBIbzTEzon65hPOdpBaMHI6IDaZx5G7vTZKPQ4rbYa3mFyJi/Y5tfKj
	 BDAUkEflEr5/c6xbnLdgPYB1TRCsXG+72DwpOqyNPVQJzAFO7yWztgoQbeB3zvmaCuvba
	 iy0m4F1gZC5b14bqjfvfBe1ZR+JkwGTwGJla9s15qizOjkhH9nKhCX/zsQgbaZM5JTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400258;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=ixSvVk4APD44XsAy0LcbXXlWvCb1yTYt6l3UdSTboH8=;
	b=3CzyvjW9lVkPdwIxv3cUpC3G5gIp4ONwVy8VtYVR+1CckRTDOpCZnfCwn+qV6Qu2vr+H
	 OO1NoSl7ZFJD/dJJORvlCG98R7TslUtgLiR1TkPjUSgtN3yE/N5mSJB8PBAu2i1eJ3hY7
	 lC1o8lDuHimdmXOOD2H2+QC6YRp4+gGB+y58rIEW15yC4t9VID7LNB9KmlsKizQHqf2yH
	 g4Ceo1sN1NIrJ7w/7Xri35jQ+++PMLaS8I/Phl4fXj69f3m89ckIpmhAvvveY4CYV2d++
	 pVl/LPRZXr0z9rIUIa7c+X9BOtgVrVF87l6Q8kdVbxZeEUPhwaYp+YPB9Ej8bPNdIrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kZbRpYAv;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABD4606A31D
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 05:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ABD4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kZbRpYAv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Message-ID:MIME-Version:
	Content-Type; bh=ixSvVk4APD44XsAy0LcbXXlWvCb1yTYt6l3UdSTboH8=;
	b=kZbRpYAvDd8Artcz5CBp8vfrjhIDon58KuyFU8fWFd3wQQYh/nLBhCuvtN+4ho
	6zahcnx+pvGEiipILwK43taG6arwvDqk2MaCSXVaOpCOpPlDF0xnEtmHCnRqA5eH
	JwlbIs71AUCMEAkNLTGDflTDpnFYkapO//bxamv4W+Lws=
Received: from thomas-vm (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3H1WfJiJr5VlCOw--.9971S2;
	Wed, 16 Dec 2026 13:50:25 +0800 (CST)
Date: Wed, 16 Dec 2026 13:50:22 +0800
From: Thomas Zhang <zht_304@163.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: vigneshr@ti.com, vkoul@kernel.org, Frank.Li@kernel.org, 
	tony@atomide.com, dmaengine@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dmaengine: ti: omap-dma: factor out residue
 calculation
Message-ID: <ayIlW57cJ6AP_UqD@thomas-vm>
Mail-Followup-To: Frank Li <Frank.li@oss.nxp.com>, vigneshr@ti.com, 
	vkoul@kernel.org, Frank.Li@kernel.org, tony@atomide.com, dmaengine@vger.kernel.org
References: <20261214053147.372439-1-zht_304@163.com>
 <20261215080558.479620-1-zht_304@163.com>
 <20261215080558.479620-2-zht_304@163.com>
 <ayFedIvtzKlronwr@SMW015318>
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
In-Reply-To: <ayFedIvtzKlronwr@SMW015318>
X-CM-TRANSID:_____wD3H1WfJiJr5VlCOw--.9971S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxArWxZFWxCrWrAr47GFWktFb_yoW5AryrpF
	9rta13Cw4jqrW7Ca18Xw4UXrn8urn5tFWIqrWxG34F9Fn0vr12g3ZxGa4Y9F97AayUArWS
	va1Dtwn3Cwn0yrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UBa0dUUUUU=
X-CM-SenderInfo: 52kwsjiqu6il2tof0z/xtbC6gEV2GsiJqHQfwAA3H

On Tue, Dec 15, 2026 at 09:36:20AM -0600, Frank Li wrote:
> On Tue, Dec 15, 2026 at 04:05:57PM +0800, Thomas Zhang wrote:
> > [You don't often get email from zht_304@163.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> >
> > The number of bytes left in the currently running descriptor is
> > computed inline in omap_dma_tx_status(). Pull that logic out into a
> > omap_dma_get_residue() helper so it can be reused to report the
> > residue of a transfer that terminated with an error, in addition to
> > tx_status().
> >
> > No functional change
> >
> > Signed-off-by: Thomas Zhang <zht_304@163.com>
> > ---
> 
> Please don't post new version to old thread.
> 

Thanks Frank.
This little refactor patch is for the next commit.
Should I re-send this new V2 not linked to V1 changes?


> >  drivers/dma/ti/omap-dma.c | 27 +++++++++++++++++----------
> >  1 file changed, 17 insertions(+), 10 deletions(-)
> >
> > diff --git a/drivers/dma/ti/omap-dma.c b/drivers/dma/ti/omap-dma.c
> > index 93b6a4682085..26103bde6a21 100644
> > --- a/drivers/dma/ti/omap-dma.c
> > +++ b/drivers/dma/ti/omap-dma.c
> > @@ -230,6 +230,8 @@ static struct of_dma_filter_info omap_dma_info = {
> >         .filter_fn = omap_dma_filter_fn,
> >  };
> >
> > +static u32 omap_dma_get_residue(struct omap_chan *c, struct omap_desc *d);
> > +
> 
> this is new added function, why need forward declear
> 
> Frank
> 

beacuse it's to be called in the omap_dma_callback() in the next commit.
d->vd.tx_result.residue = omap_dma_get_residue(c, d);
Do I need to move such forward desclaration into the next commit?

> >  static inline struct omap_dmadev *to_omap_dma_dev(struct dma_device *d)
> >  {
> >         return container_of(d, struct omap_dmadev, ddev);
> > @@ -884,6 +886,20 @@ static dma_addr_t omap_dma_get_dst_pos(struct omap_chan *c)
> >         return addr;
> >  }
> >
> > +static u32 omap_dma_get_residue(struct omap_chan *c, struct omap_desc *d)
> > +{
> > +       dma_addr_t pos;
> > +
> > +       if (d->dir == DMA_MEM_TO_DEV)
> > +               pos = omap_dma_get_src_pos(c);
> > +       else if (d->dir == DMA_DEV_TO_MEM  || d->dir == DMA_MEM_TO_MEM)
> > +               pos = omap_dma_get_dst_pos(c);
> > +       else
> > +               pos = 0;
> > +
> > +       return omap_dma_desc_size_pos(d, pos);
> > +}
> > +
> >  static enum dma_status omap_dma_tx_status(struct dma_chan *chan,
> >         dma_cookie_t cookie, struct dma_tx_state *txstate)
> >  {
> > @@ -904,16 +920,7 @@ static enum dma_status omap_dma_tx_status(struct dma_chan *chan,
> >                 goto out;
> >
> >         if (d) {
> > -               dma_addr_t pos;
> > -
> > -               if (d->dir == DMA_MEM_TO_DEV)
> > -                       pos = omap_dma_get_src_pos(c);
> > -               else if (d->dir == DMA_DEV_TO_MEM  || d->dir == DMA_MEM_TO_MEM)
> > -                       pos = omap_dma_get_dst_pos(c);
> > -               else
> > -                       pos = 0;
> > -
> > -               txstate->residue = omap_dma_desc_size_pos(d, pos);
> > +               txstate->residue = omap_dma_get_residue(c, d);
> >         } else {
> >                 struct virt_dma_desc *vd = vchan_find_desc(&c->vc, cookie);
> >
> > --
> > 2.53.0
> >

