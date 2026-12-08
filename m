Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744161;
	b=GYwgWPg2fac91qRcQwXO4MrQtE2TdoCdTgAdJExcVnpSR4a1JqcCa4a1gbY7vd9BZ4rP
	 ZpMfQl91tQqxo6+Kr+mYCvwgr81qd9yuqWtxCn8F19wb2YQdHjBYhsBxjdLFOO9TpucRi
	 ElUTXkAEpgvC/euZVNoApqr32lu26RJ1a7yimOqPLrKl/xBzLgqxRbtg4lZBpjobVFvub
	 YWHiOyvuBQ7jvpCF1qmzROSOrxiCDmDNb6ggnvU9yGO9J0n9gdj5CbEFJaeg1J3NjuoVN
	 xUVmPoE33b2EcZgBeK/uoc8E3FniLlX7fOPfZW2BltyLAyn1me24Bos4mdtztZbXrig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744161;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z6bbfHhWaYC+DfBtVZ9KCoqEl7jPmbbdSZXHBzIFSxE=;
	b=ZJKTRZrmwjMWSdikn5k/bq+0eriSUsiibFF/tsrUixLcweXX0Aq6uFF4zdHhDPAm8RoB
	 mxRMNvVaLZaEqR8xogWF0YAjVmOkW7FDyL20DX51o+u0g6jiMcAWOYwfQ6NkXy1jIVOjM
	 GLgf3r186Z51iQ9sJlLiQ5uH8dl2ZYNcaFmHPNT+nuGtklx2/7P9cppD53k5kZ5GB8MPw
	 QlZK0Hcvnomxu2VmjNsjH3+C3dphpF2p439KdttpKh20cr66aYEz/uWPrQ62gple7urFL
	 WJPqhsBTLRc7odIeFBmD1nNChbeJRYrx5cQ1I1uP1ye83jwnIxkIZeNuamOGm0zqdDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxi2LqcA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03FDC606A31D
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxi2LqcA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D6731F0092B;
	Tue,  8 Dec 2026 15:36:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744160;
	bh=z6bbfHhWaYC+DfBtVZ9KCoqEl7jPmbbdSZXHBzIFSxE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dxi2LqcAWtvBAcDPyVBBIbNqrRC4yec3EGuiBHltcsCdqI+cxkkQdRVnSBGVNSEK0
	 qbBi1pYs97XtJZJm5PrO4aBkjutvgcLDHMuN6t041mMZRfCloBzN9m5gvNMEk3yAkD
	 MpT0v+EcdEbp5Z1hMGRhtcaxXomH23RPaoKNCoL+o23kNESPWC5LnGll58LTIg0TXR
	 yYtNdOqaje8pNcIZXga7FZ58//Dzd0+EWdTwQqW5skzZEFMzbDsq77tk3E9lRZoeKd
	 CZVb9dwdTlZf+11jhU+CsfVP0OfJqes3u+oL4PO0I6n2qkURkGs29ZSB9N/sM3lvyL
	 jD/+Re5jMXqJg==
Message-ID: <sashiko-outbox-256914@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 03/30] dmaengine: add high-priority channel BH
 scheduling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Allen Pais" <allen.lkml@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <9b72234741072e44d8966d7deba79a2556f0118d.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
 <9b72234741072e44d8966d7deba79a2556f0118d.1796741955.git.allen.lkml@gmail.com>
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
Date: Tue, 08 Dec 2026 15:36:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: mixing normal and hi-pri BH scheduling breaks
  workqueue invariants
--

commit 8217c4ff352bca1c39855ad04c049efea941b650
Author: Allen Pais <allen.lkml@gmail.com>

dmaengine: add high-priority channel BH scheduling

This commit adds dmaengine_schedule_bh_hi() backed by a WQ_BH | WQ_HIGHPRI
workqueue so DMA channel bottom halves can run from HI_SOFTIRQ.

> diff --git a/drivers/dma/dmaengine.c b/drivers/dma/dmaengine.c
> index 316112560a897..7d3113bf77302 100644
> --- a/drivers/dma/dmaengine.c
> +++ b/drivers/dma/dmaengine.c

[ ... ]

> @@ -1517,10 +1523,29 @@ bool dmaengine_schedule_bh(struct dma_chan *chan)
>  	if (WARN_ON(!chan->bh_work_initialized))
>  		return false;
> =20
> -	return dmaengine_queue_bh_work(&chan->bh_work);
> +	return dmaengine_queue_bh_work(dmaengine_bh_wq, &chan->bh_work);
>  }
>  EXPORT_SYMBOL_GPL(dmaengine_schedule_bh);
> =20
> +/**
> + * dmaengine_schedule_bh_hi - schedule the channel BH at high priority
> + * @chan: channel whose BH was set up with dmaengine_init_bh()
> + *
> + * Like dmaengine_schedule_bh(), but the callback runs from HI_SOFTIRQ,
> + * ahead of other softirq work. This is the counterpart of
> + * tasklet_hi_schedule() for timing critical completion paths.
> + *
> + * Return: %true if the BH was queued, %false if it was already pending.
> + */
> +bool dmaengine_schedule_bh_hi(struct dma_chan *chan)
> +{
> +	if (WARN_ON(!chan->bh_work_initialized))
> +		return false;
> +
> +	return dmaengine_queue_bh_work(dmaengine_bh_hi_wq, &chan->bh_work);
> +}
> +EXPORT_SYMBOL_GPL(dmaengine_schedule_bh_hi);

[Severity: Medium]
Can mixing dmaengine_schedule_bh() and dmaengine_schedule_bh_hi() on the
same channel break workqueue non-reentrancy for chan->bh_work?

The commit message says a channel can mix both calls like a tasklet, but
workqueue only guarantees non-reentrancy when a work item stays on one
workqueue.  Once process_one_work() clears the pending bit, queueing on
the other workqueue skips serialization in __queue_work():

CPU0 (TASKLET_SOFTIRQ)            CPU1
process_one_work(&chan->bh_work)
  set_work_pool_and_clear_pending()
  chan->bh_work_fn(chan)
                                  dmaengine_schedule_bh_hi(chan)
                                    __queue_work(dmaengine_bh_hi_wq, ...)
                                      worker->current_pwq->wq !=3D wq
                                      /* queues on hi_wq, overwrites data */
                                  <HI_SOFTIRQ>
                                    chan->bh_work_fn(chan)  <-- re-entrant

Overwriting chan->bh_work.data also loses the first pool ID, so
dmaengine_kill_bh() -> disable_work_sync() -> start_flush_work() only
checks the second pool and can return while the earlier callback is still
running, enabling use-after-free during channel teardown.

Alternating the two helpers also hits last_pool !=3D pool in __queue_work(),
bouncing locks across pools on every schedule.

Selecting the priority once in dmaengine_init_bh() so each channel always
queues onto one workqueue, or forbidding mixed calls on the same channel,
would preserve workqueue invariants.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796741955.gi=
t.allen.lkml@gmail.com?part=3D3
