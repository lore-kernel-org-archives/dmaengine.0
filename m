Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916841;
	b=w3RWUvrOc41jZEgUVF9FZL0mAUFttmNXCfm7WEZucvysKoYYlgKmLXnPDc9EZLRYyeoU
	 i+/gKwooIOeW/lnRL2jrU0w+1DcTKy5Fy2xluoYvs5nz1WKYEVLNiqpUN4XaRpiAJwLhI
	 OjNydLlxVzQV9/5m8dMYLtaRiT2bvHilDPqb9iqVNBS4z/voUnfGGS1iyjcdxfN2EYL4l
	 3Fh2OY/p1Hzi9B8MTJyy0p4jn7OenkulA/IDSSPM2ZjvJ4WVMJV8nOIVIyv4PWUfQCrLy
	 BxfTyxYAd2R0BXRAFy6oeorS1ooSI/LH+IlHjKB27iu4Wc9XR1J4Cj2V8MI5cnTCejg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZmhWragc0xuxqpFhLXvrNKPcghfFSIv7jLK3vVcDF3o=;
	b=UxNXQsHPt6oYu+sku7eIAS/4/cgddO0bu92K3Pgxyy322wlxlPG6tnM9i/uZ1dOtwtEp
	 L0D8mJmEA42JhM/9Boi1w12b3NRoWaKp4l8i4D743yBLQODHY6c19uqfJfKQVikGuwwEC
	 Z7Zo/r1zME3jcwii38YYfzpwfqTfFANFRi+pw0oHK4nZoUNtdtzV9rtFHoh0codo1BPlH
	 k3DDbN8Y3EdX+tXiB6FqUgVky6gtZAgmSH8O2qKqNqwUCkL3gd9hAPEcR9M0M7GhN74NY
	 drRZTn/4Fkg97YsJOWRy5+pRZwh3vP0Ptc2uJnV+/bs1YCASp+Eqqodwi2tB9DEZr7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Zi5UFMD+;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D96606A335
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 15:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D96606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Zi5UFMD+
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso814973f8f.0
        for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 07:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796916839; x=1797521639; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZmhWragc0xuxqpFhLXvrNKPcghfFSIv7jLK3vVcDF3o=;
        b=Zi5UFMD+SbNDMVWbPE4MWiHqko/P87Nc/XvHGEMDRKfKmEDhKLou9amYJKVwbgd7C3
         ZzKqcKQGrwmgMIOjtCCRTYFdn7UbDyuOCvI1R6STbrtI7LYNkxjOQm1gmk9/pXYiGZDn
         EdMZI3GU7SeR0Ul/1jBzvxaqvrFnHQ4iqb3UtxazX0kYd0UpKQH7Rs5+OU0X1x68Wlck
         T01p1/ccQVEVW6UyYCkSZke9niKAXOK3jRGVwhoH6AdLnM6wLGpoHUUCq8MHH5+7qi3X
         +IJia2USfb+Yc+XEeGoLEPqNj8qJdcl6ke4rl6+Tyx77vpi6kzrLpXm8U5bcFzhBJzHf
         ocSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916839; x=1797521639;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZmhWragc0xuxqpFhLXvrNKPcghfFSIv7jLK3vVcDF3o=;
        b=NuD/hm+6si8AVSR7DnZq/IrxRCUaaIDFUgJoAPx+wFiG4QMlsq0QT2UJ/zr3XsXMfZ
         Igaa+Z+WcbMVp+/2vo7+IdKjDj6gXlW3B0Spuzuj2X3+AByg+AYv0dAH2ZBUqFiEiSg3
         gQAgNFsK8jGseoW177HG7V4ofFwKYoivlM0k2rudVLH/rETMHytrJsMjZ904kwgqIs4m
         MdIuCsDEyMQqjNj39FTpkOAn5iIn/xCX3xie4HOpSnzRApN6IIN7Dz1Z+S+NmwjWuEu9
         UWLeSMPyZlcwYo82HKqWFTznFKVn0JK8trOkEhKJw6S35Nql/y9rgPk/WNHmmZUJwL+E
         p2Kg==
