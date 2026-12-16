Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437366;
	b=a+4HgFStvjdsoQK7f1tCmAfcflS9T7ml2H+Qeee2TtozKT1INn9M/S2zTZb2By+MNxRP
	 T3PJZL5uZTy93jmYj9f1laibYDH9rGY0HQRZs6AA31zfQWGMewQwXwMG9hOxClrdDaMdc
	 PpPcidpet7iamGyFyyrQHjdbo+OxcplhYeW8i7oua77CWJV6FqSrweqKoj/+/5gyIsn4d
	 FHydrGqxBfiS1Zr4o+pKx+9JtwKepO/ylp1evNQ4pA9Qc4lbvGVZS7iMWonPlmnx/yW0s
	 vfKylElk+sfcCms/Yg+hdb9XIxCdQZpBCNfPW7eIcD7UO2leay4PARANkI8DWcDeW3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437366;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PQUJIDqBFVC9jVPEp0/NMRv/s0ul8FXR+X/qsgi9N4M=;
	b=TzKeL7Xhfy2f7YmjJR5tDls4j1yBN3jr5owhdq7aH4BtVpvznom7rPANy8HdUBteIL7T
	 8IG6QPWOM1BYhp3sp0OCvuyeebiQTTnfBsOC7cedr9Rc7gAoyJEY5Gp7rIK2h9f5sa40T
	 5LseEaJi4sLj4k32hwJFu+7WLOpaex9ZEXl9vFs+4Tr1JWCPv/rkq3vdDIvf2n6qgQF8i
	 NibVOyf44tXU8cP1iEbE023kfQAfiyj8bgGNbEIsIirnjo1ww2g7dJ0A3Kd85i6clRT+z
	 NLkZtC9wXhJ0J6CTB+is7rKGCVOCKZZJywh1ak9ZhkDaLfVFcDmNPaer6GA0ZpzsrfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7Js3ePy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27360606A320;
	Wed, 16 Dec 2026 16:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V7Js3ePy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C69A21F00936;
	Wed, 16 Dec 2026 16:09:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437366;
	bh=PQUJIDqBFVC9jVPEp0/NMRv/s0ul8FXR+X/qsgi9N4M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V7Js3ePyf+s1WxLCDt+IPDuL34zX1PGvmR3w60pkMn7EYgk5rPqz8w9j9xGKp01Xc
	 o08USMEr4MxZJ7kPpiUk7MVxkL1nUCF15zQlGqxQ2IgGYr0IPDstzwlm5r0JbK6Wyh
	 ySEbHyYwGD+iPM6SfknZvdBORehNSO/LW/6hiIdCxSYklNY0AUpEd/WdDGH0NDLmCV
	 Qu0ZeGiATA9ONqpmvpcAOlBkGY95ct4osc5g245w6ijGmfGzTubKDqh3H3Us/Lu5xt
	 jexFlFrTMw4RyiTKMHxrWZ8xYqvaYvpQbczG15gCH3C1zfH6pt4DZ2VqKAGkV37pCV
	 VxjNi1LtjDu0w==
Message-ID: <sashiko-outbox-273421@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] dmaengine: ppc4xx: fix build error by moving
 ../dmaengine.h include into adma.h
Reply-To: sashiko-reviews@lists.linux.dev
To: Frank.Li@oss.nxp.com, =?utf-8?b?b3BlbiBsaXN0OkRNQSBHRU5FUklDIE9GRkxP?=
 =?utf-8?b?QUQgRU5HSU5FIFNVQlNZU1RFTQ==?= <dmaengine@vger.kernel.org>
Cc: imx@lists.linux.dev, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261216160022.1947312-1-Frank.Li@oss.nxp.com>
References: <20261216160022.1947312-1-Frank.Li@oss.nxp.com>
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
Date: Wed, 16 Dec 2026 16:09:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dmaengine: ppc4xx: missing prototype for
  ppc440spe_async_tx_find_best_channel()
- [Low] dmaengine: ppc4xx: adma.h includes ../dmaengine.h instead of
  linux/dmaengine.h
--

commit 269ce4c8e90f4fe8885006f8aa9c1091e90c3a48
Author: Frank Li <Frank.Li@nxp.com>

dmaengine: ppc4xx: fix build error by moving ../dmaengine.h include into ad=
ma.h

This commit moves the ../dmaengine.h include from drivers/dma/ppc4xx/adma.c
into drivers/dma/ppc4xx/adma.h to fix a build error.

> diff --git a/drivers/dma/ppc4xx/adma.c b/drivers/dma/ppc4xx/adma.c
> index 3e43d6b0f7d11..f08c41c7c4e6c 100644
> --- a/drivers/dma/ppc4xx/adma.c
> +++ b/drivers/dma/ppc4xx/adma.c
> @@ -31,8 +31,8 @@
>  #include <linux/platform_device.h>
>  #include <asm/dcr.h>
>  #include <asm/dcr-regs.h>
> +
>  #include "adma.h"
> -#include "../dmaengine.h"
> =20
>  enum ppc_adma_init_code {
>  	PPC_ADMA_INIT_OK =3D 0,

[Severity: Medium]
Does this fix the build completely once e41543a4c5c7 ("dmaengine: ppc4xx:
adma: remove unused async_tx.h include") is applied?

adma.c defines and exports ppc440spe_async_tx_find_best_channel(), whose
only prototype is in arch/powerpc/include/asm/async_tx.h (included only via
include/linux/async_tx.h).  Without it, CONFIG_AMCC_PPC440SPE_ADMA builds
still fail under CONFIG_WERROR=3Dy with -Wmissing-prototypes.

Including <asm/async_tx.h> in adma.c (or keeping <linux/async_tx.h>) would
preserve the prototype.

> diff --git a/drivers/dma/ppc4xx/adma.h b/drivers/dma/ppc4xx/adma.h
> index 0ec35382d274d..2730f25ce0703 100644
> --- a/drivers/dma/ppc4xx/adma.h
> +++ b/drivers/dma/ppc4xx/adma.h
> @@ -11,6 +11,7 @@
>  #include <linux/types.h>
>  #include "dma.h"
>  #include "xor.h"
> +#include "../dmaengine.h"
> =20
>  #define to_ppc440spe_adma_chan(chan) \
>  		container_of(chan, struct ppc440spe_adma_chan, common)

[Severity: Low]
Should adma.h include <linux/dmaengine.h> instead of ../dmaengine.h, while
adma.c keeps its direct include of ../dmaengine.h?

Contrary to the commit message, adma.h does not use any internal dmaengine
definitions from ../dmaengine.h; it only references struct dma_device,
struct dma_chan, and struct dma_async_tx_descriptor from the public
<linux/dmaengine.h>.

Meanwhile, adma.c directly calls private helpers from ../dmaengine.h such
as dma_cookie_init() and dmaengine_desc_get_callback_invoke(), so removing
the include there leaves adma.c relying on an indirect include.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216160022.1947=
312-1-Frank.Li@oss.nxp.com?part=3D1
