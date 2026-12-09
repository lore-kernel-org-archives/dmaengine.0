Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827452;
	b=kzOOVjYEuccDC4f2ivfKXYVYD56PhfqoyoEkXRAlBbnncIWMY+kdcNHm0IeCsqSoboX9
	 51eoxZOnixJl+6HlfbDyB+udCO8kh0EJ9/FM9o1tcz4ebpQmbY9+kt5Dpng7ga7PRkLX6
	 igTprcs53bxh+0vy5EKSp1QlQCGRNGWaSPU96qvfooUaITIMJManuvJBPUZQY4T82TK6A
	 5wlYUke9/4FzD5e74ssmYiY0DCZ3VvWX4ceeUfLtPYojc5jMLuBSj6PbG7sVg3qSeU4dV
	 cqrKwS42bG0aSgnWDWHGgZ/6vPbN1ZtlsVlDY89o1WuY2uyXeeVZZY2QErZO7nUDdjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cdO6Szv4lpGIm2LRm55kw9msi/XewasX//JUAXaZrBg=;
	b=IfUzrQyRSSxYGvkFDmSfWeqDgYehF5uu+FpANZjQWzm6qIZLtJbwxNwp+c1X65dAud65
	 aUInEdgoKJhTMV7H7Z1zMxx65QOzJ7D6rFV4rZQBF46VrZcarbLXdjHbyzAHqKJk2DMZ8
	 XGYhalWSOaqx5GyWkztB4EhLgw3MXGJUVyoPlXMLGdFgpyq+9oWTlty+m0zgnq70XCHIZ
	 SX0VhIJN8AW7zsfnaKX1vfr3YVlVQRVkVbM1fP9MugPxKdOCfooLjV9+FUlKwmQukYBuH
	 NEytSeZk8Oo3VnFWtKnLeM39iPy0CfjsaomfHugid5IUuDG8lBSzakgnCR5DXIS/fJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=KM1ilDVd;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B91E7606A31D
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 14:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B91E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=KM1ilDVd
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491846221ffso1055296f8f.3
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 06:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796827450; x=1797432250; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cdO6Szv4lpGIm2LRm55kw9msi/XewasX//JUAXaZrBg=;
        b=KM1ilDVdyka8EG0dhQQd9zUeL9DyjHO7nQJJlQAwOnA0uCQ/B5JQCd6CRPEsth1hs4
         HxjFc3EADOtbZ6llRVonAaa5aFiIWSUVJnoaeeFicwD2SEr4yX7j/H92cUigX9DYmRKF
         0ht440JrKKOIRhzPWYMDSS2GQFs1Te+wyPIBlhyMkm4Y3EJoYbLxqBBOoeN/l/aioBH+
         srXDg3NfvEQH9vhXNurcZgbQgtSoCcmE07U7esUeeKWPeZ5d0ZnKH16Ihgv8yi/np5Ok
         bAo0dWfyiJM1+R80nUHhxU09g+MrlcrujVme5yFu4eVYHNGCJSk72AuNRuJyTc9vC7cx
         iUrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827450; x=1797432250;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cdO6Szv4lpGIm2LRm55kw9msi/XewasX//JUAXaZrBg=;
        b=JL1Ff5vN8B3Uim9EG533w5g4/m7AGe1k6cJRetM0eUtjvULEOw/l7BmYmKnJR/U95G
         ah8BNX7L+Hnp1pi7q8tfAss+PV3TrSjurMDBe0Xus2VOlXciWxBzfv9D63BlfA9+7TtK
         AGqUQvXjQs6qsp/3lnVNissNK6+OEkhHmOcPKmROgTGC+aia2LOT/4mo9HvqiyjxJi2Z
         NiU9avaHX0giKlqW7oD0M+SpuFiiQqXG5tGV2rmqHBJkv+lZp44eHrzT4bYi1RK3qqbR
         SMU6F6sQZNbnmTOnE3cRJYAwIILMJk5XTOKUa7917av2qia6FXLsYwuZCdMGN/EXfFnf
         JzKw==
