Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797450354;
	b=QLl1ZJM7YrHdolclFB3JKUsG4TdzDMqXgznZvHLypTYTydkLGOanPalfsC2k1z5ssch1
	 KqjDjzHrJqGX6a502G9aOl5h7Vt4jHvb3Eh5TN03OsJgp77iwWzGDKCZ0Wpjyz1cyMNRC
	 vF6643JvFk3R2nrvYzMoMZrIWrza10zfWkEmuu0e7BpvEpEuUXsCmSonfX82rBarE4hKu
	 bf3mrfuHGGxh7Q0NkbV91HPRxutI0SBz9fwqJlPvCv26CxfbM8RXiJ293aMjmgMcnu0Ga
	 fk1koAkjGE+/JlB/z/lnbKlXPiGJ9gbUZlMzgcP8GQNwMs8OvJJUqp1uQWpVOgjK+dA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lQnT7si6xDX6OowiCiTe9Xm+ik1KTXJzvxugmEZ/G7Y=;
	b=hcnPtxa8dNWgKGwZIE20Qitk2SdokX8CGTXL/kwznycHLAmCRcNGA0oYUuc1SQ/8kHAy
	 LosAYuQGZdgXcqynPHYxIn5oeIMDNOX5FpcrMfI0iGaC7u4H5VqE8x5qD9drz0FY2dotG
	 YYtlG151HXrvy+x93azU8dG1sk5FHxGG8TPv2mOwLJfCy3UiXL/UJJNv2ZSxdPgdMbASs
	 1qlxL6yytrsONLuwdfzPX3IMpGxim9Y/+b51vPYzyaItBtTdZHS9Ko6fVOkvn6+tRm+Yv
	 vBgqj3wIjtPwxD5C5Fe48Xf1bE+QvMdX8fY98ZCyyXvyBE8u8wDUZrUV7Mz2Wnpr9kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJkumxAJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D29606A31D
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 19:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6D29606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJkumxAJ
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5ecd9a400cbso1462621e0c.0
        for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 11:45:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797450353; cv=none;
        d=google.com; s=arc-20260327;
        b=WCbLDhGcedjtTDStembn7MVN7faeuwhZND+yr2ujG/F3lq0qiUkRDfbWVoZ08Uhix6
         LffFzZNE0kWB9UFNB91lK3mGhPM43nnOPKDhb7q2m0pqB2DqSZDYOfQW0i9vLrCgYxKo
         92yGSGYJXgkxFWMIZbQkp1asRWUMU1SWVKhoJEgW/UOiurJtQZb5Xk6Oy+B2GpYAadqd
         m7Nx+XaIBNZA/09kvHCkjOKUyV5CCgC2VoVeC+wiNHzhMPeo1GXr/EYCXrdjSrgwgGnx
         axOevqf1sxk/zroblw3HN7sBp+pQ72F13h8w6E+5SGJ0/NwEzkzArZXZxE1Y0wnLRRHk
         gKRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lQnT7si6xDX6OowiCiTe9Xm+ik1KTXJzvxugmEZ/G7Y=;
        fh=6yEBnOcXRpE3CYFnyHFCHIFSnxD1WifEqNDIxpVpKvU=;
        b=ECsj/cIJ6d8p5H6uF7CxFQQvO/9hK2u1/ulrvd+J2w3dj6+RsOIiAd/8yxiYNOPWYS
         oUxpMyWJhXQtzOW3cg5s2LYzuy4DkA61YrufjGy51n1r+pT/QEYto66NDNpWMYGGFPwv
         uQrZqpbiC9/mBOUrjYawgOuvUO/+DSppCCQ81iPNqaWb271NKR9zF4RpIYG3OjebcLVj
         opulyQ3rDc8/4Nbz5lxRxs34sGcmyHKrSnfVe4YHVQ/gjcUJAMk2kSfBuSmViIotXxow
         tIhLLWp9jlYG0/D0QDWZqOBKHjSON4cqKcbJoHn63TxnIZz0RljAsRiZLPWuIejXjS7B
         5HsQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797450353; x=1798055153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lQnT7si6xDX6OowiCiTe9Xm+ik1KTXJzvxugmEZ/G7Y=;
        b=tJkumxAJjeK/tkqesirPo8Z8bmj0Spt5ZUhA1Lku4T/r2mMAkVwaR/1Z8RKLSAjQY0
         DI1Hbs1BMSMX41LZAeqr/MNs1MMJIEIf7alNIwnETDBuHi+IqD22HWf9nqghMxmPi0/B
         sm3QIf2lnUsr2K3Uot6wh41+pBIlUAmoMtbjOMTMwQcYBml6QDcLy8onjMtP4bgEcyhS
         CkaX2eAHDJLWs8k7PgmKCr8yqfQWddJANMHiszInwqdRLEnmsRKT+0OmgDn55BuwPHcM
         3FOCslp4sZXm8QFYEPOB13myxyV297LIOltGobPz4+SHkJTuRPkPEHtMozMF4RAKSV57
         /FTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450353; x=1798055153;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQnT7si6xDX6OowiCiTe9Xm+ik1KTXJzvxugmEZ/G7Y=;
        b=t9aXhsxZDbW2nlFb7eGESKSIc9jPbUlMfP4gLXmALWCCO6+HUS4VMykBCuSd4JDxz/
         VO97F5Qz/ly+k6zwRAo3Y3/11jfoOJs9B4UkQap2EGsNxDb4k7ilaAWPrpwEccFmrgWM
         nBvKvFAJQGR9h5BdaJZez5gXWmzDEgljirJw+OxP4zxadEu8luil421ltpSnpZWA5KA0
         8njPPFCDQEe3WJDJqvANvpYatbv7xUfRM+0e4JwIgbsdsJjAeawwRpJb8CASTUXhaHnJ
         FjgR6zrM7ZI55dOCX7x5KNP9CY5ZAlbYhvrjfg6jr2BUqtcI2FWRGpwcui/FpT1Nfe+x
         3TUA==
