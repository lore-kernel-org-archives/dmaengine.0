Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557988;
	b=AhAADnZrTdND6Yq3R3NWA2WJCc75rsQu6u4PG/EaTIgZmZAveB9paHO2fDlLHOUleiLS
	 wrH5hg4+Bbu9Tlk9HRCfWt2AxKHFmlslwcjgfay0rH+6jNNhWD/gHxqCzASrRhJC4Y/9u
	 yGUwn7OS7XnEHlSdizg5WGv3jVH5gvVEy3w60ah5Pf57Is6C+cIslCn/N3iCBnin+Q8JH
	 QG0lnh0iqVws87Vmz4aw2V58tpQ56qX/flt20rp3x4xgNQi+KR9puyFza/mSfBR8i5Ki+
	 YIE7i1R28Wnyh8K3buPtI3qDvGvqoygyjf1ZQJVPaq0P88LpTb3BhuKS76sjxS/wm6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557988;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YjknJW4w23ZNkpmavXlBEk+56YV8D8vVM5tiHBAr7jI=;
	b=iwbeuKosGiIE3UZ/Cxp3LhXa0jQPA79kyWLvwFBqP6NevC97DGrQAfFMmMZBp0ix60rM
	 sUdAy0UCBBPQbo/ATrBZj0ZEsh6xyni807JA0uWguOxcqZiWqtkQH0CCUmRmR37lfUy3n
	 4cOjIgfp9OCbRBgD7xSiR/j8jweBkulTIXZ02lN42RjpO1DfledOdN99yZMdMlsTvs3L4
	 Uh6Pg7v9bv6uLydWcYND075nG1rBKV3gUnkOcio4qLPeajO0jzcHy73AxL2h/c5YU5XyW
	 RwzjTDGKe48MdFfIeEEXqjCSUwxjKMXgffECYKcWLYK3tH2bhRBeBPZD7f/TWE5uUMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c/xqEOHm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D01606A335
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/xqEOHm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDAF51F000DB;
	Tue, 29 Dec 2026 15:26:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798557988;
	bh=YjknJW4w23ZNkpmavXlBEk+56YV8D8vVM5tiHBAr7jI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c/xqEOHm5c3da2GK8jlEuB8CBN+G2gCAeSz5jcybdJ5tfN5PbDKSSFHNGaKmJiihx
	 5fKFd7MVxv4WYJ7GCPWYzcxHQpW1p3HWiE7Zjb1dFy8YSBM8YaEYHfFbXwJRIXuXXc
	 JSlVV1/en3CnfSXm+mBkflQpavbrqfVTPAR0SpP+UJGrwkf/WSB/Ol2LsUJdssGFOd
	 1PFtlFS6ShybDaZ0BesyvL1rz/0fVpDLWeMgqEMYbQFXUa5qyHaRY27XTgT3fSsQgr
	 +OV9OFfXV/TpX+pmMieivJF+hboBMI3viGlPjKVGWtLf2IssxEHv8g+jt4btzEVj5o
	 s3hZojDFWLH7g==
Message-ID: <sashiko-outbox-291731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 19/29] dmaengine: xgene-dma: wire descriptor cleanup
 to dmaengine BH
Reply-To: sashiko-reviews@lists.linux.dev
To: "Allen Pais" <allen.lkml@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <d07093483ff55a7166c9820c238342bfd3f473aa.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
 <d07093483ff55a7166c9820c238342bfd3f473aa.1798555165.git.allen.lkml@gmail.com>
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
Date: Tue, 29 Dec 2026 15:26:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: xgene-dma: open-coded container_of() in
  xgene_dma_tasklet_cb()
--

commit c3e2d4317057f666f3f5451922eb643a73acd4ac
Author: Allen Pais <allen.lkml@gmail.com>

dmaengine: xgene-dma: wire descriptor cleanup to dmaengine BH

This commit replaces the per-channel tasklet in the X-Gene DMA driver
with the shared dmaengine bottom-half helper for descriptor cleanup.

> diff --git a/drivers/dma/xgene-dma.c b/drivers/dma/xgene-dma.c
> index 8d1c58ca0d48f..36224e5893738 100644
> --- a/drivers/dma/xgene-dma.c
> +++ b/drivers/dma/xgene-dma.c

[ ... ]

> @@ -975,9 +973,10 @@ static enum dma_status xgene_dma_tx_status(struct dm=
a_chan *dchan,
>  	return dma_cookie_status(dchan, cookie, txstate);
>  }
> =20
> -static void xgene_dma_tasklet_cb(struct tasklet_struct *t)
> +static void xgene_dma_tasklet_cb(struct dma_chan *c)
>  {
> -	struct xgene_dma_chan *chan =3D from_tasklet(chan, t, tasklet);
> +	struct xgene_dma_chan *chan =3D container_of(c, struct xgene_dma_chan,
> +						   dma_chan);

[Severity: Low]
Could this use the existing to_dma_chan(c) macro instead of open-coding
container_of()?  All other struct dma_chan callbacks in
drivers/dma/xgene-dma.c use to_dma_chan() for this conversion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798555165.gi=
t.allen.lkml@gmail.com?part=3D19
