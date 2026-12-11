Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017731;
	b=x2VUz0ZIYv38CT8WgNM5tSK7yLp3gs1G6YMwz6C7SUDF+wg+CnWxwrtPft3cHRQBiifi
	 Mfz3PP+sG898LKbF4vIELKDy067j4C46pGaHMGW9Neu/TW9MgS2MqNxN42naYBiKIjwB2
	 MME+KEXCtLuW/UFN5/7kxXja43wRtGY1p+3xyf3sCsa0klj5qMfp8Fjt9n6WiHckXYxcX
	 zdMZf/y+wLp0dRsv+ls1hZtWCDX82zNE99e9eK29rYCteyOnrRbXnKe8ykfPFaUR+MgzB
	 9LxJ8O65F1p+Yk4Chvp45RYBzBmVYfPFM6hDrAtY6AP5klE+RbcHdTX+6NGr7rQqzOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017731;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YUAEf6151XH+HxT7j+iNW+Qk4D5nQ49JZSIDjE0gNJ0=;
	b=QUfl+GSQQlNuXo/BBW0cf2sJOp88L1uRSXFKYvuwEyP3Jp9GDXvY4Vn4ZrB5LOyctbU7
	 FGYHI+Dg7RX1NOi7I7HtVW9jiIhWYhxGj2KbipM3tH9CAB2rHLkOcyI2vXgolZvO8EoH3
	 RBkKaopzzt0FIGMpvWuRrnYhhv9nlqtpbc+Rxl1rWsiZnoJLNnU0FDjFI6AYq3Rw1j56w
	 IC2hlimyNyTucF7EkQyAwgaNQyB6zpjYF6cubOThoWrWGUXwIqplFK2VcJ/X+LRcDZb39
	 BxkKqVWwE4n7tkmItrcfcOgw86Q5IQ+twiqkd7n7uu9MNhYEWtO1bdyZLiFEPtnlwJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mibS4zhH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0166A606A31A
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 19:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mibS4zhH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 751EB1F01562;
	Fri, 11 Dec 2026 19:35:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017730;
	bh=YUAEf6151XH+HxT7j+iNW+Qk4D5nQ49JZSIDjE0gNJ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mibS4zhHLidTChtUeDP66iK1NLz5w/No6ifz7ZaOMuX5M9X5nLfon4EZi7R6yxR5j
	 eH3kcqyot+7aiPhmO0w6dG8pzPZRRqY5pAFj8PPqQo1O9mQKgOiT2iu4v4PDsr3TNx
	 k6aHmkvIn9jk0pH5Wo6BgQRvaRPG5kLbh2nzP6tpZv1LGh3IsyxPq3UWTXrr1TVJ+t
	 gLG2js9n6tK7JqZuKJw1YQacsafwNqozDhQE8ql+qxuhtqCbGFO47VhQrv7h9twJ1t
	 Kj/h7URdMNuDftidmntMnXDhvnv5ugh7BzABMXK6NDrY+++5cV7xWZZDJ1Fnetmn2y
	 IemtitbkOiwpw==
Message-ID: <sashiko-outbox-264425@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dmaengine: mv_xor_v2: fix NULL tasklet on early
 interrupt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211192248.2240908-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211192248.2240908-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Fri, 11 Dec 2026 19:35:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] dmaengine: mv_xor_v2: early IRQ still corrupts free_sw_desc
  without quiescing
--

commit a2dac6b3fc0490ca7613c59d1625674714182b60
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

dmaengine: mv_xor_v2: fix NULL tasklet on early interrupt

This commit moves devm_request_irq() in mv_xor_v2_probe() to after the
tasklet, descriptor rings, lock, free list, and channel are set up, right
before enabling interrupt messaging and the descriptor queue.

> diff --git a/drivers/dma/mv_xor_v2.c b/drivers/dma/mv_xor_v2.c
> index 1920dcd5886e7..6b91ab42b3e7d 100644
> --- a/drivers/dma/mv_xor_v2.c
> +++ b/drivers/dma/mv_xor_v2.c

[ ... ]

> @@ -833,6 +827,12 @@ static int mv_xor_v2_probe(struct platform_device *p=
dev)
>  	list_add_tail(&xor_dev->dmachan.device_node,
>  		      &dma_dev->channels);
> =20
> +	ret =3D devm_request_irq(&pdev->dev, xor_dev->irq,
> +			       mv_xor_v2_interrupt_handler, 0,
> +			       dev_name(&pdev->dev), xor_dev);
> +	if (ret)
> +		goto free_hw_desq;
> +
>  	mv_xor_v2_enable_imsg_thrd(xor_dev);
> =20
>  	mv_xor_v2_descq_init(xor_dev);

[Severity: High]
Can an early interrupt still corrupt xor_dev->free_sw_desc here?

By this point in mv_xor_v2_probe(), all entries of xor_dev->sw_desq are
already linked onto xor_dev->free_sw_desc, and xor_dev->hw_desq_virt is
zeroed from dma_alloc_coherent().  Nothing has stopped the engine or
drained stale completions in DESQ_DONE yet.

If an early interrupt fires with pending descriptors in DESQ_DONE,
mv_xor_v2_tasklet() runs:

drivers/dma/mv_xor_v2.c:mv_xor_v2_tasklet() {
	...
	for (i =3D 0; i < num_of_pending; i++) {
		struct mv_xor_v2_descriptor *next_pending_hw_desc =3D
			xor_dev->hw_desq_virt + pending_ptr;

		/* get the SW descriptor related to the HW descriptor */
		next_pending_sw_desc =3D
			&xor_dev->sw_desq[next_pending_hw_desc->desc_id];
		...
		list_add(&next_pending_sw_desc->free_list,
			 &xor_dev->free_sw_desc);
	...
}

Reading desc_id =3D=3D 0 from the zeroed descriptor causes list_add() to
re-insert sw_desq[0] onto free_sw_desc without removing it first, forming
a cycle that triggers list corruption or an infinite loop under
spin_lock_bh(&xor_dev->lock) in mv_xor_v2_prep_sw_desc().

Because mv_xor_v2_get_pending_params() extracts a 13-bit pending_ptr
before any wrap check against MV_XOR_V2_DESC_NUM (1024), a stale read
pointer >=3D 1024 also reads out of bounds past hw_desq_virt and may index
out of bounds into sw_desq.  In addition, mv_xor_v2_free_desc_from_desq()
in the tasklet writes MV_XOR_V2_DMA_DESQ_DEALLOC_OFF concurrently with
mv_xor_v2_enable_imsg_thrd() and mv_xor_v2_descq_init().

Stopping the engine via MV_XOR_V2_DMA_DESQ_STOP_OFF, draining any stale
DESQ_DONE count, and initializing the descriptor queue before requesting
the IRQ would avoid all three.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211192248.2240=
908-1-yuanfuxie@stu.pku.edu.cn?part=3D1
