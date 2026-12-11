Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021378;
	b=zQZgfHMO9k9YoDfOUxqaS3jHn53cZ6KNLPINCPDW+nvje2Ux9M2YE28rt/ewbGA+3YJS
	 a/l/tNWBO3x783ZRI518zqfzjmSwIfSnT0ThRqNCMqEnlQK5Ji+0wYj2P+6mqWQLKrQg5
	 2ONGA+t1/GWdywiDtHVK+R5JfSnHMqjxUby8ErMdHrYx/6Oz7MR1y9OV8aFo0aw20A8eG
	 OFCPgD3dzDuq1nlnGTjgBVmlsLpWdOhDX6s4I+9QyG+7Y1KmT23+eYC+n/jFLu+Wa91xq
	 0y1bNkU3nZq1IC6kdQ8F/b0hZ5LdcO9yd9mgGYVluyGiKWBgjungx5g0FihrnAeqT8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021378;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8oiIaE8mKaN9tg4Y/YwQXnLZX8eYKHzSggnnLDgATIA=;
	b=FEsEvpKn01CjS4+HLr0+8X/c8E5kxR8V+MGsmzW5w2cV4mxNnoJjo2/lmzuQwzK+ugkl
	 /caaDBOP+qKgH7dKX10qHMOTC6UYHo/Z9T6Tu+YzkKzrO360CtPaZ8G+wFulePEvPHss4
	 dZXRvmTq0mV3Kzs3lQ3CmUG5JY7VlLonSZonNwPBy237sOoIjoMEMpiPpi4GO7AWU7XrY
	 qgcmCBV94mYAIdDsTwsHQP0CfTqSnJHpozbxN5KROP72kqqlzn/wPrkcEj68o0ouuCJKv
	 byMeQRXPS+uPpagKkYOKSHQxPNef1+wE1tt1htKdRG0bVDKhxmx9Pp0IW3Lya1BIz+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUS70Jrv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8295B606A31A;
	Fri, 11 Dec 2026 20:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUS70Jrv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA4831F01562;
	Fri, 11 Dec 2026 20:36:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021378;
	bh=8oiIaE8mKaN9tg4Y/YwQXnLZX8eYKHzSggnnLDgATIA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BUS70Jrv8MRJcRTdp5oKf0Gms1ehQSERUkWiK9Va3w7GFYGFZiTmt7dJqMSy3vO3T
	 Y2usrN5JFnZmskB1oskGM48NjfMXQLHx8hy9fR18r+i/zbnpwCfak8HVGkZOpk+OEe
	 zkN53RfhEtQZD/6RQi77C+SsmTuIq7ErBN2wlX3rjaQ7RT/yRZuyY7ntPa/XmKAW8c
	 E/bF1ctKHsyYk3XnXH0h+iuN7ksWxXCsD3o7NeoRfR+54Tbv+wUjGBk7/2KqnHrLWC
	 vAIIsrBdfoPyPDFdvygPGu18sjEDKO2h42G0c5ZEwN/3i/C5A8K3C2FmdgfzkbElEE
	 WETrrh/0hXnXw==
Message-ID: <sashiko-outbox-264557@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 11/20] dmaengine: ti: k3-udma: move inclusion of
 k3-udma-private.c to k3-udma-common.c
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sai Sree Kartheek Adivi" <s-adivi@ti.com>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261212-dma-upstream-v13-v14-11-016c68ce1fba@ti.com>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
 <20261212-dma-upstream-v13-v14-11-016c68ce1fba@ti.com>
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
Date: Fri, 11 Dec 2026 20:36:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dmaengine: ti: k3-udma: unlocked of_xudma_dev_get() races
  with module unload
- [Low] dmaengine: ti: k3-udma-common: redundant exports for internal
  helpers
--

commit 9851f2222e3f952a9443d0ac0669c37e703b19bf
Author: Sai Sree Kartheek Adivi <s-adivi@ti.com>

