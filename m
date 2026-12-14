Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246357;
	b=qf37HVvuCKvSNHc4eIGLLdlRVJChgP6oem0PheUDaJDJjxK/mtBbBlLPSzUgT+5ce7T1
	 m9stbOts3Xe0pgpHVqGUwWefDdZA5kIRlR2EmAWwuTdBy5JV6X2eplkh+yyDkw2qI9SjU
	 pM60MG8YIZER8mliTXEESRtzSUw8gCmAY7uBmaGn/m6NehHMP/torPK8gRWhGxyEdTtou
	 9OEINmzKK7RCiRiugIbsQUs1M6xBm+gobj6EFV3X3TS2QmX5KpvhmI6u/SldmpRRAS0P8
	 d/4Eojqii8Ltb6IbR8pTRwYJSW3ncSwi3Gl6KvgfBz5+R+4x+FEGUXf08pDRChIKwZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/Yy44gW6pDDG1puVCMiTfRtkUfHE0+g1aTiWTkDFyW4=;
	b=FalTEtBYGRc5Lzcsy6sQuf1t4faUK+mZch7DOE2i+daKv/krGFahDL/EMzhHHLZ4MvJk
	 97BfKbicZFPdnyxyv4DXSN2imeySR+Fu6hJZPOi+7oo1xITNSUuTzfIa2Mya3J2mv1LpW
	 wR/CIGnwIJcoDGthGp606ygngVmLCWuVhWJazrLJBka85mRfvJMIogG1bRg1jODnR5G9T
	 oNW4g5Ky16RF/yZeOo5lTwxQHwJ35S4wd6ls2nABq/78vT5Y2D4QCO3fcKUKYYOqfTV84
	 UFwcXLcPV8jYVOC75DN34OY9FZYAbZujpEucBTOfCsfXP00Tnk3i8/BJ8UhlrBWpcYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X004anBH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE90B606A31D;
	Mon, 14 Dec 2026 11:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X004anBH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 592441F00936;
	Mon, 14 Dec 2026 11:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246357;
	bh=/Yy44gW6pDDG1puVCMiTfRtkUfHE0+g1aTiWTkDFyW4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X004anBHw+ps9WXY94FCro8uoTDSvxhRNvIbhGAgntKy1nhJ0EJlmgqSNpNU3X7xE
	 iCr7vZKKF8+JlJvkE0WnH37ib5EMiRlLIeVlFg//KpDqoQqM6OXF80RuRolIvuefDz
	 bWSqBxOWElmL5NjU4Ba3DECNGWV6pqX0tpBhRQQgzsum1hBJ55RNEVM6foinB/lEIa
	 K8DmIsVrTJYEo8xsfZhyX4vyCAgfTD9R79wX7MrdVHMtpMEav1+izBnG0eMe/gzugg
	 PGazP+HPoNn/5/B10lzizkG2YU8nI63qQ/QFKiTmXKfNzUF5kDdUt5OM9s3eh0T7Qj
	 Au2gowKrZPI6A==
Message-ID: <sashiko-outbox-268381@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 01/15] dmaengine: arm-dma350: Use managed device
 registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jelly Jia" <jelly.jia@cixtech.com>
Cc: devicetree@vger.kernel.org, dmaengine@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261214105632.1938335-2-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
 <20261214105632.1938335-2-jelly.jia@cixtech.com>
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
Date: Mon, 14 Dec 2026 11:05:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: arm-dma350: dead platform_set_drvdata() left in
  d350_probe()
--

commit c567d2565ad41a3e70dcc580622445a3e985116e
Author: Jelly Jia <Jelly.Jia@cixtech.com>

dmaengine: arm-dma350: Use managed device registration

This commit switches the Arm DMA-350 driver to
dmaenginem_async_device_register() and removes the explicit d350_remove()
callback.

> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index 52f5242ea3327..ef305a61de362 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c
> @@ -634,20 +634,13 @@ static int d350_probe(struct platform_device *pdev)
> =20
>  	platform_set_drvdata(pdev, dmac);
> =20
> -	ret =3D dma_async_device_register(&dmac->dma);
> +	ret =3D dmaenginem_async_device_register(&dmac->dma);
>  	if (ret)
>  		return dev_err_probe(dev, ret, "Failed to register DMA device\n");
> =20
>  	return 0;
>  }
> =20
> -static void d350_remove(struct platform_device *pdev)
> -{
> -	struct d350 *dmac =3D platform_get_drvdata(pdev);
> -
> -	dma_async_device_unregister(&dmac->dma);
> -}

[Severity: Low]
Can platform_set_drvdata(pdev, dmac) be removed now?  d350_remove() was
the only caller of platform_get_drvdata() in this driver, and nothing
else reads drvdata.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214105632.1938=
335-1-jelly.jia@cixtech.com?part=3D1
