Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773796;
	b=0S62rCHUnfWflf0AtIbWXVNFZjqmU6Fr3psSCmXaaYU6WLoIFQ4sEwI3/JSSecPr7xWT
	 FaomiZ4mSPdiFOFoGnajbyd64S9HMbarv7pwp+sYOJod/u4gr81bX3PviYEGxfzy2531J
	 wzi7VBO1Ibz1HomNMMohCeTtmKkJSi3mN186sE122kwJkNv0evDYkBl+Z4zXu2eaXVzXP
	 Fl1jB37TlvEXsV5Kfmb5ZB+Hul9bGIpPIcMA8C+CyCqzEyDg8Kq2fUnQ2Df04ToGJNX/L
	 ebMCcYQWU0Urwdaee4J6gOAOCTCsWRgvjoNZt3TEmpIXWagTt4RA9qrSEin/fSQksTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773796;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JMcw3YSCTGhIB5O4a1P3SmcEm4Q/LaM7an5WO2tujyU=;
	b=NKwfltUR6KZjXHUCO6C0DbD8kowr8VVWh1Yt2NDSiT0iGENT6pwrV2+gMSmRy5o3Ho0f
	 4SD14+f6cpAbD2WLXhrCAE0Gu5fM8Z2TXD0BIQUuPYrCeZKtaQUz9rzY7Q8Ud0CfchVB0
	 33wMpqWK42nM+7vI46EZ3p+EdSZJCUh7acNxa5rd3ZGXzcv5l4/DukhXeP9MiMUZ8XJJa
	 S8BlFVPDJlrdtR2MuZtHzWxz+Nfs1yWjn8L/cw525ehVqM4EuZUhv0injiEHLXBUe+wTn
	 /oUeCHwSulkF50F2uf+y+RX0E8VtHG/D+6wddGfFNwn/Eq8eGcdU40UgqF8dBQafshw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gtk36JLI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B55606A31A
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 13:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gtk36JLI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 048CB1F000D9;
	Sun, 20 Dec 2026 13:36:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797773795;
	bh=JMcw3YSCTGhIB5O4a1P3SmcEm4Q/LaM7an5WO2tujyU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gtk36JLI40r6Eryeg+kn52SMsL33NjKsJd9LT0inbEUjcwUTRdgzw/xS6ZmKaJQp4
	 uoahoUJ5675vVyficT214U8Spj5kGtvSd/JNO8dDYFRb3YSRPkBI9uuHNu1NPGG4nr
	 HyU4uGqcs6YAyecOx1ptL+vLsQtJOsAwV+8/ALXzbGsxJ4Rsj6T9WoVfxbDP11pyRh
	 tXSzIlXgkv/nFks93VwCxLaL2EbYprkjVcyRhXZ9UgysLYrN0vzjBWMPmzw1EBEEOk
	 o3pd1jc9bJQ6soPI9BzWBwSYQVhdgUuhLo9gVN03Z6f1uA2pRbayL1pjwfhJ8SSNxx
	 AwFacGPrXEsCQ==
Message-ID: <sashiko-outbox-280379@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dmaengine: qcom: gpi: Split IEOB masking and quiesce
 IRQs across registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Runyu Xiao" <runyu.xiao@seu.edu.cn>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261220132112.4162379-1-runyu.xiao@seu.edu.cn>
References: <20261220132112.4162379-1-runyu.xiao@seu.edu.cn>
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
Date: Sun, 20 Dec 2026 13:36:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: qcom: gpi: relaxed MMIO readback in
  gpi_config_interrupts()
--

commit 23a24d8ee17c57d70cc0dac113fec76ac4000970
Author: Runyu Xiao <runyu.xiao@seu.edu.cn>

dmaengine: qcom: gpi: Split IEOB masking and quiesce IRQs across registrati=
on

This commit splits IEOB interrupt masking out of gpi_config_interrupts()
into a new gpi_enable_ieob_irq() helper and removes enum gpii_irq_settings.
It also masks GPII interrupts in wired mode and performs a readback before
devm_request_irq(), then unmasks GPII_n_CNTXT_TYPE_IRQ_MSK after publishing
gpii->cntxt_type_irq_msk.

> diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
> index 8232ec71e97d0..6f81e792e7f55 100644
> --- a/drivers/dma/qcom/gpi.c
> +++ b/drivers/dma/qcom/gpi.c

[ ... ]

>  /* configure and enable interrupts */
> -static int gpi_config_interrupts(struct gpii *gpii, enum gpii_irq_settin=
gs settings, bool mask)
> +static int gpi_config_interrupts(struct gpii *gpii)

[ ... ]

> +	/* Keep interrupts masked in wired IRQ mode across devm_request_irq() */
> +	gpi_update_reg(gpii, GPII_n_CNTXT_TYPE_IRQ_MSK_OFFS(gpii->gpii_id),
> +		       GPII_n_CNTXT_TYPE_IRQ_MSK_BMSK, 0);

[ ... ]

> +	gpi_update_reg(gpii, GPII_n_ERROR_LOG_OFFS(gpii->gpii_id), U32_MAX, 0);
> +	gpi_read_reg(gpii, gpii->regs + GPII_n_CNTXT_TYPE_IRQ_MSK_OFFS(gpii->gp=
ii_id));
> +	gpii->cntxt_type_irq_msk =3D 0;
> +
>  	if (!gpii->configured_irq) {
>  		ret =3D devm_request_irq(gpii->gpi_dev->dev, gpii->irq,
>  				       gpi_handle_irq, IRQF_TRIGGER_HIGH,

[Severity: Low]
Does this gpi_read_reg() call actually flush the mask writes before
devm_request_irq()?

gpi_read_reg() wraps readl_relaxed(), which only orders accesses to the
same peripheral and omits the post-read barrier on arm64.  Because
gic_poke_irq() also uses writel_relaxed(), a pending GPII interrupt can
still fire during devm_request_irq() before the mask writes take effect.

Using readl() for the readback instead of gpi_read_reg() would order the
flush before gpii->cntxt_type_irq_msk =3D 0 and GIC unmasking.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220132112.4162=
379-1-runyu.xiao@seu.edu.cn?part=3D1
