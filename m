Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996292;
	b=zbaGtVuPNpHDqLNcqwvaSStxt+zS/z7U4DkngLhUVrJBSGX7V4Yov6FEXXk7zRq27XVM
	 8umS6/5yqFGOACCESz2/TkdtmFoy4AIiJFx+EcRcB2szcWoD4nofC0KnI4hI3/T4vlLRF
	 ER94ZGnXNiSqhPoeWZFkzrVu3fuS/OkhCzNY/cTQ8VsQmylUHEyk0/7/iz+8zFNQqqKKo
	 nfWtgM+h3FZFBac8QL9MRFxZKOilUYxVz8RqEYN17KvtbHR8efPLQ0dZYYDd/4vvVg5v1
	 lnySwy1onKH7HGGcOnq5CqG7YMsHk51y5Ba5cSL6fthQ4pQ5sc3zOQ0B9jDZij4ZDLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996292;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N/BMKF4taJ9Z84jhOV3S6SlhKZcc6mmoc0CfJAEGsVA=;
	b=Fod4kYVq3fvS65jizpAdvusMxwGBHCRDMf44GBWgzTXE3D+14elYKsi0duFCtv4Ka4ny
	 she8TMjhObHIW/0hTwZEmzuD075gnpCU86U4ZZnYDwdIcDUlsyAqkJIqKP5AUBRyUzkOU
	 +lKKOxkNiMKVjC0DTo+n+0OkYIvFwfMaRiGfYSiwJCL6QgH373MUQx11vDY8K2mWLMbv5
	 t/wQcWumCeoiYikcqJcrutR5DvfHgbo7Rlt8HJEvOEsAzYCP80f8CCji5GZxuJjKY2H4V
	 2iphSyCWVWqcan8G4WjZZSMXzoTRnlV6GkxkD2409e1nB7CcXxC5ruGe5kiYYaLO5vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFtlnYsn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0355D606A33A
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 13:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YFtlnYsn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B3A61F0093B;
	Fri, 11 Dec 2026 13:38:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996291;
	bh=N/BMKF4taJ9Z84jhOV3S6SlhKZcc6mmoc0CfJAEGsVA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YFtlnYsnoYAEjR9eFJxU42B2QVOjSl6L/RUB+AThN9WI7cDsx89awv8x4vN+314Hk
	 YSsI3LUkcXiRlZ//geEKd0wWi7YD6KnJxr2jBboI2bn1T/Vt1JD5BYoUpgycCH8mPw
	 /SOEmZgFB6gCMSph8AJIpVNbIPWCE92FNeyBd8m4xwYt7UmTRLO2Wb6DOuCywfVj6w
	 GptRFOMYDR/cusXyQllaPSV4JX8TKi1mjlDL18CnmOLzXcjSBRcl9YiXyw9F/AFgeM
	 JkoDFOpZKzxAW3g8FM89Exq5fUM9mRoYS24lmuHlcWLpkPwXQoE6gmIWckCTCcJ1Gt
	 rMRhUkGs0q/NQ==
Message-ID: <sashiko-outbox-263533@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dmaengine: sf-pdma: initialize channels before
 requesting interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211132652.1375352-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211132652.1375352-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Fri, 11 Dec 2026 13:38:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] dmaengine: sf-pdma: unchecked NULL chan->desc in ISR/tasklets
  on pending IRQ
--

commit bf680ac62acaf6207c978b7fe74418291e488d18
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

dmaengine: sf-pdma: initialize channels before requesting interrupts

This commit moves sf_pdma_setup_chans() ahead of sf_pdma_irq_init() in
sf_pdma_probe() so channel registers, locks, and tasklets are initialized
and PDMA_CTRL is cleared before the interrupt handlers are registered.

> diff --git a/drivers/dma/sf-pdma/sf-pdma.c b/drivers/dma/sf-pdma/sf-pdma.c
> index 4770ec3470cb9..bb98a6388b3e6 100644
> --- a/drivers/dma/sf-pdma/sf-pdma.c
> +++ b/drivers/dma/sf-pdma/sf-pdma.c
> @@ -531,12 +531,12 @@ static int sf_pdma_probe(struct platform_device *pd=
ev)
>  	if (IS_ERR(pdma->membase))
>  		return PTR_ERR(pdma->membase);
> =20
> +	sf_pdma_setup_chans(pdma);
> +
>  	ret =3D sf_pdma_irq_init(pdev, pdma);
>  	if (ret)
>  		return ret;
> =20
> -	sf_pdma_setup_chans(pdma);
> -
>  	pdma->dma_dev.dev =3D &pdev->dev;
> =20
>  	/* Setup capability */

[Severity: High]
Can a pending interrupt left by firmware still crash on a NULL chan->desc
here?

Writing PDMA_CLEAR_CTRL in sf_pdma_setup_chans() lacks a readback barrier
and cannot clear an interrupt already latched in the SiFive PLIC gateway.
Neither plic_probe() nor plic_irq_enable() drains latched pending bits, so
devm_request_irq() can still fire immediately while chan->desc is NULL.

Neither ISR checks the hardware status bit or chan->desc.  In
sf_pdma_done_isr(), a non-zero residue dereferences NULL desc in hardirq
context, and a zero residue schedules sf_pdma_donebh_tasklet(), which
dereferences NULL chan->desc in list_del(&chan->desc->vdesc.node).

Similarly, sf_pdma_err_isr() unconditionally schedules
sf_pdma_errbh_tasklet(), which reads chan->desc without holding
chan->vchan.lock and dereferences NULL desc->async_tx because
chan->retries is zero.

Checking the status bits and returning early when chan->desc is NULL in
the ISRs and tasklets, plus reading back chan->regs.ctrl after clearing
it, would prevent these NULL pointer dereferences.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211132652.1375=
352-1-yuanfuxie@stu.pku.edu.cn?part=3D1
