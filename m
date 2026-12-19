Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665716;
	b=Fy5N3b4kOdSDeVnrLuS5y88W2h1rjTH55WDW3KIE5KxI/rw50kB4HVawTNe4epZV7j5q
	 crPea/1CwEXOMDQtAED5u4rtDpPw2uXGSDSEUslH1INGqGxdd7HkCM/L9JT6UM1EC+NXl
	 YP5WN9hrJuJerdRgMUnq56ahmgVXVpdABND4+xH6+CediMfavuY6bVXD78NSIwcDBnxtz
	 WjoWjg7tskrEZf3HUfoLgv1T1q0YWQSJFyBZsumFfi1dgTdXoBhM0203pcI2VRwZgquf8
	 MGcVg0v9sfcUwM8o7qdHDIdT04Z/atzSpjlF2JoHleHJwJdv59wMzB8zNXU/m2ccCQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LYkWgOojZtdAcNF0PowaI7c4ODqcxryn45wSfByxK9s=;
	b=NTsD2t2QScr972r3o1hT2TGs99cPJ6ue9t2bl33UHFeiKyewIs6HlDzK6x+8FFHxcTnJ
	 4HQKfAqxmwK4hi1DKU39EVEb3v8nxcW4cEtl9zJZVAFbsZgRgimpuEdKGfhzLjbTZEeXX
	 q3dQkbeau4ylxI+i0GIw816zzvKCnjmvDKsCksRg2EV0HMlYXb8so70PKLtBpHLeY2s/p
	 3k5u0x08W3cnDMiCS82h7VaYtxOdhlqmaPdbVUuLfPeIrUqYQf8FDRQoWObikbsiBQeBL
	 RlDlNSKQ7BvwDnhOJ5zFcTDCSXhk7mqLp6OG3VEpItFbsv+Oa/IWoS7yYcD/eYu/rRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SznTZcgw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDD9606A32F;
	Sat, 19 Dec 2026 07:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SznTZcgw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADF7D1F000D9;
	Sat, 19 Dec 2026 07:35:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797665715;
	bh=LYkWgOojZtdAcNF0PowaI7c4ODqcxryn45wSfByxK9s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SznTZcgw5QmPA/ZALRTfnDrwwzvNU8XkZrPMDCEgBVmHhTVd1tqtJM8kJNo9/nWb9
	 LWx0Rwg9C2gw+jhtwlL4n9ToRAsdY9+7YO1FWngIGMI7Tzdik/ZbVhRCJq6kCEH7Zv
	 yYXmfKNRLyaPZ2glvN4brdJY5mHHr5+/caW14chK8tZD3Zq3AV5sXnTp9TkfhmB9Od
	 FOkPIO6cZ25ykkx2gm67Xs/kLQesP6zyNilJzyoE2mc0wf0kmvmzk/ODdbZqh/nS+J
	 FMoDyTWgzPPZXcBpreUM5wJ+2qBxXeDzuNjKgbd5vMkrqOIM7r9WcXc6TTQyZetB3J
	 RgkZOGTLMmQPQ==
Message-ID: <sashiko-outbox-279189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/8] dmaengine: sun4i: retain cyclic descriptors
 until callbacks drain
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: dmaengine@vger.kernel.org, linux-sunxi@lists.linux.dev, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-6-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
 <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-6-7f67d9962409@gmail.com>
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
Date: Sat, 19 Dec 2026 07:35:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: sun4i: prepared descriptors on desc_allocated
  leaked on termination
--

commit 0478d2793dde1fa401aec7180431d0ec091e7450
Author: James Hilliard <james.hilliard1@gmail.com>

dmaengine: sun4i: retain cyclic descriptors until callbacks drain

This commit adds a device_synchronize callback to sun4i-dma and updates
sun4i_dma_terminate_all() to use vchan_terminate_engine_owned_descriptors()
so active cyclic descriptors are retained until the virt-dma tasklet drains.

> diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
> index d811feb5dd394..8363ecd04ba8e 100644
> --- a/drivers/dma/sun4i-dma.c
> +++ b/drivers/dma/sun4i-dma.c

[ ... ]

> @@ -998,9 +1008,9 @@ static int sun4i_dma_terminate_all(struct dma_chan *=
chan)
>  	vchan->pchan =3D NULL;
>  	vchan->contract =3D NULL;
>
> -	vchan_get_all_descriptors(&vchan->vc, &head);
> +	/* A tasklet may already be using the active cyclic descriptor. */
> +	vchan_terminate_engine_owned_descriptors(&vchan->vc, retained, &head);
>  	spin_unlock_irqrestore(&vchan->vc.lock, flags);
> -
>  	vchan_dma_desc_free_list(&vchan->vc, &head);
>
>  	return 0;

[Severity: Medium]
Does switching to vchan_terminate_engine_owned_descriptors() leak
prepared-but-unsubmitted descriptors left on vc->desc_allocated?

vchan_terminate_engine_owned_descriptors() omits vc->desc_allocated, and
vchan_synchronize() only drains desc_terminated.  Since sun4i-dma does not
set descriptor_reuse and dmaengine_desc_free() rejects non-reusable
descriptors, clients must terminate the channel to discard an unsubmitted o=
ne.

On a setup error path like sun6i_spi_prepare_dma(), where rxdesc is prepared
and aborted via dmaengine_terminate_sync() if txdesc preparation fails, the
sun4i_dma_contract and sun4i_dma_promise allocations remain stranded on
vc->desc_allocated until channel release.

Splicing vc->desc_allocated onto head frees abandoned descriptors while
vchan_vdesc_fini() still preserves reusable ones.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-submit-sun=
4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com?part=3D6