X-Forwarded-Encrypted: i=1; AL+hErGCkTIQQahVpUinILffUFcb2f2Ln+/l8wSQP9659a7vtNNL7oqjtwfOnDEOIuVwLHZ+suw3iVKoazs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGq4S/eNMz8im+xaJoATXwCexB4yLaNY6aC8anjWdGs6dnK3Vcp
	E4DlEHq5zGP99sSXOhsnO9OjKLDzmxEHcF+s2WrfR0GBRnvMeB8WwTEwM+rOoFfmvTyY3dM2pqG
	+Tn7it0t1m9VVMxWdHdxBN849rdlw4qs=
X-Gm-Gg: AZFdTZfvaX02hCAFtsPWyWj9XQvnQhDulR/bMdVoQe6bOgbac850ibKeSfi4qUHvmiC
	oCsyUZVksCBufnyw8H8SAGc6/T1Ef0XwLFRIi6zYYAh78ps8DOm9G8XdYp1ulQiBv+NAVGMd5Ks
	XkaDpEwJlRr0XEaynhhBZvpupt4dxj043sxbuOk0AtfZfghun5gMXz3WCsxKfB6hTL3WzsuOVfY
	szroLimbEi5kfg0++CAQCnUl85RtWzmH9bQOyQ50hzPNIGBp0kPWIR9LG7Y1p4iOYXC6LGqMUie
	1VjjRAjLpMubsKVx0QyfbgiqWjGybmd7hwdzLn3xXyHCIGL2VqnljXqqthd9mPH7yalHR0RzDJn
	14yuooEj+E5xuAtiY2BqkRbDh5MmqncVpG3684hlW99lWrHzeLEduVzwuMgRjBVPZKhbGU8IFd/
	esgY6u1TcI1yaWyalhPaWMbYSDN9S8dmhq/B34JKmGQy0Cpqxobho+FDdeaccC3zWhRrgb5BLoZ
	V/Y+HD/XT9RHEJx5weCD9pROQ8dczzR/dayOo/23FkhgslLkmsE
X-Received: by 2002:a05:6122:488d:b0:5f0:42af:3378 with SMTP id
 71dfb90a1353d-5f1adcd2059mr1822718e0c.18.1797450352656; Wed, 16 Dec 2026
 11:45:52 -0800 (PST)
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
 <20261215-submit-sun6i-dma-lifetime-next-v1-v5-16-71b695390a7b@gmail.com> <ayLot2aaYbwy5kYF@SMW015318>
In-Reply-To: <ayLot2aaYbwy5kYF@SMW015318>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 12:45:41 -0700
X-Gm-Features: Aa3M54rT84e6sWL896tyPsMEiryobyzRTUOglm3o--DeP1ZngafJdXdAe4u5AtY
Message-ID: <CADvTj4qx1jdrUbRXdgyqAEbqbWTagT9vQ7WEL9=g27XxhCsRFg@mail.gmail.com>
Subject: Re: [PATCH v5 16/16] dmaengine: sun6i: keep transfer status queries
 local to the channel
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, Maxime Ripard <mripard@kernel.org>, 
	Jens Kuske <jenskuske@gmail.com>, Jean-Francois Moine <moinejf@free.fr>, 
	Robert Jarzmik <robert.jarzmik@free.fr>, Hongling Zeng <zenghongling@kylinos.cn>, 
	Chengfeng Ye <cyeaa@connect.ust.hk>, 
	Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, dmaengine@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:38=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wr=
