Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181627;
	b=VG9f7HO+Q6D5c0AGgoiaNvdfhHKX6TlOhQhQEZYj/wYkOQlQP2Pm3lWcJlrKnk+FvPr8
	 RkGctTNo18vwHAgHniL9NopM2xQ4hk2citLxXSD1/+68E1/0vivMc4KP0wb0RGzSCHvRW
	 SEOhH0MgcT43d794hza3VwNf7FZEtEC7ROZkMzlbCEFkFZh+Ay/vfdzrc2wNa2MPymBHz
	 FUEdBoWFoln1qFuBpHgXXo31ExdhMBtJQ8CyqkCtV1mC5okoF03fXDW1t8sdChdUEC4F4
	 suUuQY8OEQwMGRp/RMhwz40WmjcW1osQ910t4vYMPCmZ981pHFZFFfq9T4YIJQuTi0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181627;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wxhk/KcbnE373mfXPFntm9b1kk4BQw4efuSwHfbZY4Q=;
	b=lQpoUf5IjkZAoFh/7gWuTzsqj1FWlzeQsKSiCbislSqRWDFUsGBvne0szdBOS+GiLRWw
	 i5WNlrUKFtGS4GEg5N7CZUeRFFmN8vrsv+t8kvkeA8wzhd04Kt9MmCVBUjh3qPF3LGMRn
	 y45qEb4W9nfv2nvN3GGwsnHSy1Dteb5RJ2K03v2mU/Klm95rc49RnA2km87mQkLFtMO3Z
	 /5r6hZVY2/j+EnNYtFcK0+f1Ga1v6opk/kxS7gX7ssi6JIjNB6r4pK8nmTLxMCBcQPnVb
	 ssJQX6C7+j6B8K1e20jt981Juna3GMDWKQGU+5s+e9qqND1OtMJawg/bwYsRQjavsHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHyYti2Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A669606A329
	for <dmaengine@vger.kernel.org>; Sun, 13 Dec 2026 17:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHyYti2Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68C9F1F00936;
	Sun, 13 Dec 2026 17:07:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181626;
	bh=Wxhk/KcbnE373mfXPFntm9b1kk4BQw4efuSwHfbZY4Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XHyYti2ZmtIgO6XnTnKHKFISU83aRWIrxS7XQToo5mVT5VTPcmwbNxgWv9d5W6O4t
	 ZeIWEtOT8E2xbbdq4/XWSUpIueDr9SuAsQPZyodl7hrWqx+XYUBLD6ILN++ailR7GO
	 gqs01UgmNZbHHsO27TfuNkjXBIBe3Kxe3271bPngkyIfzi3L8dMXJ0vBM3zmeajmzI
	 WIxCa+/DbI4jbea3jBKoJjNe63JZL4Nb4IdwjvftLDyfHZEJrjDX3D6Lp9Qx3D6VsW
	 pO8Ubf3jRP1kPxRtt4WvN2zHAAQq6O4fsdGVqqAXfDzXRcazS9VNTt/kczddBydfNM
	 34ks9KgpidzQg==
Message-ID: <sashiko-outbox-267036@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/9] dmaengine: bestcomm: Defer publishing bcom_eng
 until initialisation completes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261213165545.3432049-7-lee@kernel.org>
References: <20261213165545.3432049-1-lee@kernel.org>
 <20261213165545.3432049-7-lee@kernel.org>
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
Date: Sun, 13 Dec 2026 17:07:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] dmaengine: bestcomm: bcom_ata_init() dereferences bcom_eng
  before alloc
--

commit 8356010e6af91a80ac608644061b5ffb87271621
Author: Lee Jones <lee@kernel.org>

dmaengine: bestcomm: Defer publishing bcom_eng until initialisation complet=
es

This commit initialises the BestComm engine through a local pointer and
publishes bcom_eng with smp_store_release() at the end of
bcom_engine_init(), pairing it with smp_load_acquire() in bcom_task_alloc().

> diff --git a/drivers/dma/bestcomm/bestcomm.c b/drivers/dma/bestcomm/bestc=
omm.c
> index 310792ccd748e..1573679e75df3 100644
> --- a/drivers/dma/bestcomm/bestcomm.c
> +++ b/drivers/dma/bestcomm/bestcomm.c

[ ... ]

> @@ -280,55 +287,59 @@ static int bcom_engine_init(void)

[ ... ]

>  	/* Disable COMM Bus Prefetch on the original 5200; it's broken */
>  	if ((mfspr(SPRN_SVR) & MPC5200_SVR_MASK) =3D=3D MPC5200_SVR)
> -		bcom_disable_prefetch();
> +		out_be16(&eng->regs->PtdCntrl,
> +			 in_be16(&eng->regs->PtdCntrl) | 1);
> =20
>  	/* Init lock */
> -	spin_lock_init(&bcom_eng->lock);
> +	spin_lock_init(&eng->lock);
> +
> +	/* Ensure all engine fields are visible before publishing bcom_eng */
> +	smp_store_release(&bcom_eng, eng);
> =20
>  	return 0;
>  }

[Severity: High]
Can bcom_ata_init() dereference a NULL bcom_eng while bcom_engine_init() is
running?

bcom_ata_init() calls bcom_disable_prefetch() before bcom_task_alloc():

drivers/dma/bestcomm/ata.c:bcom_ata_init() {
	...
	/* Prefetch breaks ATA DMA.  Turn it off for ATA DMA */
	bcom_disable_prefetch();

	tsk =3D bcom_task_alloc(queue_len, sizeof(struct bcom_ata_bd), 0);
	if (!tsk)
		return NULL;
	...
}

bcom_disable_prefetch() accesses bcom_eng->regs->PtdCntrl without a NULL
check or smp_load_acquire(&bcom_eng).  Because bcom_eng now stays NULL until
the end of bcom_engine_init(), a concurrent mpc52xx_ata_probe() hits a NULL
pointer dereference, and calls right after publication lack acquire orderin=
g.

Moving bcom_disable_prefetch() after bcom_task_alloc() succeeds in
bcom_ata_init() ensures bcom_eng is acquire-loaded and non-NULL before
touching PtdCntrl.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213165545.3432=
049-1-lee@kernel.org?part=3D6
