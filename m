Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680932;
	b=WxmiCtL6eAUPimi4bvUCPU1rnl6HMIGM7sJ5RrasuimUtc8HX8esz4NjyMFW0sYeHbB+
	 2ccn3kxLeW6dgaHET4KI24fSPn0dapLhPXD7YKHoHme2rMwrJ3nRsDkj/mnl8ldnLOmvW
	 sP5YDE/K62JiikoxoqAD0A6xy50BbD0zJSP9FG/GHrPrSsxzvECrD9XDv+JqsD4bZE1sZ
	 XS1ZnifWeA2bIss1hSQ56j7XQ0H6jxcnsdMckUr44VNNbw6hcHd89xmw0X1/unBYtOK6t
	 vdig5kpoztLE+kdFqyxURymPpcflfrltKq/GSl1FHCDD9mt9sEruRnVutJr+8jemeAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680932;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SM8uEKqtgBGJf1Gm5iCnQaTLLmaRqTb5x4fTShAMoV4=;
	b=u/FNtr8OelMtPRC51Y5f8JT/zVT31ET5Ufa7Peny0DWTI6xKMChBlFHm9pK8sN9njtxr
	 PQAUwuRi7LmxNnd+j/HvQR99W1EwW0GyZha6JJkub0FsR5WOzOTbpmJ/t13rMMJ+I3ecP
	 Tp5Jm2nvl/vRhUuOkh1xFpSjCHsaShHEhP3HLep1+kZdoGBcfKTBk9y9X0hdBhGqemeqr
	 SRLwckYjif74jcP5bNFh1BiWTPiovSMS2F7Mt+6GH37uobcTy2R9YPouxuLLEVqxxIPWg
	 sCUMldcKnigM9hBN3dDtLrCnjIseVr1J6UVNLo7BBbWmjSLh/vFi/TyX7FlZT1zFI6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYacGF53;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C52C606A32F;
	Sat, 19 Dec 2026 11:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYacGF53
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A24E1F000D9;
	Sat, 19 Dec 2026 11:48:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797680932;
	bh=SM8uEKqtgBGJf1Gm5iCnQaTLLmaRqTb5x4fTShAMoV4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WYacGF5312EWakLUczScwVx9uJaxni5tDUTQa1mPT79JV+/z1mjM0jpxQ1L/8X+Yp
	 3QX+Rbnm2godbyomb0fK0jFdTSQB3V4cHJgu8utPeGGFwSHpjMAIss1fy5YwJGGdUi
	 4dD7nhD2OSDI3JItKD/TBJs6qQFyGNw8eI2FWFibwP6NCSk+TfFJalJB4a4fGs0nkb
	 YlY8PHb1Ktl1FxdVosyXqGfH74EV3YGGtMEvp+0SQcfo1ZL2LIXAgSjGo9xRJn0Gp2
	 TrMnrwOD9wSJBqZpHugpkjPiWGPrZg8qvo2JpxhaALulUtUbLcctffxZOj7rWFTgHR
	 /zJk8Yd3XKBmQ==
Message-ID: <sashiko-outbox-279418@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 05/15] dmaengine: arm-dma350: Serialize IRQ and
 termination state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jelly Jia" <Jelly.Jia@cixtech.com>
Cc: devicetree@vger.kernel.org, dmaengine@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261219113112.2900649-6-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
 <20261219113112.2900649-6-Jelly.Jia@cixtech.com>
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
Date: Sat, 19 Dec 2026 11:48:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] dmaengine: arm-dma350: d350_wait_for_stop() deadlocks
  dma_list_mutex
- [High] dmaengine: arm-dma350: d350_synchronize() deadlocks paused
  channel release
- [Medium] dmaengine: arm-dma350: stale CH_STATUS bits survive
  d350_synchronize()
--

commit fe1e538ccada6dc18e1d07f3013b1770747930d7
Author: Jelly Jia <Jelly.Jia@cixtech.com>

dmaengine: arm-dma350: Serialize IRQ and termination state

This commit serializes IRQ status sampling and descriptor handling under
the channel lock, preserves error status until termination, and waits for
hardware stop and IRQ synchronization during synchronous termination and
channel resource release.

> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index 78253460d2419..4c9ddfe0ddfe5 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c

[ ... ]