dmaengine: ti: k3-udma: move inclusion of k3-udma-private.c to k3-udma-comm=
on.c

This commit moves the #include of k3-udma-private.c from k3-udma.c to
k3-udma-common.c so the private interface can be shared across UDMA driver
variants.

> diff --git a/drivers/dma/ti/k3-udma-common.c b/drivers/dma/ti/k3-udma-com=
mon.c
> index 5ef111b7b2cdf..7db2680d8c2d1 100644
> --- a/drivers/dma/ti/k3-udma-common.c
> +++ b/drivers/dma/ti/k3-udma-common.c
> @@ -2539,3 +2539,6 @@ EXPORT_SYMBOL_GPL(k3_udma_setup_resources);
> =20
>  MODULE_DESCRIPTION("Texas Instruments K3 UDMA Common Library");
>  MODULE_LICENSE("GPL v2");
> +
> +/* Private interfaces to UDMA */
> +#include "k3-udma-private.c"

[Severity: Low]
Can the EXPORT_SYMBOL_GPL() exports for the six internal helpers now be
dropped?

With k3-udma-private.c in the same translation unit as k3-udma-common.c,
__udma_alloc_gp_rflow_range(), __udma_free_gp_rflow_range(),
__udma_get_rflow(), __udma_put_rflow(), __udma_reserve_tchan(), and
__udma_reserve_rchan() have no callers outside k3-udma-common.

Their declarations in k3-udma.h and EXPORT_SYMBOL_GPL() tags can be
removed, making them static if k3-udma-private.c stays included, or
k3-udma-private.o can be linked into k3-udma-common via the Makefile
instead of #include-ing a .c file after MODULE_LICENSE().

> diff --git a/drivers/dma/ti/k3-udma.c b/drivers/dma/ti/k3-udma.c
> index c5de54d2a24a6..8a8e2b5e0f473 100644
> --- a/drivers/dma/ti/k3-udma.c
> +++ b/drivers/dma/ti/k3-udma.c
> @@ -2850,5 +2850,3 @@ module_platform_driver(udma_driver);
>  MODULE_DESCRIPTION("Texas Instruments UDMA support");
>  MODULE_LICENSE("GPL v2");
> =20
> -/* Private interfaces to UDMA */
> -#include "k3-udma-private.c"

[Severity: Medium]
Does removing k3-udma-private.c from k3-udma.c introduce a use-after-free
when k3-udma is unloaded?

Moving the xudma_* exports to k3-udma-common.ko drops k3-udma-glue.ko's
module dependency on k3-udma.ko.  At this commit, of_xudma_dev_get() does
not pin the owning module, so rmmod k3-udma can free ud and unmap
ud->psil_pair while glue clients hold a reference.

Follow-up commit "dmaengine: ti: k3-udma: pin owning module while glue
clients hold a udma_dev" adds try_module_get(ud->ddev.owner), but without
holding device_lock(&pdev->dev).  When no glue channel is open, rmmod can
still free ud and struct module before try_module_get() runs:

CPU0                                CPU1
of_xudma_dev_get()
  ud =3D platform_get_drvdata(pdev)
                                    rmmod k3-udma
                                      try_stop_module() /* refcnt =3D=3D 0 =
*/
                                      platform_driver_unregister()
                                        ...
                                        device_unbind_cleanup()
                                          devres_release_all()
                                          /* frees ud */
                                      free_module(mod)
  try_module_get(ud->ddev.owner)  <-- use-after-free

The same unlocked read can also return a freed ud if udma_probe() fails
after platform_set_drvdata(pdev, ud).

Holding device_lock(&pdev->dev) across checking device_is_bound() and
try_module_get(ud->ddev.owner) closes the race; applying the pinning
change before or with this commit also avoids the bisect regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-dma-upstre=
am-v13-v14-0-016c68ce1fba@ti.com?part=3D11
