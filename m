Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557846;
	b=CYr6LGLPTu05fNQfQdrVUrLijVormFcbw1hGUp7H0hmOvYye+ehNGhZCK5I5210elBGV
	 JYZPbDoa4RbCpMkKR6bWxEIzqxys8pgNm9SxgsYtj41o9MyawUDL6LLUhQmbyEjngSXSo
	 I0CU0akchA+hNSnQWKc6SQnKWCyb2BYY2j/lntDly8l5WR3RsOqumhh4jME1uRelxD6rx
	 FTqF9wlBsTHi7sBJP5aYqJy2TwOd8i6VBAGKr7FcBVPKVfwODTarP482HudeK3rxhN5ql
	 IK+PZ+NG+U5dn/VvHY86aJ6mn00wpok1P8an8zo9E9cnk2T8BpzFSm8TvijYqb1Tc0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557846;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JaKdazuEsDNdNzugJaLJSJavyXsRcu1llsirPUFYQ5M=;
	b=LSQDsWYjhzFh2dTl4JToq/S7hApaT7H4d7CeECCyW7JlnfrPiOvRE3SgbJRB18OfQsq9
	 JvR/gllAapUYXbeC6EPCL5liGRnVcrBmj7xlyGkT5OXqbnM4l4L7RqRKE2BvzPoCKI9FG
	 AYLNhKtIMq6mJd5l/mIZeUMQACSoUHDU6K2q+2ypeqrQY6qlIs6WYp6u2+njm+Eory53+
	 r1rSjOI6vFMk0XyQPV97c5CXT0/Ry3zEtgxJGSzOUGQuM9y5OUQy6Ny7Srd8e0CqDgfHJ
	 RFRlldHOqL1Bu6I2r6Y0qkYPAhrol4nDW7LTvSsLOmuTw04WMgUXVFp2pAcvZCPhP4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aO5T64Df;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73687606A31F
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aO5T64Df
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D90441F000D9;
	Tue, 29 Dec 2026 15:24:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798557846;
	bh=JaKdazuEsDNdNzugJaLJSJavyXsRcu1llsirPUFYQ5M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aO5T64DfhLdqCfM+FZLXN1+FoUEUYrFHjz3/PnKdiFBSMFrqtNdBxmn7fK3xAimXU
	 LcMpA/Z1GXPWCi4JFw6wdaHRLJUC1RwJOl6ChNPoKhZcMYrnoQxHTs3HJD7dqVVZMM
	 btn8RZPE/+1qae6jwsXDQhqQjBEoOFq1ozq9gSw2ldK77S4idzOQZshV4pArRe+xdK
	 pDlFNsBfp9MFPCuvYd56y3O9DiaVdrHXROX7pGlIh8Gslbx3FzE9cFLV+YOr7k1k5W
	 0T3KyqhHRNrobpLViyoeOeiPBmX6c/ew70nO1j6jq0Dt+MaQnwpcOHhV61ouogyRFX
	 lebfkT+HvlkGA==
Message-ID: <sashiko-outbox-291722@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 28/29] dmaengine: altera-msgdma: use channel BH
 helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Allen Pais" <allen.lkml@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <77a95563d3d85d8fa8e23f9a182185a74eb5c6b6.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
 <77a95563d3d85d8fa8e23f9a182185a74eb5c6b6.1798555165.git.allen.lkml@gmail.com>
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
Date: Tue, 29 Dec 2026 15:24:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: altera-msgdma: open-coded container_of in
  msgdma_tasklet()
--

commit b036c1dab6c7fe422daf66fe991967655c77d448
Author: Allen Pais <allen.lkml@gmail.com>

dmaengine: altera-msgdma: use channel BH helpers

This commit replaces the device tasklet in the Altera mSGDMA driver with
the dmaengine per-channel BH helpers.

> diff --git a/drivers/dma/altera-msgdma.c b/drivers/dma/altera-msgdma.c
> index 412f4bce1d4aa..c3194291942bc 100644
> --- a/drivers/dma/altera-msgdma.c
> +++ b/drivers/dma/altera-msgdma.c

[ ... ]

> @@ -684,11 +683,12 @@ static int msgdma_alloc_chan_resources(struct dma_c=
han *dchan)
> =20
>  /**
>   * msgdma_tasklet - Schedule completion tasklet
> - * @t: Pointer to the Altera sSGDMA channel structure
> + * @chan: Pointer to the Altera sSGDMA channel structure
>   */
> -static void msgdma_tasklet(struct tasklet_struct *t)
> +static void msgdma_tasklet(struct dma_chan *chan)
>  {
> -	struct msgdma_device *mdev =3D from_tasklet(mdev, t, irq_tasklet);
> +	struct msgdma_device *mdev =3D container_of(chan, struct msgdma_device,
> +						  dmachan);

[Severity: Low]
Could this reuse the existing to_mdev(chan) helper instead of
open-coding container_of()?  The rest of drivers/dma/altera-msgdma.c
already uses to_mdev() for this conversion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798555165.gi=
t.allen.lkml@gmail.com?part=3D28
