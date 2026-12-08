Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747143;
	b=4yBY7jqtM+pC3Lypb56jnys2YOpM3v5zCeg2T23ws7W0pHJlqIRmIhBOtnZ9rEt8fPC6
	 RyyesXCehnVvMwZ49u96CBe3HHzr3KwCj91u1ooSUZNqjqplbUuSh8BE42CiF/vo12M4S
	 GFctdsxAQK0jn6sB5ZglEQEiuQXT6Ft4YovA+pgnukCLmBFbK41UdJICPq95VUuz4cxro
	 qgw1KvYA73MfuaKDGae2t6Po2cXlKxB0gqxVYRt7v/rWhphsmKdd6zYtJlryliIHq0Kvy
	 fT8wHs4Fg92JmSTfyFau+2ahuYMqPgaiBvCs3ffv45wmHSD2xx11h+YBE+ApbUMjDMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747143;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=byXEl6TnqfmB6ssGl22zVyeoyYsxuXG1eQ6BOEZISDA=;
	b=x9H9Q4DwSBMAwqK1T1pC0GJ5iXvtBaaWGFhPXoWADM/UyUvU34gCE2dROOAZ5YYxdIu4
	 bfLoExoIvIZPZTBwffcF0nKHfZ5jJOHwtEGLcVVpCayN0hwJxv0LwFuA3useilvqBeymj
	 RUWsRIot2uPDCoq4x1mUKu4W2NXnoHNj3CFL8KIEo6dilZwuYcO7z+7qt35qSgV89uOa/
	 nhKdVoT88CiwiDjJobWZAGWrdWl9GDNqGcrXvx+AiYMAzWV8MONMLNSWoU3/7WiImHvKg
	 oylotvGcQqDpFVXrfD+9UPdnjBI6G5jS9tBZrFWJXjx2dzbwAKgDvDagPvd1omjDOIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I70btPDw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F58606A31D
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 16:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I70btPDw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56DF01F0092B;
	Tue,  8 Dec 2026 16:25:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747142;
	bh=byXEl6TnqfmB6ssGl22zVyeoyYsxuXG1eQ6BOEZISDA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I70btPDwqDouYGqeebY6Cj/IQnLI9keK6Vuz0fSPb+BmESu84b+8s2pWqomWfMI13
	 a8v8t3TgTZbxK0OQzzbQtIAnH753ua0Gv/DyVLsFgWFPxy4nm4h73hiJHzkQiL/XxL
	 6u9F7Qz0pXn2vcVWiF0y7sjXo9YFGxyPdjIWuHaIJ+2fAIJzVjqBTmACXJQUE8Uh3T
	 1tJNKgeC+qfZHyVZH0DTZGuRNcxyR1qGo8zLnI2CHdU4D4FENEQ6JJVsTl9m7iha0K
	 Ne5Cd4mypneigfCZo/Lcz9NXEXW8x8D2j7oBzyVfv1Z15HXyrVSiXytJntZtd8q6ku
	 fBLhV/oYBLs1A==
Message-ID: <sashiko-outbox-257020@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 26/30] dmaengine: plx_dma: use channel BH helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Allen Pais" <allen.lkml@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <d1e4dbf9f82b3455522d8bba07c89ad23184d18c.1796741956.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
 <d1e4dbf9f82b3455522d8bba07c89ad23184d18c.1796741956.git.allen.lkml@gmail.com>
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
Date: Tue, 08 Dec 2026 16:25:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: plx_dma: open-coded container_of() in
  plx_dma_desc_task()
--

commit 44efa1892a22f4d5bd2d378d3349d0de2f8939ac
Author: Allen Pais <allen.lkml@gmail.com>

dmaengine: plx_dma: use channel BH helpers

This commit replaces the driver's tasklet_struct with the per-channel
dmaengine BH helpers so descriptor completion runs through
dmaengine_*_bh().

> diff --git a/drivers/dma/plx_dma.c b/drivers/dma/plx_dma.c
> index 409898e92c320..00187327e86af 100644
> --- a/drivers/dma/plx_dma.c
> +++ b/drivers/dma/plx_dma.c

[ ... ]

> @@ -241,9 +240,10 @@ static void plx_dma_stop(struct plx_dma_dev *plxdev)
>  	rcu_read_unlock();
>  }
> =20
> -static void plx_dma_desc_task(struct tasklet_struct *t)
> +static void plx_dma_desc_task(struct dma_chan *chan)
>  {
> -	struct plx_dma_dev *plxdev =3D from_tasklet(plxdev, t, desc_task);
> +	struct plx_dma_dev *plxdev =3D container_of(chan, struct plx_dma_dev,
> +						  dma_chan);
> =20
>  	plx_dma_process_desc(plxdev);
>  }

[Severity: Low]
Can this use the existing chan_to_plx_dma_dev() helper instead of
open-coding container_of()?  All other struct dma_chan callbacks in
drivers/dma/plx_dma.c use chan_to_plx_dma_dev().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796741955.gi=
t.allen.lkml@gmail.com?part=3D26
