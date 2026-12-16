Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448819;
	b=L401bjFHU7Wk8QRLJRgQNZvuOT8MxygJc8Ja4Pvi3Vgh6HBdLDqyykHYutj0oWN/a8JF
	 DKoip0MYqY/cO9Gp8wOKS4beZVOiMD8AZjLQkSYxe93haZZ4pKqW53Ev3SL9WYl5TLyzn
	 aQAacoSJdEbqCNcCeb5ZupCt+88FJ74B1C6cRDDU4iI3as3JbP+PjrOxXR3mQVGIIsFYS
	 vfyzNVLZdwzFDTTtygQsdfDsGy3MLezpZn1NBsK2YOZfz3w60gEZT9uTWIZfT9VOLJdgc
	 CD+/FAEdf+ogWCCOINhDAHN7R7UH0v/XYOO0daDPipaHl99heJupfF6jyxuhcR5aBVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448819;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=anV5tQhYC0rdUIpiHwDkOKZiwfDSaxppqSS7DWOeA0A=;
	b=MSnrXl6YYbe8YOiE2R8maexxeZUp7cSf/os1b/KOrbAUjR+VGDTQCkr7yJUj182kuzt7
	 GLzmUHa9r3UH+iQ44JWXouITRChyabImo6zuPkfEo3Bg+xa3fmQxzNpnUdDF8VwvP3blm
	 isTyu8MLIq0VQtk8+H140VBDBR+I3F1h7FH6uvtILj16NpNKKudr6j7smAwokkS1ZJqSO
	 aRyWPCHIXMntdPC0M6WZ7lL8XZnUIEkxnxizR0tYDH/yan5kZMr6zmfGmLCzkRw1UOM3G
	 JbpPW0ez1Sa+oiuYt+L8iZ1+mk98yoGlRB1Zp3ZQxwqOQ+FMtVNebLKTVq7YgRC8s1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ls2e3e4S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66473606A321
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 19:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ls2e3e4S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2EE61F01562;
	Wed, 16 Dec 2026 19:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448819;
	bh=anV5tQhYC0rdUIpiHwDkOKZiwfDSaxppqSS7DWOeA0A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ls2e3e4SCwW13S+3n43z7VVe9B1EazQQ4IrC/otR807bLxaB2sdl755vI5sykFmUb
	 GTjy1PFHvDQ/W/mMQo1weDGAkR19k8spk52s7FpS9vqEky+8mAdJXk4qPLJpa/YL4P
	 YnhSyQaw9O5pE9/GYMa8bZLDfvVSySbVb4e3yyEqhPj1UyRGNaRDxVf2wIsG71AX7p
	 LgPDkMCHYwOS7VVLv+aPED3HN3xNhatmFrRA22vnmJ0Og6gNheS9BVNbPmrXtUwHDU
	 /rYUelsiybfUAzDfBLyqZPRSN68v784+4ZXhCDLIkHB4Csw6hWrjC2j0+GOtMZeQwF
	 WBXb6vgDqJirg==
Message-ID: <sashiko-outbox-273737@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/8] dmaengine: amlogic: Allocate free_wq with devm
 to fix probe leak and remove order
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-amlogic@lists.infradead.org, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261216191002.2963792-5-lee@kernel.org>
References: <20261216191002.2963792-1-lee@kernel.org>
 <20261216191002.2963792-5-lee@kernel.org>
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
Date: Wed, 16 Dec 2026 19:20:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: amlogic: remove() kills tasklets before devm IRQ
  teardown
--

commit 39bd98639fae5e2dad634cb8f21e54904211972d
Author: Lee Jones <lee@kernel.org>

dmaengine: amlogic: Allocate free_wq with devm to fix probe leak and remove=
 order

This commit switches aml_dma->free_wq from alloc_ordered_workqueue() to
devm_alloc_ordered_workqueue() and drops the explicit destroy_workqueue()
call from aml_dma_remove().

> diff --git a/drivers/dma/amlogic-dma.c b/drivers/dma/amlogic-dma.c
> index 684121d13fcab..791bd82743d31 100644
> --- a/drivers/dma/amlogic-dma.c
> +++ b/drivers/dma/amlogic-dma.c
> @@ -620,7 +620,7 @@ static int aml_dma_probe(struct platform_device *pdev)
>  	if (!aml_dma)
>  		return -ENOMEM;
> =20
> -	aml_dma->free_wq =3D alloc_ordered_workqueue("aml_dma_free", 0);
> +	aml_dma->free_wq =3D devm_alloc_ordered_workqueue(&pdev->dev, "aml_dma_=
free", 0);
>  	if (!aml_dma->free_wq)
>  		return -ENOMEM;
> =20
> @@ -712,7 +712,6 @@ static void aml_dma_remove(struct platform_device *pd=
ev)
>  		if (aml_chan)
>  			tasklet_kill(&aml_chan->vchan.task);
>  	}
> -	destroy_workqueue(aml_dma->free_wq);
>  }

[Severity: Medium]
Can an in-flight interrupt still reschedule a vchan tasklet after
tasklet_kill() returns here?

CPU0                              CPU1
aml_dma_remove()
  tasklet_kill(&vchan.task)
                                  aml_dma_interrupt_handler()
                                    vchan_cookie_complete()
                                      tasklet_schedule(&vchan.task)
                                    aml_dma_start()
devres_release_all()
  dma_async_device_unregister()
  free_irq()
  clk_disable_unprepare()
  destroy_workqueue(free_wq)
  devm_kfree(aml_dma)
                                  vchan_complete()  <-- use-after-free
                                    aml_dma_free_desc()
                                      queue_work(free_wq, ...)

The IRQ stays active until devres_release_all() runs after
aml_dma_remove().  Neither dma_async_device_unregister() nor free_irq()
kills vchan tasklets, so a rescheduled tasklet can touch freed aml_dma
and queue onto the destroyed free_wq.

In addition, aml_dma_remove() does not halt active channels, so an
in-flight IRQ calling aml_dma_start() can clear the interrupt mask and
start a new transfer that runs across clk_disable_unprepare().

Freeing the IRQ and halting active channels before calling
tasklet_kill() would ensure tasklets finish before free_wq is destroyed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216191002.2963=
792-1-lee@kernel.org?part=3D4
