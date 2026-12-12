Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084404;
	b=B5tTZk4p3dd4RrQnaVFeJcvOlLHWqHqMDSZfie7+CfrmElSylY6HMtOkz4RPHS1rJgLM
	 aVOnCnbE8xW/KudYjIoAYBRGgNv4KS+bWyI+h7BUGksUYnI/7rNHiXk9p86D+VWw5bBtA
	 7Dfn4GUmxcORYKH90CZB0/exZOKMTxnaKM+w22O8JruaNmx0o/J4NeHe5AwjedBiQy2iC
	 hAd6n4fvhk1557awKRQuVBxYiojtCU7Ip5Tcqq7qrAVoN2DsSQPbVcmBTYKCDNW0+fiSJ
	 pBqxStsUYF1GAR6G9sAGFMHu3zJD6we67Wnxh4NizdktWNYboAVGv6xL2dEtJVFlE4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084404;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9wdH4aPJGPEOTs6/PatN/apUwlA6zGM3Tc8P5gxRA4U=;
	b=A3zzgGEAdi2TYuVBSRxByHZq73Wv4ntVN+BcAd2SZqGvJtwCRoWlOsZs8jI3Q+vtH2JL
	 eqvUyuTeABW4aLDFVsU3OzAo1Bzp7uy/97A9lzkau1chtmLPSZmFcH2HU4GsydxtvataV
	 lwlP+NsSQxN1pfuwMdJxuMC9eebgPG980HKFFqZkcjD52QFwDJDYMXPy+wy2QQnBS2kHN
	 pO9bSo2Y+9j/S97dF1GpK38Kdr4xJQL4u5ZekVp+4W7jOFnI/kqF7pTjqB2dcC6/dd2ML
	 0qWnaejZVcjTloW8WZn5b7QR4sER7pu1G6Mi4RT/eQ68xZpaD1dXUOgxqSqNXmQNZhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gKldrQ5X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D7AA606A31D
	for <dmaengine@vger.kernel.org>; Sat, 12 Dec 2026 14:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gKldrQ5X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 993F31F00936;
	Sat, 12 Dec 2026 14:06:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084403;
	bh=9wdH4aPJGPEOTs6/PatN/apUwlA6zGM3Tc8P5gxRA4U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gKldrQ5X2WZ6eXQCKnlWDlmm0whTrZCSWJaC/zLtyF0o9g+wDJ5BvT9fzOVoSjial
	 BqZh7W/eJ8b4XTr/PYy9jttYmyEbVzGSItcKMxXdApMBUKCgscPLyIUaQUlNGOVg80
	 1tuUUq4nhqHRFJISFDt8d9zATkvysQsK52cMfuHiEDzqfYXdIaEQUpHvXd42782HXe
	 mrFnkIDc9jiiv2rCBV75ZJtkFIvK7fOhcRsMw5dppwippLXeHOSOgDyJuNQgVob3sx
	 YeqH8aqR35PG/ubreRIASCcNUb98DDu0MuGQbWM1vmXjT9q4acj81UPwqCm/yxHFIy
	 iIjOm7yohw2mg==
Message-ID: <sashiko-outbox-265632@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dmaengine: k3dma: set up the tasklet before
 requesting the IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261212-b177-v2-v2-1-97b903757272@stu.pku.edu.cn>
References: <20261212041621.2911625-1-yuanfuxie@stu.pku.edu.cn>
 <20261212-b177-v2-v2-1-97b903757272@stu.pku.edu.cn>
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
Date: Sat, 12 Dec 2026 14:06:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: k3dma: per-channel tasklets not killed on probe
  error path
--

commit d9fc1c818643b99947dc1d02b072caef0ffdc134
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

dmaengine: k3dma: set up the tasklet before requesting the IRQ

This commit moves lock, pending list, tasklet, LLI pool, and clock
initialization in k3_dma_probe() ahead of devm_request_irq(), and frees
the IRQ and kills d->task on the post-request failure paths.

Link: https://lore.kernel.org/all/20260610104713.591381-1-jjy600901@snu.ac.=
kr/

> diff --git a/drivers/dma/k3dma.c b/drivers/dma/k3dma.c
> index 079dda13cf0c8..5b60be8f4cd10 100644
> --- a/drivers/dma/k3dma.c
> +++ b/drivers/dma/k3dma.c

[ ... ]

> @@ -959,6 +960,9 @@ static int k3_dma_probe(struct platform_device *op)
>  of_dma_register_fail:
>  	dma_async_device_unregister(&d->slave);
>  dma_async_register_fail:
> +	devm_free_irq(&op->dev, d->irq, d);
> +	tasklet_kill(&d->task);
> +request_irq_fail:
>  	clk_disable_unprepare(d->clk);
>  	return ret;
>  }

[Severity: Medium]
Should of_dma_register_fail also kill each virtual channel's c->vc.task,
matching k3_dma_remove()?

Now that d->task, d->pool, and the IRQ are ready before
dma_async_device_register(), public DMA_MEMCPY clients can run transfers
before of_dma_controller_register() finishes, and k3_dma_int_handler()
will schedule c->vc.task via vchan_cookie_complete().

If of_dma_controller_register() then fails, devm_free_irq() and
tasklet_kill(&d->task) do not wait for c->vc.task.  Once k3_dma_probe()
returns, devres frees d->chans, d->pool, and d while vchan_complete()
can still run on them, causing a use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b177-v2-v2=
-1-97b903757272@stu.pku.edu.cn?part=3D1
