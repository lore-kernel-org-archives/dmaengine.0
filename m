Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886901;
	b=SzEX9IqDSpsJNwuUUlplS0zPoziJwWbfJ6RLAKuGWT6qopseA1VsNIMHYgRBFEdK3Zeq
	 4awjzwL30rGBb0VSiAq4C+wASlXei6JY+sP349SksgXn3FWEvnwu5oot5vG9PMVgX/o0B
	 DQlHtzQI0qHdp/i4oWgEowOyu8WnVpQOE6yiw9XgetFaYqyyrmbz17ZH6Nw3lCI0zN/bL
	 UUxhY73QEHVl5RCpnK5tbnwlLOhbxM1bqThHU6JOeChBB/w6pRYe3PgVMJ267pVVUN7HG
	 gbMzGGchks9eBfZQKsFoXsQ7YoNAjzRCEvvOWlue4gBkWbw9GpBbTC8pi0hJiRlqllA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886901;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PAJ0437YUYUsyirFxWIOX8CfuRq7Fa04WHjtxuyEcSc=;
	b=WPL5EBI0VO52MZd3xEOkgqQ9TqBqN8INzUjPLuhzHOIzRWqi+eMRXqYZrfwiSaiFXm6P
	 KKR3Mi89O1H7mcCAosmAko15wHiaayKFmb9RgfUqeGgIijqtD6YWS2nsUSfmWwuVURHZM
	 78BeNHIZFz+CN4DTbEz0WE8xO20osq72ymAafJqD9SJNhx5NF8PPOyOGYbBWd2Cs6u6dg
	 LIG5ck15eEZNuF35npPHo0jW+KLUz3IBxu5weUODfNWpdQxYRFEHJX/tUrFK1Vqp2YhHN
	 6FGNXEfBY8gwjDsXHp7MLEH1ilRAl+qfKgccHZw9elyW7nasHQTAIkFTQzmdRI12vQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B5Z7rxPV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95432606A31A;
	Thu, 10 Dec 2026 07:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B5Z7rxPV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11EA01F00A11;
	Thu, 10 Dec 2026 07:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796886901;
	bh=PAJ0437YUYUsyirFxWIOX8CfuRq7Fa04WHjtxuyEcSc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B5Z7rxPV/GbBaqJuc8AYJ+NAFT881ABEJpZrYm3IAArdAzF/WemMbPhx08WR7DtSW
	 YpUpK5C51jR5yL60I0F5dpo8/FEDfjSMfqaIzJlUS9L3bU6++e1Pc1h4K5p01sksEO
	 xZLXg/Hjuqw0yW5cexgjWZXua0RKznlEJ/MBP8LsplxCQVRgcEu2UJ+56XMxR/YegS
	 iqSaySDB79noMYPfjoLq4ylFLvqlBE2mWkhjg15wLkPea2l4ZrELFLxAqf8OaxL0yi
	 hWvoBj1LGhQ1VOM5N1ZMkorlA2a/0kS9pHu0IiZwW/UrKffiEB7eGkRvmC9ZrUck8J
	 2qyvXVHO1lrHw==
Message-ID: <sashiko-outbox-260389@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] dmaengine: dw-axi-dmac: configure memcpy
 outstanding requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Baineng Shou" <shoubaineng@gmail.com>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261210065513.429109-3-shoubaineng@gmail.com>
References: <20261210065513.429109-1-shoubaineng@gmail.com>
 <20261210065513.429109-3-shoubaineng@gmail.com>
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
Date: Thu, 10 Dec 2026 07:15:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: dw-axi-dmac: dw_probe() hardcodes X5 OSR limit for
  generic 2.03a
--

commit fe7aa0bc612e15021f775390aae63e01379c753f
Author: Baineng Shou <shoubaineng@gmail.com>

dmaengine: dw-axi-dmac: configure memcpy outstanding requests

This commit adds the snps,axi-dma-2.03a compatible with
AXI_DMA_FLAG_HAS_OSR_LMT and programs CH_CFG_H_SRC_OSR_LMT and
CH_CFG_H_DST_OSR_LMT to 7 (8 outstanding requests) for memory-to-memory
transfers when that flag is set.

> diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma=
/dw-axi-dmac/dw-axi-dmac-platform.c
> index 7520c78f55ccf..b886a66472c2d 100644
> --- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> +++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c

[ ... ]

> @@ -1518,6 +1525,9 @@ static int dw_probe(struct platform_device *pdev)
> =20
>  	chip->dw->hdata->use_cfg2 =3D !!(flags & AXI_DMA_FLAG_USE_CFG2);
> =20
> +	if (flags & AXI_DMA_FLAG_HAS_OSR_LMT)
> +		chip->dw->hdata->axi_rw_osr_lmt =3D DW_AXI_DMAC_MEMCPY_OSR;
> +
>  	chip->clks[0].id =3D "core-clk";
>  	chip->clks[1].id =3D "cfgr-clk";
>  	ret =3D devm_clk_bulk_get(chip->dev, ARRAY_SIZE(chip->clks), chip->clks=
);

[ ... ]

> @@ -1671,6 +1681,9 @@ static const struct dev_pm_ops dw_axi_dma_pm_ops =
=3D {
>  static const struct of_device_id dw_dma_of_id_table[] =3D {
>  	{
>  		.compatible =3D "snps,axi-dma-1.01a"
> +	}, {
> +		.compatible =3D "snps,axi-dma-2.03a",
> +		.data =3D (void *)AXI_DMA_FLAG_HAS_OSR_LMT,
>  	}, {
>  		.compatible =3D "intel,kmb-axi-dma",
>  		.data =3D (void *)AXI_DMA_FLAG_HAS_APB_REGS,

[Severity: Medium]
Should DW_AXI_DMAC_MEMCPY_OSR (8 outstanding requests) be hardcoded to the
generic snps,axi-dma-2.03a compatible?

In dw_probe(), AXI_DMA_FLAG_HAS_OSR_LMT sets axi_rw_osr_lmt to 7, which
axi_chan_config_write() writes to CH_CFG_H_SRC_OSR_LMT and
CH_CFG_H_DST_OSR_LMT on every DMA_MEM_TO_MEM transfer.  The driver reads no
hardware capability registers, and 8 is specific to the X5 DSP DMA.

On another SoC using snps,axi-dma-2.03a whose synthesized channel limit or
AXI interconnect cannot sustain 8 outstanding read and write requests per
channel, this can exceed hardware limits and cause AXI errors, stalls, or
bus starvation with no Device Tree override.

Other synthesis-time and AXI limits in this driver come from Device Tree in
parse_device_properties(), and stmmac similarly parameterizes AXI OSR
limits per SoC via snps,wr_osr_lmt and snps,rd_osr_lmt.  Would an
SoC-specific compatible or a Device Tree property be a better fit?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210065513.4291=
09-1-shoubaineng@gmail.com?part=3D2
