Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557679;
	b=5AlpPh6EqsEe/Q6l1n0gABu4Ls2jxdMUFKlAinOF38ZqVqTdNmmkbnPoqpYYFSumoYP9
	 XaWQnei97c9ac4N+j1iYwI/JpeW6OPVBvTU/QSxeQAz8cn/5KGa9i9lvwMp6qdkOIfUnX
	 NisgoPSzGDYJWvG3TV0HulbDgE9dt5bOCnFzcBVrs+VgXn+DF4/P2pLMLU6F/7kJQCMEv
	 +gUMVN5FnmuYUjwTOY7Tt1ZG3TIhZe6CtipWDckapt1jtZHz2zPuMVALmCDg4cAksH9fQ
	 TfX+Zx89NL5Z19HxoIYnOmJ1H0e5S56gx7yqCdm42lVUNJHwKB5NioZNGqrfTZCMfAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557679;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/AjLOup7jlvIYYPQ+uFsQ2jQBnSwRF+ubqEMjPdvMBk=;
	b=RSqNJjwSOiH+sSIRbrOFkvPUHdKhxjfCm/m7daXmXEuGtuub2yi3LyYMPJoDok2U1G7N
	 X3+1csZ9uuuYN9V3lajMtYYW4xaMljC0n7Fnp3SxH8oiry80//vthGO/A2cAIPB9fyEL5
	 uaDXgBtcOGZTLdSgujjdzNbt3RzqMiJXBtKfhWKW2qQpqB+2nFRZCkB21Bc7q+xhMsuBX
	 doR8KpdIGBrJYAQ1DS78xd5l64juVeut1FRRcbsskS8RrRVVpF3vaupGxQ08EZ+ePx82N
	 8INhOevdJKIYQJF2D1G/b9xREkntpXcnfCNtjCTW5EJcs6EfYNgG7zLXBqLcqI6dtVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKhk7IRK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA94606A31F
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKhk7IRK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C844D1F000D9;
	Tue, 29 Dec 2026 15:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798557679;
	bh=/AjLOup7jlvIYYPQ+uFsQ2jQBnSwRF+ubqEMjPdvMBk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EKhk7IRKkmibQOCCxBH8LFiPu7l9VUlj5nrZLiYLe+0qTEQlxTvdeV0AUjw2IJ/yF
	 +4C36U7CFdiX/Da4eSXXOYYRSaGdwXU82U0DTELMRskvg0Ya6I8A2B3S3WFVL5LD6n
	 tPL0utOkCdOpIzRbKGu8ujjGsddPnA9lfqE+UVSPar8pDEX/KT5w0urmgJN98wPkNG
	 FxgEdJkn8bQAfdLDRo0q5SJq+F1aUg0Az1PnfdAhUOlhGjwXhif11faicE9DB1CHch
	 c2XW4j8TaQwSLAydFmv2LfoNPArtbRReFOAgO4JeEj+Shwu9Ak8AIWeu4afIw/kqjW
	 clEZwqr1+iFWg==
Message-ID: <sashiko-outbox-291714@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 16/29] dmaengine: pch_dma: convert tasklet to
 dmaengine BH
Reply-To: sashiko-reviews@lists.linux.dev
To: "Allen Pais" <allen.lkml@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <77c36b70e93a6fcda476df770fc6703c7312fee8.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
 <77c36b70e93a6fcda476df770fc6703c7312fee8.1798555165.git.allen.lkml@gmail.com>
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
Date: Tue, 29 Dec 2026 15:21:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: pch_dma: open-coded container_of() in pdc_tasklet()
--

commit 49edd76d4e340afedabb1529c264264e0f1897f6
Author: Allen Pais <allen.lkml@gmail.com>

dmaengine: pch_dma: convert tasklet to dmaengine BH

This commit replaces the per-channel tasklet in pch_dma with the shared
dmaengine BH helper and moves interrupt status acknowledgement ahead of
scheduling the channel BHs.

> diff --git a/drivers/dma/pch_dma.c b/drivers/dma/pch_dma.c
> index 88baf7ffec375..16e0276fdc93e 100644
> --- a/drivers/dma/pch_dma.c
> +++ b/drivers/dma/pch_dma.c

[ ... ]

> @@ -660,9 +659,10 @@ static int pd_device_terminate_all(struct dma_chan *=
chan)
>  	return 0;
>  }
> =20
> -static void pdc_tasklet(struct tasklet_struct *t)
> +static void pdc_tasklet(struct dma_chan *c)
>  {
> -	struct pch_dma_chan *pd_chan =3D from_tasklet(pd_chan, t, tasklet);
> +	struct pch_dma_chan *pd_chan =3D container_of(c, struct pch_dma_chan,
> +						    chan);

[Severity: Low]
Could this use the existing to_pd_chan(c) helper instead of open-coding
container_of()?  The rest of the driver already uses to_pd_chan() for
converting struct dma_chan to struct pch_dma_chan.

Similarly, pch_dma_remove() converts chan with to_pd_chan() only to pass
&pd_chan->chan to dmaengine_kill_bh(), where chan can be passed directly
and pd_chan dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798555165.gi=
t.allen.lkml@gmail.com?part=3D16
