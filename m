Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922913;
	b=ANJjl8iXTWqvq0bnomw1rNV5ksXbSCw3VgF4g5bwuO8JpGd+BFF++9MvIXO8Bz89UiJC
	 AfiAb596EbPwnYjid8HLuDrn+ksfnqqZqwjNofwrWt+w+RHbngjALS1bEnED8duqxfSAu
	 +iXabon6P2QVp9VqP7lWsZD26ufIxF/fb1v3ZjuKhxQIxLC4jgiQvvCd775L+8I716Mj8
	 hfXHmRhi4gq9qn1JidGs8rbzSuqZa6eyQaIcre4U9e0yBSKlPLVnN7NYndEKvJ5H62/cP
	 hPaulWN6OLIFcNU4vMSG/1LIoaw85epaXU/s3IZ4cbfg4MVZHHcgJRJZZ/TD83A1CcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=m6h4chllMwUN8beKwtF44tn2jptuE83RJMo11bA8yMg=;
	b=FMIeETm1JlTCSyIJN9ybvROYJlYWqWdBH1TXxWmHMv7tMoEjBT2YVbXLKiFbWfFISryM
	 6z2VmWFi4sONlrTESFxoZ4va5p8TOx+zXjCOJewfnbPWP1pZcyvIgjJnstJiiKEl0pRVV
	 Zp6JkUE8rldxoTcRRr48RaCXAfg8nzh43Haaq2dvsQZM97gH6HGX/Sh+tTG1B6i8br8NX
	 eVpNG/IjAkBPNBAjk6b7LYCIyV8Ak94FK5tF8nP812+U+gq8bKv0PyAvlQv4ic0E45yqC
	 +TtGxbFDsdWaOpCo8w0sm/TcH2ZSD4ur6im2Ybjr4ZEkMZve+xWFLAIcJuHk4WICHGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VfSgsAiZ;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF71606A33E
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 17:15:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF71606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VfSgsAiZ
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490d59c3edaso816760f8f.1
        for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 09:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796922911; x=1797527711; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m6h4chllMwUN8beKwtF44tn2jptuE83RJMo11bA8yMg=;
        b=VfSgsAiZcW4b0hlA7qOWHb3CHcgWmkA+YneELNmKtZvLsFouKPr8yRmAA0zY5myo39
         0tKy/DWiH91E2DSLij2tdnJF7lWHotcbmhatt47nqATfrN2OUdnkpvisfHaC4G+Wm1Aa
         rxir7tEo0jgiBlqt5J7A1cnwDYvpUD7+5ux7mHOAfxmW4b8QzeNm/1c+eNOAMQH3RTmu
         sRuLt7s0PhSKpJqsxG+35BRGhJc3+mMEcsLqOxUyGA7jkcn1S0PPROrt+UE4EZoSRSpu
         rw9Qz0/q0zvpAFPBCmIIqHMfL7ioxcIzILP6ZA2voO3fa9UDrHt6tpzOxZPNRr/SaUCG
         U5Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922911; x=1797527711;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m6h4chllMwUN8beKwtF44tn2jptuE83RJMo11bA8yMg=;
        b=IMTcD7RPKGsGvD3nniPQ7PZlaCBiXbxhrfHAaFNE54WLPWYpt9detNLExqzUaxvHG6
         wQOcpPsaTw8j/BItltAzlew+lNUwpR8cxyW8wDfcmZyOS9xUHS/uYLn1gs5dla9W6sia
         LZ1xYbDIBkbQHPQO6VHnyiWIHRpFYOBzLOxn51LMtAMf7tQPPXx4KclzUSOP79UEqATl
         NcYabhe/hDaBx2IGeogeS5vRncRTiMFDhqtEN8jJ7tfSCZElIAnFRCUQdv1IEpcR4+W5
         HvctVRdBllkFBluJjtMNch70uxiNF9T46d/UfmInv/tghUCgnKI9cecosXRAJz9/StMF
         K/vg==
X-Forwarded-Encrypted: i=1; AL+hErFEdI/T7u/NgwGQb3FZDlfIw9hnI/lvvGhQMhGHiag0NynYbWcNFaIupFE+AxIDsI7R4lcya91QyOc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/gNi4S2BwYoBMqhvNdg6CD70TBPSHvBEblrt/hDF+SavWy4sl
	eKA/+fDVeRr6h3cUwIKqYjDOq8EpPuEFREi7jIwHg3jmjG2dftOhsr6YgTLgpqXlKwY=
X-Gm-Gg: AZFdTZfGhGt7RpyjHGCoM9NqNlslBGlYiPf/NHWpGBgGpo+8FSHMSrJTkCVZf9ovJmY
	C05aDe8VFHqOaIVQ3Z3DFcovQqi5ZRH0iJT43I7mX0Kj0++bt6rrakF45uEdZe7/5Cqhq7UEWk7
	h49bm0XjZAGPved9G6/fDP2o8gv5feZPIftxSmaLvK4wmY/NANbVdXL65MZTKvBkxFyL5KUjOJ+
	0sI08439qvqgpg1z4z8JkR+F2Fa6+hVDu6ozxbK8BvGo+ZCqnQtEQ66drucDdhS7fIUWZIdsjId
	+b1rEz5F7meU1B51CJdBn6/tTc4bgDahlJQtjxiwDvexzclrofGTkO7lG7Sh3lC3JKHtYN83AQx
	cO4uK2u1JOmVUJvH+pcPPn3NNVvHNgUUjEqCgSmwGQpHlrIBtupVjZo5++g6RhQZX5XjVrSlb3g
	CenaxyEQOfveVTr5j0fbOsNz0UxzucXwdfFLPjj3A2qk5vYpgAYrXUP9mgywrsYAHzW4Jm2Zyup
	o4+I7yDRhoNlygBcEROfPxYumvZKdNE7gHiwj5XVI/7+xUA9Tsm7crUs9xSN1vx8hG522yMkXao
	eJGenFiJqt2N1twN47EgB0KqfW7qVQ==