X-Forwarded-Encrypted: i=1; AL+hErHl6tct2Lvn8MxneA3Dyuig97WtLASH5VZ6UBxcEZQmWhh2SoDekL+dc1KkMKBJMwX/l3TYZFeyJTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTyslRoStoaztN7ywMGi+w2fSE0MIopIp5So5S3Wt9EJ1f/zjv
	1LAKJOAX6mKGIsTXd2gNO0tn3AyyyV4eeQxl4GMoupubBopWCHmhccTDYP8Lx4CXaLk=
X-Gm-Gg: AZFdTZecrg2zOp4tkWYTNo0ga5hUc5A++YQvLUYUS5Qw4YnYdoqZJKnDs7WK6FNfqQb
	nTaq1YIfNr9fllArnOrGPYOrKYkbmM76UB/aAAkgiuXGprHzbI9k9eo2MMsr5o7rJnQZr0JuOjX
	NLuJIxVBE3tHCcQy5Lt0R9mADMxQj8EhSdhuF0v68fSuwr9G+GPnAPZz8Dn2+7pREo0LUy56TEW
	WugO7qIjirKK1RbwqD4123f7p56f7GPZYWrw3xs2V3YQXT/g4IP7NSVakf4kVOCwcl5y66uNMhI
	AHGW+8whFqQiuwEAnD8uT7ap3sJDdV5uWfgj1K2LC1kFGIzYi7aEhNAEtUcuUf1UCNdZ552r9Sn
	EjX5pTgMtuA11HIk9YK4njBUPlv2Utr9r5nnIjLopgdKm6E6dP2uJYGYDqbDe3rOfyzVdYyaqF2
	NDA47e63B5Qx/4y1ezPxqJWNOosnorIWovC9qkSkTJqM86MwY1ksqGvTWCV/kiOVgZahu0XAaQF
	wIdgmsAZDqjtN+1z9zJJqGpBzloK4PrBgXW21X38RO/E+2tA4NlLppToPBnYKZgkvhyijSkpJvD
	rcwlW++QPUEL5axjXp1NMqL7jWs=
X-Received: by 2002:a5d:5f51:0:b0:4d6:2a4e:17a0 with SMTP id ffacd0b85a97d-4e04c2ffecemr5742694f8f.40.1796827450041;
        Wed, 09 Dec 2026 06:44:10 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad703sm6575825f8f.47.2026.12.09.06.44.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:44:09 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Wed, 9 Dec 2026 15:48:12 +0100
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Frank Li <Frank.li@oss.nxp.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	Stefan Wahren <wahrenst@gmx.net>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 04/28] dmaengine: bcm2835: Add NO_WAIT_RESP,
 DMA_WIDE_SOURCE and DMA_WIDE_DEST flag
Message-ID: <axlqLPbuTvcK6c_t@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-5-andrea.porta@suse.com>
 <axChhqXuweWTVyNN@SMW015318>
 <axliy_W_3n4D_MB-@apocalypse>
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
In-Reply-To: <axliy_W_3n4D_MB-@apocalypse>

Hi again,

