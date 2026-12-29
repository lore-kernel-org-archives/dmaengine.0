Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557972;
	b=19de7XKF2xm3Ikx9ZcKF+r0oGby/ftyvCs5e5Q8hAXPTQQRJvWHDRvZJ1jmtE7A4EVoB
	 /bhgYqLCF/aiuo6gLJJ0+4vnSytU80N2f3bXVIohfLY7LiufJEdfp9oL13Qag7JNPjOZ2
	 hizxqoCCCuDPDEs8ffUmkF3yucCgoVpNXpbw42EuqqewzMUkkAFmQ9WoLyd1gLsUbxb8m
	 QW0H7KjhqyZaGC5Z+BMX7O6LYdrAc7S9muOmx9gnS68ILg227A1xut2fM2b5KBgD0fyx8
	 eBdWlklddmuzcwsJZYHzfDyEA6/yTa+Q+ElSitpRA9rhZjPQoi5DftWOuCgE3IoYaww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557972;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p6pIgNDirlJbsRxdYg6PhbkFPbFW8UCSX8EeZ66cSlM=;
	b=wyJ5cQ8WOorfjHZFVLRqKFrs56W4EwE/4OD9NHSshzQWAsPURuE2cYFnfZuPU8dAm0yC
	 w8M5FxuofxIdfiuT0FGbwHsIhzjNNY8CRxScxlXza9A+Kf9AeSxCIa5HcfCg2kZUKq8wd
	 NIeIjQJoE/dpqPGxL7s/X5JYrALc3NMDPJbZF90cWwbqYlKkUPoF2McVPJ1czp9FTlyUP
	 ZvCEkHIEpqpDiiOdOSTtTPX3dM63OTyE8N9//Qj2hs3kyct86oKy+tSMNftmI0hgjvgYn
	 +aVyr/vm25NYZKsPeAleGt+FkNWM3vZ6C2oRTmouWhn9mK26vvbBbobTq7eiyAQQC6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaKEsjSp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D878606A31F
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaKEsjSp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87E831F000D9;
	Tue, 29 Dec 2026 15:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798557972;
	bh=p6pIgNDirlJbsRxdYg6PhbkFPbFW8UCSX8EeZ66cSlM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iaKEsjSptvk3a0zX5txnRbWhh+EWgM+3DSg2WDzoMZtsQWoXlfSr3+5Wv+58PzEEX
	 qxDJ8MMCuxYIZdYXTBJ2ZCAaB2vRSu//FrpAdyEQtZ73tQ+ZpTsOwH5k78MkrBKV3S
	 /3w4y+ol9HfTuLYjQtR3g+PgY5IfVLHvMWfZzNxT0H3aiV7FdJAgtGnZZCEuwizBkr
	 ONS32yraR73npzXPkqtrb2b/TwBcVBHpCKW5cu4PsGXmiRD20sRLu7fJepnzUcYzRB
	 FeTZcmOCgKlNsx3y6+pEsqAGJ6wMgz+O2BQufudwpRjsgLoQX3jW4HhA3FE6XhKFmO
	 R3PWALEojE1Mg==
Message-ID: <sashiko-outbox-291729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 24/29] dmaengine: txx9dmac: route callbacks via
 channel BH
Reply-To: sashiko-reviews@lists.linux.dev
To: "Allen Pais" <allen.lkml@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <0cea0628238087f0e56715289f1da0991c128303.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
 <0cea0628238087f0e56715289f1da0991c128303.1798555165.git.allen.lkml@gmail.com>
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
Date: Tue, 29 Dec 2026 15:26:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: txx9dmac: open-coded container_of in
  txx9dmac_chan_tasklet()
--

commit c45ea5eec0e9ec6b2cad7e78d9e8fd60d9347a8c
Author: Allen Pais <allen.lkml@gmail.com>

dmaengine: txx9dmac: route callbacks via channel BH

This commit converts channels with dedicated interrupts in the TXx9 DMA
controller driver from per-channel tasklets to the dmaengine channel BH
helpers.

> diff --git a/drivers/dma/txx9dmac.c b/drivers/dma/txx9dmac.c
> index ecfaa6a765167..bbcc4a767a648 100644
> --- a/drivers/dma/txx9dmac.c
> +++ b/drivers/dma/txx9dmac.c
> @@ -596,13 +596,13 @@ static void txx9dmac_scan_descriptors(struct txx9dm=
ac_chan *dc)
>  	}
>  }
> =20
> -static void txx9dmac_chan_tasklet(struct tasklet_struct *t)
> +static void txx9dmac_chan_tasklet(struct dma_chan *chan)
>  {
>  	int irq;
>  	u32 csr;
>  	struct txx9dmac_chan *dc;
> =20
> -	dc =3D from_tasklet(dc, t, tasklet);
> +	dc =3D container_of(chan, struct txx9dmac_chan, chan);

[Severity: Low]
Can this use the existing to_txx9dmac_chan(chan) helper instead of
open-coding container_of()?  All other struct dma_chan callbacks in
drivers/dma/txx9dmac.c already use to_txx9dmac_chan().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798555165.gi=
t.allen.lkml@gmail.com?part=3D24
