Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703779;
	b=LuTsXHEc/PhsmLyzkjtdz+YTLd4s2CepdmeaBzPHyNErKPxluD0BMXJnDw7MWJtEp2TX
	 6boCddyotV2752yuOuPQU1y7sz9sulMoAQyZ3SYJASaY+RVLzPm/Ff81qXTuabuI9cWcQ
	 Zk5OgaMR6rf/uYWIDehX4CvrzdLmp6c4Qm4kkatx9Vc118XMJqukxIJVbsV6/6JvmQ63u
	 FG0HMYBZgrP5fs3RQE2Kl9zVIK7sfBEcv25vCNPeTWLco6HAWmee04pBlJRH4EXhl5em3
	 AfPip7zA6eIEEp1IXCjAnM8/pmuokjlwRcADpFAtBF7hPAfYREG2Aowh0zUNnV4SzLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703779;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pUMFuBpqnJHnFY1789PFDBZOKxExWul0EO9hrRpI8+o=;
	b=Z5/JFsnWAKi2HXNX74KISlTDewQdbW3iT8VXoUBKuosI+eZVf6o/iyDkXXhfc1l+UpN3
	 4/5Os86rXeROpmrCm1XYDysLgKUkvXjrfYjPEER7nDcutJExU81oA40tSEb2yRpA6RIlk
	 Vj7hx7rv0wNriOi+80VNv1L53qw4oyoAv/Qm+zspMmt6PL7BaSlsJyZkrlcQ/9XgGd1Z9
	 xi9wb48AyhC7mpZFWBphEM6MGDPfgjZA/xGhh0wZSRSa31f/nmxqBiyUWuRoyLik+z5GY
	 eltXvcCWrovovv7qsKw8STsSxXELGpqAtB9JQgRYf5ZAIKzh/8k2EvSADGV8K4g7jUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DwJu0rqe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E12606A32D;
	Tue,  8 Dec 2026 04:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DwJu0rqe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D9371F0092B;
	Tue,  8 Dec 2026 04:22:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796703778;
	bh=pUMFuBpqnJHnFY1789PFDBZOKxExWul0EO9hrRpI8+o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DwJu0rqeoMFX7V9Je8c1kiMnuIOC7DT9NmUZ/DRPK1mQDDMXvFusOgw7ANDQ5yjEW
	 kHS8lU64FIHf8pD4PbCTbWTgzOfSpV2S3Yk2ek3EAzZkbh9cjAG9DkeIwgh9x5Juvm
	 wRVGZBdZixPAnZUoI3g+REdgrc+4V9Ev2xiiDRgOlnPNnmoBhTDb8IpxHj4y5oZ5O1
	 CHBcSFEupVBCtVmrorxvSi1XOrXc0+zLvp43AF3laymLZnsNVyPJ4F80mM+Qf27qKM
	 RIJY0k/jbtp3OxdLfbmgsxMKZjl255dyAnKkfmh+nL1xEaiz1Fy/MKl4aJwQQ/rn0c
	 GWjsM1yGq/vfA==
Message-ID: <sashiko-outbox-255725@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dmaengine: dw-axi-dmac: configure memcpy outstanding
 requests via DT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Baineng Shou" <shoubaineng@gmail.com>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261208035416.771349-1-shoubaineng@gmail.com>
References: <20261208035416.771349-1-shoubaineng@gmail.com>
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
Date: Tue, 08 Dec 2026 04:22:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: dma: snps,axi-max-outstanding-requests encodes
  driver policy
- [Low] dt-bindings: dma: binding change bundled with driver code in one
  commit
--

commit b7717ba74826ad705ed0d46fe047238b925acce3
Author: Baineng Shou <shoubaineng@gmail.com>

dmaengine: dw-axi-dmac: configure memcpy outstanding requests via DT

This commit adds the snps,axi-max-outstanding-requests Devicetree property
and uses it in the dw-axi-dmac driver to configure the AXI read and write
outstanding request limits for memory-to-memory transfers.

> diff --git a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml =
b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
> index bfd6d67a98e62..2bfe7f3041d32 100644
> --- a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
> +++ b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml

[Severity: Low]
Should this binding change be split into a separate preceding patch with a
dt-bindings: dma: subject prefix?  Devicetree binding updates should be
submitted separately from the driver changes that implement them, per
Documentation/devicetree/bindings/submitting-patches.rst.

> @@ -134,6 +134,16 @@ properties:
>      minimum: 1
>      maximum: 256
> =20
> +  snps,axi-max-outstanding-requests:
> +    description:
> +      Maximum number of outstanding AXI read requests and write requests=
 per
> +      channel for memory-to-memory transfers. The same limit applies to =
both
> +      directions and all channels. Peripheral transfers retain a limit o=
f one.
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    minimum: 1
> +    maximum: 16
> +    default: 1

[Severity: Low]
Should the description of snps,axi-max-outstanding-requests describe the
hardware capability rather than the Linux driver's current policy?

In hardware, CH_CFG_H_SRC_OSR_LMT and CH_CFG_H_DST_OSR_LMT apply to any
transfer type, not just memory-to-memory copies.  Baking the memcpy-only
restriction from axi_chan_config_write() into the Devicetree binding
constrains other operating systems and future driver changes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208035416.7713=
49-1-shoubaineng@gmail.com?part=3D1
