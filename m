Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049655;
	b=f/mb1LfTECsvIIyAiVZptVSCjDV8iZHeUKxilsnICKObWQ5HQEg7MFL0oWbm7oELhgoC
	 DVqTxyB3gGVSy0oGjYWRIvLuWZWiGKFiLQbksB+TwtihGd84m5vJ/NvGrupsuR8GcpdRi
	 xQW7PFX028wbadbzbaqU3TtTbtHA5KbTfxv7bY8GfLjbxEldJOk1vAT1x/ED/iDCMnGxe
	 NUZHXR/3GXlmE4rTxBSFf4AssGKJKg3NVFmv7QIXs4WD9vxD6VvMJ6ffc7RrYqn/5X9E3
	 MhefXLagjDR8SnjfNZv2LA4/gyu3dUY+1PWZgFcTOLH3LCv7uBvfogTumzkXzXf825Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049655;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qWA8VROovQNufs9ZSkDzwuC5N3BlN7KxSA39aQRrrmM=;
	b=x0C3H41D/dggBg+F3kCymEQyTEBTC3BuSUFk7U0G8pxeE/lyENCBIwICpSopBzEQYc2h
	 qxcG3I0julGpwKZChMEgMXek0ETKIM5vOnARKpTZFNcJOCGVVIlBykoetL3vxmJlme1b0
	 DJyiHcV/tm5fr1CVdcgXM/DR1epmGf+UJfTT4fMEvJuQqTZR4iQ6DGFfHpaKcevGyvg5U
	 aauZ0eex0mC9M4JyRVrtse3oAxUS7FgJk/tdDi+Qn3qHPZ3hYtXplBtCM9yrmjlUQ8s0i
	 WrdLNS1TgBd2VZ1uBO0mT51vK2Fh/BCVKQcyTW3jvYTFVDbR9QXUT8KX6LMQCHB0XIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxVeJT2s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1406606A335
	for <dmaengine@vger.kernel.org>; Sat, 12 Dec 2026 04:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxVeJT2s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 423451F01567;
	Sat, 12 Dec 2026 04:27:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797049654;
	bh=qWA8VROovQNufs9ZSkDzwuC5N3BlN7KxSA39aQRrrmM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jxVeJT2sT5cysL+F2MOj+HPWcYbrB5qxOTfcLd2SBQCQpp8lnrwacX5PCi9B1g5mC
	 Lpgj0owzgvKzh111Ev62iF0/4Ais4VqaGbmF+3/H7j71Tb4ahhBiujQD4csH9kRNEj
	 8Zi34SVvWIu8VxOrZIlLwmYRZcbiKRo9HkuBMFwCCemlmbFogeq4cPyjr4SewHOdg9
	 8em/2/7eYD2Ep9UGx8JRONPh9PHuB3IoTlYxdVVZh3mj7ZhtKdbIuymQQOHFZslE11
	 nySIYCfeEa73eOcwS6hC/rMQPc7+Un/5XBBjSArzaMLB4crmRj26Gg0e7B6AhkPegk
	 mYgHzyd88mYDA==
Message-ID: <sashiko-outbox-265009@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dmaengine: k3dma: set up the tasklet before requesting
 the IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261212041621.2911625-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212041621.2911625-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Sat, 12 Dec 2026 04:27:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: k3dma: tasklet UAF on k3_dma_probe() error paths
--

commit 4853382332b5e1df887a873166512830ed0e2f82
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

dmaengine: k3dma: set up the tasklet before requesting the IRQ

This commit moves spinlock, pending list, and tasklet initialization
ahead of devm_request_irq() in k3_dma_probe(), and moves the IRQ request
and LLI pool creation below physical and virtual channel setup.

Link: https://lore.kernel.org/all/20260610104713.591381-1-jjy600901@snu.ac.=
kr/

> diff --git a/drivers/dma/k3dma.c b/drivers/dma/k3dma.c
> index 079dda13cf0c8..1e07756e666f2 100644
> --- a/drivers/dma/k3dma.c
> +++ b/drivers/dma/k3dma.c

[ ... ]

> @@ -930,6 +916,24 @@ static int k3_dma_probe(struct platform_device *op)
>  		vchan_init(&c->vc, &d->slave);
>  	}
> =20
> +	spin_lock_init(&d->lock);
> +	INIT_LIST_HEAD(&d->chan_pending);
> +	tasklet_setup(&d->task, k3_dma_tasklet);
> +
> +	irq =3D platform_get_irq(op, 0);
> +	ret =3D devm_request_irq(&op->dev, irq,
> +			k3_dma_int_handler, 0, DRIVER_NAME, d);
> +	if (ret)
> +		return ret;
> +
> +	d->irq =3D irq;
> +
> +	/* A DMA memory pool for LLIs, align on 32-byte boundary */
> +	d->pool =3D dmam_pool_create(DRIVER_NAME, &op->dev,
> +					LLI_BLOCK_SIZE, 32, 0);
> +	if (!d->pool)
> +		return -ENOMEM;
> +
>  	/* Enable clock before accessing registers */
>  	ret =3D clk_prepare_enable(d->clk);
>  	if (ret < 0) {

[Severity: Medium]
Can d->task outlive k3_dma_probe() and cause a use-after-free if a later
probe step fails?

Once devm_request_irq() unmasks the line, a completion interrupt in
k3_dma_int_handler() schedules d->task even when p->vchan is NULL.  If a
later step such as clk_prepare_enable() fails, devres_release_all() only
calls free_irq() before freeing d, without killing the tasklet:

CPU0                              CPU1
k3_dma_probe()
  devm_request_irq(...)
                                  <hardirq> k3_dma_int_handler()
                                    tasklet_schedule(&d->task)
  clk_prepare_enable() fails
  return ret
  devres_release_all()
    free_irq(...)
    kfree(d)
                                  <softirq> tasklet_action_common()
                                    k3_dma_tasklet(&d->task)
                                      <-- use-after-free

On of_dma_register_fail, dma_async_device_unregister() also leaves any
per-channel c->vc.task tasklets unkilled.  Keeping dmam_pool_create()
after devm_request_irq() also destroys d->pool before free_irq() runs
in LIFO devres order.

Creating d->pool and enabling d->clk before devm_request_irq(), and
freeing the IRQ and calling tasklet_kill() on probe failure as
k3_dma_remove() does, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212041621.2911=
625-1-yuanfuxie@stu.pku.edu.cn?part=3D1
