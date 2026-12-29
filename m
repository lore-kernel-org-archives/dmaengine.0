Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557298;
	b=PhGFhE09YfxqbOP/byk1+CWWyJ1wqrAnnC5c7lXZkagjwRd4Bry620LF0cBTSU31+noI
	 xocwyKJc9DXH488HUyV/6Y3UAIW2Bu5Absuhbqrem3zUBhiuKjh+pHr0LcBHS2LkIP3L8
	 l7/iO6lfYBJouCA5MDoXwytFVj26DMv+yqcYNF5iNhNbXVpZwUVKEml/vZwkiqzfCv00d
	 Vs0bSdkk8MlASu4PrT9q8uRujb4hmXHr8cqFivI5YjyN415ZzD+xY+VtYtZuNI/PwdFUu
	 l7GKzoawZgz/6hV0OaLpurVG9CjHIcVB2agyEwUB1Jpbq4vKq7wDpBIOHa96aCAk4zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557298;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=25M8HE/QcAsUzzF/G6KlGWLzCnd8Px4ZpJ/+aDSFghE=;
	b=SY6h4sF8jK4mQDDTA/QkKG83HvQNX37Ep9lhh/Vva8eI4zrai32otD3ssFDtuuukizrp
	 2L4eZ19e7rUuTTdVJSZsrBzuV6UNZn7q+Oplvwtb5N1ztux19cQCGZLWc5k0F+tfvXp37
	 bgul94TqylR2H/qFMQCe9meGraY0hRQBhI0jM9cfRmNEOPRnbddo/V4QlPgF11xWB9J9u
	 8zoL+D5kvBVNgIyVUMlPelAY+K+EhgazIQfxMcZgeV/vsTFB+MQhf2riQrpC2+IDQE4Qu
	 aSi4xG53oGlHUwNb5ln73k2rY2h8Ve4GD84vJieIm6mTcQNxL3eL0wV1bEaI3X395Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WF6QyF9L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C71606A31F
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WF6QyF9L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 214C31F000D9;
	Tue, 29 Dec 2026 15:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798557298;
	bh=25M8HE/QcAsUzzF/G6KlGWLzCnd8Px4ZpJ/+aDSFghE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WF6QyF9L08kzo5Af8J8hhaXbyDcRWatKPAayWHd8+TT8SUBN0tJz5OGRlf5A9uPWE
	 /zkaHXXr0HZE8gEAXLnBXl0+ctWQwPj3eS8peeCEQaFSB3s9LrGAJpyIayVMEEnJFO
	 y9nxa7rY/zRIsgRwUOLMLXJGZJkximO5g4uz666tmruiCiaOUVv+QQ/X7w1HEfvY/8
	 VJJwvatV26mOthTRtcjki+GTvLoLDPeTMY4Ui0KS9Ob2tdg9dmPfujUjAO3ujc+EKJ
	 CcEK/iBUqkcVPB7QXdnZEwjWkB+7ch/KpvJMv1CgMOhIj9HnMlExhDxZYx4a2yWTmU
	 nE+cFy3sW/q0Q==
Message-ID: <sashiko-outbox-291696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 15/29] dmaengine: nbpfaxi: switch callbacks to
 dmaengine BH
Reply-To: sashiko-reviews@lists.linux.dev
To: "Allen Pais" <allen.lkml@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <b04b5c7add88b51df07320d18dff6e17d4980362.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
 <b04b5c7add88b51df07320d18dff6e17d4980362.1798555165.git.allen.lkml@gmail.com>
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
Date: Tue, 29 Dec 2026 15:14:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: nbpfaxi: open-coded container_of() in
  nbpf_chan_tasklet()
--

commit 52400e3a82c8c5d6f12f0ae345cd4084dc444ee3
Author: Allen Pais <allen.lkml@gmail.com>

dmaengine: nbpfaxi: switch callbacks to dmaengine BH

This commit replaces the per-channel tasklet in nbpfaxi with the shared
dmaengine bottom-half helper.

> diff --git a/drivers/dma/nbpfaxi.c b/drivers/dma/nbpfaxi.c
> index 744cd14d78725..cba397360f0f7 100644
> --- a/drivers/dma/nbpfaxi.c
> +++ b/drivers/dma/nbpfaxi.c

[ ... ]

> @@ -1125,9 +1123,10 @@ static struct dma_chan *nbpf_of_xlate(struct of_ph=
andle_args *dma_spec,
>  	return dchan;
>  }
> =20
> -static void nbpf_chan_tasklet(struct tasklet_struct *t)
> +static void nbpf_chan_tasklet(struct dma_chan *c)
>  {
> -	struct nbpf_channel *chan =3D from_tasklet(chan, t, tasklet);
> +	struct nbpf_channel *chan =3D container_of(c, struct nbpf_channel,
> +						 dma_chan);

[Severity: Low]
Could this use the existing nbpf_to_chan(c) helper instead of open-coding
container_of()?  All other dma_chan-to-nbpf_channel conversions in this
driver already use nbpf_to_chan().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798555165.gi=
t.allen.lkml@gmail.com?part=3D15
