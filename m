Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744536;
	b=asd5L/KmfLiphrutyGu5s1ZF0H+vEtmx8+nmy3AqZRPUD0jB0oW99kUfh6REtmaaySYw
	 11a6o8i8AiRtj//zNDjE7V7qHV53x80eNgl0TpU9sXE06q1F5gznupAlei9s+z7H7ZUn3
	 dyKv9iJl525jTB2ECzPvFmAxjEJy/qvdTtaZ9gcfDAcDr1LdQGttVhfybb9sHJfFq0SRx
	 y3XrGeAhDWT0HHaFHPvbjplSq4Gpo2RwWjY9USgFObk20UzjxfGwTp59p73K3NFcRp343
	 2MPWDtl0MvLxDu/HFNEsXlJhB/eAUoOOxHL2dbQqqCs6t4zWytwSscZdiVMa1soqltg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744536;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dldIrl1FTTGAdjTf/YFusivb/eZZ1a7RYW8lztw7yPo=;
	b=czJFe7bxWbxiwse4efxFkyeSWflE9Q/JUpmsibPpU3ulESsO6FvBphwEXduUmetlbHzI
	 yECjeiO1GExNnuP5uKnm58c1MNJWKWn51Wo4+UK+nAbPLjIyTEY7HsHaNVBvQYwV9DL7y
	 bNam7QvYMGglzuagRHZ9ixYMJPuKuWDvrDLpdw/wEIuaFudWYMqZWfMStxIjL4S1uOXEC
	 zwxkROvTGkSgul5TN/D89qk8PVcgtw7dhSyoRIsm4l31SBBvSAdklZa2Xrqv0l8t8IiLl
	 bT1VZQbhqqUR687x6M3iPGDMHtchTDe6b2XJ/RHDiRCSqU6sOrtRrsTzs+Rk2YLK5hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uns7+Qhg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED784606A330
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uns7+Qhg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A086A1F0092B;
	Tue,  8 Dec 2026 15:42:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744535;
	bh=dldIrl1FTTGAdjTf/YFusivb/eZZ1a7RYW8lztw7yPo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Uns7+Qhg3qMO8yzlDSIctIYBeY3A4kA6QR3zcSWarKSGbhQwGU+VklnifkNy7xoiJ
	 b74qG9bGTGD/p2yvAKG3Bk1OJrMUVwHGVLALWorXvBAIa08OZdvFMdWIfq07Ds20lp
	 yDT/KIWrGLhGoPWCpfnnJMRLolzRIaJU0mZ8XHZPFur8lNGFht2fV5J/7cD74GXljT
	 xvV7FRpGVcQqlc67jw1vdM8ea0JKdiyHLhO1i86CUFEcDtMuabLFD43lMEfZru421M
	 yJz0M0+TZ1r1+6BBoeYNP2gRJLE4yi56TA/lCgqu25Xhd50VUdJy4HfShPquc2lgGH
	 MTKBaaL9MOrRA==
Message-ID: <sashiko-outbox-256929@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 02/30] dmaengine: back channel BH helpers with WQ_BH
Reply-To: sashiko-reviews@lists.linux.dev
To: "Allen Pais" <allen.lkml@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <cf2659637c56253aff8afb6cbf2c7e33143aa3a3.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
 <cf2659637c56253aff8afb6cbf2c7e33143aa3a3.1796741955.git.allen.lkml@gmail.com>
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
Date: Tue, 08 Dec 2026 15:42:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] dmaengine: concurrent dmaengine_kill_bh() returns before inline
  BH finishes
--

commit 0e69b14d33ef18662318773c8bade09c52a0a9f7
Author: Allen Pais <allen.lkml@gmail.com>

dmaengine: back channel BH helpers with WQ_BH

This commit replaces the per-channel tasklet in the dmaengine BH helpers
with a dedicated WQ_BH | WQ_PERCPU workqueue and implements
dmaengine_kill_bh() using disable_work_sync() with an inline fallback.

> diff --git a/drivers/dma/dmaengine.c b/drivers/dma/dmaengine.c
> index cbc1c9192e282..316112560a897 100644
> --- a/drivers/dma/dmaengine.c
> +++ b/drivers/dma/dmaengine.c

[ ... ]

> @@ -1504,7 +1526,24 @@ void dmaengine_kill_bh(struct dma_chan *chan)
>  	if (!chan->bh_work_initialized)
>  		return;
> =20
> -	tasklet_kill(&chan->bh_tasklet);
> +	/*
> +	 * Keep the tasklet_kill() semantics: wait for a running instance,
> +	 * run an instance that is still queued, and drop any re-schedule
> +	 * made meanwhile, including one from the callback itself.
> +	 *
> +	 * flush_work() is not enough here: a callback that re-schedules
> +	 * itself queues the work behind the flush barrier, so the work can
> +	 * still run after this function returns. Disabling the work makes
> +	 * dmaengine_schedule_bh() a no-op until it is enabled again, and
> +	 * also keeps flush dependency checks quiet for callers running on
> +	 * WQ_MEM_RECLAIM workqueues.
> +	 */
> +	if (disable_work_sync(&chan->bh_work)) {
> +		local_bh_disable();
> +		dma_chan_bh_run(chan);
> +		local_bh_enable();
> +	}
> +	enable_work(&chan->bh_work);
>  }

[Severity: High]
Can a concurrent dmaengine_kill_bh() return while dma_chan_bh_run(chan) is
still executing inline on another CPU?

When chan->bh_work is pending, the first caller's disable_work_sync()
cancels it and runs dma_chan_bh_run(chan) on its own stack.  A second
caller's disable_work_sync() only waits for workqueue workers in
start_flush_work(), so it returns false immediately without waiting.

CPU0                                CPU1
vchan_synchronize()
  dmaengine_kill_bh(&vc->chan)
    disable_work_sync() -> true
    dma_chan_bh_run()
      vchan_complete()
                                    vchan_synchronize()
                                      dmaengine_kill_bh(&vc->chan)
                                        disable_work_sync() -> false
                                        enable_work()
                                      vchan_dma_desc_free_list()
        dmaengine_desc_callback_invoke(..., &vd->tx_result)
                                        <-- use-after-free

This can happen when the inline completion callback wakes a waiter that
immediately calls dmaengine_terminate_sync() or dma_release_channel().
Unlike tasklet_kill(), which serialized callers on TASKLET_STATE_SCHED,
the second caller can free descriptors or chan while CPU0 is still running.

Until CPU0 finishes dma_chan_bh_run() and calls enable_work(), the disable
count also stays at 1, so any dmaengine_schedule_bh() on a reused channel
is silently dropped.

Serializing dmaengine_kill_bh() per channel around the disable, inline run,
and enable sequence would restore the tasklet_kill() guarantee.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796741955.gi=
t.allen.lkml@gmail.com?part=3D2
