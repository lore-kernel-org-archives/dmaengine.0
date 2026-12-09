Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822121;
	b=0JK2MxwmSGrah87jCmkloQKEBa+IvhplAYUgUYm/chHi4jTav+OZdcRtAkS11tltyBUy
	 h4SDKfDojOq7PwWu0cKc3gpQ945tHio9Yf1vCjKd/zf/IkRpbhHChaSVjCJ95ml08wBWf
	 z92kYUBvRLcb8mLbi5YhePWBXK3oUeAxtjjXdkvkI2brSfyfY2iSPGCUtDzMikG8Vhr0l
	 lQoSv3WLFFpDMRLAydGJ+1jENdva+JnqIoNtZVo2bu2qCcRuABJuSStnrWcaVjF8lkDL0
	 4PbZT/DaW8fOgjSBrh2AwW9EpRffC67e7YYJoBpEV5TXulF+NpSU6n4fzKku90V7a+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822121;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TCper5nxjbWtIIAHgqG+QwF729+7VwPryCMKNObjkdI=;
	b=30/nH8esYafxYmu7sit/bZsqeP80jraAv6zTR9Yq/dOhqkVWPC4jG8vcrtfw2M84LwJu
	 VA1YIQZox3FOH2HrVZiX+c9o4+IKiyvdCHDCZ9HM71+8qQ/fJPNFP+bL65lh8cDBFDDs4
	 9D7U5jlLY53YVchEPZYM5iD1xwU0OwNpffBW9cZFz9vieuKmQgWEe4IqXODZPc69+repO
	 E/ySjviUwdKyj9jjkeLsfsETZai9F1SOAyxBP+HFM1FsLVtfXVeEAcxil2n2L2Ai5+ihl
	 EMJ/lsQ9j2JOcopzdOmxBUqoWgiGxJIMUYanAyDMsQoi6vlLEjcC/dlCthvQnBtGFwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBsLj013;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35AFB606A31D
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 13:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BBsLj013
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF26B1F0092B;
	Wed,  9 Dec 2026 13:15:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796822121;
	bh=TCper5nxjbWtIIAHgqG+QwF729+7VwPryCMKNObjkdI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BBsLj0137ioUI0wfD/Vq1tBCH2G7U6AnlWmxl1gtrAYolGGFXhNiCpX4ZfEpVqvog
	 W+EEOmG6vp8xqnWfG2Bj8FGQTO4S7yRe1dn0mjvIAR3416KUqm4C5C/kDSmRxWeGOP
	 IFTfdDwtXeTY8Pll7N4TwJuaHsI3TUh/ai/GYDVrfTPRa0jpyAIwWm4kyrNeK/PAqc
	 UkPk5rnvqmy2wFxax8N7BZ5yyeVuV/59IJqmuCmBPQS5bAw6H0klgXypelx+qzzRXl
	 rMGf+3t/HT+IY3MLoEzduM/JeLi1Ed8Hg1V2pBilSF8FkoDngEK5n7iRrLoQfpxY6b
	 qoDpXshot6GQA==
Message-ID: <sashiko-outbox-258785@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v3 1/2] dmaengine: qcom: bam_dma: Take a PM ref
 at remove()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mostafa Saleh" <smostafa@google.com>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261209125839.203681-2-smostafa@google.com>
References: <20261209125839.203681-1-smostafa@google.com>
 <20261209125839.203681-2-smostafa@google.com>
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
Date: Wed, 09 Dec 2026 13:15:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: qcom: bam_dma: unchecked pm_runtime_get_sync() in
  bam_dma_remove()
--

commit 668f5aeec37bd56eca20c25c516d78f43941a9a5
Author: Mostafa Saleh <smostafa@google.com>

dmaengine: qcom: bam_dma: Take a PM ref at remove()

This commit replaces pm_runtime_dont_use_autosuspend() and
pm_runtime_force_suspend() in bam_dma_remove() with pm_runtime_get_sync()
around interrupt masking and channel teardown, then disables runtime PM
and releases the reference before calling clk_disable_unprepare().

> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index e62e411dc8f8b..a500e518e1497 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c
> @@ -1403,12 +1403,10 @@ static void bam_dma_remove(struct platform_device=
 *pdev)
>  	struct bam_device *bdev =3D platform_get_drvdata(pdev);
>  	u32 i;
> =20
> -	pm_runtime_dont_use_autosuspend(&pdev->dev);
> -	pm_runtime_force_suspend(&pdev->dev);
> -
>  	of_dma_controller_free(pdev->dev.of_node);
>  	dma_async_device_unregister(&bdev->common);
> =20
> +	pm_runtime_get_sync(&pdev->dev);
>  	/* mask all interrupts for this execution environment */
>  	writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
> =20
> @@ -1428,6 +1426,8 @@ static void bam_dma_remove(struct platform_device *=
pdev)
> =20
>  	tasklet_kill(&bdev->task);
> =20
> +	pm_runtime_disable(&pdev->dev);
> +	pm_runtime_put_noidle(&pdev->dev);
>  	clk_disable_unprepare(bdev->bamclk);
>  }

[Severity: Medium]
Should the return value of pm_runtime_get_sync() be checked here?

If the device is runtime-suspended and resume fails (for example,
clk_enable() fails in bam_dma_runtime_resume()), bdev->bamclk stays
disabled while bam_dma_remove() still writes BAM_IRQ_SRCS_MSK_EE and
terminates the channels, which can hang the bus or reset the board.

In that case, the unconditional clk_disable_unprepare(bdev->bamclk) at the
end also triggers an already-disabled warning in clk_core_disable().

Skipping the register writes when pm_runtime_get_sync() fails and calling
clk_unprepare() instead of clk_disable_unprepare() if the device remained
suspended would avoid both issues while still freeing the IRQ, tasklets,
and DMA allocations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209125839.2036=
81-1-smostafa@google.com?part=3D1
