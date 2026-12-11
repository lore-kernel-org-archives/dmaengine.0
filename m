Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021063;
	b=TdxX/KGDj1XR8urUoSYQmKuKkCwegLk6F3Dm6Nxo2y6t8gPnJv0vfluS0pMGeYPcaIax
	 LQfI+OTup/2mc9Tca1l1SvZRXw9fgHIAnchK+VVo+rwmcxrL0STSlJG3q70cUAB4DeOsd
	 OU+FAtlNiLFnUPiySy99od6l+abJ8JSA+AlTCdDuaCOE6BvQeHmvsP7jM7iXD8qG8ixZ3
	 BKcdL5QHogM65aDR7c1iA9otQX5useP0uOStfYYxT9kXgPgObrzdVfSmLokh1JAFvx6L4
	 B6Gvsjz+Xbq/uEF/0yxBaedw+55+iYHGAcJ17wC0bFdbhxeGJcAqJ8CVAE5ZVTGu9Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021063;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KBtKH7FVoxIVDMmlCzL5g8BLEmaOi4mQkv4AABH++t0=;
	b=GzZhCHQa8I8LWMHQUirZiKc7H/othAE5fp4uoHgm+7RgJLM5aMp34uiDnqmMcLbDVQlR
	 /p79DCLMoprduElVJtBFHz3juMuEFWHdZvnB0dloP6TLqDgkanfsAMy1igwulC0mdkWrq
	 8lyPNQkU3q1j48jmboQmzaugb6KTMS6V2HBGPOOgqZRx7J+uRtHNOaHnSUBaTGL2QVjcH
	 XdsdugBw/4PU58YHDsPVKQPG54SuWpNsuUOjD9Op2fQkNKOlMsjXTFmK3H87hlRLsO4SU
	 NqrbYgdLAsj/q6A3vM+Dn68ekixKHZAMgr7RJhnOwBgMaEps/PCsW5pS2QDP8g+oPKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bImXTX5u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3104A606A31D;
	Fri, 11 Dec 2026 20:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bImXTX5u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 735A21F01562;
	Fri, 11 Dec 2026 20:31:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021062;
	bh=KBtKH7FVoxIVDMmlCzL5g8BLEmaOi4mQkv4AABH++t0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bImXTX5uEjJ5Px6/gB3uR/JzrCm3B6ABv4lza/JosthMPd94NP+8d0pRdsnR0sioy
	 qr4+oFGIsFj4kYmvf8FisMkMotuDc61Uq7RFyJTMPFNqz53SxDt38lSkibHCY7yo29
	 /KBfEOLs4wFWVaUrEgD5tIVmxvGJ0V5vGUy8gEzCDXZuqw/Y2/yuIC7JxeD+kkOrif
	 JUbyNqYfU5fY1ByAapO+f/q3QCrVwAhJFvxCBFYY7SnIp2A+9yQ67vCnNJ29aAVPXZ
	 sJ0Mll/b/YRgYA61NNplUT9JbT09HLeCliiCZFzV3QaZPAJIFaM9x9i9bLO9lKviM9
	 uHIZD5WLVlAVQ==
Message-ID: <sashiko-outbox-264526@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 14/20] dt-bindings: dma: ti: Add K3 BCDMA V2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sai Sree Kartheek Adivi" <s-adivi@ti.com>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261212-dma-upstream-v13-v14-14-016c68ce1fba@ti.com>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
 <20261212-dma-upstream-v13-v14-14-016c68ce1fba@ti.com>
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
Date: Fri, 11 Dec 2026 20:31:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: dma: ti: #dma-cells cell 3 conflicts with
  ti,am62l-dthev2.yaml
--

commit 76257e41084e06de3b708c8dfabaed89ebc83824
Author: Sai Sree Kartheek Adivi <s-adivi@ti.com>

dt-bindings: dma: ti: Add K3 BCDMA V2

This commit adds the Device Tree binding schema for the Texas Instruments
K3 DMSS Block Copy DMA (BCDMA) V2 controller introduced on AM62L.

> diff --git a/Documentation/devicetree/bindings/dma/ti/ti,am62l-dmss-bcdma=
.yaml b/Documentation/devicetree/bindings/dma/ti/ti,am62l-dmss-bcdma.yaml
> new file mode 100644
> index 0000000000000..76184485ebcba
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/dma/ti/ti,am62l-dmss-bcdma.yaml

[ ... ]

> +  "#dma-cells":
> +    const: 4
> +    description: |
> +      cell 1: Trigger type for the channel

[ ... ]

> +      cell 3: Channel ID for the peripheral
> +        This is the mapped_channel_id assigned to the peripheral in the =
PSI-L
> +        endpoint map. For XYMF peripherals (SPI, CRC32) each chip-select=
/FIFO
> +        has a distinct channel ID; use the channel ID for the specific
> +        direction and chip-select being requested. Use 0 for triggered
> +        block-copy channels (cell 1 !=3D 0).
> +
> +        Please refer to the device documentation for the channel map.

[Severity: Low]
Does cell 3 here conflict with the existing AM62L consumer binding in
Documentation/devicetree/bindings/crypto/ti,am62l-dthev2.yaml?

This binding defines cell 3 as the peripheral's mapped_channel_id (0..143
on AM62L), whereas ti,am62l-dthev2.yaml added in commit 97d37c0a4477
("dt-bindings: crypto: Add binding for TI DTHE V2") passes 16-bit PSI-L
thread IDs in cell 3 of &main_bcdma:

Documentation/devicetree/bindings/crypto/ti,am62l-dthev2.yaml:
        dmas =3D <&main_bcdma 0 0 0x4700 0>,
               <&main_bcdma 0 0 0xc701 0>,
               <&main_bcdma 0 0 0xc700 0>;

A DTS following that example will fail channel lookup in k3-udma-v2, and
0xc700/0xc701 cannot even be represented as non-negative s16
mapped_channel_id values.  Should ti,am62l-dthev2.yaml be updated in this
series to use the corresponding BCDMA V2 channel IDs (65, 66, 64)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-dma-upstre=
am-v13-v14-0-016c68ce1fba@ti.com?part=3D14
