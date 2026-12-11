Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017796;
	b=z9lLCoN3UUQH7KjYuebUrQltVgBpU3VdpXs2Q1Bybz4TFOuoGg+d31TJG7xl0SmzqIOE
	 2Ji+nt1sZopVpRhpc3v4e/oiXmvoGdAns0dJyD626PUVj1x6rYjfYW8GDx+txOoJy/1xp
	 rdHKQHFp/tG0Y5PzvMKDI9pWQExBcViluT3Y8QcAW4oO3zuoJrVaIVDm2wXDALwGExuz6
	 jcQUezA10g4kIU1pbyKLtEAXVAfxelshuEPRS41w6QVvlZNoWVTQfY81ZOkSHD9Vp6E6R
	 tUymla9N4W5/j5jtgXbuhi+xcHN/7ChlOO4F4aDzeRaA+yAy4L0/9prfVysqbNFU3AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017796;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iGfwT+VPOb4OwNNXCLFTfk8tqLlFbqgYTA5y1Me9CME=;
	b=GaXpOtPqNNZE8H0/1nBCEITkvL0tlC6KkAimC8p/A4Y9zwtKGVMaPR434GHTHG62ZJqA
	 luDdi6+LWOD9+PkALTGXguXOSbt+pLx9zeNeNbLQm7xbq2n+KMu+ybsVu53fcdTluMt0E
	 MPTWHIx+zoxt/AEN8EIU11NBFrmpQcfKEt9Dw17DAAZLADp9MCrKtai1gmbKOKIBZ4Z+J
	 dkE2xnB9kYvomMGugaGw1Pl8bVHVvWmdqfsO5PFLnQXkGd23p7o5Y+9ZbYn8pFa0hWxQ6
	 hxWQdxGdkKBtGv/F83jiqZVNAUQprmyS8k/6/IIm6vkJ9W9pvTRGcx6BPoiNjGr2ekw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mti2P61W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B710E606A31A
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 19:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mti2P61W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F72C1F01562;
	Fri, 11 Dec 2026 19:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017796;
	bh=iGfwT+VPOb4OwNNXCLFTfk8tqLlFbqgYTA5y1Me9CME=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mti2P61WCVNMLh7VeJOy8SWUwdMGCKO5orq9rjckNSWOj6XWDgbt5ZWkcvsMXN+Cq
	 tmeChsy/ccaRMxMJnAx1DjV12x3SEzjZ7LbdfJmxXL93bEsaGN9HzFe3B87c/zpAV8
	 uFwB6h1Q00oZuapPcDofDcldQURUfIRKp6RqkYBSepWfEoVxk/vLw+OWPjCW4+WfPc
	 /A97ibiq5NJ8e2gAVKN3sj8HFO+0oDP8RvmBuTXkQLj0ESyN618GtpZ2WY1HnPTpwP
	 f30CBNqwiT1QptZfB105tTxYan4lbrW17FDEB2rngCJEEKJsr2l8ahKauFn2a0oUSP
	 DH+nUyEazX7Jg==
Message-ID: <sashiko-outbox-264428@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dmaengine: mpc512x: request IRQ after channel setup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211192227.2240386-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211192227.2240386-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Fri, 11 Dec 2026 19:36:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: mpc512x: missing tasklet_kill() on probe error
  paths
--

commit 7d66c10af298517366ed758691afea684c8ab385
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

dmaengine: mpc512x: request IRQ after channel setup

This commit moves the request_irq() calls in mpc_dma_probe() after the
lock, channel list, and tasklet initialization so mpc_dma_irq() does not
run against zeroed state.

> diff --git a/drivers/dma/mpc512x_dma.c b/drivers/dma/mpc512x_dma.c
> index f67421f2d6d3e..094d420d1aa91 100644
> --- a/drivers/dma/mpc512x_dma.c
> +++ b/drivers/dma/mpc512x_dma.c

[ ... ]

> @@ -1012,6 +995,23 @@ static int mpc_dma_probe(struct platform_device *op)
> =20
>  	tasklet_setup(&mdma->tasklet, mpc_dma_tasklet);
> =20
> +	retval =3D request_irq(mdma->irq, &mpc_dma_irq, 0, DRV_NAME, mdma);
> +	if (retval) {
> +		dev_err(dev, "Error requesting IRQ!\n");
> +		retval =3D -EINVAL;
> +		goto err_dispose2;
> +	}
> +
> +	if (mdma->is_mpc8308) {
> +		retval =3D request_irq(mdma->irq2, &mpc_dma_irq, 0,
> +				     DRV_NAME, mdma);
> +		if (retval) {
> +			dev_err(dev, "Error requesting IRQ2!\n");
> +			retval =3D -EINVAL;
> +			goto err_free1;
> +		}
> +	}

[Severity: Medium]
Can err_free1 or err_free2 leave mdma->tasklet scheduled after mdma is
freed?

With tasklet_setup() now before request_irq(), an early interrupt on
mdma->irq can schedule mdma->tasklet in mpc_dma_irq() before
request_irq(mdma->irq2, ...) fails on MPC8308.  free_irq() does not
cancel a pending tasklet, and err_free1 never calls tasklet_kill().

Because mdma comes from devm_kzalloc_obj(), returning an error frees mdma
and unmaps mdma->regs while mdma->tasklet may still be queued or running
mpc_dma_tasklet(), causing a use-after-free.

Calling tasklet_kill(&mdma->tasklet) after free_irq(mdma->irq, mdma)
under err_free1, matching mpc_dma_remove(), would cover both err_free2
and err_free1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211192227.2240=
386-1-yuanfuxie@stu.pku.edu.cn?part=3D1
