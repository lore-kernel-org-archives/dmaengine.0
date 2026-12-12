Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084593;
	b=BrQBuoPy2WF/awhfshNVykqsGQCCS6U6OwqEkjzQcU3l/KRmIeMTQxrdOHLbi6LBS2CR
	 pDYKBVkE8F1Tun1NwLMMl5jXWl2l0NevXSXAViaSAJM3/Y61+zQ03G5qWCUfnklmifL1N
	 BZZ2faFC3+E01+oaAgdLcOgM0DvVowEQI5WGGoAdQkdkNtKT6Clxf4C2bWgDhfziHX9aV
	 zrxqXem90wMDxgNr8I0CVzzYph/gNPCFN12w48yBz/doDzLbt5SMVZlpnRH81dznae/NH
	 8eeF7cR9D7gTqt38DtaYFiLYb6AR2saRDNigMfFCxDzYRkpngSRHSlp1MKT64IhsBNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084593;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sBd0lWiZtsH7F/J9To5GBQYJboZLtR7vEJpEFCYsbJo=;
	b=FmEGeZd7/XIia4iH3uc3MdttA740uN7t7avR/6W0tfRWmjOkVOdvbHVmMqLfdQLtMVFW
	 q599NE23KE+rpyhiF0dgIF4F6+p15ov8NdN8EItCGtHK7QNCWCRnEcB0NiUPinc3iXIwF
	 oohBASiUK6Vvl4JoZuU8JE3UAuDUNIZ7JycVuhI0UIBjzMgjdqjdMJzUADHclrWCS+E6o
	 x+H5puuTJnmN6VDzjyR/P+44VAYEMyyE6zcj4/wg4/PDfGWklyYzzxr2XXfB/deBkr4fn
	 88K8JlHk+5WAqllqKTOh9/JNodgf3+fQu4O9RciOzLeDCOnpSrH+GusYsi6zjX+2pJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J29a1SIP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA03606A329
	for <dmaengine@vger.kernel.org>; Sat, 12 Dec 2026 14:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J29a1SIP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70D791F00936;
	Sat, 12 Dec 2026 14:09:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084592;
	bh=sBd0lWiZtsH7F/J9To5GBQYJboZLtR7vEJpEFCYsbJo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J29a1SIP83Zdq6ziX72ILUtO01BlewflTmlHlzoGdc0jZnTNUjIAHipiymH2XmYqa
	 C8tOOFG83Zwo5TMlqioLW294+dpbOgduV+sxFU7tEj0ExjdIoYTDgsiU+zVwv0dQGT
	 KWwpA5HtcTyJztWgDu6EI2pBD1H92rGvwVzc55upqJul5eSc2ynsJz7IOPeobsqlQv
	 0LtdsfS2EE+LMvGrG1SOedOyAvuoiK8rDiilc6rcBm1aKmB0rYbD/EkompDZfySPiY
	 YKDRuY7p3R92IeAe2uMnlIQMljkdrZjQshUtWpfRyqy+XKVPnVkRT1GFelALcJBYmn
	 du09j+dnQq+4Q==
Message-ID: <sashiko-outbox-265638@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dmaengine: mv_xor_v2: fix NULL tasklet on early
 interrupt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261212-b180-v2-v2-1-fa6b6770d473@stu.pku.edu.cn>
References: <20261211192248.2240908-1-yuanfuxie@stu.pku.edu.cn>
 <20261212-b180-v2-v2-1-fa6b6770d473@stu.pku.edu.cn>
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
Date: Sat, 12 Dec 2026 14:09:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dmaengine: mv_xor_v2_probe() enables engine before MSI target
  is programmed
- [Low] dmaengine: mv_xor_v2: commit message cites nonexistent
  devm_kzalloc_obj()
--

commit ada7c7ac8d6f95821b9b61a57094a705e1b0a8cd
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

dmaengine: mv_xor_v2: fix NULL tasklet on early interrupt

This commit stops the XOR engine early in mv_xor_v2_probe(), drains any
pending completions from DESQ_DONE, initializes the tasklet and descriptor
queue, and moves devm_request_irq() after mv_xor_v2_descq_init().

> devm_request_irq() activates and starts the MSI line, so the handler can
> run on another CPU as soon as the call returns, while irq_tasklet is
> still all zeroes from the devm_kzalloc_obj() at :724.  Nothing in the
> driver quiesces the engine before that point.

[Severity: Low]
This is a minor commit message inaccuracy: mv_xor_v2_probe() allocates
xor_dev with devm_kzalloc(), not devm_kzalloc_obj().

> diff --git a/drivers/dma/mv_xor_v2.c b/drivers/dma/mv_xor_v2.c
> index cad4d4fb51ac3..f65a7acff8f8b 100644
> --- a/drivers/dma/mv_xor_v2.c
> +++ b/drivers/dma/mv_xor_v2.c

[ ... ]

> @@ -834,10 +832,24 @@ static int mv_xor_v2_probe(struct platform_device *=
pdev)
>  	list_add_tail(&xor_dev->dmachan.device_node,
>  		      &dma_dev->channels);
> =20
> +	reg =3D readl(xor_dev->dma_base + MV_XOR_V2_DMA_DESQ_DONE_OFF);
> +	ndescs =3D (reg >> MV_XOR_V2_DMA_DESQ_DONE_PENDING_SHIFT) &
> +		 MV_XOR_V2_DMA_DESQ_DONE_PENDING_MASK;
> +	if (ndescs)
> +		mv_xor_v2_free_desc_from_desq(xor_dev, ndescs);
> +
>  	mv_xor_v2_enable_imsg_thrd(xor_dev);
> =20
>  	mv_xor_v2_descq_init(xor_dev);
> =20
> +	ret =3D devm_request_irq(&pdev->dev, xor_dev->irq,
> +			       mv_xor_v2_interrupt_handler, 0,
> +			       dev_name(&pdev->dev), xor_dev);
> +	if (ret) {
> +		writel(0x1, xor_dev->dma_base + MV_XOR_V2_DMA_DESQ_STOP_OFF);
> +		goto free_hw_desq;
> +	}

[Severity: Medium]
Does calling mv_xor_v2_enable_imsg_thrd() and mv_xor_v2_descq_init() before
devm_request_irq() enable the DMA engine before its MSI target registers are
programmed?

Platform MSI domains do not set MSI_FLAG_ACTIVATE_EARLY, so
platform_device_msi_init_and_alloc_irqs() does not program the hardware MSI
registers.  mv_xor_v2_set_msi_msg() only runs later inside devm_request_irq=
()
via __setup_irq() -> irq_activate() -> msi_domain_activate().

mv_xor_v2_descq_init() clears MV_XOR_V2_DMA_DESQ_STOP_OFF while IMSG_BALR,
IMSG_BAHR, and IMSG_CDAT still hold reset zeroes (physical address 0x0 is
RAM on Armada 7040/8040) or stale bootloader/kexec values.

Any uncompleted descriptor left over before probe can then resume against
the zeroed ring and issue a stray MSI write before devm_request_irq() runs.
This also breaks the configuration order from ab2c5f0a77fe ("dmaengine:
mv_xor_v2: enable XOR engine after its configuration").

Requesting the IRQ right after draining DESQ_DONE and before
mv_xor_v2_enable_imsg_thrd() and mv_xor_v2_descq_init() would program the
MSI registers while the engine is still stopped and remove the need to stop
it again on devm_request_irq() failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b180-v2-v2=
-1-fa6b6770d473@stu.pku.edu.cn?part=3D1
