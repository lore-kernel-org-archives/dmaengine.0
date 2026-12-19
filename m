Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680497;
	b=V2SGiD5LQD4H57Va7US065x01AS9lq1hhUKikeOGowq0Nd4CYOJogA9TVgSGioC9S6Nh
	 z8CxDTl54VcbX13V6RF50uiKEq4QNj11rntz83p24QPd0GSqFjDXhFbMcVjlBO0LH0GuL
	 3Nr+crgLZFM9rs19I62BPGo7wKQLp+oL0A9oHdYNnXVHycner31ahqL6bzsVvuIqXpxFp
	 OjCrO1QMnttzqspaMZ5JM5c71lbBRYbQKYN7nUc2TFTaS4DaLzPFKFOUN1nh7mIQzLX2C
	 39D+DEcg5BS2k2CEaAZKGCFCliOabAJq01kVqensJ3Jwvf7w/y9fxd2zXPtI/WkGbaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680497;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S+5GiuC4WV6I+TJdOSj24xcyuNNCLi0NOGWYhu1WB4M=;
	b=JCDYLGj3p9hWFvyHQQ2aqcD7RV8cdcYfn9PPaafTSH9rVViRRaT/EwI5JDwLckfSns3X
	 dKqtR/Rd/Gt9JKq6CHJ233F5qMvY52UfQ8BK2pYqyanoU+pCSsXYbCQACpTaVxInT9NkO
	 eKJkZm04nMWzZWaVbcI0s0qPIk+ygxMZRSi26gpJqVWqKSMY/kng2RDyOdaR/RU3W5yep
	 fyo3K9FhSDsf9yDg7CdpjRFnJZ2Mhq81xNJdV/ortACoMTdEoUrCHsPLOuAxcRseIZgT9
	 XmYgu1qbtGvTcvM+5sj4zRToAaaAFc2RfCLi2cUP4gQFhapaQrEuRIWbT+bu4xXypTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DhIcK7sj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F7AC606A32F;
	Sat, 19 Dec 2026 11:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DhIcK7sj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D5661F000DA;
	Sat, 19 Dec 2026 11:41:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797680497;
	bh=S+5GiuC4WV6I+TJdOSj24xcyuNNCLi0NOGWYhu1WB4M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DhIcK7sjD8sxpbvynMNX1/VmmDItPWKHV8ji1Za2BjN91/CjWTgOnNAa0IzUNINix
	 MRKpBQhGJLf9R/6gK20L2hwNGTzYk28B8bCWsLMV1S22YEBYwOxCr6Xf4Mr58XfmOz
	 zmGd8g/xcos3TeOZCvqZMGPTPGsZO00/NdZd4+MfgB+rvQ4gKNKLaDo4KyN4ng0Vzd
	 7e32ORnhFfFHlT+KM0kpeY9gRQxxUhq0u7ow1708bxNkZCK8J901aExDOWMw4rhs4C
	 nbDrqjSOpzq6ZGuh7nBfRoILCqNPwYiaYXsj6RwhOCTUXcJ3zGi96lcQwGzSfmJ+sy
	 5x9qPo1Db1AbA==
Message-ID: <sashiko-outbox-279406@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 01/15] dmaengine: arm-dma350: Use managed device
 registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jelly Jia" <Jelly.Jia@cixtech.com>
Cc: devicetree@vger.kernel.org, dmaengine@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261219113112.2900649-2-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
 <20261219113112.2900649-2-Jelly.Jia@cixtech.com>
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
Date: Sat, 19 Dec 2026 11:41:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: arm-dma350: dead platform_set_drvdata() left in
  d350_probe()
--

commit 443446a68bf636c432a9cba84dbafe1b186c35d7
Author: Jelly Jia <Jelly.Jia@cixtech.com>

dmaengine: arm-dma350: Use managed device registration

This commit switches arm-dma350 to dmaenginem_async_device_register() and
drops the explicit d350_remove() callback.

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
Can platform_set_drvdata(pdev, dmac) be removed from d350_probe() as well?
d350_remove() was the only caller of platform_get_drvdata(), so the stored
driver data is now unused.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219113112.2900=
649-1-Jelly.Jia@cixtech.com?part=3D1
