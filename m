Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449000;
	b=B1F+jGCvEMTdr5qAiQptysSFobev7/tlgSVwBNb+EyW9TYjNxchuB3I6SF0q+w3ihzkX
	 wwubX9NzGQA2RGPXnILlbeqL4IM+t/zkMCWCyX2qTZ/xgW8iBT8uZRqDq4uAegoNOVEPq
	 M+kLgW+GI5vp7brTMehRuhoLiVcl9Eu8ynbEpo5dzRWg/qvEtYMHTZqy+AK+MWRdCfEH7
	 VlLfCeFRQorm93F0Va8lnuvcso9glF2856rZiYC0jBQOM26yOumRmfOFkIEwCxI2YJn3T
	 m8LeT0YYuierFMp4AtjW7bOxX57tUchZGS+Wx7iDq+1hvD+dm4BdFmfMH3YIaLU9XJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449000;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pMSxrDwawcrOtZdcZ9TyFR6KTSY0UjIsEil5pOgSZ28=;
	b=pCfo/fS4E//DE+Tso55iGGyQ2XTmic6h+PGhpAponZ67wwcWz7dSsFyNKP57a1PKZSqk
	 OFcy7ztR6oTp4ZhNNI3mHEHska0RoMcKshj5HQ/bSYCLseBjDxvCmt9UUZP8GgOE54xmq
	 4IudiMaGqpnEGe93oHUzKSfolF5UofWiihsFE9rn8+voCpRb2LRhpRoADXyCqpjPtczaD
	 1/PemrNvi2WsTPwpsoJxRv10quBBmbQ8uKM10hzt73ldT75DepCPgp2MvfXczhbrH0Mmo
	 Bk4snAG3BA4WMmrRHfn9d9JT3hTPDZ9FXxUNSt55fQSg31pP8h4rPidb2B53fnJNc8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nq1vOYsr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE580606A320
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 19:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nq1vOYsr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C7A41F00936;
	Wed, 16 Dec 2026 19:23:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797449000;
	bh=pMSxrDwawcrOtZdcZ9TyFR6KTSY0UjIsEil5pOgSZ28=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nq1vOYsrDSo8v8C1IK7cLfxHhttfPT90/Jgtuai5lZWlx4c9JqOx08rDyGOKgw5yr
	 yskBVEzxFKDzxGEd9Jgq3cte0QuZMtFYNVOksuIl04Y01CCoGtTFT1cZeAZVqVspFe
	 a41z86qI/Wa/Xxyswfe35bR5aGCvxyU+NzEwmLtW8MdgTWXgCJ1jzMvuy1DjG1msmS
	 lGSswdDsXVxhpeILEGYm9phi9x+l5W40XZGDKUL85PVR77ea7dhmCdG9QpUQN5ZVhr
	 6ZIfJBLvjM/0lTeIECnnjqOM+ujx5WZbwSuvioap1D3FSh9jsUCw12QoJdlkxVF0CP
	 29bFnkqg7VPeg==
Message-ID: <sashiko-outbox-273742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/8] dmaengine: ae4dma: Let the pending work exit
 before cancelling it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261216191002.2963792-3-lee@kernel.org>
References: <20261216191002.2963792-1-lee@kernel.org>
 <20261216191002.2963792-3-lee@kernel.org>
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
Date: Wed, 16 Dec 2026 19:23:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: ae4dma: ae4_pending_work() exits without draining
  cmds or waiters
--

commit 8a228086a46a35e292a620ae5e2690ab728051d2
Author: Lee Jones <lee@kernel.org>

dmaengine: ae4dma: Let the pending work exit before cancelling it

This commit adds a per-queue stop flag so ae4_destroy_work() can wake
ae4_pending_work() and let it exit its loop before cancelling the work
and destroying the workqueue.

> diff --git a/drivers/dma/amd/ae4dma/ae4dma-dev.c b/drivers/dma/amd/ae4dma=
/ae4dma-dev.c
> index 8de3bef41b581..be86188da16c5 100644
> --- a/drivers/dma/amd/ae4dma/ae4dma-dev.c
> +++ b/drivers/dma/amd/ae4dma/ae4dma-dev.c
> @@ -23,9 +23,13 @@ static void ae4_pending_work(struct work_struct *work)
> =20
>  	for (;;) {
>  		wait_event_interruptible(ae4cmd_q->q_w,
> +					 READ_ONCE(ae4cmd_q->stop) ||
>  					 ((atomic64_read(&ae4cmd_q->done_cnt)) <
>  					   atomic64_read(&ae4cmd_q->intr_cnt)));
> =20
> +		if (READ_ONCE(ae4cmd_q->stop))
> +			break;
> +
>  		atomic64_inc(&ae4cmd_q->done_cnt);
> =20
>  		mutex_lock(&ae4cmd_q->cmd_lock);
> @@ -81,6 +85,10 @@ void ae4_destroy_work(struct ae4_device *ae4)
>  		if (!ae4cmd_q->pws)
>  			break;
> =20
> +		/* Make ae4_pending_work() leave its loop so that it can be cancelled =
*/
> +		WRITE_ONCE(ae4cmd_q->stop, true);
> +		wake_up(&ae4cmd_q->q_w);
> +
>  		cancel_delayed_work_sync(&ae4cmd_q->p_work);
>  		destroy_workqueue(ae4cmd_q->pws);
>  	}

[Severity: Medium]
Does breaking out of ae4_pending_work() on stop strand queued commands on
ae4cmd_q->cmd and leave submitters blocked on ae4cmd_q->cmp?

ae4_pending_work() is the only consumer of ae4cmd_q->cmd and the only
caller of complete_all(&ae4cmd_q->cmp).  When device removal runs while
descriptors are queued or a queue is full, the worker exits without
draining ae4cmd_q->cmd or waking waiters on ae4cmd_q->cmp.

Stranded pt_dma_desc allocations and DMA mappings are leaked.  Once
ae4_pci_remove() returns and devres frees struct ae4_device, a submitter
sleeping in pt_cmd_callback() on wait_for_completion_timeout() will also
hit a use-after-free on ae4cmd_q->cmp, pt->dev, and ae4cmd_q->id.

Should teardown drain ae4cmd_q->cmd by invoking each command callback
with -ENODEV, as pt_core_destroy() does for ptdma, and call
complete_all(&ae4cmd_q->cmp)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216191002.2963=
792-1-lee@kernel.org?part=3D2