X-Forwarded-Encrypted: i=1; AL+hErEZKJEkF1yMw6rmRXpyUCSBl1RZS2+mzIqPr6VPNK0veiB6e3WOeZ7YYvC96mj24p85HtJ0d5grsqI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PTzGH5jQW6FVhAUjgo96ar2eLjwknJ98gWv5OXMZD03BZCAVt
	hHOySrHuHf3HM1FP6LHRrqSpqy5FaOhKdIVoBDhuZ2qYOodinokIyG6bq58eir/7hT0=
X-Gm-Gg: AZFdTZejm3Qlvx6Q0K4kfvdQsX6cBP7s2e8AEsZtkVo/c2vQ1DfDcznEh3z4ZaVG2mD
	Jw1UY93CdN5pHIyyTKOQJ7fsrxvsKR/rJGl3zYNBPxZmIAO+T73MW04o1MbHtBSYeKmFf9rflbS
	KmcSEYEMy0BMSVDktlNxxjmw71iu9gixuOyFQb/bbT9TYhezm2Oqwp/3cdaGSEeJCetaQJ46hxP
	yE2+hRBSCDUzE6U/b8y3n29GYMlWTo1DHOM9Q2VsqjSDLon1LwEb8CHn5YJVRwoINZj22Nmnj2N
	YKBvvEipP0+MP2dSjKEdxF3vMHAPepcPrJbUsAwI2pvwc3xtbHfTUem77AJb9JQTLTA8LAXkCao
	0vyv1/7OuoqX0uFY3WQygA1yl1RM04fWR+17uZgHsedKGu+vu97D1yRD8kuoTSfhMpa0Y/by8Lo
	lHw4cjxU2vLRIX4gpVXn6Ikh/Rh+knFQCbC/HZiAhMsJeC7PFAwkYfRsTNtt0qwxoT0gS42jlWv
	atWKgCtJ3Ta8cOs0AqOy+oNR/EsG/IY7FWiGaxkbPnKbNZrN3SG5GKuL+13KIqQh4Q+RrUqYZTE
	WzRpYTDyViT5D2YtFl/yu7ecnHhh
X-Received: by 2002:a05:600c:4e46:b0:4a9:2a92:231f with SMTP id 5b1f17b1804b1-4bc0ed27e33mr120338775e9.7.1796916839365;
        Thu, 10 Dec 2026 07:33:59 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm64727915e9.10.2026.12.10.07.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:33:58 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 16:38:02 +0100
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Andrea della Porta <andrea.porta@suse.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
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
Subject: Re: [PATCH v4 12/28] dmaengine: bcm2835: pass dma_chan to generic
 functions
Message-ID: <axrHWrhlrcw-raA-@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-13-andrea.porta@suse.com>
 <axDfCxbRwZRHB3OJ@SMW015318>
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
In-Reply-To: <axDfCxbRwZRHB3OJ@SMW015318>

Hi Frank,

On 21:16 Wed 02 Dec     , Frank Li wrote:
> On Fri, Nov 27, 2026 at 01:22:02PM +0100, Andrea della Porta wrote:
> > In preparation to support more platforms pass the dma_chan to the
> > generic functions. This provides access to the DMA device and possible
> > platform specific data.
> >
> > Signed-off-by: Stefan Wahren <stefan.wahren@i2se.com>
> > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > ---
> >  drivers/dma/bcm2835-dma.c | 26 +++++++++++++++-----------
> >  1 file changed, 15 insertions(+), 11 deletions(-)
> >
> > diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> > index 416d9882aeb2..42a7e6eaff9f 100644
> > --- a/drivers/dma/bcm2835-dma.c
> > +++ b/drivers/dma/bcm2835-dma.c
> > @@ -305,13 +305,14 @@ static void bcm2835_dma_desc_free(struct virt_dma_desc *vd)
> >  	bcm2835_dma_free_cb_chain(container_of(vd, struct bcm2835_desc, vd));
> >  }
> >
> > -static bool bcm2835_dma_create_cb_set_length(struct bcm2835_chan *chan,
> > +static bool bcm2835_dma_create_cb_set_length(struct dma_chan *chan,
> 
> No sure why need this change, dma_chan is embeded field in bcm2835_chan.

I think yu are right, abstracting through the use of dma_chan does not
buy anything, even in subsequent patches that adds specific platform support.
I'll drop this patch and adjust accordingly in v5.

Many thanks,
Andrea 

> 
> Frank
