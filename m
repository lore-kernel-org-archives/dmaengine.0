Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557486;
	b=vtvoT8+C9tK+PFql2dtsxGbCzy1BbnPpVioq9Bx39y8VqyJAkdQtndEUCfFXN+pCpMFk
	 9UY3wBj/tNg5ZxNlFmaYSNtRJn+Y3qaWrxqODaF90inv3MSp0wXBi6kDkRC9sgsbCplse
	 A0ujYXLvUTfDCQX3hf6qIb8e7qfelijTHawOy3eBsk+Min6GLA/FeeoX2YVetLIGyEjqD
	 Ah1TGUhJ205h8VwkMdj5LI5jv4PI3+fCGxijr0iPBMpKdpOFgVh2TXKCpzcZe+JLKajPV
	 l3ulli2tppUOZ+UwbqsIuiIFxbtAX0e7Z4EY5kb3crLYrh6uD13HnIJ3N8pa/r568Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557486;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=07/41zCUy5iBjTUl4blpf94pYuU8Wf0Qwt8aOy9bkJ0=;
	b=Bv9Nru733k0HwCdJAwtAXkbNVe86ngE4NeoNXXUoDi+M+XR1Y75Q9L0tOlTNKSM9exHo
	 5E20G4fxMRfSx2MqolYtZ1Sq6lthPs4PMjvHxYjzbJtybfIYNtMMg16BpkNCHGiax4hiK
	 +M7eBE+SM1R+2ATTdlP7Eu1Q5dvUbJpRSEQKlqopUqVG8ptfCWoe9ytx9SQ28+QcvQDhL
	 dhdbaf9AGWbDvNQrB/E9au/VzpboN4dhTepDTPojVtgk0+KsGxIoybdguIcH9/f1TxV0n
	 MNXv0WjoIOLc0Fh81GWZVOyqUaTVbj3yuqd06J5HDfPUhFR/AVgdXleZ/h6U/kQW8ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n4Q/scSL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 460BC606A335
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4Q/scSL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1BA01F000D9;
	Tue, 29 Dec 2026 15:18:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798557485;
	bh=07/41zCUy5iBjTUl4blpf94pYuU8Wf0Qwt8aOy9bkJ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n4Q/scSLElDMeT4ynaGIddAsJ3jOTGv3gLhw8KZwe+t2EsKwOmiXCnInHqOmkOZv0
	 TTPtDbYPaVghQfPPbPuN6QcTNsyH1FdaVvVToTr3GjneyD/WGEQKk1Gm4+LdIdlgMV
	 w3Ch4MxsJqMzR/+5d8bjSXW7JRLxNdPrNAgjUQd/hEr7r03e9ceigEXxG0lN66mzRS
	 WvShDANiq3WGQJBIhus85M+6o1zJyfMe8IXBRpH/g0w02F+K1pB+Ta4h2/3HibE44y
	 kMzhyn5Z/ATQgh8qyQYq/jqhgKiMLJorYuh616VhGL6wtURiCrafbJh+sa0P7QvsLi
	 eT84p1P/OQwZQ==
Message-ID: <sashiko-outbox-291707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 11/29] dmaengine: mmp_pdma: replace per-chan tasklet
 with dmaengine BH
Reply-To: sashiko-reviews@lists.linux.dev
To: "Allen Pais" <allen.lkml@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <dc45d7bcfedb66c827c0cea3515379b603c831e2.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
 <dc45d7bcfedb66c827c0cea3515379b603c831e2.1798555165.git.allen.lkml@gmail.com>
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
Date: Tue, 29 Dec 2026 15:18:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] dmaengine: mmp_pdma: missing dmaengine_kill_bh() on remove and
  probe error
--

commit 4b8df24bce9211af2834c44508706af83439457d
Author: Allen Pais <allen.lkml@gmail.com>

dmaengine: mmp_pdma: replace per-chan tasklet with dmaengine BH

This commit replaces the per-channel tasklet in the mmp_pdma driver with
the shared dmaengine BH helper.

> diff --git a/drivers/dma/mmp_pdma.c b/drivers/dma/mmp_pdma.c
> index 8abd24e2ffc74..1ffe9d2ea8979 100644
> --- a/drivers/dma/mmp_pdma.c
> +++ b/drivers/dma/mmp_pdma.c

[ ... ]

> @@ -1168,7 +1165,7 @@ static int mmp_pdma_chan_init(struct mmp_pdma_devic=
e *pdev, int idx, int irq)
>  	spin_lock_init(&chan->desc_lock);
>  	chan->dev =3D pdev->dev;
>  	chan->chan.device =3D &pdev->device;
> -	tasklet_setup(&chan->tasklet, dma_do_tasklet);
> +	dmaengine_init_bh(&chan->chan, dma_do_tasklet);
>  	INIT_LIST_HEAD(&chan->chain_pending);
>  	INIT_LIST_HEAD(&chan->chain_running);

[Severity: High]
Can chan->chan.bh_work still be queued or running when mmp_pdma_remove()
returns to devres teardown?

dmaengine_init_bh() requires callers to call dmaengine_kill_bh() before
the channel is freed, and contrary to the commit message,
dma_async_device_unregister() does not do this.

In mmp_pdma_remove(), devm_free_irq() stops new schedules, but an already
queued or running dma_do_tasklet() can still run while devres frees
mmp_pdma_chan and tears down clocks, reset, and MMIO, causing a
use-after-free.

The of_dma_controller_register() error path in mmp_pdma_probe() has the
same gap.  Calling dmaengine_kill_bh() for each channel after freeing
IRQs would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798555165.gi=
t.allen.lkml@gmail.com?part=3D11
