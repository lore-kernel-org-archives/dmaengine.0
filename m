Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021079;
	b=PRLJdjV0Pk/7tac2vhdNkP1a4BGep3g+n/LI1eWC1KuoiMZge9Xf0IqI7iO6nQmAHXYD
	 UweW3PEEsYUXrABTWEf+xLPOWQl+Tax+X4HByQnQgEPV2yZO2GaPXiREnyshcrq17vFh+
	 EZTPgkPSlvtTdakIGgz+X+fS78HSL4f2rFR8HtydGrLs7uokbn47Lwndu1voO15jAxTYD
	 j0F4MujOA6SbNne/pQm6mGHvc409/lquEQ9IdZFe+lmDOHEIsWcnde+9vxPhgi91je0JQ
	 7URwrWcJgEt4sy9Y5TCG31Jcu+pH7UeGdlfSyt7fxL1CEGxZDH+lORA6Qdyi/dA2Kng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021079;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r82J4/m5tf0BUo3vVQak7jzIpJjzgOomw45Y3CRoiOo=;
	b=tBxrc423jd6qfjxR29XE1G4VO/AA46rg2ks5hK4GGR9/jXb6sEizJx2atIel+HAwV1A8
	 /sNbpXEeZTSzYiruPmT34C9hVfzgLk/H3eLeLxDRF7QCaNy9FS+Xx84/sDkx9McfgAmSL
	 FFeNhaBKSAW8eE0mcoMuOBf/wS36Z/F577mLih7TnqzqcJXcNKrih4oLzz777spF9ia+D
	 mjSzgAW54iZxFrh6nk6dWXA6PF3tJ6ZSlTjOh6RHSstrOdsvdT4GcdJNrnoPxSQhp7JYc
	 KRIuPgrI7jisHcJfJPIttrtZDwHmnXbJFZXdXHuoitQND7FagEvAKhjV/+cjK2BFp8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=afqSOVlg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF286606A31A;
	Fri, 11 Dec 2026 20:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=afqSOVlg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 400F41F01562;
	Fri, 11 Dec 2026 20:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021078;
	bh=r82J4/m5tf0BUo3vVQak7jzIpJjzgOomw45Y3CRoiOo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=afqSOVlgak7xnVH8Od/Z+5w68XJdAJ6ijuWyt7v1gcq8mAZ0+ams5avdUAvm9Pz2b
	 3UFA5wXpItr3c+7By6YFnXmTruEzuvzF2JjXobs3OtUVLZtEGI+k1UL2G+MkPdGPeM
	 sSZpL6ebIWAaogGYmtmu/djEpyyg3HbUKuA7OpFXLcNfRbMeHTnDBc4bvm+DP5a/KC
	 19SDPWpuLxoMi+44ZAYcyvpvQKAjdczKn0w3YQs8tNLwPIRamoRsvorfanxhRkudBq
	 GP2XBejk5SOJkUd5mRa8jJPmB49j0bMFSdbwnMfre9hwjFGYowMGll1SGOWz0VMNz0
	 m+ylXnmCDYwIw==
Message-ID: <sashiko-outbox-264528@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 10/20] dmaengine: ti: k3-udma: refactor resource
 setup functions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sai Sree Kartheek Adivi" <s-adivi@ti.com>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261212-dma-upstream-v13-v14-10-016c68ce1fba@ti.com>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
 <20261212-dma-upstream-v13-v14-10-016c68ce1fba@ti.com>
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
Date: Fri, 11 Dec 2026 20:31:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dmaengine: ti: k3-udma: udma_setup_resources() needlessly made
  non-static
- [Low] dmaengine: ti: k3-udma: unused of.h and ti_sci_inta_msi.h
  includes
--

commit 49844e1a2a7e28deb5f83ff5e6058512b6ffbb30
Author: Sai Sree Kartheek Adivi <s-adivi@ti.com>

dmaengine: ti: k3-udma: refactor resource setup functions

This commit moves the shared resource setup logic for UDMA, BCDMA, and PKTD=
MA
into k3-udma-common.c and adds function pointers to struct udma_dev for the
variant-specific resource setup callbacks.

> diff --git a/drivers/dma/ti/k3-udma-common.c b/drivers/dma/ti/k3-udma-com=
mon.c
> index 3cf6457895f1b..5ef111b7b2cdf 100644
> --- a/drivers/dma/ti/k3-udma-common.c
> +++ b/drivers/dma/ti/k3-udma-common.c
> @@ -9,7 +9,9 @@
>  #include <linux/dmaengine.h>
>  #include <linux/dma-mapping.h>
>  #include <linux/dmapool.h>
> +#include <linux/of.h>
>  #include <linux/platform_device.h>
> +#include <linux/soc/ti/ti_sci_inta_msi.h>
>  #include <linux/soc/ti/k3-ringacc.h>
>  #include <linux/slab.h>

[Severity: Low]
Are the linux/of.h and linux/soc/ti/ti_sci_inta_msi.h includes needed in
k3-udma-common.c?  All of_* and ti_sci_inta_msi_domain_alloc_irqs() calls
remain in k3-udma.c, so neither header is used here.

Later in the series, commit "dmaengine: ti: k3-udma: move inclusion of
k3-udma-private.c to k3-udma-common.c" includes k3-udma-private.c, which
already includes linux/of.h directly and only relies on linux/msi.h for
msi_get_virq().  Both headers can be dropped here, with linux/msi.h included
directly in k3-udma-private.c when that move happens.

[ ... ]

> diff --git a/drivers/dma/ti/k3-udma.c b/drivers/dma/ti/k3-udma.c
> index 9805650df3d09..c5de54d2a24a6 100644
> --- a/drivers/dma/ti/k3-udma.c
> +++ b/drivers/dma/ti/k3-udma.c
> @@ -2083,7 +2083,7 @@ static const char * const range_names[] =3D {
>  	[RM_RANGE_TFLOW] =3D "ti,sci-rm-range-tflow",
>  };
> =20
> -static int udma_setup_resources(struct udma_dev *ud)
> +int udma_setup_resources(struct udma_dev *ud)
>  {
>  	int ret, i, j;
>  	struct device *dev =3D ud->dev;

[Severity: Low]
Does udma_setup_resources() need to be non-static?  Its only reference is
the ud->udma_setup_resources assignment in udma_probe() in this file, while
k3_udma_setup_resources() calls it through that function pointer.

Keeping it static (matching bcdma_setup_sci_resources() and
pktdma_setup_sci_resources()) and dropping its declaration from k3-udma.h
avoids exposing a file-local helper in the global symbol namespace.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-dma-upstre=
am-v13-v14-0-016c68ce1fba@ti.com?part=3D10
