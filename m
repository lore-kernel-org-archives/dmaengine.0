Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635556;
	b=2NxN509CLPSxeopHgNDitYT7AwXdr0JwfBQdBhHzLlWMAKgSRIUM8H9DIEALi2yp+61l
	 UPzOq4mvmjOZgEIjm/IxJpTLno2/2GZd6RJQeS8KUolTtEN0xjF0VXo+cw+5qlkndFOBd
	 zwnC+4Fmn2UCenlPDQOEA0mo6gKlYSWHHe49TL4Db7gpp9VqcX7yUQHXTzDIAuH9h5Sns
	 kN1vI6Zk6iMyL8t/xAPO/EO+VIhrOxfyU4VF54NiTSjuGyjbWYO3+Pmrjxz7ewJBPLtIW
	 UEm5hU3uTXnNPm9ELToFKN2y0voWZ7CUNSJqkRw8ZVOYww7oxF/exwSoVWLewvmwq7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635556;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=DqYGbyPC5NYNuGNnB9uEHAvb4lx45dosZGn80yPlTl4=;
	b=THbcrwdshI4PKdqNpAL7nPKi2C9iDAGlsyt+z2XcuVkHe245BHouwcALd85sddjPXa3n
	 mIo7B81kZK7VzQXcDVug6svaMRaSnHWSZ2Sa+yQUB5n5eNpttqaSOapc582rVmRG3/0Hv
	 8Kxv3m+2igBHvb4j34REJ6nDBBKS7OFA8L/5JJs7wwBH++sbdSmnkxgVNAWg5VVYsU6Z7
	 K7Ugx5VISeYM8iFWzFMOYKKP17zlrwl+eG7Xhsrl/jgxnMJJN/8YNFW+29KAxLLij78Rg
	 VyMgJkKpxsBRN1NCLYwr8hEZ8CcP5o8PmDfIUBOcevI9FrhsrMQ91BKAFWvUZsJPfOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0hO2ih1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAAD606A31D
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 09:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0hO2ih1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9F751F00936;
	Mon,  7 Dec 2026 09:25:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635556;
	bh=DqYGbyPC5NYNuGNnB9uEHAvb4lx45dosZGn80yPlTl4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q0hO2ih1VBrAztLxpjsRvrrojEuRAsUDeuQxr6SH93vThUTeqHCCneijlJmyrAaGq
	 DCV2RkE0rXvAIHzH0O91FiGKFOo33UzzBQqbycMdzl5ASOgllcGu+WiYNNYMDIjOhj
	 z4kmpxWKIOH3qFh9ceIvl50lSv3eEShsJBHmRdVko/xrIcPdf7w66voM+Iant9rrey
	 5Q48/gcCoYQtK+wpZQIWveYGvZHM8YUsqbpaqzfDgH7sr81eIYASGXExzq/9LrtRZF
	 E50mMHVqHJRJSEM2TI+ub38t5Fu9xHcfLGgAVwVUzkvxI++gd7oO2BrzYeLD5thjvL
	 WkTZWrNdl/AMg==
Message-ID: <sashiko-outbox-253692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] dmaengine: loongson1: guard issue_pending
 against empty lli_list
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wang Haoran" <haoranwangsec@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <179663395238.19732.16259198951903543691@gmail.com>
References: <179663395238.19732.4617208337571372786@gmail.com>
 <179663395238.19732.16259198951903543691@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:25:55 +0000
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dmaengine: loongson1: early return on empty lli_list wedges
  DMA channel
- [Low] dmaengine: loongson1: unreachable empty lli_list guard and
  misleading Fixes tag
--

commit d91dccfa72db3f60ba88c5a27fe906366d4256ac
Author: Wang Haoran <haoranwangsec@gmail.com>

> dmaengine: loongson1: guard issue_pending against empty lli_list
>
> ls1x_dma_issue_pending() calls list_first_entry() on desc->lli_list, which
> can be empty and returns a wild pointer instead of NULL.
>
> Use list_first_entry_or_null() and skip the transfer when the list is
> empty.
>
> Fixes: e06c432312148 ("dmaengine: Loongson1: Add Loongson-1 APB DMA drive=
r")
> Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>

[Severity: Low]
Can desc->lli_list actually be empty here after commit "dmaengine:
loongson1: reject zero-length transfer in prep_slave_sg"?

That commit rejects sg_len =3D=3D 0 in ls1x_dma_prep_slave_sg(), and
ls1x_dma_prep_dma_cyclic() never queues an empty lli_list either.  This
makes the new guard unreachable, and the standalone Fixes: tag risks
backporting this patch without the prep_slave_sg() fix.

> diff --git a/drivers/dma/loongson/loongson1-apb-dma.c b/drivers/dma/loong=
son/loongson1-apb-dma.c
> index f06e03309655e..6a279f2703b87 100644
> --- a/drivers/dma/loongson/loongson1-apb-dma.c
> +++ b/drivers/dma/loongson/loongson1-apb-dma.c
> @@ -481,8 +481,11 @@ static void ls1x_dma_issue_pending(struct dma_chan *=
dchan)
>  			struct ls1x_dma_desc *desc =3D to_ls1x_dma_desc(vd);
>  			struct ls1x_dma_lli *lli;
> =20
> -			lli =3D list_first_entry(&desc->lli_list,
> -					       struct ls1x_dma_lli, node);
> +			lli =3D list_first_entry_or_null(&desc->lli_list,
> +						       struct ls1x_dma_lli, node);
> +			if (!lli)
> +				return;
> +
>  			ls1x_dma_start(chan, &lli->phys);
>  		}
>  	}

[Severity: Medium]
Does returning early when lli is NULL wedge the DMA channel?

vchan_next_desc() only peeks at the head of chan->vc.desc_issued without
removing vd.  Skipping ls1x_dma_start() means no completion interrupt
fires, so ls1x_dma_irq_handler() never unlinks or completes vd.

Every later ls1x_dma_issue_pending() call then hits the same empty
descriptor and returns early, stalling all subsequent transfers until
ls1x_dma_terminate_all() runs.  If this guard is kept, it should unlink
and complete vd before advancing to the next descriptor.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179663395238.19732.=
4617208337571372786@gmail.com?part=3D2
