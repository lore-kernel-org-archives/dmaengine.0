Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822188;
	b=hAJ7Hl3efY/J1xoT1TBnRKgARo3oYdkBmJD2ZSG+6odPFrW6pGYi92y/XNxGXaLTyAwn
	 wGDnvegdPzX0/F11YB+5N8L3QRAVcEwy9GAwJ43iytmAHlv2jVJ/dFUg93HRYv53DQ5n1
	 xhL79Sh+FC+M++iCdb+T++lDXR4RUioYP5qi/M/6U/EBdOOFJ6FA0cf6gYK6dKaWBsqOG
	 DBJaVWMatNkY5LJRgYzdG+IF2bR/oTMoE2gir0PbZyGPTnBg0qhJtHt30/HzFvM0J7GzM
	 DsGK5lKQEzcmAwVS+P9evVIEZsKZclW3f20DAggWfmvyMX+wq0V/A7CINM08EA5eyow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822188;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j8ooAwmw7xkl2bzpaa7fZ7OsUuL03+QxUB2vzz4lQU4=;
	b=tWaB9CKUzfwdQ93eQreewaJsB0JgHvmGY9lUNWdzonTwB8MhhcOiMwUhggbrDcCQTdYZ
	 BVtjJqSzKiq+D5R0BMjLAPgRALDhrPlvvj2/r4J+S2lVnsBLirteOIlp/YGL5Qtq62GWb
	 b78LbPZzS7nESD3JyISHHb1dWCjg1/7kOy6lR6yl9qAi9aOrfyXPm5fJpqRk45CXBRaL3
	 ZPApdqI0FG1tx6a+8/uoKV+fZSGKUSO4eof/6sVObNlgzwz8zR2qxx2PpK6kayyIP/RUg
	 ORvi3qjHW6o8fwV8nQPueDHThQmf1qAO0O6330BrbSRgFZsZ9Eg8BQHLW9K5joAkFmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dib5CtgR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF19A606A31D
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 13:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dib5CtgR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40F651F0092B;
	Wed,  9 Dec 2026 13:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796822188;
	bh=j8ooAwmw7xkl2bzpaa7fZ7OsUuL03+QxUB2vzz4lQU4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dib5CtgRQ82+vkX8dPZRFXQ1wZ5uXtRg5HWwzHhWriT57FWtBriue+9Pl9t2uq20y
	 QlowibxMhxcN35y62WgjSi36GGJiQc/hEy2xhotOsp9rUnBaqsZVNV0qMPSx4kEJAk
	 QfyLoUaVJgfd+ewinMmAl9j6IoNNUuj6E+7RTC1mlzHYKTxCGUZuB3yZcHU16qcq9+
	 2vOsEBI3gyv3y7bjG3nXyMFBXbrOGRY+HHwWeNCY1v5GGnaxyzdz6ix7KQGjISD1/E
	 QunaDmwt6mfUjJ5GCZOtEu4bFXIkvS1MKoOKpo/qfy5zVuH0RLOJTWB64utvAQbGGj
	 z+monvZAvdDmA==
Message-ID: <sashiko-outbox-258788@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v3 2/2] dmaengine: qcom: bam_dma: Do not touch
 remote BAM in remove()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mostafa Saleh" <smostafa@google.com>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261209125839.203681-3-smostafa@google.com>
References: <20261209125839.203681-1-smostafa@google.com>
 <20261209125839.203681-3-smostafa@google.com>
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
Date: Wed, 09 Dec 2026 13:16:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: qcom: bam_dma: unchecked pm_runtime_get_sync() in
  bam_dma_remove()
--

commit 11ad438dfdb16977f2030eeb9345e3b2ddb284ed
Author: Mostafa Saleh <smostafa@google.com>

dmaengine: qcom: bam_dma: Do not touch remote BAM in remove()

This commit skips clearing BAM_IRQ_SRCS_MSK_EE during bam_dma_remove()
when the BAM is remotely controlled or powered.

> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index a500e518e1497..3056fa20d29db 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c
> @@ -1407,8 +1407,15 @@ static void bam_dma_remove(struct platform_device =
*pdev)
>  	dma_async_device_unregister(&bdev->common);
> =20
>  	pm_runtime_get_sync(&pdev->dev);
> -	/* mask all interrupts for this execution environment */
> -	writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
> +
> +	/*
> +	 * Mask all interrupts for this execution environment. A remotely
> +	 * controlled or powered BAM is left alone: it may be unclocked, and
> +	 * the only bits this driver sets in its mask are the per channel
> +	 * ones that bam_free_chan() cleared.
> +	 */
> +	if (!bdev->controlled_remotely && !bdev->powered_remotely)
> +		writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));

[Severity: Medium]
Can bam_dma_remove() still write BAM_IRQ_SRCS_MSK_EE with bdev->bamclk
disabled if pm_runtime_get_sync() fails?

When the device is runtime-suspended, bam_dma_runtime_suspend() calls
clk_disable(bdev->bamclk).  If clk_enable() fails in
bam_dma_runtime_resume(), pm_runtime_get_sync() returns an error with
bdev->bamclk still disabled.

On a locally managed BAM, this still writes BAM_IRQ_SRCS_MSK_EE while
unclocked, risking a bus stall or board reset.  Later in
bam_dma_remove(), clk_disable_unprepare(bdev->bamclk) also underflows
the clock enable count and triggers a warning.

Checking the return value of pm_runtime_get_sync() to gate the register
write and calling clk_unprepare(bdev->bamclk) instead of
clk_disable_unprepare() on failure would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209125839.2036=
81-1-smostafa@google.com?part=3D2
