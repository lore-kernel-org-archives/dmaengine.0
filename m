Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557631;
	b=wMOi1XRsFPpjq/D3nCaTlA2oS9/EO1ic+ozNWSNJqixIPyzIWxox1tsk1mXg+P3BrGh9
	 OMls+Kf9Gy8GIjJemjUAkB5WoxZBx5pda5JbQisQVmY0moRAeNkoSCSW9MMOkpleDwVEa
	 GdknXBUD7lz5Jl1XEFxB8JO4Z5YU5EYt3bEGxtFeZrICjQ0d0tlbr770ZVaR7SObACJdw
	 0/e6a897xzW14/zQqyA9Va6gqwKCKNsuEPoDMmEffJk0ZpD/dGDJnMZcDi9nn7hz24gCh
	 HOUjo+ZJLDB5tPOSDqK0VCf6pmpMOWv9trDvDTpPi+XmLFo8u+5U8HPnOWHUFhJNZfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557631;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WZUN+89MRHMZTGBr+B9Cd6pRPsGhtHndwotTnBITwsA=;
	b=UxP2oQ5ss/KzH5dySdrfCv82pBfTLW1alBweFG22/PIEtz2nQEahrEVB17riS/PNvrGw
	 UwGEqGsD+L0hhhUhpFHPOR7sabZGHrrTcaUoAm21nSXoWD4t92gu4MyCL/A4sszY20XUk
	 KBuExGgI+sGxtOATxzcBdej0hCk05Q5uT3sGYTXdotNK3k7cMC7l5WRzDtZjjeLmBuSGI
	 MR1fyPRHS/gerJ27Z8/+UuAh4uiRZN4ScuL5imCz5RdKCqZQVYfwojUQBsmkqfH8YDTZ3
	 aQsrUSvnJooLWWqbJzJvrBmL/C/4dFuNqywWgox9boaOndZs6cIln/dD0u2eLXF8qbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpS1E4I4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650FF606A31F
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpS1E4I4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA68D1F000D9;
	Tue, 29 Dec 2026 15:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798557631;
	bh=WZUN+89MRHMZTGBr+B9Cd6pRPsGhtHndwotTnBITwsA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KpS1E4I4gI5OfqiA1I8IwCdAA+3IxbBcvsj0PtNuyWB/A4GHHIwP+Cl2zJXXpk/v5
	 6maPTs1dNAvwgpyaM2JcOili4AF0DoEvdc8RltSb5kck4vhtg91g3jTcXv6zXfpgTe
	 n9g0us+tepGQ0vddcB1lQBr6Xs4EfCW9nQvD4NBYQx199iTL11JPv6vym2wfjgeqPn
	 2wzxxWkKj0kEDTqCZX9vC5dS3eU5h9mi7yNhzqTXk6zjNw/t3JNZCVDGg6YZ2ocpjv
	 Q8fyp7JjHxeZnrrNOX73UN+gsJrsgPgoPTP3qtzt1LUvfXiUdL2UUsckWStHUZYBoC
	 39+NQlBwtlXew==
Message-ID: <sashiko-outbox-291711@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 06/29] dmaengine: ep93xx: hook callbacks via
 dmaengine BH
Reply-To: sashiko-reviews@lists.linux.dev
To: "Allen Pais" <allen.lkml@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <2fb49bd0c3a5f1b86987e40833412e862abfd7b0.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
 <2fb49bd0c3a5f1b86987e40833412e862abfd7b0.1798555165.git.allen.lkml@gmail.com>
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
Date: Tue, 29 Dec 2026 15:20:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: ep93xx: unpaired dmaengine_init_bh() contradicts
  commit message
--

commit 0cc7b0008fdc60ec086abeb56bb38afcffdb20d7
Author: Allen Pais <allen.lkml@gmail.com>

dmaengine: ep93xx: hook callbacks via dmaengine BH

This commit replaces the per-channel tasklet in the ep93xx DMA driver with
the shared dmaengine BH helper.

> diff --git a/drivers/dma/ep93xx_dma.c b/drivers/dma/ep93xx_dma.c
> index cbfe74fc8d71e..89439a58cf104 100644
> --- a/drivers/dma/ep93xx_dma.c
> +++ b/drivers/dma/ep93xx_dma.c

[ ... ]

> @@ -1415,7 +1413,7 @@ static struct ep93xx_dma_engine *ep93xx_dma_of_prob=
e(struct platform_device *pde
>  		INIT_LIST_HEAD(&edmac->active);
>  		INIT_LIST_HEAD(&edmac->queue);
>  		INIT_LIST_HEAD(&edmac->free_list);
> -		tasklet_setup(&edmac->tasklet, ep93xx_dma_tasklet);
> +		dmaengine_init_bh(&edmac->chan, ep93xx_dma_tasklet);

[Severity: Medium]
Does this leave dmaengine_init_bh() without a matching dmaengine_kill_bh()?

The commit message states that dmaengine owns the teardown mechanism, but
the dmaengine core never calls dmaengine_kill_bh() automatically on channel
release or device unregistration.

The kernel-doc for dmaengine_init_bh() in drivers/dma/dmaengine.c requires
callers to call dmaengine_kill_bh() before the channel is freed, and
ep93xx_dma.c adds no such call.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798555165.gi=
t.allen.lkml@gmail.com?part=3D6