ote:
>
> On Tue, Dec 15, 2026 at 05:03:15PM -0700, James Hilliard wrote:
> > Polling a long scatterlist can delay interrupt handling and starts
> > on unrelated physical channels while the driver retries the register
> > snapshot or walks the link chain under the controller lock.
> >
> > Assignment, completion and termination already take both the device
> > and virtual channel locks. Take the virtual channel lock when pausing
> > as well, in the same order as resume. Holding that lock alone then
> > keeps the physical channel and descriptor stable throughout a status
> > query and serializes the query with pause and resume.
> >
> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> > ---
> >  drivers/dma/sun6i-dma.c | 13 +++++++------
> >  1 file changed, 7 insertions(+), 6 deletions(-)
> >
> > diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
> > index 0f71bba0cc4a..bac82b2bc527 100644
> > --- a/drivers/dma/sun6i-dma.c
> > +++ b/drivers/dma/sun6i-dma.c
> > @@ -219,7 +219,9 @@ struct sun6i_dma_dev {
> >       struct clk              *clk_mbus;
> >       int                     irq;
> >       /*
> > -      * Physical channels, pending list and registers; nests outside v=
c.lock.
> > +      * Physical channel assignment, pending list and shared registers=
.
> > +      * Nest outside vc.lock when changing ownership or pause state so
> > +      * tx_status can sample its own channel under vc.lock alone.
> >        * virt-dma also takes vc.lock independently for its lists and co=
okies.
> >        */
> >       spinlock_t              lock;
> > @@ -957,6 +959,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
> >       dev_dbg(dmaengine_chan_dev(chan), "vchan %p: pause\n", &vchan->vc=
);
> >
> >       spin_lock_irqsave(&sdev->lock, flags);
> > +     spin_lock(&vchan->vc.lock);
> >       vchan->paused =3D true;
> >       pchan =3D vchan->phy;
> >       if (pchan) {
> > @@ -967,6 +970,7 @@ static int sun6i_dma_pause(struct dma_chan *chan)
> >       } else {
> >               list_del_init(&vchan->node);
> >       }
> > +     spin_unlock(&vchan->vc.lock);
> >       spin_unlock_irqrestore(&sdev->lock, flags);
> >
> >       return 0;
> > @@ -1078,15 +1082,13 @@ static enum dma_status sun6i_dma_tx_status(stru=
ct dma_chan *chan,
> >                                          dma_cookie_t cookie,
> >                                          struct dma_tx_state *state)
> >  {
> > -     struct sun6i_dma_dev *sdev =3D to_sun6i_dma_dev(chan->device);
> >       struct sun6i_vchan *vchan =3D to_sun6i_vchan(chan);
> >       struct sun6i_pchan *pchan;
> >       enum dma_status ret;
> >       unsigned long flags;
> >       size_t bytes;
> >
> > -     spin_lock_irqsave(&sdev->lock, flags);
>
> why it is safe to drop this lock?

sun6i_dma_tx_status() takes vchan->vc.lock before reading vchan->phy
and holds it until it finishes calculating the residue. Before it can
reassign that physical channel, sun6i_dma_service_pchan() has to take
the current owner's vc.lock to clear vchan->phy.

Starting a transfer, completing it in the IRQ handler and terminating
it all update pchan->desc under the same lock. The IRQ handler clears
pchan->desc before calling vchan_cookie_complete().

The one exception was sun6i_dma_pause(), which set vchan->paused under
sdev->lock alone. That's why this patch takes vc.lock there too, in the
same order as resume.

The cookies and descriptor lists are already protected by vc.lock, and
the only registers the query reads are per-channel. It doesn't need
sdev->lock to walk the descriptor chain.

>
> Frank
>
> > -     spin_lock(&vchan->vc.lock);
> > +     spin_lock_irqsave(&vchan->vc.lock, flags);
> >       ret =3D dma_cookie_status(chan, cookie, state);
> >       if (ret =3D=3D DMA_IN_PROGRESS && vchan->paused)
> >               ret =3D DMA_PAUSED;
> > @@ -1101,8 +1103,7 @@ static enum dma_status sun6i_dma_tx_status(struct=
 dma_chan *chan,
> >
> >       dma_set_residue(state, bytes);
> >  out:
> > -     spin_unlock(&vchan->vc.lock);
> > -     spin_unlock_irqrestore(&sdev->lock, flags);
> > +     spin_unlock_irqrestore(&vchan->vc.lock, flags);
> >
> >       return ret;
> >  }
> >
> > --
> > 2.53.0
> >
