Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555289;
	b=cE546UkXFCHXHm9SxW29C9k/YoSXPRqZJB5sxrJ1aCv27LJSSnzZ/7bfsub0QqNon/xO
	 cOsh1CHdkckcjPFXEvL9huAG+1cVTYZ8swgz2+ge1uRI6HgglbSSXdcXZp1Rz5Xl4Cyy6
	 sIo9n268yG+j6s72HcTvhjWw2ZmxUes2p+lJWOiDGCn6AarSUy/KVNl34pGlZxyfkvfYs
	 MhjLfPnNTmIruM6Fr50TTxsVHrW2G2h9vyawVWTJJw5rG3ES6+P632td6LQIpqdCF0oc6
	 N71rfvRZ9k1d2GgppBVFxvHKd8vw5pStZljKGvnIZWSXnBV4A5WKTqg9ZvKRFwkfP8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555289;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V+Gd9uJXvGwxW7c16RPsuOwwhJUCGlRF6ED0WDSW7Tc=;
	b=t4RrvJwO+hkrYRKzpiPv6QlzsJCerd9duE+K6xRuB78lqbiIkm0t5WHXMlry2kUU3T+s
	 PT4l7wAw7vfC52W1yyaHtFIkK/uL7XxTZSbJ8E0Fv8YsMRslEFGCLTDhKpBI6wDXDIK/w
	 MnGzjp0bWSXfSRUCH9MPAMGfim+/s//q520YfoHoCjrIGkkQ3L8exeQn0X66LDq2pMdOe
	 dUttz8DSIr17hAtVYsaei4TUpdrOOrpQagiSWIzO3PHd01CNZFC8Hc5OuTUttGbYCT9+M
	 KZyEdUY3bAGS5BB2R3HKlONcMA5WvKjZEfyMHtz+pOexBdL0T9hcDeBxKQ6WUD9q66Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=be3dYyoP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB8F606A31D
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 00:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=be3dYyoP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 126271F000DA;
	Fri, 18 Dec 2026 00:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797555289;
	bh=V+Gd9uJXvGwxW7c16RPsuOwwhJUCGlRF6ED0WDSW7Tc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=be3dYyoPH4E+mgP1RJzIOf03p1sAu/ye0aQ2Vfja2R+Wiy//UbRFnNpZyNPUOd3R/
	 1JhDOHayH7/mJfHwXv0TKdNfpGkQXwaocgXKCIpnSLFDykg4mQrTzWcPqTO4GTSR7u
	 9JD1wN98myuUsyXMl+pMle+wCLOfu2LI1PPb/GU7Ynv411zoG1rRXhSNQulCaWRGdk
	 9dplo8mDXBoDv1jubCq21QHKFwlKquPpdGByWeuv6W3sK0+pbgb0X49vlpCffiMuOW
	 Ru3qiGf20Rn91hq+cqeTvlqxBsDIwb0BM6L0LiAB7yfbd/S1V/cIZB+NU9doZRj8Nd
	 9w94ujUACkA6g==
Message-ID: <sashiko-outbox-276498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dmaengine: ti: k3-udma-v2: wait for channel teardown
 on suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?S2V2aW4gSGlsbWFuIChUSSk=?= <khilman@baylibre.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261217-k3-udma-v2-suspend-teardown-v2-1-de0eaa9af221@baylibre.com>
References: <20261217-k3-udma-v2-suspend-teardown-v2-1-de0eaa9af221@baylibre.com>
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
Date: Fri, 18 Dec 2026 00:54:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: ti: skipping udma_terminate_all() on suspend can
  restart channel
--

commit 84796ddf5c0f1c8bb435bb99c708babfe60258bc
Author: Kevin Hilman (TI) <khilman@baylibre.com>

dmaengine: ti: k3-udma-v2: wait for channel teardown on suspend

This commit terminates and synchronizes in-use DMA channels in
udma_v2_pm_suspend() before freeing their resources, skipping
udma_terminate_all() when a channel is already in UDMA_CHAN_IS_TERMINATING.

> diff --git a/drivers/dma/ti/k3-udma-v2.c b/drivers/dma/ti/k3-udma-v2.c
> index ec604e9db8f4f..2ae45647c946f 100644
> --- a/drivers/dma/ti/k3-udma-v2.c
> +++ b/drivers/dma/ti/k3-udma-v2.c
> @@ -1533,6 +1533,16 @@ static int __maybe_unused udma_v2_pm_suspend(struc=
t device *dev)
>  			       sizeof(struct udma_chan_config));
>  			dev_dbg(dev, "Suspending channel %s\n",
>  				dma_chan_name(chan));
> +			/*
> +			 * Wait for the teardown to complete before freeing the
> +			 * channel, so its completion cannot reach the ring after
> +			 * the ring and its interrupt are released. A teardown is
> +			 * already in progress if the client terminated the
> +			 * channel without synchronizing.
> +			 */
> +			if (uc->state !=3D UDMA_CHAN_IS_TERMINATING)
> +				udma_terminate_all(chan);
> +			udma_synchronize(chan);
>  			ud->ddev.device_free_chan_resources(chan);

[Severity: Medium]
Can skipping udma_terminate_all() here allow udma_v2_ring_irq_handler() to
restart the channel from queued descriptors?

udma_issue_pending() leaves newly issued descriptors on uc->vc.desc_issued
while uc->state is UDMA_CHAN_IS_TERMINATING and the channel is still
running.  Because udma_v2_pm_suspend() reads uc->state without uc->vc.lock
and skips udma_terminate_all(), those descriptors are never drained.

When the in-flight TDCM arrives, udma_v2_ring_irq_handler() wakes
udma_synchronize() before calling ud->start(uc), which pops
uc->vc.desc_issued and re-enables the hardware channel:

CPU0                                CPU1 (<hardirq>)
udma_v2_pm_suspend()
  uc->state =3D=3D IS_TERMINATING
  udma_synchronize()
    wait_for_completion_timeout()
                                    udma_v2_ring_irq_handler()
                                      complete_all(&uc->teardown_completed)
    uc->ud->reset_chan(uc, false)
    udma_reset_rings(uc)
                                      ud->start(uc)  <-- restarts channel
  udma_free_chan_resources()
    udma_terminate_all()  <-- new unsynchronized teardown
    free_irq() / dma_pool_destroy()

If ud->start(uc) re-enables the channel after reset_chan(uc, false),
udma_free_chan_resources() triggers a new unsynchronized teardown right
before free_irq() and ring teardown, reintroducing the latched ring
interrupt on resume or DMA against freed rings.

If the TDCM instead completes before udma_synchronize() checks uc->state,
udma_synchronize() skips waiting and resets the newly started transfer
without teardown.

Draining uc->vc.desc_issued unconditionally under uc->vc.lock while guarding
only uc->ud->stop(uc) against UDMA_CHAN_IS_TERMINATING would avoid both
races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-k3-udma-v2=
-suspend-teardown-v2-1-de0eaa9af221@baylibre.com?part=3D1
