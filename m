Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937951;
	b=kXY/pgDHIenZcF4Oj+Z8MAYpjdfJd73ZbWCUIFDF1wenai/Cpdql0FhKrWZb17G+ySuS
	 syoagMttpnmAqUwyRYLKOrOBB0QR19X+8NhEhb3pKz8FwvSuln3Wa90qbW9MTkqUZtKYg
	 ksnav4DXaI0AuBbmzED5B0s/M0aWlUi9ViWReJad/nlNXwWYXVXFA8bO25Kt6+Dq7rlJ1
	 wJJD1XqdIs2pPshO6gE28xDdF9ziWO+lAF4N07+jAQYdKO9d+gXA5ARwHwBfy7fptrwcc
	 YLVxSkT3o5m3KjW9HdABaOz9e9u41+apvYTqE4xiu9hjfkAdxjTVFl+EiIjtyZVu97w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937951;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yS4J2Z/jYvIaObaeoIzUH8vzWl6EcoCWhOvvaZIxVXk=;
	b=fmad2YWm5n5ZpNOgeTvtT9iKabgZsYvP0tb7S3hcNfjymWRBDKIvoDvhPwULz1cofI2a
	 qEE5p5vL8ZzN6BENteI7pTYUHRi+BgvObNz+YOLKmjBf1LhvpajTngR3FXI8QTnvbeVBE
	 VsCSioWh17KdI1xwa5DZ4I6In9ijG2xENHdHwQ2fLRFOuZ5gCFrNIfHS/fsKq/Pr9oY/m
	 d5VlScBAQTm02+pFhA5D4MZdKt8gsgt7esP1+McsDoHdWsUQCSNr9q21J8axdchYj+MwW
	 /06hP/fXNhh6h3cmlGESKGMgv+Mzeb1jGGZuLQxIb3ULEutgiLdwF4iZkJrEwKKV53Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjWEpdSi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22DD2606A31A
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 21:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjWEpdSi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57E451F00936;
	Thu, 10 Dec 2026 21:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937950;
	bh=yS4J2Z/jYvIaObaeoIzUH8vzWl6EcoCWhOvvaZIxVXk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EjWEpdSiv+5zRH+Tw0F+o4IGlRAPLPPRASuVx/3Z874o9hwhCTx26a77mbAP6pXHN
	 pAiJRuJmHY35ahkICLmf5Dc3VMrOrb3t+0yhS+mv46NiQU8KRErQaKAIFMlkQwGlgb
	 xR2i6C8yPd4VaHZyJ5yAI5oBbSDhsDw9BrsD86c834DHpFR7pSrSfzcLL3lunRqyYw
	 TSWWScYoE9JOMHjusgdoVjeQn1V2R3wzVSfrpm6ObBGo4kyB+BJwrLBHWSw0bW3Y/W
	 QwnEk+BX/Q7Eg4EORgNEeBU8SO22sMQqw+dfElL1F6bgKZ0Tor+dJS6mW+tSS7ZHaA
	 1NX0KtBPYWiQA==
Message-ID: <sashiko-outbox-262090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] dmaengine: bam_dma: move the control-word flag
 into a vendor range
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>, "Vinod Koul" <vkoul@kernel.org>, "Frank
 Li" <Frank.Li@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-mtd@lists.infradead.org
In-Reply-To: <20261211-qcom-bam-dma-immediate-v3-1-16e37f15a672@mainlining.org>
References: <20261211-qcom-bam-dma-immediate-v3-0-16e37f15a672@mainlining.org>
 <20261211-qcom-bam-dma-immediate-v3-1-16e37f15a672@mainlining.org>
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
Date: Thu, 10 Dec 2026 21:25:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: bam_dma: unused linux/bits.h include in
  qcom_bam_dma.h
--

commit 7b853e2a59c7abe7f720fa024b6e536a4bc9b930
Author: Nickolay Goppen <setotau@mainlining.org>

dmaengine: bam_dma: move the control-word flag into a vendor range

This commit reserves a vendor-specific flag range starting at
DMA_PREP_VENDOR in enum dma_ctrl_flags, defines BAM_DMA_PREP_CMD in
include/linux/dma/qcom_bam_dma.h, and teaches bam_prep_slave_sg() to
accept both DMA_PREP_CMD and BAM_DMA_PREP_CMD.

> diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_ba=
m_dma.h
> index d9d07a9ab3132..97e136a8d59a4 100644
> --- a/include/linux/dma/qcom_bam_dma.h
> +++ b/include/linux/dma/qcom_bam_dma.h
> @@ -7,6 +7,8 @@
>  #define _QCOM_BAM_DMA_H
> =20
>  #include <asm/byteorder.h>
> +#include <linux/bits.h>
> +#include <linux/dmaengine.h>
> =20
>  /*
>   * This data type corresponds to the native Command Element

[Severity: Low]
Is the new linux/bits.h include needed in qcom_bam_dma.h?  BAM_DMA_PREP_CMD
aliases DMA_PREP_VENDOR from linux/dmaengine.h directly, and nothing else in
this header uses linux/bits.h, so this adds an unnecessary header dependenc=
y.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-qcom-bam-d=
ma-immediate-v3-0-16e37f15a672@mainlining.org?part=3D1
