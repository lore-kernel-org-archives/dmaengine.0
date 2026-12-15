Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315426;
	b=qBPBiY4/XtzC+L3AAsCH90WfU3tXRQ/AcQsyZRcHJV/3hYeJ3KyFtNJvxu4WRG5+z0Qb
	 6ftVS29P9MKApMHjzPN31+oMpubFlJgnALAqfZtPLCylODVAOXqnxMuZfg8axBUCJBzwj
	 EAIJGErODaEoNdiWBB9wAy8RK4nYFwdVXg6FCIHxOcpLfdb9ZL/IMC/CyaDft6DCYMxA6
	 yW3Gfjd8IOGmUrzMZkkKbfSiUcuFVN2ZqFcegzoBzCfMCTHsxTLDjZ8IR0mB4NRFZLhlu
	 WGyq1NvDMAbmYshCAGvePqy1PLukkPswxaAwEiE0ShcRu6P5AS8wq8GlZDggpjcpFPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315426;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=Iyn4Qw973As9glnuZaEFGbpIJKzjGIXc+JgpCnNEFu8=;
	b=y9MsGLUYEF0qkBZVBCxNiHnTx7Dwv126cHK6YXy1aLhb1xdwUol6JAEA+UXzhn167JFH
	 xhWt8PLy40ZfsnVA2IR+ZkcipDPWps+jnvJZ2vHSlhQszt3F9X01HUa88KX/HrbP8v8qd
	 ZtvWN8pVBjPvggWl3+X0gaaTV54XUZc8iCYsnkt6h/QTPdJixvndjEGT4PFuwCDrPSjLD
	 TkFMqKkUYSODIdoLKn8EHIWgygDU8MUjQnAob0qcQQ1b2iVsHAntBgN2kFa8WkJW23KFh
	 Jdku9AYkUY0SwtG9tKbCCx/0qKhes3QHgAUKIT2qUCij53Jdke3GI5/NOIF8GlO83Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PphdbrHB;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F482606A31D
	for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 06:17:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F482606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PphdbrHB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Message-ID:MIME-Version:
	Content-Type; bh=Iyn4Qw973As9glnuZaEFGbpIJKzjGIXc+JgpCnNEFu8=;
	b=PphdbrHBVM17GOXkz3aChYvAss1F81EFb46fhag7078wgOjUDHgbxZUNozXSIq
	XipQ1wYDIykwbE85PBUwrJuiulPjLw/sbpcPY8NRTE9a3aT68u1KkqHjM4B4hmy8
	hdpB0bKWfNnB1HDvz7ImKtJ/SuZiNpV8PfqjtUcVaW8mc=
Received: from thomas-vm (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3_7g42yBrQipSOg--.19960S2;
	Tue, 15 Dec 2026 14:16:26 +0800 (CST)
Date: Tue, 15 Dec 2026 14:16:23 +0800
From: Thomas Zhang <zht_304@163.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: vigneshr@ti.com, vkoul@kernel.org, Frank.Li@kernel.org, 
	tony@atomide.com, dmaengine@vger.kernel.org
Subject: Re: [PATCH] dmaengine: ti: omap-dma: Bring back errata i378
 workaround
Message-ID: <ayCtxuXMMv_4ehHG@thomas-vm>
Mail-Followup-To: Frank Li <Frank.li@oss.nxp.com>, vigneshr@ti.com, 
	vkoul@kernel.org, Frank.Li@kernel.org, tony@atomide.com, dmaengine@vger.kernel.org
References: <20261214053147.372439-1-zht_304@163.com>
 <ayAkAI-xbPABDWuW@SMW015318>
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
In-Reply-To: <ayAkAI-xbPABDWuW@SMW015318>
X-CM-TRANSID:_____wD3_7g42yBrQipSOg--.19960S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtr15Jr1UWFWkGr4fWFW3Jrb_yoWkZrg_ua
	n09Fyv9345A34Syws8Jrn8CrZ7GFWDZa1kWr4jkF9aq397AayrAryvvr93Gw1qqay3K3ZF
	k3sIva1fX397ZjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUj48B5UUUUU==
X-CM-SenderInfo: 52kwsjiqu6il2tof0z/xtbC6Rrnq2sg2zpZVwAA3b

On Mon, Dec 14, 2026 at 11:14:40AM -0600, Frank Li wrote:
> On Mon, Dec 14, 2026 at 01:31:47PM +0800, Thomas Zhang wrote:
> >  static void omap_dma_start_sg(struct omap_chan *c, struct omap_desc *d)
> >  {
> >         struct omap_sg *sg = d->sg + c->sgidx;
> > @@ -612,19 +624,42 @@ static void omap_dma_callback(int ch, u16 status, void *data)
> >         struct omap_chan *c = data;
> >         struct omap_desc *d;
> >         unsigned long flags;
> > +       struct omap_dmadev *od = to_omap_dma_dev(c->vc.chan.device);
> >
> >         spin_lock_irqsave(&c->vc.lock, flags);
> >         d = c->desc;
> > -       if (d) {
> > -               if (c->cyclic) {
> > -                       vchan_cyclic_callback(&d->vd);
> > -               } else if (d->using_ll || c->sgidx == d->sglen) {
> > +
> > +       if (!d)
> > +               goto out;
> > +
> > +       if (c->cyclic) {
> > +               vchan_cyclic_callback(&d->vd);
> 
> why cyclic needn't such fix?
> 
> Frank

Thanks Frank for reviewing it.

Cyclic desc should also be affected by this errta. I previously thought
it was not clear how to recover from transaction error for cyclic desc.
I'll update a V2 patch to include cyclic. only do the abort but keep the 
channel disabled, don't complete the cyclic descriptor. i.e. expect dma
client to restart the request.

Thomas

