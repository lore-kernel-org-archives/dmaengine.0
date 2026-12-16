Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399649;
	b=iPfvYbEaWQ4bF1RSA2Iqg7P/Tszvb6UyYjkGpInZlz7CFVT+kaTAPOk5GTaYR/xbh+dT
	 0vob/ZmJ19dPgnPGLm3+AFv7XzPfIsBrbCw1FxxgqBjiZ6riS0gRj3jDQ1Gzbs4WDtiuz
	 UWu+c7X+NexT6XLbk+OX99+car15x1yozenFLiDEsQGXogWNFsM5BgiXI0JtK2WspTznp
	 SPm3iBM52e8pOoDwa7QD2ta/33Nm9FusLpVCSSs22qea+xZwuL2K1EVPO6GMGTJt+WB/A
	 CGyqXfKlEd2/ODzcYwnSCAw9PWtgFHffxURZ2tiX+hTdHYATNLV+48Yw01pI6bW6Z4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399649;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zwtw8F3vSGicWZqKrwdeHTsTjyqeJKlN8icAOaeXaQI=;
	b=qx+pzo/SUdFc17VheaSbOXKYe67rc1yD6+5bv7ZW/rEJgJ3aXcWG8oOiT2URVDW17BDk
	 JzJ/DV004LevuUGVn0jMhsymd+52nl8AR1kenY/A7hhUdN8JWYN/hq2AP2L9U/TadGd2z
	 ynq2vJuKGJCBYAmijvOqM2krcgnpJOWIfQgV5C46VyWwV+hihnS4+tyIMkuXe0zLbqYRc
	 DLySWyX5QQvqe8nqcTpQY7UAqjNBrCQAVhNm9tzipEkNox/eh7xUPnCEEtwOWilu3ZRsb
	 dGyTGPR9FnCf5hRJ04NpsNjo/th7Lp/WKFcOVmY9bw2VJWOBdG85aiHlzvFPocejqNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXm9Jen8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5948B606A31D
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 05:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXm9Jen8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0BE01F01567;
	Wed, 16 Dec 2026 05:40:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399649;
	bh=zwtw8F3vSGicWZqKrwdeHTsTjyqeJKlN8icAOaeXaQI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aXm9Jen89lnLs9vLcDkWBLZq2C976DLWQFBtu+EFLkE2uAYVtseVJAcWEde9E/YBF
	 hET86Xm8EAG0YlJz6i5vOV876yLRAMISPiKQ6mftLXTYH9X9s6LokuejwZvcHDH6ne
	 ZGUkEFT+AEm4J1TqJ3a+ChW07bdxp1DG13wWrEAxYFp6aDLHl2AAM+AHSgzcckxT8k
	 /yfXxyBWFzlzYQXmjb72SAowHoNWmtwo4aRcTN6BZYRi7Y1J74MXtNSpX0d6s45nTZ
	 HBjW3Bqrf+Reg7bg0uDJCr6tmkkeEJFJm+fIL4lp0oSqhvxSV39QR4+3AkWxLAyK2P
	 h1m6oFZJA4vDQ==
Message-ID: <sashiko-outbox-272189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 3/9] dmaengine: dw-axi-dmac: retain descriptors when
 termination times out
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-3-ee1f07a2d5fc@gmail.com>
References: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
 <20261215-submit-dw-axi-dma-stop-pause-v1-v10-3-ee1f07a2d5fc@gmail.com>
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
Date: Wed, 16 Dec 2026 05:40:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] dmaengine: dw-axi-dmac: dma_chan_terminate_all() holds lock
  across 50ms poll
- [Medium] dmaengine: dw-axi-dmac: IRQ restarts channel after
  terminate_all() timeout
- [Medium] dmaengine: dw-axi-dmac: terminate timeout leaves stale head
  on desc_issued
--

commit b752697ab6fecc9ddb1a137c8071c24a0ae6c27c
Author: James Hilliard <james.hilliard1@gmail.com>

dmaengine: dw-axi-dmac: retain descriptors when termination times out

This commit holds chan->vc.lock across channel disable, enable-bit
polling, and descriptor detachment in dma_chan_terminate_all(), and
returns the polling error without freeing descriptors or updating
peripheral routing when the channel fails to stop.

> diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma=
/dw-axi-dmac/dw-axi-dmac-platform.c
> index 44c188d6c4375..19c19fb349270 100644
> --- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> +++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c

[ ... ]

