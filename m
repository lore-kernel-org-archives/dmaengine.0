Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996307;
	b=A6f9aBHY1RWNXmRVer5WZ/wwLyIAUFJbNafqE0CJ26YNRhbZRCzPRSHggS37lncJYCv0
	 IHQiCMVhIUTxwAbYiogjN7MhvNPYQI8EI6jQdfcXo8aLuYEHbPi++wHUQOjkwYnfJozZP
	 UKE1pt/sdID6dHUtxdNfCGIhgID+HGWiD7fUXIn1ZPaVk5hqrkRq4f/4lsT3HHA2XDxFi
	 OF9Yr0zbtJUqTj1R3UD/NUEruJW7JAWHyX74SdZ6plTTlz5exX70aXckQnX8zCXOXQG0Q
	 T+ji1sn/xo/vlu5D0t2MlrYqBNV36NOMhWCbEaGYNz0xbGKqMVys06cLZLGxlz92VpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996307;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+UTRWjOMNO8fQ6hpJaoa68ertoydrDxOtOPWsO1Tymg=;
	b=OU4QpbbDxE6kHl9xd2mD8ToF044f0HK/rgeUJJJXS1xnqkbjeAs1g9b1LgbLtcobJqpb
	 2P+vAGAnZ4BEzQhgOBtdAcjF5aVHoPedtG82ho0YdGQbDMZ5Yn1/bTqKlXlDnGgpYo0tb
	 EC9lDOls65+4n8JaiuDp3NgGD+bjpKFNTFf/60s0BIQrR1PqhQBaPFRuJSYAfIoQqPO9K
	 3aldV5oo3AVrEqInoU8YP0xugDKLyqrjBAnTJ6xozWj+aQALUjQlFhTPVXeIQ7vmxZiDv
	 2rGbftzNSp2ZhznEUBZheakDRwNv7GQOzqtNk9MnQckw+R2QNJoFSE67k390BlRw4jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKYndm5W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FDE606A331
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 13:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKYndm5W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 199541F00A11;
	Fri, 11 Dec 2026 13:38:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996307;
	bh=+UTRWjOMNO8fQ6hpJaoa68ertoydrDxOtOPWsO1Tymg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KKYndm5WUwAoqAg3sCs1DRDkQCCM6v2vZgAxTrT4VsnQBzAbFRjaQKnF3E+13xjmg
	 yq6wmlJrgSOwdrUSDff4pioTGNUic2+noip1b8GIcX21vyRlW7gQk1k43aAbLBynae
	 4cKyfhbnqNU4n3TK9Uwp5JolIQNXUxAQ6bvlZigcbfv+6gaukMcdRgCJ/WTQS/Ot8l
	 v5Ci+5OseKe5VM2BCi1HGLMGSVrC2I2HLs+7cibeKVM76S/igbbpKH+fQ4WF8O5o96
	 kVktBE8/kiLJsHaXHZmB+mDkcg1ZdR4h7S74NoPSXiTZuK5qHcshVIczF6AmPcRHyC
	 LELXHNRtvd/vA==
Message-ID: <sashiko-outbox-263534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dmaengine: mtk-cqdma: initialize channels before
 enabling interrupts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211132608.1373145-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211132608.1373145-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Fri, 11 Dec 2026 13:38:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dmaengine: mtk-cqdma: missing tasklet_kill() on probe failure
  causes UAF
- [Medium] dmaengine: mtk-cqdma: early IRQ during probe causes
  unbalanced enable_irq()
--

commit 71ab8f3f33ec4513386eaf78159fd5949f872e29
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

dmaengine: mtk-cqdma: initialize channels before enabling interrupts

This commit moves tasklet_setup() into the physical channel allocation
loop in mtk_cqdma_probe() and requests the channel IRQs in a separate
loop afterward.

> diff --git a/drivers/dma/mediatek/mtk-cqdma.c b/drivers/dma/mediatek/mtk-=
cqdma.c
> index a7000608ddeac..1c96879c0f20f 100644
> --- a/drivers/dma/mediatek/mtk-cqdma.c
> +++ b/drivers/dma/mediatek/mtk-cqdma.c
> @@ -824,6 +824,10 @@ static int mtk_cqdma_probe(struct platform_device *p=
dev)
>  			return err;
>  		cqdma->pc[i]->irq =3D err;
> =20
> +		tasklet_setup(&cqdma->pc[i]->tasklet, mtk_cqdma_tasklet_cb);
> +	}

[Severity: Medium]
Can a probe failure after devm_request_irq() cause a use-after-free of
cqdma->pc[i] in mtk_cqdma_tasklet_cb()?

Moving tasklet_setup() ahead of devm_request_irq() means an early
interrupt can now schedule pc[i]->tasklet before probe finishes.  If a
later step such as mtk_cqdma_hw_init() fails, devres unwinds via
devm_irq_release() -> free_irq() without killing scheduled tasklets, and
then frees cqdma->pc[i]:

CPU0                              CPU1
mtk_cqdma_probe()
  devm_request_irq(...)
                                  mtk_cqdma_irq()
                                    tasklet_schedule(&pc[i]->tasklet)
  mtk_cqdma_hw_init() -> error
  devres_release_all()
    free_irq(...)
    kfree(pc[i])
                                  mtk_cqdma_tasklet_cb()
                                    spin_lock_irqsave(&pc->lock, ...)
                                      <-- use-after-free

When the tasklet runs, it accesses the freed pc[i] and calls
enable_irq(pc->irq) after free_irq().  Registering a devm action to call
tasklet_kill() before devm_request_irq() would ensure devres frees the
IRQs and drains the tasklets before freeing cqdma->pc[i].

> +
> +	for (i =3D 0; i < cqdma->dma_channels; ++i) {
>  		err =3D devm_request_irq(&pdev->dev, cqdma->pc[i]->irq,
>  				       mtk_cqdma_irq, 0, dev_name(&pdev->dev),
>  				       cqdma);

[Severity: Medium]
Does requesting the IRQs sequentially allow an early interrupt on channel
0 to trigger an unbalanced enable_irq() on an unrequested sibling channel?

Because all pc[j] entries are now initialized before this loop, an IRQ
on pc[0] can enter mtk_cqdma_irq() before devm_request_irq() runs for a
later channel j.  mtk_cqdma_irq() scans all dma_channels, so if
MTK_CQDMA_INT_FLAG_BIT is set on pc[j], it calls disable_irq_nosync()
and schedules pc[j]->tasklet before pc[j]->irq is requested:

CPU0                              CPU1
mtk_cqdma_probe()
  devm_request_irq(pc[0]->irq)
                                  mtk_cqdma_irq()
                                    disable_irq_nosync(pc[j]->irq)
                                    tasklet_schedule(&pc[j]->tasklet)
  devm_request_irq(pc[j]->irq)
    irq_startup()
      desc->depth =3D 0
                                  mtk_cqdma_tasklet_cb()
                                    enable_irq(pc[j]->irq)
                                      <-- WARN: unbalanced enable

irq_startup() resets desc->depth to 0 and unmasks pc[j]->irq, so the
pending tasklet's enable_irq() hits the unbalanced enable WARN() in
__enable_irq().

If devm_request_irq() for pc[j]->irq fails instead, mtk_cqdma_irq() has
already disabled and scheduled an enable on an IRQ this driver never
acquired.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211132608.1373=
145-1-yuanfuxie@stu.pku.edu.cn?part=3D1