X-Received: by 2002:a05:6000:4285:b0:4e3:842:23a7 with SMTP id ffacd0b85a97d-4e3084223demr1039313f8f.12.1796922910827;
        Thu, 10 Dec 2026 09:15:10 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671555sm13554810f8f.25.2026.12.10.09.15.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:15:10 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 18:19:13 +0100
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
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
Subject: Re: [PATCH v4 02/28] dt-bindings: dma: brcm,bcm2835-dma: Document
 the flags of the DREQ cell
Message-ID: <axrfESaJUwTs5e-W@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-3-andrea.porta@suse.com>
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
In-Reply-To: <20261127122236.4976-3-andrea.porta@suse.com>

Hi,

On 13:21 Fri 27 Nov     , Andrea della Porta wrote:
> The single specifier cell is not limited to the DREQ number: the upper
> bits carry per-channel flags (AXI priorities, wide accesses, burst and
> write-response handling), which the downstream Raspberry Pi device trees
> have been using for years and which the driver is going to support.
> 
> Document the meaning of those bits and add a header defining them, so
> that device trees do not need to open code them.
> 
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---
>  .../bindings/dma/brcm,bcm2835-dma.yaml        | 13 ++++++++-
>  include/dt-bindings/dma/brcm,bcm2835-dma.h    | 27 +++++++++++++++++++
>  2 files changed, 39 insertions(+), 1 deletion(-)
>  create mode 100644 include/dt-bindings/dma/brcm,bcm2835-dma.h
> 
> diff --git a/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml b/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> index c9b9a5490826..f81740e49301 100644
> --- a/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> +++ b/Documentation/devicetree/bindings/dma/brcm,bcm2835-dma.yaml
> @@ -37,7 +37,18 @@ properties:
>      maxItems: 16
>  
>    '#dma-cells':
> -    description: The single cell represents the DREQ number.
> +    description: |
> +      The single cell contains the DREQ number in bits 0-4, optionally
> +      combined with the following per-channel flags, which are defined in
> +      include/dt-bindings/dma/brcm,bcm2835-dma.h:
> +        bits 16-19: AXI priority
> +        bits 20-23: AXI panic priority
> +        bit 24: use wide (128-bit) source reads
> +        bit 25: use wide (128-bit) destination writes
> +        bit 27: do not wait for AXI write responses
> +        bit 28: wait for outstanding writes before signalling completion
> +        bit 29: do not pause the channel when the debug signal is asserted
> +        bit 30: use multi-beat bursts

Please wait to accept this patch, ongoing discussion here:
https://lore.kernel.org/linux-arm-kernel/axqVdCya06yQCp6s@apocalypse/

Thanks,
Andrea

>      const: 1
>  
>    brcm,dma-channel-mask:
> diff --git a/include/dt-bindings/dma/brcm,bcm2835-dma.h b/include/dt-bindings/dma/brcm,bcm2835-dma.h
> new file mode 100644
> index 000000000000..ace34c32a860
> --- /dev/null
> +++ b/include/dt-bindings/dma/brcm,bcm2835-dma.h
> @@ -0,0 +1,27 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> +/*
> + * Flags of the DMA specifier of the BCM2835 DMA controller. They are ORed
> + * with the DREQ number in the single cell of the specifier.
> + */
> +
> +#ifndef _DT_BINDINGS_DMA_BRCM_BCM2835_DMA_H
> +#define _DT_BINDINGS_DMA_BRCM_BCM2835_DMA_H
> +
> +/* AXI priority (0-15) of the channel */
> +#define BCM2835_DMA_FLAG_PRIORITY(x)		(((x) & 0xf) << 16)
> +/* AXI panic priority (0-15) of the channel */
> +#define BCM2835_DMA_FLAG_PANIC_PRIORITY(x)	(((x) & 0xf) << 20)
> +/* Use wide (128-bit) source reads */
> +#define BCM2835_DMA_FLAG_WIDE_SOURCE		(1 << 24)
> +/* Use wide (128-bit) destination writes */
> +#define BCM2835_DMA_FLAG_WIDE_DEST		(1 << 25)
> +/* Do not wait for the AXI write responses */
> +#define BCM2835_DMA_FLAG_NO_WAIT_RESP		(1 << 27)
> +/* Wait for the outstanding writes before signalling completion */
> +#define BCM2835_DMA_FLAG_WAIT_FOR_WRITES	(1 << 28)
> +/* Do not pause the channel when the debug signal is asserted */
> +#define BCM2835_DMA_FLAG_DIS_DEBUG		(1 << 29)
> +/* Use multi-beat bursts */
> +#define BCM2835_DMA_FLAG_BURST			(1 << 30)
> +
> +#endif /* _DT_BINDINGS_DMA_BRCM_BCM2835_DMA_H */
> -- 
> 2.51.0
> 
