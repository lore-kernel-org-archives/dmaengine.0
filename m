Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745119;
	b=um3Y0wKmtHf5CPYNeVCxtNht4HZci8vqUHh/y7fddxGHcopa6bs+IrsxHdAgGLeygTKU
	 4oomA7NPLUU0wbdxAXMJQYEon5G4grXta9yqLzNwGQ36ZBHuVvdiU52FGvAt0nzOyAmaq
	 Pu26l8WJANWkWZcrNiqZCwGtNFTL9CydMWDayNci5qVvzR3oQHY1R2TSFLeT4X2J47zEQ
	 gsXYYUdj9Ch+9iuUZ7Oo8+R9eJHzsPgofufVwIyKG/ErsbSxqfPyRFlNjz4gwQDhbghBU
	 jFQdgRXKunMYl5CIuxH9ECPQ9aYs4QTtyddgnjRGrd/hs/x7ZFuv/gWXrkv7BvhiqVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745119;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ygx1x/6NHAuO8MEc2PHDokNA4F6qxIZON93VRJguu2A=;
	b=sC8Nj/7V0xwd9R+9+3PVSqZ50ts4BH0uxQ+1LVFfqOGikfNruHOIPGILx/wrBqIuVhev
	 nmZU2qjyUEe9FO61i8z31MGOEunoAk9BexloPfBPzpHEVItusYQO3nyAK1XJhdggrkE7p
	 8U/Q9Ns/n7lnPn66HDJ5xEtUcbfTRtZ+5EpPtw3k/QIKWZdKFHARokg/m5KTC9HdNF8i5
	 KWJe29085niJzbGWZwstjXVbZLqmjZosqScHy2rZcHcss0Mj82TUUPrJLIRcb7lY3aVL2
	 LY8KX/MN6+cW1jkkL9i4zxCPPp9P/Mbz7dIDqRt4ir/X6Eqo+XJOBHzBPBay0B5JdLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GL7LYk4y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A50A7606A31D
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GL7LYk4y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2111B1F00936;
	Tue,  8 Dec 2026 15:51:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745119;
	bh=Ygx1x/6NHAuO8MEc2PHDokNA4F6qxIZON93VRJguu2A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GL7LYk4yviyR4PxYztnSdAqPsx/QwZYv0V0+EZy9hbSR6+mbJKT/rsCUrxfswunft
	 bwJEc7UV/MrGHhn0HwV+Mt8looEycxn47RiQzhKa6i/Q++jmpts/exm9Nx5eE4VEoy
	 gvZ+WCoiknmd7UvxjcW93nTVwlJpg4TGrOKnOC+nk3ffNheOag8ET7TpT/Q2Pg7ckr
	 J4ShbTwfDGN5xbzKfEH+g9BikxIfTtubOO25aDJ/Lt0Eq4HeKXufWuiZ/fzsHmdfdR
	 2jLyS9enO9KL8UNGINtgkmPdLbRg4n8b/rNUaVsx3J92TTgsJYiM9rhMPCiY1mMKLR
	 DlNg0+TsnoW1A==
Message-ID: <sashiko-outbox-256948@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 11/30] dmaengine: mmp_pdma: replace per-chan tasklet
 with dmaengine BH
Reply-To: sashiko-reviews@lists.linux.dev
To: "Allen Pais" <allen.lkml@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <51f362a80d20063622790900d6679e6f4b754b4b.1796741956.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
 <51f362a80d20063622790900d6679e6f4b754b4b.1796741956.git.allen.lkml@gmail.com>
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
Date: Tue, 08 Dec 2026 15:51:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: mmp_pdma: open-coded container_of() in
  dma_do_tasklet()
--

commit aabf5ddbf7b4395f109f68ee63bb18b21496974c
Author: Allen Pais <allen.lkml@gmail.com>

dmaengine: mmp_pdma: replace per-chan tasklet with dmaengine BH

This commit converts the mmp_pdma driver from per-channel tasklets to the
shared dmaengine BH helper.

> diff --git a/drivers/dma/mmp_pdma.c b/drivers/dma/mmp_pdma.c
> index 8abd24e2ffc74..a5fbe403dfb38 100644
> --- a/drivers/dma/mmp_pdma.c
> +++ b/drivers/dma/mmp_pdma.c

[ ... ]

> @@ -1045,13 +1044,11 @@ static void mmp_pdma_issue_pending(struct dma_cha=
n *dchan)
>  }
> =20
>  /*
> - * dma_do_tasklet
> - * Do call back
> - * Start pending list
> + * dma_do_tasklet - BH worker to process completions and kick pending wo=
rk
>   */
> -static void dma_do_tasklet(struct tasklet_struct *t)
> +static void dma_do_tasklet(struct dma_chan *c)
>  {
> -	struct mmp_pdma_chan *chan =3D from_tasklet(chan, t, tasklet);
> +	struct mmp_pdma_chan *chan =3D container_of(c, struct mmp_pdma_chan, ch=
an);

[Severity: Low]
Can this use the existing to_mmp_pdma_chan(c) helper instead of open-coding
container_of()?  All other dma_chan conversions in drivers/dma/mmp_pdma.c
already use to_mmp_pdma_chan().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796741955.gi=
t.allen.lkml@gmail.com?part=3D11
