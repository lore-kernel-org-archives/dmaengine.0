Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246527;
	b=g8lJTgOH6QA3X6MTse/gUw/TuplfxCzjuiiZldbK09DCtdVOMOkC7jZhiJvPwf6qq8P4
	 GbsyV+qXBAaAKCOsJ7VgCp4aOP4vf+nnNYoGJ5MOtoR48eeKXPSRVnHjNvkrNVOOCxYOu
	 eG+1DksZ85DccCVMSKVLhHCLeB9CgTZtHCqLCaQoCl48da2NDQmCCaPJ9PmdItthZYkuQ
	 vn/mZ667fryzjSMW5sR8P8L/+C1BFSVa98f+oJXS+hd2jhKiBrZAYTeTUTk2fqqQt/NYA
	 wpbaPLKDLO91gQgLR/xs/kKpjNqx0sVNQrTNMLNG+h8fCaePko5H04LuLoq+X96oOpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246527;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eThM7OXQh6PYC/Sqcngx5+1tbhWOehD7QQGDC4GEa/A=;
	b=lH9YEfXdvrbZnF+UulQRKCG5giSux+gHzuJBgskTRj1v1MUmdG6nb4XoWl5kx9Pyc/VQ
	 +6dvfdW+58TDyEkxDqn7+YerVCm8W3RhGxsdjVUQUjX/Gxn2Qk9sqwGAdGxUX2w62kzeM
	 AyfEQt679BNH8cDxpQGNt63cAWnvbBFVif1lhcYLsgIRP1TqVQHrVCAF6X7+fqlaLH3E5
	 et/w3www7UOm0dnqN35uaceko91KSlH1p7J9nSk4iDbd0DRtphhyuFvlxOjof+HbMvOrM
	 nMe38scCly6oTPs5IYcKvRBd7WnUKOu629WyucWceNwwsm9tYfKj5EMQkRmDTeXwrRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaAWJ8OV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3577606A689;
	Mon, 14 Dec 2026 11:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaAWJ8OV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D82261F01568;
	Mon, 14 Dec 2026 11:08:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246527;
	bh=eThM7OXQh6PYC/Sqcngx5+1tbhWOehD7QQGDC4GEa/A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OaAWJ8OVDbqPBTH0CZAGIcg0AVFC3QrH1NL+Rz8Nq9baT8aL55rwz8enKRTA9XBu/
	 B1KHi2u6Es7FiVc6VLGn8KByJ4DRfkRJr6Utss4pVBCWXD8zAt3MQC3r9Sv4LRD3RN
	 q4KWXwTQK6sfaw80mioOjCKogMdS8PPX8NvZxc6YkElafYtjkJQyyRWYa/sZkENun1
	 JdgiOBQt59DVW+h9q5W1sfRYOv5g9IyvcZA4Z5q1wyETkHigu1LQ4E0aVEnwolXZgh
	 w1ULm8MhzAkzsDgNchkpfOgm0gCz8/qrEAxhXPKvDlnmXWBOItQ1P5Tipun9oLynxI
	 fjI2SEswvm4mA==
Message-ID: <sashiko-outbox-268385@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 14/15] dt-bindings: dma: arm,dma-350: Describe the
 CIX Sky1 integration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jelly Jia" <jelly.jia@cixtech.com>
Cc: devicetree@vger.kernel.org, dmaengine@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261214105632.1938335-15-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
 <20261214105632.1938335-15-jelly.jia@cixtech.com>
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
Date: Mon, 14 Dec 2026 11:08:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: arm,dma-350: place clocks before interrupts in
  properties
- [Low] dt-bindings: arm,dma-350: Sky1 reset omission contradicts FCH
  reset controller
--

commit d09c50078abdd0f725d771a9b883acd42051ba9b
Author: Jelly Jia <Jelly.Jia@cixtech.com>

dt-bindings: dma: arm,dma-350: Describe the CIX Sky1 integration

This commit adds the cix,sky1-dma350 compatible with an arm,dma-350
fallback, documents optional clocks and resets properties, and requires
clocks for the CIX Sky1 integration.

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
Should clocks be placed between reg and interrupts to follow the canonical
DT binding property order (compatible, reg, clocks, interrupts)?  Right now
clocks is added after interrupts and #dma-cells.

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
but the FCH reset controller exposes SW_DMA_RST_AXI_N in
drivers/reset/reset-sky1.c (sky1_src_fch_signals), alongside
AUDSS_DMAC_SW_RST in drivers/reset/reset-sky1-audss.c.

If SW_DMA_RST_AXI_N cannot or must not be controlled by Linux, the commit
message should document that constraint instead of saying only AUDSS
provides a reset.

[1] https://lore.kernel.org/r/auuIrNTtrm7Tn4vb@SMW015318

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214105632.1938=
335-1-jelly.jia@cixtech.com?part=3D14