> @@ -360,10 +364,37 @@ static int d350_terminate_all(struct dma_chan *chan)
>  	return 0;
>  }
> =20
> +static void d350_wait_for_stop(struct d350_chan *dch)
> +{
> +	u32 cmd;
> +	int ret;
> +
> +	/*
> +	 * STOPCMD can read as zero when a stop request is ignored. ENABLECMD
> +	 * must also be clear before old descriptors and mappings can be freed.
> +	 * The initial timeout only triggers a warning; keep waiting rather than
> +	 * returning while hardware may still access those resources.
> +	 */
> +	ret =3D readl_poll_timeout(dch->base + CH_CMD, cmd,
> +				 !(cmd & (CH_CMD_ENABLE | CH_CMD_STOP)),
> +				 10, D350_STOP_TIMEOUT_US);
> +	if (ret) {
> +		dev_warn(dch->vc.chan.device->dev,
> +			 "channel %d stop delayed (CMD=3D%#x); waiting for hardware\n",
> +			 dch->vc.chan.chan_id, cmd);
> +		readl_poll_timeout(dch->base + CH_CMD, cmd,
> +				   !(cmd & (CH_CMD_ENABLE | CH_CMD_STOP)),
> +				   1000, 0);
> +	}
> +}

[Severity: High]
Can this unbounded wait deadlock the global dma_list_mutex?

Both d350_synchronize() and d350_free_chan_resources() call
d350_wait_for_stop(), and both are invoked from dma_release_channel() and
dmaengine_put() via dma_chan_put() while holding dma_list_mutex.

If an unresponsive channel never clears CH_CMD_ENABLE or CH_CMD_STOP,
readl_poll_timeout() with timeout_us =3D 0 sleeps indefinitely in
uninterruptible state.  That does not just block the single channel: it
wedges dma_list_mutex across the entire dmaengine subsystem, blocking all
channel requests, releases, and controller registrations, while leaving
the channel IRQ, descriptors, and module references unreleased and waking
at 1-4 kHz forever.

> =20
>  static void d350_synchronize(struct dma_chan *chan)
>  {
>  	struct d350_chan *dch =3D to_d350_chan(chan);
> =20
> +	/* Wait for hardware before synchronizing IRQs and callbacks. */
> +	d350_wait_for_stop(dch);

[Severity: High]
Does calling d350_wait_for_stop() here deadlock on healthy hardware when a
paused channel is released?

dma_chan_put() runs dmaengine_synchronize() before
device_free_chan_resources():

drivers/dma/dmaengine.c:dma_chan_put() {
    ...
	if (!chan->client_count && chan->device->device_free_chan_resources) {
		/* Make sure all operations have completed */
		dmaengine_synchronize(chan);
		chan->device->device_free_chan_resources(chan);
	}
    ...
}

d350_pause() leaves CH_CMD_ENABLE asserted in hardware.  If a client
releases a paused channel via dma_release_channel() without calling
dmaengine_terminate_*() first, d350_synchronize() waits forever for
CH_CMD_ENABLE to clear under dma_list_mutex before
d350_free_chan_resources() can ever reach d350_terminate_all() to write
CH_CMD_STOP.

> +	synchronize_irq(dch->irq);
>  	vchan_synchronize(&dch->vc);
>  }

[Severity: Medium]
Can stale CH_STAT_DONE or CH_STAT_ERR bits survive d350_synchronize() and
be misattributed to the next transfer?

Unlike d350_free_chan_resources(), d350_synchronize() does not clear
CH_STAT_DONE | CH_STAT_ERR after d350_wait_for_stop() and before
synchronize_irq().  Because __synchronize_hardirq() only waits for
in-progress or active handlers and not interrupts still pending at the
irqchip, a transfer that completes or faults just before CH_CMD_STOP takes
effect can leave a pending IRQ behind:

CPU0                                CPU1
d350_terminate_all()
  writel_relaxed(CH_CMD_STOP, ...)
  dch->desc =3D NULL
                                    (local IRQs masked; transfer A
                                     completes, CH_STAT_DONE latched,
                                     IRQ pending at irqchip)
d350_synchronize()
  d350_wait_for_stop()
  synchronize_irq()
    (IRQ pending, not active)
d350_issue_pending()
  d350_start_next()
    dch->desc =3D desc_B
    writel(CH_CMD_ENABLE, ...)
                                    (local IRQs unmasked)
                                    d350_irq()
                                      sees stale CH_STAT_INTR_DONE
                                      vchan_cookie_complete(desc_B)
                                        <-- premature completion

When the delayed interrupt runs after a new transfer is started,
d350_irq() attributes the stale status to desc_B, either completing it
while DMA is still in flight (leading to DMA buffer use-after-free and
memory corruption) or failing it with DMA_ERROR.

Clearing CH_STAT_DONE | CH_STAT_ERR under dch->vc.lock (when !dch->desc)
after d350_wait_for_stop() and before synchronize_irq() would prevent
stale status from surviving synchronous termination.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219113112.2900=
649-1-Jelly.Jia@cixtech.com?part=3D5
