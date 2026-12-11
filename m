Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021746;
	b=At9kQdUMcQW1lIZDouzUyjaB5bnJeF+mjhBSEQxf67NcSoBBqoTJnLbbTzH0aVk908pt
	 UgbXYrM7xlv433Oo/wXCohfBZfG4r+I5Vx7VAk+LvkcxOgC+G2pMof0YQ4QWHesS1g6ye
	 v6GRuYYzO/aniFYYwKu10ETrHrfsoEdR8WNUdG6TCvYfO1q2fx1/mIXkeW9OlmsurOH8T
	 kLOXxsyik4FwgC3JC8HGBH/Wg0R3Gpi2dfajGCk/Yi6+Yi95nSs3D/9vFjqbp0WKrEwGs
	 DL2G14vObqdD1pDlUWVS4buigvkaEzEsukNexi5kECBgFT2pkFbREG1bLcMZxul2g+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021746;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mZdmJ4NdWpQbavEC+F2p5darun3FB+zP1yiiK7lp4/o=;
	b=KsogwXZ8R2kBZKhtVRILmWmPhL6EnI0tINednSmjIHIl4GUx+WcYpwdRH3U/N0GP5Qr7
	 GWLG9DNdKpC+zqlwvw4iggTZGC9p4ltGT7EGr4LwdLRrkTDHCEQc/2wcwPrg4nQkAvJkk
	 USRcsAf9DuLgOKQneGzxQS+2mZyF24TfuTr+Ki2ztDwM+iZVb/WoU7akFHHlnsCtoXOa9
	 yjw3MXt4VITEpDxNlUZJkWye3PODDl8g/TGBQ6e4M4zi+Wa5af76SVJSEhmbK/OpuNKBL
	 YUB9KtuqFN9r+oxXb8izpo9EsdRdWeGD0CxDpRrqD8uQCr3dlFE6vK8TlSnNKKzWhCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZA99vgm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA84606A31D;
	Fri, 11 Dec 2026 20:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZA99vgm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 536921F01562;
	Fri, 11 Dec 2026 20:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021745;
	bh=mZdmJ4NdWpQbavEC+F2p5darun3FB+zP1yiiK7lp4/o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MZA99vgma4qzljnp30prX8hO+3QcQ3zOwn2g1nHPosZguYLxnSSSAXTPSC+46wN4G
	 JYvd8W8mNunD/fOMMXfCiT+r4bpeMO4KBeYghULsrxyAIAXEaN6L81vKGm3GnyL3ZT
	 7Wi10VsMJwiguEUuzpyiSfBknmZ/3EDxgdDxUur10FB7TEbSzkezUCz4tcSmRpyCDy
	 SoxuE+Zd+m/Ca+uhh02QFgtGpp0rkorfeW6YPI9yOUwynzaSdDanRNlpCrV+YgskBe
	 8t+W0z5oWGoQIOzY5JTect1F2FXZXDpO+8ZQkCFLxPr0MhYHVAkhD0USdUJ1PxQX7+
	 kI3/1XWC8oOYw==
Message-ID: <sashiko-outbox-264568@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 20/20] dmaengine: ti: k3-udma: Validate resource ID
 and fix logging in reservation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sai Sree Kartheek Adivi" <s-adivi@ti.com>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261212-dma-upstream-v13-v14-20-016c68ce1fba@ti.com>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
 <20261212-dma-upstream-v13-v14-20-016c68ce1fba@ti.com>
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
Date: Fri, 11 Dec 2026 20:42:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] dmaengine: ti: bcdma_v2_get_bchan() passes virtual uc->id as
  bchan index
- [Low] dmaengine: ti: missing Fixes trailer for UDMA_RESERVE_RESOURCE
  bug fix
--

commit 9baa6bbd2c3b3b43fd0f3a3519d8a2b78af18e5b
Author: Sai Sree Kartheek Adivi <s-adivi@ti.com>

> dmaengine: ti: k3-udma: Validate resource ID and fix logging in reservati=
on
>
> The `__udma_reserve_##res` macro currently lacks a bounds check for
> the provided `id`. If a caller passes an ID exceeding the resource
> count (`ud->res##_cnt`), `test_bit()` performs an out-of-bounds
> memory access on the bitmap.
>
> Additionally, the macro returns `-ENOENT` when a resource is already
> in use, which is semantically incorrect. The logging logic is also
> broken, printing the literal "res##<id>" instead of the resource
> name.
>
> Update the macro to:
> 1. Validate `id` against `ud->res##_cnt` and return `-EINVAL` if out
>    of bounds.
> 2. Return `-EBUSY` instead of `-ENOENT` when a resource is already
>    reserved, correctly reflecting the resource state.
> 3. Use the stringification operator `#res` to correctly print the
>    resource name (e.g., "tchan") in error messages.
>
> Reviewed-by: Vignesh Raghavendra <vigneshr@ti.com>
> Signed-off-by: Sai Sree Kartheek Adivi <s-adivi@ti.com>

[Severity: Low]
This fixes three bugs in UDMA_RESERVE_RESOURCE that were originally
introduced in drivers/dma/ti/k3-udma.c.  Should this include:

  Fixes: 25dcb5dd7b7c ("dmaengine: ti: New driver for K3 UDMA")

> diff --git a/drivers/dma/ti/k3-udma-common.c b/drivers/dma/ti/k3-udma-com=
mon.c
> index eaedb32072776..884f60517a099 100644
> --- a/drivers/dma/ti/k3-udma-common.c
> +++ b/drivers/dma/ti/k3-udma-common.c
> @@ -2047,9 +2047,14 @@ struct udma_##res *__udma_reserve_##res(struct udm=
a_dev *ud,	\
>  					       int id)			\
>  {									\
>  	if (id >=3D 0) {							\
> +		if (id >=3D ud->res##_cnt) {				\
> +			dev_err(ud->dev,				\
> +				#res " id %d is out of bounds.\n", id);	\
> +			return ERR_PTR(-EINVAL);			\
> +		}							\

[Severity: High]
Does this bounds check break bchan allocation on AM62L BCDMA_V2?

On AM62L, udma_v2_probe() creates 144 virtual channels (uc->id 0..143)
in ud->ddev.channels, while bchan_cnt is 16.  Slave channel requests
through udma_v2_of_xlate() consume virtual channels starting at uc->id 0
and reserve tchan/rchan via mapped_channel_id, leaving bchans 0..15 free.

Once 16 slave channels are active, a DMA_MEMCPY or triggered block-copy
request gets a virtual channel with uc->id >=3D 16, and bcdma_v2_get_bchan()
passes uc->id directly to __udma_reserve_bchan():

drivers/dma/ti/k3-udma-v2.c:bcdma_v2_get_bchan() {
    ...
	uc->bchan =3D __udma_reserve_bchan(ud, tpl, uc->id);
    ...
}

This check then returns -EINVAL and find_candidate() aborts channel
allocation even when all 16 hardware bchans are unused.  Passing -1 to
__udma_reserve_bchan() to allocate a free bchan would avoid this mismatch.

bcdma_v2_alloc_bchan_resources() and bcdma_v2_alloc_chan_resources() also
compute the bchan ring index and irq_ring_idx from uc->id instead of
uc->bchan->id.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-dma-upstre=
am-v13-v14-0-016c68ce1fba@ti.com?part=3D20
