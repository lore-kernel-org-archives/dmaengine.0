Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752944;
	b=ykPLFIEElzqfNRZTH0n6SIGFVQhlYzvHb14cNrka3W8G2j6GE/FlEc9HelCExT18fdjq
	 1so8A3lK0dOm6VMxb79HpiQpgb3sUCDK/O3mvdGYBP9k3SEj723ZZ4rn6ixpvbQv2ZrYD
	 36KPiuOuQQRSJ0x0/wLN8UYs5kQayw7cQSbLBN6f9PEIZ6+nm8Ed0T2fJuJR418W+W1S3
	 alLnFGqlM3KeeLX3AAq3QcyYTAwVeHQmDKAw/ykmuJBcPx2hLbv4hnNAFEdsKoTYwdhxE
	 5nxJnPFH3NEvaYROZEp8OUBENU9kW89RChoj8kGRhpck+1fzFPmExkVuiELAUH/ZSug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XSs4E/dtUKx0HCPaYnDrf99EdEwP10nG+3M/Dc7uk6Y=;
	b=bIsvhWOqtol+IgItoaNV0Va0Rhfnbwjb2qur0s1vKPSh5L16bnGIA3qgfLsZRhkDpsG7
	 LzHi4iU6RsdK/6iZVWBCuWtsb0lMiYQ5oIvjykRjcH7ldCWGUfsxMcGlUfpNfOLmKUTul
	 BxetxqUSuK7r8OJk7L9GQuK0t5JzUSE0H4kCM8DQZu9iX0MN3xrxcq++KFg/vI8jX8EB1
	 Lu/ThujBNsuxfViiEtqgzCEB41KutPOE85cTeVTxnftGFyxEjeKfzhZ3q01tMj441ggV8
	 sLcxVo8Pw6zuhxkkaDvxvd70FORq1+AUQ69hGo2OMk8AvKveX7bJIo10TjpPMAHytEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APBo8f+y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D631606A32D
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 18:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APBo8f+y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A11F11F0092B;
	Tue,  8 Dec 2026 18:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752943;
	bh=XSs4E/dtUKx0HCPaYnDrf99EdEwP10nG+3M/Dc7uk6Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=APBo8f+y7OHcQzZ/KB12uz+Sl41IjQZvt8AU9OdMF6k41XG2V1yGZb1igBo1lKe6h
	 kIi09xf+xn+a5ktTmqr6BYtOXWFXH3PkAthK+SvZ7zZ75k2is0mI3jAs/ScY/XMYAT
	 s4p51yUnOEseuCCQYN8EpxEk1EFsw01662EKvq07vnB1rlS6EdUQ7TOT8xeeegk3ce
	 s2t5zvezWd8OEKOEIapdophEChUziJoUI/I8AWiDG6NfWc+s413HcLACAk57wmoHeo
	 VZnAfQ0XN63KFv3aYG3ruhPvWv/IeG7oPGM+SHPDqyg/iDljBmXhurr9iGXaL0J9il
	 6gDiDUG25X/FA==
Message-ID: <sashiko-outbox-257204@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] dmaengine: mediatek: hsdma: Fix channel
 unregistration on remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yige Jiang" <yigejiang86@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261209.dma.179674684729.76181.9303558247913646915.3@gmail.com>
References: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
 <20261209.dma.179674684729.76181.9303558247913646915.3@gmail.com>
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
Date: Tue, 08 Dec 2026 18:02:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: mtk-hsdma: unregister DMA device after hw deinit
  on remove
--

commit e0718aaef1f20c6f42fd134e1a1c73ac8ec48b79
Author: Yige Jiang <yigejiang86@gmail.com>

dmaengine: mediatek: hsdma: Fix channel unregistration on remove

This commit stops mtk_hsdma_remove() from deleting virtual channels from
hsdma->ddev.channels before dma_async_device_unregister(), and moves
of_dma_controller_free() ahead of dma_async_device_unregister().

> diff --git a/drivers/dma/mediatek/mtk-hsdma.c b/drivers/dma/mediatek/mtk-=
hsdma.c
> index ad5883cf61655..a75b37db5cb88 100644
> --- a/drivers/dma/mediatek/mtk-hsdma.c
> +++ b/drivers/dma/mediatek/mtk-hsdma.c
> @@ -1030,8 +1030,6 @@ static void mtk_hsdma_remove(struct platform_device=
 *pdev)
>  	/* Kill VC task */
>  	for (i =3D 0; i < hsdma->dma_requests; i++) {
>  		vc =3D &hsdma->vc[i];
> -
> -		list_del(&vc->vc.chan.device_node);
>  		tasklet_kill(&vc->vc.task);
>  	}
> =20
> @@ -1044,8 +1042,8 @@ static void mtk_hsdma_remove(struct platform_device=
 *pdev)
>  	/* Disable hardware */
>  	mtk_hsdma_hw_deinit(hsdma);
> =20
> -	dma_async_device_unregister(&hsdma->ddev);
>  	of_dma_controller_free(pdev->dev.of_node);
> +	dma_async_device_unregister(&hsdma->ddev);
>  }

[Severity: Medium]
Can a concurrent DMA client now acquire a channel after
mtk_hsdma_hw_deinit() has turned off the clock and dropped runtime PM?

With list_del(&vc->vc.chan.device_node) removed, the virtual channels
stay on hsdma->ddev.channels until dma_async_device_unregister() runs
at the end of mtk_hsdma_remove().  During sysfs unbind (or when
built-in), try_module_get() and dma_device_get() still succeed:

CPU0                              CPU1
mtk_hsdma_remove()
  synchronize_irq()
  mtk_hsdma_hw_deinit()
    clk_disable_unprepare()
    pm_runtime_put_sync()
                                  of_dma_request_slave_channel()
                                    ...
                                    dma_chan_get()
                                      mtk_hsdma_alloc_pchan()
                                        mtk_dma_clr()  <-- unclocked MMIO
  of_dma_controller_free()
  dma_async_device_unregister()
devres frees hsdma                <-- client still holds ref

mtk_hsdma_alloc_pchan() then accesses unclocked, power-gated MMIO
registers (risking a bus hang or external abort) and re-enables DMA and
interrupts after synchronize_irq().  The client reference also keeps
hsdma->ddev linked when devres frees hsdma, causing a use-after-free.

Calling of_dma_controller_free() and dma_async_device_unregister() at
the start of mtk_hsdma_remove(), before disabling interrupts, killing
tasklets, and calling mtk_hsdma_hw_deinit(), would prevent new channel
acquisitions during hardware teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209.dma.179674=
684729.76181.9303558247913646915.0@gmail.com?part=3D3
