Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922826;
	b=bcOzrl3ZeHzg1LBPpljnEQ+SBJqCbA8j626nTx1TUFbc5u9wei1XELew4ghBems+I/v6
	 O7TOrtPVHTgkRagHFPMQP3/3NpUuZsmf9Cnf0qkrvuNRn5KEYImhLcmmesh275f/+fMfX
	 sLA7uUo6B7laomNBxaWd4oe+2T6D4HrjwyCyd5mCa0UPhqwDhgEqO4EMjPhpyxr+0SO9Q
	 +S8MJTcL+m67/QXCD5MVcsum27CqZJphiYYqn7RU6bdRF2aVVSg47OejPXTIrhp+zft6h
	 Kc61B2Y2U0KjUoNJqQ0dsPzXR9GAEFKceZs1UwDKx6soxaq1KxNY3F4Ej9jSw3mIEXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mGNKp41dLoQarYRFAgBYgP2W3X2bmSV52t4s/K3ryPI=;
	b=p64/l1XfvFjXGvu5ekC/A+xWQ1lt6hFRXzIsEWlD99Q6+Z+Jc+uo0zblAXcDsT6lg56z
	 N5kLRu16ghJgkWOrxAW3hTCg8IW2FS3fLEmpKGbc1DcqGyaiOXq9kBmekAHCwCJUWcBvk
	 xTs6csxB9OSJcgkxV+8mpYjBJF8a5XQir3vHgC8BQOdw2P3YobaYBmZVyNWFjd6anW3I9
	 q/eEcL5t9vjQFNp/2ayDBEPpYwIkU1JEJHaDyJkdMNqI/+xe3x28c16H84btd//Q341m7
	 ZJq0wlGL4umZIx7qE7rWcTBUbWpPPWf5b284zU9EXbE8GiOSqqjTpDsSefwrF5wQ+1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HFyFehjD;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C2D7606A31D
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 17:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C2D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HFyFehjD
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso296115e9.3
        for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 09:13:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796922824; x=1797527624; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mGNKp41dLoQarYRFAgBYgP2W3X2bmSV52t4s/K3ryPI=;
        b=HFyFehjDT0nfUCxUOBkzTkmWkkpUqgAS1+FheY5yUwdlH58olLfTQ7dsQOWeOsmKSW
         z2Uoi57YFE7Sup0FvS1/UUcFz/GQNdFL2b/4yJXNF15lDp2Qp5uTn95JGNJeTK+LRXfq
         mybB9TY3GHCpwvd64vS4cIub3gGqG48aIzDfeMCepc3aA6phvObJgi4fQzTu0JhwW0Em
         hiAqYdpwHi0B3mguZXZTvQLUtMxEeWp55ymYKATHvTQbe44EaEQ+jvtcdHMZzEGtxURX
         2ptpguo3ucQaPcZJPemt3lX+kEpBcxG1mk2KebVKYBgPu3cPwWWV4X918xeC/Z5OMc5+
         hLjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922824; x=1797527624;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mGNKp41dLoQarYRFAgBYgP2W3X2bmSV52t4s/K3ryPI=;
        b=Q25nD8tVwwYJjyN5FkU4JWOeutPWqdF8HWnWLc27LzH57sOIfsOsRCtG7FiJ+qlR/U
         daktgbGlGu3yuGXVbUQUMfCppKE9Mcc3DfIqFcVAe4Sr6uCv8nlEu6dUCGM9Qr8bocqT
         Iy6oEiVNojCUUe1tKa/ljNuJlRTJJ97Wrgn8+rcmxgZPZpN8H1GPTvEQJVRDkzIxfmAs
         iMyy9Pt3M54fNAvntqeCayFUvgkPwkzKflZpjZUDhf5W+zjXS9jzg/iLoesFonbDXhAf
         islZiHjRynKND75iHz2MHWaZRsd+7OoZ5gGTHnWrFF4NSrSxFgfyPZDynA1H7LFuUddO
         x/Rw==
X-Forwarded-Encrypted: i=1; AL+hErFFmfvFjoHGJEG1oopXxPhpExYX5NMu6bYg+Pr3Vy68ox3RNcoP75Yxsvm057jksMIzvLCN/VAfmIg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aUZvq4H0I1Hgc9HI7mQ050LNWA1gXCr/fE/urZzYpMqdMVkHN
	4om1tFU7GVQ28N8b5Ku0oCwcOix9PtmZcoPWplfItHSWrfHMHV0qIbf96ISNsDnty5U=
