Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284277;
	b=PCeRTddMm6YcOPx6zjT6dO7eE2Pjeflw6daLAU9asDBQaM2bNmkhdRZZrngI/YiOjxyQ
	 ovUKBYKzSi0/NbiClC9GrwDEn4o5sOqm+CU5sWMa5pIPDfVXZQC7sUTiX6iCzEce7SvDh
	 isIhauShNoKzog0kVVVZsv99xtZ8KclgcwM/7F3/Ih2vL5BnFTB3f8ggmscupYcsSRE9W
	 1YIkUazl2sWhHR5xixxg+fQJ7ePk9K3ClMvHeLVC8nOjCs94PtSkFJiqgp2H1dZvvVT9k
	 cdUDCAZMTVXVoNRZB2bCLqGFBXy6RxMghaq7j0QcodG6+OWrcivoTJexhOQxPcLiyPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284277;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sa7QDOSscUEzICHquolFiuSpfLklkeBH+pHKW9iPy68=;
	b=cy2lrMyiIwiOCOiSzAuyA1q1obOx+KanDYMJXIqKaZVaygO9ye5csmWJrL8jGuf62fDp
	 +skabjhgq5ClrMTJZsbFmLsp+0LeetTvXS3tne7H741DA+X9PO0ugT9XceiKqReeIMwx/
	 7A+6ZNRnSiyDs/rWCEGuv5LGOzeGckCrS85/2YdZpyA/x3/jm227c0UV7vmfOEJiE7yhL
	 N8M3w9ceboGQndr8qO8GFr4oWcRNXgBbXUS3EbzcqoApWpKQtrIfIPI/oxigbd1KVV1G+
	 XMwYngk4rVWEA86avcjDCPKVkvQYZb7W09+SaV0wF7Lo4Mjzb+fEp8uvTuh5vp9sgEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZeBeTPd6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 885A3606A322;
	Thu,  3 Dec 2026 07:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZeBeTPd6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C1B51F0089F;
	Thu,  3 Dec 2026 07:51:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796284277;
	bh=sa7QDOSscUEzICHquolFiuSpfLklkeBH+pHKW9iPy68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZeBeTPd6RUP+XjnneBJTZPRy/2l4zb5w13mwX9SrqY/5Fz4gyVqSAAz2zVnY1CLl8
	 iKaPadyGl2C6bWSCKJP5gbfcTaFKZrxQDW8VjyKE1X6h5ljqPI/qG4QMaqSxzJzEkF
	 W+tQbuH5XiYt8pQFgDQ/bk6sTSQ6P/EFE20XN9OmItVZ4QPbl4JaCAILiQLOsQikCA
	 TLDRhvzJUZoV1Iel445XjUw/QnzXHaxcgZb+iksDZK5mXczsUWjur/BTuJM01KS/Mc
	 /2IMXPp/mjoyD+eky/wXkgKJTCSa6oWl5nIuUdbxRr+Lmaumvzq/Cks7MhZKpojLBD
	 aySVrVWUHbEyw==
Message-ID: <sashiko-outbox-247327@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/3] dmaengine: zynqmp_dma: Add per-channel reset
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Golla Nagendra" <nagendra.golla@amd.com>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261203-v7_reser_series_adma-v7-3-ed9378a63f70@amd.com>
References: <20261203-v7_reser_series_adma-v7-0-ed9378a63f70@amd.com>
 <20261203-v7_reser_series_adma-v7-3-ed9378a63f70@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 07:51:16 +0000
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: zynqmp_dma: nested dev_err_probe() overwrites defer
  reason
--

commit 1a4217dafbfe97561a54a4f3ec9e30adeeeb57a1
Author: Golla Nagendra <nagendra.golla@amd.com>

dmaengine: zynqmp_dma: Add per-channel reset support

This commit triggers an optional per-channel reset pulse via
device_reset_optional() during zynqmp_dma_chan_probe().

> diff --git a/drivers/dma/xilinx/zynqmp_dma.c b/drivers/dma/xilinx/zynqmp_=
dma.c
> index 3b7dfa53f9725..07c3d3d545363 100644
> --- a/drivers/dma/xilinx/zynqmp_dma.c
> +++ b/drivers/dma/xilinx/zynqmp_dma.c

[ ... ]

> @@ -930,6 +931,11 @@ static int zynqmp_dma_chan_probe(struct zynqmp_dma_d=
evice *zdev,
>  	if (IS_ERR(chan->regs))
>  		return PTR_ERR(chan->regs);
> =20
> +	err =3D device_reset_optional(&pdev->dev);
> +	if (err)
> +		return dev_err_probe(&pdev->dev, err,
> +					     "failed to reset channel\n");

[Severity: Low]
Does this dev_err_probe() call get overwritten by zynqmp_dma_probe()?

zynqmp_dma_probe() unconditionally calls dev_err_probe(&pdev->dev, ret,
"Probing channel failed\n") when zynqmp_dma_chan_probe() fails.

On -EPROBE_DEFER, that second call replaces the deferred probe reason, so
"failed to reset channel" is discarded.  On other non-ENOMEM errors, both
calls emit a dev_err() message for the same failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-v7_reser_s=
eries_adma-v7-0-ed9378a63f70@amd.com?part=3D3
