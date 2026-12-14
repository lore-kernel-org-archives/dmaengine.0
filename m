Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229721;
	b=0ZLMiN329WjyRNSLSjiJahyFzOewNVVcGJiNrioI/100cBQ2IZV5SnaQZhcvt11RvB2R
	 NxBoEXpc6/J9LQenQ0yR6cptEmrmEE534TXuwOBfZkpsfPD5LmRbnvR0wiorY/yFZ0Diy
	 fe0vtcpn6IbaMA96iP8TN52FjH770psyuCi0IegIqECMfXgl3NmHDIRA/dnJxcoBgVWUY
	 6+X/MgTgMhviUrmrHrt5ZSU9LRKUGrQRqA6fYZFzOzIuslNQhFMZZadieOsuc1cokITDv
	 1b3PBAD7V+BF0PuSlT/OEL8DahR0AjP+1XjSMQE0r2U+VoWslH3xFToHOnqAWwQ+77g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229721;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IC670p9kLVw6doi8kL5zojBAyjhL3dwjAZjHiT8tlo4=;
	b=PaYRrqmuzA+y/fOE8JCttz5UO21epeiMtDWAuWwiR7C1hsEDkqOA5O/op9VuqkNRJ7DE
	 evyVn6WSf52EZj+OZYG4A7gbr1EvjfvRyriGgYugAgVJY1jv9uheFvTZsZkpnNfC6egId
	 S/3j6KuWcobsWiAR2JHeYZkuNygNkqpKpK2Fx0rcXRZopD6hgBN94kseNWD1Ufk1Jr43n
	 qxxWtK8vHL5wxxEJoMemlfU3jozZBOW+9WzB1iyra5EhiEM7mAODzFJCQ6arV+bTDK438
	 H2a9FVM4xkxBlwfiAS78Y4bM5cCIwJAZR+zVg0lIXY6bd12/ZQPEqc9p/NOBIq9BjoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhhHxxe5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D158E606A31D;
	Mon, 14 Dec 2026 06:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LhhHxxe5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3CA01F00936;
	Mon, 14 Dec 2026 06:28:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797229721;
	bh=IC670p9kLVw6doi8kL5zojBAyjhL3dwjAZjHiT8tlo4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LhhHxxe5wnYs9w7jiHWRuD+GCm66QTAHNuyD4cdUCil2hqH6v3szlw0euD7vT9XMA
	 mn+oIbZvZFagycg84dIekN/QFhnowTeQjK0qWO13aE6o1QLC5w6of4ZVLAp9Pbqoba
	 1MJlcPMhOqcGHpxs817YhKP6lIaXouCstywdMEDu+6bMMoyFfFpmBvYOxpKzd7t0iR
	 RrZz7hgOyYG3FeoWNEnaeRzFqkM7eCI3X0r5LewIkJb+ti88LxcoXSkAgIcTmFw8qZ
	 XRvt9GPneiaW29KogrD8uL91U1jBvQBh+P6Enkbu/Luwb/1j71h8Dcbrt7r8S8+pR5
	 UmAcaWzWSHd0w==
Message-ID: <sashiko-outbox-267905@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] dt-bindings: dma: nuvoton,ma35d1-pdma: Document
 MA35D1 PDMA controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shan-Chun Hung" <shanchun1218@gmail.com>, dmaengine@vger.kernel.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261214062306.1936887-2-shanchun1218@gmail.com>
References: <20261214062306.1936887-1-shanchun1218@gmail.com>
 <20261214062306.1936887-2-shanchun1218@gmail.com>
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
Date: Mon, 14 Dec 2026 06:28:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: dma: interrupts listed before clocks in MA35D1 PDMA
  example
--

commit e35f5a9477437e6c8efd4840a42484a721c6410c
Author: Shan-Chun Hung <shanchun1218@gmail.com>

dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller

This commit adds the Devicetree binding schema for the Nuvoton MA35D1 PDMA
controller.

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
Should clocks be listed before interrupts here to match the canonical DT
property ordering and the schema's own properties and required sections?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214062306.1936=
887-1-shanchun1218@gmail.com?part=3D1
