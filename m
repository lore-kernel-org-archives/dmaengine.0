Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448987;
	b=IfxOIIc+hokFyNJFaV7CFjNRA8vnTDogD7rFfKaoAxF/gBvGlm8p8Ok7eJ/ZiPTlPYI2
	 ATchP+G+uMud/N60AVYzfE+WcryXWdqolLMrKiMvbcgLcn8lYxe3DmQdgTrVAkP2tzaqt
	 SBOP+WUUPAgJ2G+FDiF3PK72mttye8/kW0zbk/dZuoGZtO1NdeUFla6Ivf+IuKm4HtdbZ
	 7rrtO975RIWErwXRekQMqs+K3omFvgtLwod01bTnISTxca/hTVH1SMI6z9tIKvboaLkNo
	 CAPNtvp61ONHJum/y06melgB2LZdMABSzxNjKjNHRpvGcLet640MuEp+8aMyGpHBsjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448987;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a8QHcGxi7h8og+bP+jKXkzBQF3jdorUoSb+0jFJd9A4=;
	b=IQWYLx9ht9BQU2iGKmENtvTj1NCG+ZzDRYnxxKLHhGzFK9VarMavHeu0o0OsO9JNMBc5
	 Z85SB3uNBqYuJNuIua8UCLooh1iwiHn5TUM87p0joeIJtOH+mMnp71FtydUhtq40WB++1
	 fXvkuQW5sLDujoxnk5aJ/fcSC/4SPpHY+QYSlcS+iSzdh+fOUl00etV6AwyqB6InNN5Hi
	 n1rNoVa3DpAGYqkUQ4PiT67LwqJ/1IaItTXFTrgPP55Zl86iSJQzvUq6wKHjHxQu0v28M
	 XGfD8j+F69gWAuI7yMeBiyFrn0v9aycPAOcLTvEZ3ZR51sfpL92iB4MhaKZvNbaPqdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kX25nLHN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB688606A31D
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 19:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kX25nLHN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29EA51F00936;
	Wed, 16 Dec 2026 19:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448987;
	bh=a8QHcGxi7h8og+bP+jKXkzBQF3jdorUoSb+0jFJd9A4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kX25nLHNw5oyaPR7jTCao2e3fi16bzMb+/eNDrYObbLiOsBDxBtqRvk6IEmu62URr
	 12A/NMMes7tm5W7zLHf2vVZq8nwS0uMjsmZoK72jk2Rbt1DLWY5Zg9pE2BVfMWgr24
	 a+ENdiSi+nqYJJAoh3yB2Vo3wCWr6uR952zv9xxnbQuw/zyGN41pBZfBuD/oMKARzw
	 NZ+jizpkC1U06ejq8qirPr3Gv1QDGSmV0p7wgLzrPTxfvACBNsq9h7Sbj8ZaDJIx6t
	 7hF/cGUxmh+oIuh6UUrkHMfpIc1zfJ7FST5uT4eh6nWMomag8GiCAH11pEegXCqTNm
	 YA/c1dcHQPdFw==
Message-ID: <sashiko-outbox-273741@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/8] dmaengine: pl08x: Defer OF DMA controller
 registration until slave setup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261216191002.2963792-2-lee@kernel.org>
References: <20261216191002.2963792-1-lee@kernel.org>
 <20261216191002.2963792-2-lee@kernel.org>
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
Date: Wed, 16 Dec 2026 19:23:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: pl08x: UAF and dma_device_list corruption on probe
  unwind
--

commit 809002469a2dbd35e2ce03a4379868b727036a01
Author: Lee Jones <lee@kernel.org>

dmaengine: pl08x: Defer OF DMA controller registration until slave setup

This commit splits of_dma_controller_register() out of pl08x_of_probe()
into pl08x_of_register() and calls it after dma_async_device_register()
for the slave device, unwinding slave registration on failure.

> diff --git a/drivers/dma/amba-pl08x.c b/drivers/dma/amba-pl08x.c
> index 33a64693e7595..3fbb8bd548bf0 100644
> --- a/drivers/dma/amba-pl08x.c
> +++ b/drivers/dma/amba-pl08x.c

[ ... ]

> @@ -2972,6 +2984,15 @@ static int pl08x_probe(struct amba_device *adev, c=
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
> @@ -2982,6 +3003,8 @@ static int pl08x_probe(struct amba_device *adev, co=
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
Can the out_no_of_dma error path free pl08x and its virtual channels while
pl08x->slave is still linked on dma_device_list?

Neither pl08x->slave nor pl08x->memcpy sets DMA_PRIVATE or provides a
device_release callback.  If dmaengine_ref_count is non-zero (e.g. after
async_tx_init() before a deferred probe), dma_async_device_register() calls
dma_chan_get() on each channel, taking extra device->ref references.

If pl08x_of_register() then fails, dma_async_device_unregister() only drops
the initial registration reference via dma_device_put().  Because channel
references keep device->ref non-zero, dma_device_release() does not run
list_del_rcu(&device->global_node) or synchronize_rcu().

pl08x_probe() then immediately runs pl08x_free_virtual_channels() and
kfree(pl08x), leaving freed dma_device entries linked on dma_device_list
and causing use-after-free on later dmaengine operations.  Deferring
teardown to a device_release callback would avoid freeing live objects.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216191002.2963=
792-1-lee@kernel.org?part=3D1
