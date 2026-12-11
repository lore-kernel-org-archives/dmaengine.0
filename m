Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017587;
	b=iJwhxRhrf10p+EkfJfYEUOS4DBHCw7XzlJJUNrdIlTYmIHf9IvEuRo57/PjUnkfynDoN
	 Q8QknjgeovnjWjNeERYuyrNlHESg7XQ/Nf0u8x0gCFkN+yRuTvWcNAUSDLrwen5mNNyiX
	 cEoL4hcWLuyxzW3rqWw0CGK4YTaeCJk1UXEdm8NHPBleKeDQn9BGMYWUktRJppcEvZa9g
	 T2PaQ5unIeuHjg2AwdtW7KeUEgZk9HRZEOfkEe/Zkx/9ByG8rkgXklCi0ly5kYQ+GkIFo
	 1DIur9J9kJvKyj+6dTZVRCETI+fxWex0i77lqeMPCwLqBL86ykA9U7N7PInBEarUQxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017587;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r7spw1tUrx6r+nRnzwBG/mfI5J3uwQYjxBqkLQZ6KTw=;
	b=vkMHeR9IaO5sRiamMF9iErY1H3qij32xJftZAHqDvex3zBMqyf+ZgiQTUteJsZ7Y5ZTY
	 Sou12KhRMtkKVu/m43kzPlq0jcLJmH4gwLbsn/5GWggsY01lcpNBNg6464sp9hZdeGZ0b
	 5ZWFFiLaXPGyNHPGTnITpHbQ1SeV28kFyWnagV0a1RTxMa9qN38JA1A2esJKQZfQ4Ns7/
	 paaZt7jt8r6FTZRM957Tn6dG+fj9MpyQH7pUjh1y8kBmOxafV2RI7rsNF1VxZ6CwDF1LM
	 aCn393ag8Wtnztaa9UGwT6TWd/tPhhskN0kJAkZHphOgxBdC5rsz2zGmlzePC4s8J+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lON3SJaC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE96606A33A
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 19:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lON3SJaC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF24A1F01566;
	Fri, 11 Dec 2026 19:33:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017587;
	bh=r7spw1tUrx6r+nRnzwBG/mfI5J3uwQYjxBqkLQZ6KTw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lON3SJaC7lBg4SKc3Ai6F6jPcB/RIUyCqxHryRCqko2a/M5fx5tBdtLgoV80cP1P3
	 v/JbMtw/FxVyVDWhS7olpRrUZ2BlXKkYTllKJDQv00vABDZFWNAp0SxqQL2I0NH9QX
	 3ecmzD6xX7Ti/8PeW+XZYogyrBS9GydqpCR2/AAYFwkAdt7+Q1jKlKRCEs9sAdvsPA
	 w5DiRro9A2/4tJqYl8iwR2wcthi/v54JNH992QBgRkFDJc1kj8xUuh9ByuOt5EOFo4
	 AEhUOt6kDdvKoC3uvB2an3dqCYLd5KEtOx/3UZI7gV7cScAivdbRY/0zfovZkPo2hT
	 fM+R9Xy47WMvg==
Message-ID: <sashiko-outbox-264415@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dmaengine: lgm: request the IRQ after the channel setup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211192159.2238842-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211192159.2238842-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Fri, 11 Dec 2026 19:33:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: lgm: leak of d->wq when devm_request_irq() fails
  in probe
--

commit d2fee52089b8239634e9cb9d20c137f56008f9e0
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

dmaengine: lgm: request the IRQ after the channel setup

This commit moves the devm_request_irq() call for DMA_VER22 controllers
from ldma_init_v22() to intel_ldma_probe(), after channel setup and
ldma_dev_init().

> diff --git a/drivers/dma/lgm/lgm-dma.c b/drivers/dma/lgm/lgm-dma.c
> index fb024946c8cff..2f72f94007d27 100644
> --- a/drivers/dma/lgm/lgm-dma.c
> +++ b/drivers/dma/lgm/lgm-dma.c
> @@ -1445,11 +1445,6 @@ static int ldma_init_v22(struct ldma_dev *d, struc=
t platform_device *pdev)
>  	if (d->irq < 0)
>  		return d->irq;
> =20
> -	ret =3D devm_request_irq(&pdev->dev, d->irq, dma_interrupt, 0,
> -			       DRIVER_NAME, d);
> -	if (ret)
> -		return ret;
> -
>  	d->wq =3D alloc_ordered_workqueue("dma_wq", WQ_MEM_RECLAIM |
>  			WQ_HIGHPRI);
>  	if (!d->wq)
> @@ -1694,6 +1689,13 @@ static int intel_ldma_probe(struct platform_device=
 *pdev)
> =20
>  	ldma_dev_init(d);
> =20
> +	if (d->ver =3D=3D DMA_VER22) {
> +		ret =3D devm_request_irq(&pdev->dev, d->irq, dma_interrupt, 0,
> +				       DRIVER_NAME, d);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Does this return leak d->wq when devm_request_irq() fails?

Before this patch, ldma_init_v22() requested the IRQ before calling
alloc_ordered_workqueue(), so a failure returned before d->wq existed.
Because d->wq is not devres-managed, returning here now leaks the
workqueue and its WQ_MEM_RECLAIM rescuer thread.

Switching d->wq to devm_alloc_ordered_workqueue() after d->chans is
allocated and before devm_request_irq() would ensure devres frees the IRQ
before draining and destroying d->wq, and before freeing d->chans.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211192159.2238=
842-1-yuanfuxie@stu.pku.edu.cn?part=3D1
