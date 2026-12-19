Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680677;
	b=kN+H+xbB7gkkPqhxCkRM+FwDcrL8loOMw2S9zS9AhZ6ET6AWSuF71awnS6vR7j+PA38W
	 oeR3gOIETLMIAVqMNs8DTgd5jeNoqLGo+899lbRIheNLPKN9bcMxq7iuPcMSkZ8fGCm1w
	 IwWY2cHyd7YclFAI7GEUEtUxDg93NrfsDhYiamcak09iB70QMuxLheydV45Slnlq2ENqR
	 rRavlSJpES2fCVj2+nbBGe63mpZx2nNt91PWv0GvFI9biT7aPnrJ7cBl80dmcR3R2j+Tq
	 fY8c/ZuMUJn09aGoCUx3kTPKqN8HvK74LW+nn0XH03N7OWwG3cnemMXkiTF6p6HdhZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680677;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HG3OzkfitLhftI89DavEJ6hwxW1Vf4TWE0jf+2K/szc=;
	b=ODYfODNj9slVofFemQ4im/uEudveb4SZsenm9y2bYxtf9jZMQFInWkVnzqN0X7Fy5BRc
	 H8Sr3nDzR9refS4Y/XpQ7vFWgDB0AXIVqv9WtDX+/TOBQnaRseCgF0WpJjzwU9KzFiUbc
	 aEKLecO0M5b6Nd//hTU1Bl7DJ6lRRtSL1gZTePjXjArnP2nRkMj7OL4ELNkxFZGy/z+sx
	 IAk9kaOK/mW3fAMwPjxi6yJZcGaMF+G9nh6MK0c1suyAdaO+9f3JEDd8GRwQ50bs1+E4f
	 MppOrLmo3de6gOutBuzlRakf2uy1kM/5PpDB0iQSuRIU/SgCVSDlNrJSHOMz8NUgPcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QbRxgrg3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E7E606A32F;
	Sat, 19 Dec 2026 11:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QbRxgrg3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A2121F000D9;
	Sat, 19 Dec 2026 11:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797680677;
	bh=HG3OzkfitLhftI89DavEJ6hwxW1Vf4TWE0jf+2K/szc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QbRxgrg3MediKx1jOfuqf1QLD0Ne5rFnKN1xWReL/husj6Am3U6bIJ7xL/HBNGBMD
	 TvO24RGww64Ss7XVYXwYNULJiGdDt8M0JIBMSfXYsibcJ3XXm+EVNYQDb8tUaSGrMq
	 lft4Xp8hew+dluxS1KwS5dtLrkVpkNbyM0djXb09gqUJAegmay+R4age9pZoHWcBoV
	 8+Q9AZ/IT9neeStWgxM0avY22mowpyo6XKwVBQDiDXiVEuq1oNismNADpe+4ot4OtE
	 QYt2deAgPqMF58/BBtzAEZbyvSJNJXUwiBHZHbETR1OT1ChBSsKru854rCuo84Ngt7
	 fF+saGvjL+NFg==
Message-ID: <sashiko-outbox-279413@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 14/15] dt-bindings: dma: arm,dma-350: Describe the
 CIX Sky1 integration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jelly Jia" <Jelly.Jia@cixtech.com>
Cc: devicetree@vger.kernel.org, dmaengine@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261219113112.2900649-15-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
 <20261219113112.2900649-15-Jelly.Jia@cixtech.com>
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
Date: Sat, 19 Dec 2026 11:44:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: arm,dma-350: place clocks before interrupts in
  properties
- [Low] dt-bindings: arm,dma-350: Sky1 reset omission contradicts FCH
  reset controller
--

commit 8baff05c876e408098624cdfb8dd96524aea5009
Author: Jelly Jia <Jelly.Jia@cixtech.com>

dt-bindings: dma: arm,dma-350: Describe the CIX Sky1 integration

This commit adds the cix,sky1-dma350 compatible along with optional clocks
and resets properties to the Arm CoreLink DMA-350 binding, and requires
clocks for the Sky1 compatible.

> diff --git a/Documentation/devicetree/bindings/dma/arm,dma-350.yaml b/Doc=
umentation/devicetree/bindings/dma/arm,dma-350.yaml
> index 429f682f15d81..eab3b31aeba7b 100644
> --- a/Documentation/devicetree/bindings/dma/arm,dma-350.yaml
> +++ b/Documentation/devicetree/bindings/dma/arm,dma-350.yaml

[ ... ]

> @@ -36,9 +37,30 @@ properties:
>      const: 1
>      description: The cell is the trigger input number
> =20
> +  clocks:
> +    maxItems: 1
> +    description:
> +      Bus clock, where the integration gates the controller clock.

[Severity: Low]
Should clocks be placed before interrupts in properties?  DT binding schemas
follow the canonical order compatible, reg, clocks, interrupts, so clocks
belongs between reg and interrupts rather than after #dma-cells.

[ ... ]

> +allOf:
> +  - $ref: dma-controller.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: cix,sky1-dma350
> +    then:
> +      required:
> +        - clocks

[Severity: Low]
As reported by Frank Li on v5 [1], should resets also be required for
cix,sky1-dma350?

The commit message states that only the AUDSS instance provides a reset,
but the Sky1 FCH reset binding and driver already expose SW_DMA_RST_AXI_N
(include/dt-bindings/reset/cix,sky1-system-control.h and
drivers/reset/reset-sky1.c), alongside AUDSS_DMAC_SW_RST for AUDSS.

If SW_DMA_RST_AXI_N cannot be controlled by Linux due to a hardware
constraint, the commit message should document that instead of claiming
only AUDSS has a reset.

[1] https://lore.kernel.org/r/auuIrNTtrm7Tn4vb@SMW015318

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219113112.2900=
649-1-Jelly.Jia@cixtech.com?part=3D14