> @@ -1180,30 +1181,32 @@ static irqreturn_t dw_axi_dma_interrupt(int irq, =
void *dev_id)
>  static int dma_chan_terminate_all(struct dma_chan *dchan)
>  {
>  	struct axi_dma_chan *chan =3D dchan_to_axi_dma_chan(dchan);
> -	unsigned long flags;
> -	bool enabled;
>  	int ret;
>  	LIST_HEAD(head);
> =20
> -	axi_chan_disable(chan);
> -
> -	ret =3D read_poll_timeout_atomic(axi_chan_is_hw_enable, enabled, !enabl=
ed,
> -				       1 * USEC_PER_MSEC, 50 * USEC_PER_MSEC,
> -				       false, chan);
> -	if (ret)
> -		dev_warn(dmaengine_chan_dev(dchan),
> -			 "%s failed to stop\n", axi_chan_name(chan));
> +	scoped_guard(spinlock_irqsave, &chan->vc.lock) {
> +		bool enabled;
> =20
> -	if (chan->direction !=3D DMA_MEM_TO_MEM)
> -		dw_axi_dma_set_hw_channel(chan, false);
> -	if (chan->direction =3D=3D DMA_MEM_TO_DEV)
> -		dw_axi_dma_set_byte_halfword(chan, false);
> +		axi_chan_disable(chan);
> +		ret =3D read_poll_timeout_atomic(axi_chan_is_hw_enable, enabled, !enab=
led,
> +					       1 * USEC_PER_MSEC, 50 * USEC_PER_MSEC,
> +					       false, chan);

[Severity: High]
Can holding chan->vc.lock across read_poll_timeout_atomic() stall the
controller interrupt handler and other DMA channels for up to 50 ms?

poll_timeout_us_atomic() busy-waits with udelay(1000) per iteration, and
stopping a channel normally takes at least 40 ms on StarFive JH7110 per
commit ce62432cb8bb ("dmaengine: dw-axi-dmac: Increase polling time to
DMA transmission completion status").

Local interrupts stay disabled for up to 50 ms on normal termination,
such as an unprivileged ALSA PCM user triggering SNDRV_PCM_TRIGGER_STOP
via snd_dmaengine_pcm_trigger().

If dw_axi_dma_interrupt() fires on another CPU during that poll, it
masks controller-wide interrupts via axi_dma_irq_disable(chip) before
spinning on chan->vc.lock in axi_chan_block_xfer_complete(), starving
all other channels and any devices sharing the IRQF_SHARED line.

Masking channel interrupts or recording a terminating state under
chan->vc.lock before dropping the lock to poll would prevent restarts
without holding an IRQ-off spinlock across the busy-wait.

> +		if (ret)
> +			break;
> =20
> -	spin_lock_irqsave(&chan->vc.lock, flags);
> +		if (chan->direction !=3D DMA_MEM_TO_MEM)
> +			dw_axi_dma_set_hw_channel(chan, false);
> +		if (chan->direction =3D=3D DMA_MEM_TO_DEV)
> +			dw_axi_dma_set_byte_halfword(chan, false);
> =20
> -	vchan_get_all_descriptors(&chan->vc, &head);
> +		vchan_get_all_descriptors(&chan->vc, &head);
> +	}

[Severity: Medium]
When read_poll_timeout_atomic() times out and releases chan->vc.lock,
can an interrupt still re-enable the channel before the caller retries
termination?

The timeout path leaves channel interrupts enabled and descriptors on
chan->vc.desc_issued without recording a terminating state:

CPU0                              CPU1
dma_chan_terminate_all()
  lock(&chan->vc.lock)
  axi_chan_disable(chan)
  read_poll_timeout_atomic()
    -> -ETIMEDOUT
  unlock(&chan->vc.lock)
                                  dw_axi_dma_interrupt()
                                    axi_chan_block_xfer_complete()
                                      lock(&chan->vc.lock)
                                      vd =3D vchan_next_desc(&chan->vc)
                                      axi_chan_enable(chan)  <-- restarted

The same issue occurs on error interrupts, where axi_chan_handle_err()
calls axi_chan_start_first_queued(chan) and starts the next queued
descriptor.  Masking channel interrupts or checking a terminating flag
in the interrupt path would prevent the channel from restarting.

> -	spin_unlock_irqrestore(&chan->vc.lock, flags);
> +	if (ret) {
> +		dev_warn(dmaengine_chan_dev(dchan),
> +			 "%s failed to stop\n", axi_chan_name(chan));
> +		return ret;
> +	}

[Severity: Medium]
What happens when a DMA client ignores this -ETIMEDOUT return and reuses
the channel?

In-tree clients such as snd_dmaengine_pcm_trigger() on
SNDRV_PCM_TRIGGER_STOP ignore the return value of
dmaengine_terminate_async().  Because axi_chan_disable() was already
written, hardware can finish stopping shortly after the timeout.

dw_axi_dma_synchronize() only calls vchan_synchronize() and never
detaches the retained descriptors, so after the client frees its old
buffers and submits a new transfer, dma_chan_issue_pending() appends the
new descriptor behind the stale head on chan->vc.desc_issued.

axi_chan_start_first_queued() then fetches the stale descriptor via
vchan_next_desc() and restarts DMA against freed or unmapped buffers
while starving the new transfer.

For dmaengine_terminate_sync() callers, returning an error also causes
dmaengine_terminate_sync() to skip dmaengine_synchronize(), leaving
pending vchan_complete() callbacks undrained.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-dw-=
axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com?part=3D3
