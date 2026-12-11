Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009750;
	b=gwXEJzb/UXRRARuQBcL6B+eTfm9x3K1bTq4qX4EQ9AtgJ5FdTHLWqJ2UOvRS2V5T8FnH
	 oj+pH2MiSeQiGaDAwbQOEcSHJ5g94oDoWZY1ZxvL+yPlwHKakaDHKD8Xwfe+g8gb8daHD
	 mvyI8hjOOx0R/KlCA4RpF2yTgG1SjJcYbQvzNmmamY+dNjpUuG9DmLtY6SC6/+2LVU2Xy
	 HWtnWjLMwX7TexHZfWAPUwvr9pOYoKFTrHEo+XImRSk9KaAZNj+nRbvAan9sBV8quqdbk
	 F1HFmwtq7dRsdRjLoPygGzDKtJcyianKq/xbRK+XluuhgatPrwEVZhbSF9BGrEjRtGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009750;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sxGn4lmp1aTFrYicrwA6fIyF8Ct6KA0NcpO/mo66G5s=;
	b=iK3sfrEW1TlMmO0fl2HZxLt1EUhUzmNGWQuW56fc3EIGXpOhhflqeJO9fBMGOEZps5G9
	 GvpRfVIangmkwjtmvLU5t1zUue9bNOxM2Bas21xFeJSh1IeEExnzgv4MZQAn0OvarYbe5
	 lb7r7atljnhRc4tsqpnX4FpY6PedgZrZjiRb/bb450XNlxqQuhlFVm15RT4ANsAR5t+W1
	 nsGmiT0ME6O7R57vsfnL47OLC+iREz6j86+ZN8p/MSh3d5PEyy1YarP7RDYKmjgw97bdZ
	 Iae065kTR68f0mBdi8hpayk85k6ZtjqAM6+FbFTw7Mbi/aw9HNH5k1bvWjA80Iq/XOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WKBBy9+E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59681606A31D;
	Fri, 11 Dec 2026 17:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WKBBy9+E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B68471F01562;
	Fri, 11 Dec 2026 17:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009750;
	bh=sxGn4lmp1aTFrYicrwA6fIyF8Ct6KA0NcpO/mo66G5s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WKBBy9+EMb2kfC8GurcGczJq16y7tJM89Gw63U2FNNFbs6ejKIjT8D7M0xz9fnc5e
	 IgQ6rn0ZEwa/SggFWFAlbsH0FK+DALZdAqEEnS25rPF8meddYOV8hrntsUQo9NjN57
	 zg46xFVYlFwAAoaWF5ZvTMGUfrfIe2+2z4gPe1xVHXSH0zjo9NBsT2vaw3zBFgx6I5
	 b2IsRElpVd5qf8emB0KCuOYU0Ni4vEdzhkg7peaSGiLizZt4IoZSeuY3FmSNGsMFT2
	 QyPVuS9kLqQiN7w8rvNj0fpj8r3WqoDTc7/jTuRaZPPRtaUmOECETZW4eC4mctC/5N
	 zaKZGH4yBXzrQ==
Message-ID: <sashiko-outbox-264106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dmaengine: edma: update email address
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Dureghello" <angelo@kernel-space.org>
Cc: imx@lists.linux.dev, dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211-master-v1-1-b489f1181e50@kernel-space.org>
References: <20261211-master-v1-1-b489f1181e50@kernel-space.org>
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
Date: Fri, 11 Dec 2026 17:22:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: edma: original copyright years erased and replaced
  with 2026
--

commit c95857822a20b52636e82a938703c03574cd9470
Author: Angelo Dureghello <angelo@kernel-space.org>

dmaengine: edma: update email address

This commit updates the company name, email address, and copyright year in
the file headers of the Freescale/ColdFire eDMA drivers.

> diff --git a/drivers/dma/fsl-edma-common.c b/drivers/dma/fsl-edma-common.c
> index 513b0f4e5be21..afc330e1561f0 100644
> --- a/drivers/dma/fsl-edma-common.c
> +++ b/drivers/dma/fsl-edma-common.c
> @@ -1,7 +1,7 @@
>  // SPDX-License-Identifier: GPL-2.0+
>  //
>  // Copyright (c) 2013-2014 Freescale Semiconductor, Inc
> -// Copyright (c) 2017 Sysam, Angelo Dureghello  <angelo@sysam.it>
> +// Copyright (c) 2026 kernelspace, Angelo Dureghello <angelo@kernel-spac=
e.org>
> =20
>  #include <linux/bitfield.h>
>  #include <linux/cleanup.h>
> diff --git a/drivers/dma/fsl-edma-common.h b/drivers/dma/fsl-edma-common.h
> index cbb077e98f55c..cad677e76fa53 100644
> --- a/drivers/dma/fsl-edma-common.h
> +++ b/drivers/dma/fsl-edma-common.h
> @@ -1,7 +1,7 @@
>  /* SPDX-License-Identifier: GPL-2.0+ */
>  /*
>   * Copyright 2013-2014 Freescale Semiconductor, Inc.
> - * Copyright 2018 Angelo Dureghello <angelo@sysam.it>
> + * Copyright 2026 Angelo Dureghello <angelo@kernel-space.org>
>   */
>  #ifndef _FSL_EDMA_COMMON_H_
>  #define _FSL_EDMA_COMMON_H_
> diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
> index 77a73cf679e1f..4aca008c4a6bb 100644
> --- a/drivers/dma/mcf-edma-main.c
> +++ b/drivers/dma/mcf-edma-main.c
> @@ -1,7 +1,7 @@
>  // SPDX-License-Identifier: GPL-2.0+
>  //
>  // Copyright (c) 2013-2014 Freescale Semiconductor, Inc
> -// Copyright (c) 2017 Sysam, Angelo Dureghello  <angelo@sysam.it>
> +// Copyright (c) 2026 kernelspace, Angelo Dureghello  <angelo@kernel-spa=
ce.org>
> =20
>  #include <linux/module.h>
>  #include <linux/interrupt.h>

[Severity: Low]
Should these headers keep the original 2017 and 2018 copyright years instead
of replacing them with 2026?

Overwriting 2017 and 2018 drops the original publication years and implies
copyright began in 2026, even though this patch makes no copyrightable code
changes.

Contributor email changes are normally tracked in .mailmap; if these header
lines are updated in place, the original 2017 and 2018 years should be
preserved.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-master-v1-=
1-b489f1181e50@kernel-space.org?part=3D1
