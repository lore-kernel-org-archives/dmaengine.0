Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861216;
	b=jOPkT6DCsc+gDWVRIznaRv/aPPDO47EI2ukWueyhYXiK61zsPehuhZW07qMVtn6E9oKc
	 5Y8zxy+Ty+vgU7Z1uT/eD5GWVBI8k8yaaqcx2T96QOzNsfPksMxtI1p0aSaK3UMbH5vh5
	 oPv0DZ+iJxWJ3cCEQttAe4DuggikbhZrlotN5ia+tISc97tZKABUzlldgTqHd8f8wT4bU
	 dN/MwwiP6upxHDapet9dFMlBIavNSfMbh134DSwzf7wJxpyVcojw41jRgPZqRILm8Rklo
	 opuAwAuKXsuBpZh8HHXh89TPw7ixRs9slfrQUWMsZ9LZ1FmwfkP7D0zJsGdtVTt0/Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861216;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oOS+Dg4nyGgmyjM6kivUM8NsNZKtSV1X0aeMm8rdHjo=;
	b=3/X5lo3vQasa3XQvgMMXoqRshsF6XvhOs4juPWEKsIHHK2zw0vAKhB7AmTwFKMqabuDR
	 J7jrz04r9wA5WOX64Z+T4Xm5AeMwLAPoml4l+vPB1LEEFbe7dzG12usaQ0efiTu579pJs
	 GnLy6XekTLDONlAG51hxaugA7+Dth9W9yV1R9mlLgyIbhAPpiOb3ie4wt0JPTjFpXvzuC
	 YNBooQHGbTg9Ycdn9/aiw5uEChlkX/wI35aTTDCNQiwGOCF923FKuzWaERfhuLLTMT+6h
	 CfVhLOEiXK3TSNJQqhC35fmd63S0yCM/RZcDzY5qs3khn0+JaVqi6h3/YVlrivmnw/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RhcLy8r1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3448606A31A;
	Thu, 10 Dec 2026 00:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RhcLy8r1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 569001F0092B;
	Thu, 10 Dec 2026 00:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861215;
	bh=oOS+Dg4nyGgmyjM6kivUM8NsNZKtSV1X0aeMm8rdHjo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RhcLy8r1//1+kAi+tye2sO2oBDZlh7hfTXbe9C4EV7tHIvTy1uq3EDZ/cCZuVDIvs
	 3FGFVhioTsnRZErBEbpiMrMLraOJE2q7DxWRDU5sArFzzi1NXbTEcuV5rySNoP/t0p
	 PjeWs7Iuso+7gAQ4MBJ4c2UYMP7ydkQStm0OWndbcBTxLn5gB1s3xXWItzKvj6CAyi
	 BjQo8P/0bMD+7HmBre6AcEXD/dhd9LLowCPQjCQsewnQnzFLUG+gblKEVepygTzs9T
	 ivQg3dBQU0ZxqzUtXhqxjvQpNetyjwX6oxRdfptOCeYLGRLa2h2qxPOMObWEXVjKAd
	 TEkO4cYyELZYw==
Message-ID: <sashiko-outbox-259895@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] dt-bindings: dma: nuvoton,ma35d1-pdma: Document
 MA35D1 PDMA controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shan-Chun Hung" <shanchun1218@gmail.com>, dmaengine@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261210000342.1841100-2-shanchun1218@gmail.com>
References: <20261210000342.1841100-1-shanchun1218@gmail.com>
 <20261210000342.1841100-2-shanchun1218@gmail.com>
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
Date: Thu, 10 Dec 2026 00:06:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: dma: interrupts listed before clocks in MA35D1 PDMA
  example
--

commit b62e1e049d2a9291e97b67024148f0802a1dc363
Author: Shan-Chun Hung <shanchun1218@gmail.com>

dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller

This commit adds the devicetree binding schema for the Nuvoton MA35D1
Peripheral DMA controller.

> diff --git a/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.ya=
ml b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
> new file mode 100644
> index 0000000000000..d05971662a5d3
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
> @@ -0,0 +1,71 @@

[ ... ]

> +        dma-controller@40080000 {
> +            compatible =3D "nuvoton,ma35d1-pdma";
> +            reg =3D <0x0 0x40080000 0x0 0x2000>;
> +            interrupts =3D <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
> +            clocks =3D <&clk PDMA0_GATE>;
> +            resets =3D <&sys MA35D1_RESET_PDMA0>;
> +            #dma-cells =3D <2>;
> +        };

[Severity: Low]
Should clocks be listed before interrupts here to follow the canonical
devicetree property order and match the properties and required lists
above?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210000342.1841=
100-1-shanchun1218@gmail.com?part=3D1
