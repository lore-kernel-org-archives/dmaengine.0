Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870739;
	b=g2Idk4UbaH18DKpKgnOKZd3Yg0TH99XQfu7kY11Cg5x4J4pDwbWqBaGYYrV+uws/aD9E
	 yfc41+8cfmbGCc2D3ogFYjXWmnI8eRWX5Znm3+iFj33AmtN4nheRRV3oKfce51WOQ2Jpu
	 AxPlrU830OV27i/CobgFkQG1pabMq85d1HbNbKMjo/vz9Cqqc8csOH9OhpEpaW3AEa9ok
	 5n4FdihgiFYY6zxmUg99pei9yzA6m72ovhZ/1J0jdfUWcuQTx1vtdicX3sbkohBL34nh/
	 nP7muHrdGOxlH6V4CyX52XodaZsIkavIVJkeJCqFOSqZ1kpbu/U2MPiR44qOF4R9ViQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870739;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6pZJ7R21rxvsCzqo4aTaT0FYVfYUXAc45S2l+kwLtX8=;
	b=ZdxkswIFBHcLZ3qzdoFi0J8ZsJs9jC6dAwRsH8Ncd2LTHj5SfxRgODEOT2V+oqgubJTZ
	 wjLHWC9sN6Ey3PgcaSAP1yF02v+O99fEcIlmqiJ4/w0lj0GFI8g4SZhKh1jfV0V5I/qfA
	 GA2qEPNBSpy52U8HHc8rDIOJ2JsDLlNESnYcgzfuRsfgDUclkJ3XzVtsC++I4piUVlQcI
	 94D9mkUudhWbr2mg92etzCLvLQkmy7bsmTyjum84/B25fXTUSnTNwE4vXMCsHnveheEeC
	 i6BocfUazHyR0xxB4MuCN4F/bMWreLc+Di5B7ft5qFRvJ5VrUjebTKghR+pPyyaT3uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeNwkxZq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A17EB606A325
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 02:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeNwkxZq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C8D41F00A04;
	Thu, 10 Dec 2026 02:45:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796870739;
	bh=6pZJ7R21rxvsCzqo4aTaT0FYVfYUXAc45S2l+kwLtX8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DeNwkxZq+nDzo2s31436DyI2lM+dJmaDu0uywCI1ixtS0bnuJFGdN+GCigwkx5ovi
	 /eFYcwtjZeqdySfWUC6+r9aL/Fsv46n+Z8ZXwEXUvXDPoj/2jLnuzDnOSMasXVtCR3
	 sMrvWsi43POGOOU6B+7w4gUF7A71mOREq55JpcmomfJAuS0p3U4pSo9LO/5g+yBDOt
	 LPM7lUD9f8ldN9nmwif3qzRQ2s+b9cqiEjVx3PbMT6DQQtEA6ZNIEAqbmRmmpjyQHx
	 pS6+r2bAdFS19bcN/2sST1s5xOJwPxjw2QUj969PF/+0z/Dsku1+TIqh0dO75RJlVb
	 GSITocukXFzNA==
Message-ID: <sashiko-outbox-260001@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] dmaengine: dw-axi-dmac: configure memcpy outstanding
 requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Baineng Shou" <shoubaineng@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261210023150.2809716-1-shoubaineng@gmail.com>
References: <20261210023150.2809716-1-shoubaineng@gmail.com>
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
Date: Thu, 10 Dec 2026 02:45:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: dw-axi-dmac: hardcoded no-op axi_rw_osr_lmt and dead
  enum constants
--

commit ba2a070d0ab762c5b299ba4b392df9ca4be2daa0
Author: Baineng Shou <shoubaineng@gmail.com>

dmaengine: dw-axi-dmac: configure memcpy outstanding requests

This commit adds an axi_rw_osr_lmt field and programs the CH_CFG
SRC/DST_OSR_LMT fields for memory-to-memory transfers in
axi_chan_config_write(), defaulting the limit to one outstanding request
in dw_probe().

> diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma=
/dw-axi-dmac/dw-axi-dmac-platform.c
> index 940b196b69d1b..5cfaf7adbf085 100644
> --- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> +++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c

[ ... ]

> @@ -1518,6 +1524,9 @@ static int dw_probe(struct platform_device *pdev)
> =20
>  	chip->dw->hdata->use_cfg2 =3D !!(flags & AXI_DMA_FLAG_USE_CFG2);
> =20
> +	/* memcpy outstanding request limit, encoded as count minus one */
> +	chip->dw->hdata->axi_rw_osr_lmt =3D DWAXIDMAC_OSR_LMT_1;
> +
>  	chip->clks[0].id =3D "core-clk";
>  	chip->clks[1].id =3D "cfgr-clk";
>  	ret =3D devm_clk_bulk_get(chip->dev, ARRAY_SIZE(chip->clks), chip->clks=
);

[Severity: Low]
Can axi_rw_osr_lmt ever be anything other than DWAXIDMAC_OSR_LMT_1 (0)?

dw_probe() hardcodes it to zero and neither dw_dma_of_id_table[] nor
parse_device_properties() provides a way to override it.  Since cfg_hi in
axi_chan_config_write() already leaves the OSR fields zero, the new
DMA_MEM_TO_MEM branch is a no-op on all in-tree platforms.

The commit message also mentions a slot for SoC compatibles to raise the
limit, but dw_dma_of_id_table[] still passes a raw AXI_DMA_FLAG_* bitmask,
leaving DWAXIDMAC_OSR_LMT_2 through DWAXIDMAC_OSR_LMT_16 unused.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210023150.2809=
716-1-shoubaineng@gmail.com?part=3D1