X-Gm-Gg: AZFdTZc5W1DFHXTG7JKmgymAKCgrJOHcw6Op8Bi14ewN5tJY1G7ONP+ZOzR+Mwges74
	TuZQzf6KzHJhH3HdzHu31WSnGOKINakUVsegvrJXFCRRWI6ObOT/lNsbUtdJGTvboW6wdG31uSf
	eqkNDayXpBmsfloOp2DGK4RM2h0z4+dfVgyMkzVrBgdEzSsPN9F7AuEPf2aKVmeCGi+++2whvCf
	eP874/nPGxhd9eFK2gkcOxV73VCDIZId2dLBH7aB9YSmtloCHnUjPyNFicJHIfuC9Nfm/P144Gj
	smj70RxHkfRReLJNZxCxhyhMfbSSgYIXXV8CiI6Ia0cmiKzTPo/N/gWoiNzNNmlDRZc2vo38BBU
	rXy3jM25XURQ/BQST1hCbFTZv5wKM9h1XUDL14J45CMVnj9/R5r8hC4Dv+tXnCXA7ScJlgXzQxf
	5k0pvmTtf2N1KtKpq4mwUYtrJ/+MlU0BKO3DhQBdQSTsYY3k3KHcMTDLB6uFGoUw4on1ZWUC/g0
	NVqoEO61evYWQMRusqEURQVj6yAuJyS46k8mYhkZNtdOf6QLWLCy/aCwZFpngx8RidKbpLu/zpk
	5yvMvyb0H7xI4akw5taYKZTd0K5O
X-Received: by 2002:a05:600c:8901:b0:4bc:25bd:de36 with SMTP id 5b1f17b1804b1-4bc25bddff7mr8802565e9.23.1796922824007;
        Thu, 10 Dec 2026 09:13:44 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm3345728f8f.38.2026.12.10.09.13.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:13:43 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 18:17:47 +0100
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
Subject: Re: [PATCH v4 27/28] ARM: dts: broadcom: Set the DMA flags of the
 HDMI audio channel on BCM283x
Message-ID: <axreuxCV17YU4GcL@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-28-andrea.porta@suse.com>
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
In-Reply-To: <20261127122236.4976-28-andrea.porta@suse.com>

Hi,

On 13:22 Fri 27 Nov     , Andrea della Porta wrote:
> The upper bits of the DMA specifier of the BCM2835 DMA controller carry
> per-channel flags, which nothing uses in the upstream device trees so
> far.
> 
> Request wide (128-bit) source reads and skip waiting for the AXI write
> responses on the HDMI audio channel of BCM283x, as done for years by the
> downstream Raspberry Pi device trees. This reduces the bus traffic
> needed to feed the MAI FIFO.
> 
> BCM2711 is left alone: the downstream device trees route its HDMI audio
> through the 40-bit channels, so there is no established set of flags for
> its legacy channels.
> 
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---
>  arch/arm/boot/dts/broadcom/bcm2835-common.dtsi | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi b/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
> index 39eea8ce1058..77c7c13014d2 100644
> --- a/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
> +++ b/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
> @@ -4,6 +4,8 @@
>   * bcm2835, bcm2836 and bcm2837 implementations.
>   */
>  
> +#include <dt-bindings/dma/brcm,bcm2835-dma.h>
> +
>  / {
>  	interrupt-parent = <&intc>;
>  
> @@ -130,7 +132,8 @@ hdmi: hdmi@7e902000 {
>  			clocks = <&clocks BCM2835_PLLH_PIX>,
>  				 <&clocks BCM2835_CLOCK_HSM>;
>  			clock-names = "pixel", "hdmi";
> -			dmas = <&dma 17>;
> +			dmas = <&dma (17 | BCM2835_DMA_FLAG_NO_WAIT_RESP |
> +				      BCM2835_DMA_FLAG_WIDE_SOURCE)>;

Please wait to accept this patch, ongoing discussion here:
https://lore.kernel.org/linux-arm-kernel/axqVdCya06yQCp6s@apocalypse/

Thanks,
Andrea

>  			dma-names = "audio-rx";
>  			status = "disabled";
>  		};
> -- 
> 2.51.0
> 
