Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784824;
	b=H/5+2yvt6tGmt3ljMIC/q6NYQXSWlHbEofFpLz/M5s7oI0Kpb4h6rIQcrHNEsFO9YS1H
	 2mJ1BT/AtDWsO8/dMfMTIJ0ODZDojy6n7i/UqGEEhmYNkvjFGqGfdqTvMVldPim3M6yRq
	 v3v0rVhPygalc5t6ra4b4d7og6lAfPNaUDmIg/xAW3lg0ntRh6rQsRCxA1PtLmlEDl1As
	 B15gvRugy6hyJWq+Gc7+R/lWPyZCg9EpA6TcSPUqmwVLVfsnLabaYFQbjdUoV+u0OjjDs
	 p8lIekp3VNU6UZuZhEwFRxyXtc/J0eEs9sfNO27sahN8Pd158MNzyG8PrO71wwKUieA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784824;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cQzGDMTtd80d1LEdB1Ekevn4XvLyLnSB+dQhsevYc8g=;
	b=E7En/Oj61MjWSCpEogVBaH1MUXUdAoXXcP6exAmGPWcc1aSoGqeNeZYsyRZYM0jhskUt
	 rvubPS2zsGusCq1DE/5wquGAsTatxG7Yr0blmbaK3cjyewwlAeZW7ZlFMnKRyRHPgHqnL
	 qRdJOc+QGTL7sn+rW/72F+OOsB2KoMrDoQFfUd4av+B6puNC3QVLbDeL2Mu64rl5RBE63
	 furOwGR4Ct5Kvux9Ih0AFqXyThscU3sIGG2oj8XH8r6uQzQeOYY93nWIpQmmZbEbAmASi
	 foEYgQcP8EE12OdmCf7g20Icc5vNSUhtqsaPl5sLDZnV1S8QNHTmsNU6g0TCSqWkM3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYH44DbF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2009F606A31D;
	Wed,  9 Dec 2026 02:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IYH44DbF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A76111F0092B;
	Wed,  9 Dec 2026 02:53:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796784824;
	bh=cQzGDMTtd80d1LEdB1Ekevn4XvLyLnSB+dQhsevYc8g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IYH44DbF90UC6i8/MpB1aLulpcYJdiZWWsRUK3oa1zjk8bodpEAZiVXWmLxKcqZhB
	 Za6hJaicgIT6tfrvIyp/CgnyesKob+EbYXc9fpwh6tDOpoKkBCZyxXNLXZ98o9j8J7
	 +iXRUnj0+UO2S+bzpXDbUOOdDlrRGZDbRCLs1KtEYk8vaJ+4f7Y0Z/rnZeV7WsO8nt
	 LpgTlXwrLzq1r1iii1Jgzf67WRTCCiLnc2+mCNm2wx93b/OStU68uSuz7jKDwUInBW
	 BxrdsKv6t3caL9yLOo05Yglg9LQWuY26uuL/gkrGAYNLhV+5efNzf5OlPOjHbC4FJY
	 bNFnwY5gdT0fg==
Message-ID: <sashiko-outbox-257926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: dma: snps,dw-axi-dmac: add
 snps,axi-max-outstanding-requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Baineng Shou" <shoubaineng@gmail.com>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261209024535.1817372-2-shoubaineng@gmail.com>
References: <20261209024535.1817372-1-shoubaineng@gmail.com>
 <20261209024535.1817372-2-shoubaineng@gmail.com>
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
Date: Wed, 09 Dec 2026 02:53:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: dma: dw-axi-dmac: property description encodes
  driver policy
--

commit 1f08761024ae6fc8117e5cc9a90aa367d00b1a17
Author: Baineng Shou <shoubaineng@gmail.com>

dt-bindings: dma: snps,dw-axi-dmac: add snps,axi-max-outstanding-requests

This commit adds the snps,axi-max-outstanding-requests property to the
Synopsys DesignWare AXI DMA controller Devicetree binding schema and updates
the example node.

> diff --git a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml =
b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
> index bfd6d67a98e62..2bfe7f3041d32 100644
> --- a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
> +++ b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
> @@ -134,6 +134,16 @@ properties:
>      minimum: 1
>      maximum: 256
>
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
Should the snps,axi-max-outstanding-requests description omit the
memory-to-memory and peripheral transfer restrictions?

In the hardware, CHx_CFG SRC_OSR_LMT and DST_OSR_LMT are general per-channel
AXI outstanding request limits rather than a memory-to-memory-only feature.
Limiting them to memory-to-memory transfers while keeping peripheral transf=
ers
at one is a driver policy choice.

Per Documentation/devicetree/bindings/writing-bindings.rst, bindings should
describe the hardware constraint rather than current driver policy, like
snps,axi-max-burst-len does.  Encoding driver policy here creates a mismatch
if Linux or another OS later applies the limit to peripheral transfers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209024535.1817=
372-1-shoubaineng@gmail.com?part=3D1
