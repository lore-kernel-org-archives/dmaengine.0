Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181652;
	b=VV/aSkQdmdCRcA/S29Olw33Qbr1hKf/1t+LnYOgUmQla4sGuMzJ4IhVIJLpvUEdJIAfH
	 NzLvq/l5jhgxY13bYp6TagQqrmkrx4Z3viVO1EGc4LpCgpe6yV3e7Zl0fMTMSohnJMjjB
	 MBbqNmLBy1DgvuCEK+N9dSjsA6Q1x7+DXQ1kJz/Tr+PkFUMkDXDVRsSjDxqf/y9KRJkv8
	 +Gel7D6I8UjSXE/TEcVqcCJzH09r2BU5GZCSnN1+ihNJHrOUrdEfMJ/DeCkZcIBCAKXmE
	 acfupjW/fz7FIl6SF8RrlPndJJn1EwdV00Iu3T/SwvcXLYsiTgDPN2h4myKduqgxDow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181652;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SycTYEBMddONa7tA77eFwdboN1pItTbmEBy/VQ5QPpo=;
	b=En+o/WS49wp5VcKpO1tIAb4orWDbNHC+p6dbX68LilFfec0ik+HJy84Ei3GhvGF7xcOO
	 ketQqESX/9BqVLrvt2RNRaQXwI4VJlhfwKMfuMk3G/IePVaPkl5nQcJZPfmZzb8BEhe0Q
	 kWHoxXU72J/WOgsXu3pYiH8a6/ajCpGGqJ2DcP2c/2WPgHqx9cOOiA4b/MEYwVojZUPqP
	 /0ZkdMJRq5zNHyvK9gUFIcEhVP5OHbLimcTPm2h7cFU7WEw9PlA7CV7Vd+DVHwFOEx8fl
	 3XSN2DSkh9AVMYZL8i9yIoSIgGv3z3OUAmoI1GkuZiCP9g599nXXINBjiRvZ2hGqYLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4vxDjMS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C3E606A31D
	for <dmaengine@vger.kernel.org>; Sun, 13 Dec 2026 17:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4vxDjMS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 235821F00936;
	Sun, 13 Dec 2026 17:07:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181652;
	bh=SycTYEBMddONa7tA77eFwdboN1pItTbmEBy/VQ5QPpo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m4vxDjMSuwfMY7JvX3iN4EYmLE0Y1uqXacnNss2jMF2yBZh5NJ9eIv65NnSCnEiSi
	 qtUpBf1U8ANrZfwO6cZyLB5F+1AjKcUitTLaN+7gnJmIwhamj9S84rG6pt1qm6V2eW
	 OgpeY34gLPo52X6Fon+ae7D0LnMqwRlwQ92XiDTgj0x6UEDN5629X7hH+gLgRS9BYi
	 CZO3+ZE1P0G5+/OQ3oGHguyQ4WdorOoV1DYQ+71uPZIbPkzzvLPoRdJUQmb7QqQfJ2
	 Ih3lDm7zbiF0i0hU1M6b9iDViTwztRsixXCFKxuqljOsco78Ask9uutj9Du6313Zfi
	 D2gJ3yC4LPx7w==
Message-ID: <sashiko-outbox-267037@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/9] dmaengine: pl08x: Defer OF DMA controller
 registration until slave setup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261213165545.3432049-2-lee@kernel.org>
References: <20261213165545.3432049-1-lee@kernel.org>
 <20261213165545.3432049-2-lee@kernel.org>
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
Date: Sun, 13 Dec 2026 17:07:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: pl08x: UAF and list corruption on out_no_of_dma
  error unwind
--

commit 3f77975edf430953b53d6b85f2cde25885bf319b
Author: Lee Jones <lee@kernel.org>

dmaengine: pl08x: Defer OF DMA controller registration until slave setup

This commit moves of_dma_controller_register() out of pl08x_of_probe() into=
 a
new pl08x_of_register() helper called after dma_async_device_register() for
the slave device, and adds an out_no_of_dma unwind path to unregister the
slave device if OF registration fails.

> diff --git a/drivers/dma/amba-pl08x.c b/drivers/dma/amba-pl08x.c
> index e2bc7d5b2f314..3ba5ec5dada3a 100644
> --- a/drivers/dma/amba-pl08x.c
> +++ b/drivers/dma/amba-pl08x.c

[ ... ]

> @@ -2942,6 +2954,15 @@ static int pl08x_probe(struct amba_device *adev, c=
onst struct amba_id *id)
>  			__func__, ret);
>  			goto out_no_slave_reg;
>  		}
> +		if (!dev_get_platdata(&adev->dev) && np) {
> +			ret =3D pl08x_of_register(adev, pl08x);
> +			if (ret) {
> +				dev_warn(&pl08x->adev->dev,
> +					 "%s failed to register OF DMA controller - %d\n",
> +					 __func__, ret);
> +				goto out_no_of_dma;
> +			}
> +		}
>  	}
> =20
>  	amba_set_drvdata(adev, pl08x);
> @@ -2952,6 +2973,8 @@ static int pl08x_probe(struct amba_device *adev, co=
nst struct amba_id *id)
> =20
>  	return 0;
> =20
> +out_no_of_dma:
> +	dma_async_device_unregister(&pl08x->slave);
>  out_no_slave_reg:
>  	dma_async_device_unregister(&pl08x->memcpy);
>  out_no_memcpy_reg:

[Severity: Medium]
Can the out_no_of_dma unwind path free pl08x and its virtual channels while
pl08x->slave is still linked on dma_device_list?

Neither pl08x->slave nor pl08x->memcpy sets DMA_PRIVATE or a device_release
callback.  If dmaengine_ref_count is non-zero (e.g. after async_tx_init()
runs before a deferred probe), dma_async_device_register() calls
dma_chan_get() on each channel, taking extra references on device->ref.

When pl08x_of_register() fails, dma_async_device_unregister() drops only the
registration reference, so dma_device_release() never runs to unlink
global_node from dma_device_list.  pl08x_probe() then frees the virtual
channels and pl08x, causing use-after-free and dma_device_list corruption.

Deferring the teardown of pl08x and its virtual channels to a device_release
callback would avoid freeing them while references remain active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213165545.3432=
049-1-lee@kernel.org?part=3D1