On 15:16 Wed 09 Dec     , Andrea della Porta wrote:
> Hi Frank,
> 
> On 16:53 Wed 02 Dec     , Frank Li wrote:
> > On Fri, Nov 27, 2026 at 01:21:54PM +0100, Andrea della Porta wrote:
> > > From: Phil Elwell <phil@raspberrypi.com>
> > >
> > > Use bit 27 of the dreq value (the DREQ cell of the DT DMA specifier) to
> > > request that the WAIT_RESP bit is not set.
> > >
> > > Use bits 24 and 25 of the dreq value to request that wide source reads
> > > or wide dest writes are required.
> > >
> > > These bits are only interpreted by the driver, which translates them
> > > into the corresponding bits of the TI register (or of the info field of
> > > the control blocks): they are never written to the hardware as they
> > > are.
> > >
> > > Signed-off-by: Dom Cobley <popcornmix@gmail.com>
> > > Signed-off-by: Phil Elwell <phil@raspberrypi.com>
> > > Co-developed-by: Andrea della Porta <andrea.porta@suse.com>
> > > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > > ---
> > >  drivers/dma/bcm2835-dma.c | 22 ++++++++++++++++++----
> > >  1 file changed, 18 insertions(+), 4 deletions(-)
> > >
> > > diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> > > index 5a9854a3c08e..7bd1fbb2c36d 100644
> > > --- a/drivers/dma/bcm2835-dma.c
> > > +++ b/drivers/dma/bcm2835-dma.c
> > > @@ -154,6 +154,18 @@ struct bcm2835_desc {
> > >  				      BCM2835_DMA_FLAG_WAIT_FOR_WRITES | \
> > >  				      BCM2835_DMA_FLAG_DIS_DEBUG))
> > >
> > > +/*
> > > + * Flags of the DMA specifier to be translated into TI register bits. They
> > > + * are never written to the TI register as they are, as they occupy bits
> > > + * which are either reserved or have a different meaning there.
> > > + */
> > > +#define WAIT_RESP(x) (((x) & BCM2835_DMA_FLAG_NO_WAIT_RESP) ? \
> > > +		      0 : BCM2835_DMA_WAIT_RESP)
> > > +#define WIDE_SOURCE(x) (((x) & BCM2835_DMA_FLAG_WIDE_SOURCE) ? \
> > > +			BCM2835_DMA_S_WIDTH : 0)
> > > +#define WIDE_DEST(x) (((x) & BCM2835_DMA_FLAG_WIDE_DEST) ? \
> > > +		      BCM2835_DMA_D_WIDTH : 0)
> > > +
> > >  /* debug register bits */
> > >  #define BCM2835_DMA_DEBUG_LAST_NOT_SET_ERR	BIT(0)
> > >  #define BCM2835_DMA_DEBUG_FIFO_ERR		BIT(1)
> > > @@ -617,8 +629,9 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_memcpy(
> > >  {
> > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > >  	struct bcm2835_desc *d;
> > > -	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC;
> > > -	u32 extra = BCM2835_DMA_INT_EN | BCM2835_DMA_WAIT_RESP;
> > > +	u32 info = BCM2835_DMA_D_INC | BCM2835_DMA_S_INC |
> > > +		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > > +	u32 extra = BCM2835_DMA_INT_EN;
> > 
> > why remove BCM2835_DMA_WAIT_RESP?  or previous is wrong for extra?
> 
> You're right, there's no point in moving WAIT_RESP in info. Even though
> it should only result in a performance issue (waiting for the response
> on all frames instead of only on the last one), there's no point in doing
> that.

... or so I thought. Checking downstream though, I've found that
there is one specific commit that fixes exactly this (moving the WAIT_RESP
flag from extra to info), for no spcified reason.
I guess that not waiting for the response from every frame on a multi
frames mem2mem transaction could led to instability (or maybe saturation)
on the bus. After all, waiting for the response is already done in slave_sg
and cyclica as well.

This fix is needed though, maybe it's better to split this patch into a
separate one dealing with only this bug.

Thanks,
Andrea

> 
> I'll add WAIT_RESP on extra flag.
> 
> Many thanks,
> Andrea
> 
> > 
> > Frank
> > 
> > >  	size_t max_len = bcm2835_dma_max_frame_length(c);
> > >  	size_t frames;
> > >
> > > @@ -648,7 +661,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_slave_sg(
> > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > >  	struct bcm2835_desc *d;
> > >  	dma_addr_t src = 0, dst = 0;
> > > -	u32 info = BCM2835_DMA_WAIT_RESP;
> > > +	u32 info = WAIT_RESP(c->dreq) |
> > > +		   WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > >  	u32 extra = BCM2835_DMA_INT_EN;
> > >  	size_t frames;
> > >
> > > @@ -700,7 +714,7 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_cyclic(
> > >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > >  	struct bcm2835_desc *d;
> > >  	dma_addr_t src, dst;
> > > -	u32 info = BCM2835_DMA_WAIT_RESP;
> > > +	u32 info = WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> > >  	u32 extra = 0;
> > >  	size_t max_len = bcm2835_dma_max_frame_length(c);
> > >  	size_t frames;
> > > --
> > > 2.51.0
> > >
