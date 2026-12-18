Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615231;
	b=ATWtA5mgDHgqZIRE2Ar6rjhUuv//bbS3oYlZxOQ6CQFRP4IcGiOBANOBgL7TWloRfYp8
	 5JyVq6a8AStVi0yowBIJDjxwYc/BMpg74OJVUvYNMBf/5O/vi9irm3YNvBgB/e2FObLPk
	 d9xd7TrLvJfu47GgRPHt4MgPSWPu2un25rOaI0VRH0vl5/oQi/SdKgMXK0+MELks+rbBY
	 isNde8C6aXOwhxVQ3Et5d0h5cSwQxminNRI9aBZT3cEcgt85/sFcay185jqYhzpuke2SY
	 G+hr6Ma0y1RkSaSaKAWkz2Ntd6Lszo6jTpD1RJhkWPjb7MieMRiXM4EZDlTpl0N5T1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615231;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/3esGOy3/YMiHm2Nyv6LHQQ883q+lxeBS0zDgaotu4w=;
	b=ZC5jscP+BQFgozVXBx6NUTtDFYHhCcuFG1Wdqzyc3uXY5Gl0v9hfh9U15xlBAggY4WFA
	 3ulobh/Mtl3WI0JYosVeJPGS/o2OGgqMvE6A1Njkvd0XBBv8Ghalu4bfboDgUvufE9xF+
	 45nJ7G/KkTTGyrCcMsfeGzJ+Kk6kJVDGUxNv//JKrBItPknNqxIrcdvBtaS58cTM2qNt+
	 5G+4LIES/50TbpBAX2If+zhvmUoa5Cbd6W/6kqzSj/rJMjCWrv6v8uac4evICasXIibna
	 AdZlFpIbHewblm/7Wr6BunWychiWYBc4MNsG8KRX1u3VRzEUd5fekTjKcgzJhX+HtSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DvOlZjGs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB47606A32D
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 17:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DvOlZjGs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B9B51F000DA;
	Fri, 18 Dec 2026 17:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615230;
	bh=/3esGOy3/YMiHm2Nyv6LHQQ883q+lxeBS0zDgaotu4w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DvOlZjGseAhN0RC7IPRlTvD0QJ6/I0EIqvMsHEvOmOxlovzPzDQ3QZdlerWuNXvFZ
	 KHcOp94UycijjC6vm0i3GkYRkor8bSh/UWS3JNlGH/Ue7sFtE/beiUTQBdOjEtbrRD
	 1p4h/fq0ITv9wGTp5bO9huhTuHRfPPgSRDdYM/dZQ1953ajt47SbKAC0EKDKnT+akY
	 CA2oh7ynnWL4DedRx+XbY+N7HhxyA7LS2zLmLFSgMPFZl6wK8Lihbx8rAE9hInrtvY
	 /CezM0Hq/PnuFqXMuNMJguUJgaePQjnK1P2cNDSd8CP2yHC56uIxJSm1RNByvBZh65
	 vu6wi8cncptAg==
Message-ID: <sashiko-outbox-278307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] dmaengine: ti: k3-udma-v2: wait for channel teardown
 on suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?S2V2aW4gSGlsbWFuIChUSSk=?= <khilman@baylibre.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218-k3-udma-v2-suspend-teardown-v3-1-a3d50dc98c51@baylibre.com>
References: <20261218-k3-udma-v2-suspend-teardown-v3-1-a3d50dc98c51@baylibre.com>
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
Date: Fri, 18 Dec 2026 17:33:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: ti: udma_v2_pm_suspend() restarts teardown when
  stop fails
--

commit 2651087be792ac49f138a32e4ff1306bc0c80a17
Author: Kevin Hilman (TI) <khilman@baylibre.com>

dmaengine: ti: k3-udma-v2: wait for channel teardown on suspend

This commit terminates and synchronizes in-use DMA channels during suspend
before freeing their resources, and updates udma_terminate_all() to avoid
stopping a channel again while its teardown is already in progress.

> diff --git a/drivers/dma/ti/k3-udma-v2.c b/drivers/dma/ti/k3-udma-v2.c
> index ec604e9db8f4f..14995e59e720c 100644
> --- a/drivers/dma/ti/k3-udma-v2.c
> +++ b/drivers/dma/ti/k3-udma-v2.c
> @@ -1533,6 +1533,13 @@ static int __maybe_unused udma_v2_pm_suspend(struc=
t device *dev)
>  			       sizeof(struct udma_chan_config));
>  			dev_dbg(dev, "Suspending channel %s\n",
>  				dma_chan_name(chan));
> +			/*
> +			 * Wait for the teardown to complete before freeing the
> +			 * channel, so its completion cannot reach the ring after
> +			 * the ring and its interrupt are released.
> +			 */
> +			udma_terminate_all(chan);
> +			udma_synchronize(chan);
>  			ud->ddev.device_free_chan_resources(chan);
>  		}
>  	}

[Severity: Medium]
Can device_free_chan_resources() start a second, unwaited teardown if the
channel refuses to stop during udma_synchronize()?

udma_synchronize() calls uc->ud->reset_chan(uc, false), which unconditional=
ly
sets uc->state to UDMA_CHAN_IS_IDLE even if UDMA_CHAN_RT_CTL_EN remains set
in hardware, and udma_reset_rings() clears uc->terminated_desc.

When udma_free_chan_resources() then calls udma_terminate_all(),
udma_is_chan_running(uc) is still true while uc->state is no longer
UDMA_CHAN_IS_TERMINATING, so uc->ud->stop(uc) runs again.

Because uc->terminated_desc is already NULL, udma_free_chan_resources() ski=
ps
its reset_chan() and udma_reset_rings() cleanup and proceeds straight to
free_irq() and ring deallocation with the new teardown in flight, which can
still leave a latched ring interrupt across suspend and resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-k3-udma-v2=
-suspend-teardown-v3-1-a3d50dc98c51@baylibre.com?part=3D1
