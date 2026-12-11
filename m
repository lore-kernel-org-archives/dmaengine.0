Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022145;
	b=22kvOBhIbKNfVdXXO2fNLw69qlQ4DUOhALUuCrLmtzqLl1ECiV3CFaEulZAEdYbxxZST
	 ijj70DFqffwEmPBrAYgeVMv9oIexZbMZMEI+exRuxDDtPbyF1pLw5HEtbt4iY9fG3Yem8
	 MHjJMpj7bkCLkFFyitXkJd+xoiD9Hmw7mPcqMZf6Pt+KjIVCjanA0iY2LBgS57eAkelWO
	 FR9Dac22a1V635aZLsn6PGZZrpNZPCBeOVe79m7AsvQ5BPlE0yHEBJJhs/zaxAugZoOQ7
	 MK5sqsD4Sxd62mgNe5CuPlwRurts1UEy9g8BflYEpDH/Ce0M4GDBkuSpMdwm7nJwP3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022145;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G5rkFHiwLPBh9hUhSqXAzofi9JQ3h7PUSaumJ2DGwMs=;
	b=XEbSVVQJWGPXk1KzRM4PqHwDtKYOiOdo1KyppVMz1KU7ox+MCgjIGyJFrANBCnKTQb3g
	 gw1vPO9Wno3Ur46Eegk/bmfvGgwJIaSZCH1HxqJOt9RZKhlF5aXici7iZsOHSHOcpK9iD
	 5ME4H4f4ArETogZ+RnM8kvuWqV0EMAxYQB4Nm4GpdoxDBZsDPzRi2xnSd1nqDTDzNT0bq
	 BGpl/ailuAs/+gTIQfzjVwcxrN2k4UHJi+K69egar+0MArvn+y8yf6fPkAZaqUetdxuNw
	 vhHboT9meJRuDt1rp/kuMDbcPh+D8DJaXUe51ojB4XYMydKwdJUEZZtGLu1LZ+k8ldQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQQREhQE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04302606A31A;
	Fri, 11 Dec 2026 20:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQQREhQE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 808481F01562;
	Fri, 11 Dec 2026 20:49:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022144;
	bh=G5rkFHiwLPBh9hUhSqXAzofi9JQ3h7PUSaumJ2DGwMs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bQQREhQE54aYEzz+RArY5m5LWOh+9JHw/tT9qY3rtcCpWNhfkSEYaF2sTZ+E1Zrq7
	 J9RjId4t8ffuAlDD4PaBcLiiCPwWN761NmOkypzcx1vJFzh0KFP+9IGFzcWY++AKz4
	 aYG5jyDErVmALsWTNreK5yaqNJPE3QyZzKXcDYYexHYOaG/vYOV1kveuZaQ5ew0p5w
	 nJnMwVMG2Z+XYVsoHAVClM5N+Ai1DtHDKTaYOE5r7bJ0NLCvt//27sKsTHQr2cFF25
	 KaPZC3Can4jz7fBXSoe8Uqj02VuV9n9NRpSEsB0gLnZtchzQXMYqr/qqmMLL0c6rbf
	 XpVdz83bwGnng==
Message-ID: <sashiko-outbox-264579@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 17/20] dmaengine: ti: k3-udma-v2: New driver for K3
 BCDMA_V2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sai Sree Kartheek Adivi" <s-adivi@ti.com>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261212-dma-upstream-v13-v14-17-016c68ce1fba@ti.com>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
 <20261212-dma-upstream-v13-v14-17-016c68ce1fba@ti.com>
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
Date: Fri, 11 Dec 2026 20:49:04 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] dmaengine: ti: k3-udma-v2: out-of-bounds bchan indexing via
  uc->id
- [High] dmaengine: ti: k3-udma-v2: teardown IRQ races with
  udma_synchronize()
- [Medium] dmaengine: ti: missing BCDMA V2 EOP flag in
  udma_prep_dma_cyclic_tr()
- [Medium] dmaengine: ti: k3-udma-v2: stale TR IRQ can complete newly
  issued desc
- [Medium] dmaengine: ti: k3-udma-v2: autopair timeout reports success
  and stalls queue
- [Medium] dmaengine: ti: k3-udma-v2: autopair timeout rolls
  completed_cookie backward
- [Medium] dmaengine: ti: k3-udma-v2: lockless ring pop races with
  udma_reset_rings()
- [Medium] dmaengine: ti: k3-udma-v2: 100 us hardirq busy-wait and extra
  TX reset
- [Medium] dmaengine: ti: k3-udma-v2: triggered bchan drops
  trigger_param and routing
- [Medium] dmaengine: ti: k3-udma-v2: leak partial RX flush DMA mappings
  on probe error
- [Medium] dmaengine: ti: k3-udma-v2: UAF of chan_dev on
  udma_v2_remove()
- [Medium] dmaengine: ti: k3-udma-v2: NULL channel pointers after
  reset/resume failure
- [Medium] dmaengine: ti: k3-udma-v2: unlocked cap_mask snapshot races
  with DMA_PRIVATE
- [Low] dmaengine: ti: k3-udma-v2: dead IS_ERR(ep_config) check in
  filter_fn()
- [Low] dmaengine: ti: k3-udma-v2: duplicated slave start/autopair logic
  in start()
--

commit 654475981c1f63d4faaa43f4498e92a01f15025c
Author: Sai Sree Kartheek Adivi <s-adivi@ti.com>

dmaengine: ti: k3-udma-v2: New driver for K3 BCDMA_V2

This commit adds the k3-udma-v2 driver for K3 BCDMA_V2 on AM62L, along with
shared v2 channel and register updates in k3-udma-common.c, k3-udma.h, and
k3-ringacc.h.

> diff --git a/drivers/dma/ti/k3-udma-common.c b/drivers/dma/ti/k3-udma-com=
mon.c
> index 7db2680d8c2d1..1199196b39c70 100644
> --- a/drivers/dma/ti/k3-udma-common.c
> +++ b/drivers/dma/ti/k3-udma-common.c

[ ... ]

> @@ -959,7 +975,8 @@ udma_prep_dma_cyclic_tr(struct udma_chan *uc, dma_add=
r_t buf_addr,
>  	 * As we are in cyclic mode, we do not know which period might be the
>  	 * last one, so set the flag for each period.
>  	 */
> -	if (uc->config.ep_type =3D=3D PSIL_EP_PDMA_XY &&
> +	if ((uc->config.ep_type =3D=3D PSIL_EP_PDMA_XY ||
> +	    uc->config.ep_type =3D=3D PSIL_EP_PDMA_XYMF) &&
>  	    uc->ud->match_data->type =3D=3D DMA_TYPE_BCDMA) {
>  		period_csf =3D CPPI5_TR_CSF_EOP;
>  	}

[Severity: Medium]
Does udma_prep_dma_cyclic_tr() also need the BCDMA V2 TX EOP-on-every-TR
workaround when a period splits into two TRs?

In udma_prep_slave_sg_tr(), this patch sets CPPI5_TR_CSF_EOP on every TX TR
because BCDMA V2 stalls if a TR's icnt0 is not a multiple of 16 bytes.  When
period_len >=3D SZ_64K, udma_get_tr_counters() returns num_tr =3D=3D 2 with
tr0_cnt0 =3D SZ_64K - BIT(align_to) (with align_to <=3D 3), so the first TR=
's
icnt0 is never a multiple of 16 bytes, yet udma_prep_dma_cyclic_tr() omits
CPPI5_TR_CSF_EOP on it:

drivers/dma/ti/k3-udma-common.c:udma_prep_dma_cyclic_tr() {
	...
		if (num_tr =3D=3D 2) {
			cppi5_tr_csf_set(&tr_req[tr_idx].flags,
					 CPPI5_TR_CSF_SUPR_EVT);
			tr_idx++;
	...
}

Any cyclic DMA_MEM_TO_DEV transfer on BCDMA V2 with period_len >=3D 64 KiB
will hit the hardware stall and halt the stream.

> diff --git a/drivers/dma/ti/k3-udma-v2.c b/drivers/dma/ti/k3-udma-v2.c
> new file mode 100644
> index 0000000000000..143237139b1ab
> --- /dev/null
> +++ b/drivers/dma/ti/k3-udma-v2.c

[ ... ]

> +		/* restore the channel configuration */
> +		memcpy(&uc->config, &ucc_backup, sizeof(uc->config));
> +		ret =3D uc->ud->ddev.device_alloc_chan_resources(&uc->vc.chan);
> +		if (ret)
> +			return ret;

[Severity: Medium]
If device_alloc_chan_resources() fails here in udma_v2_reset_chan(), can a
still-active channel (chan->client_count > 0) be left with NULL hardware
pointers?

device_free_chan_resources() has already freed and NULLed uc->bchan,
uc->tchan, uc->rchan, uc->chan, and uc->rflow, and udma_synchronize()
ignores the error returned by reset_chan().  The same issue exists in
udma_v2_pm_resume(), where an early return leaves the failing channel and
all remaining active channels with NULL pointers.  A later transfer
preparation in udma_alloc_tr_desc() or udma_push_to_ring() will then
dereference NULL.

[ ... ]

> +		/* Poll for autopair completion */
> +		read_poll_timeout_atomic(udma_v2_check_chan_autopair_completion,
> +					 status, status !=3D 0, 100, 500, false, uc);

[Severity: Medium]
Is a 100 us poll interval too coarse for read_poll_timeout_atomic() under
uc->vc.lock and hardirq context?

Every caller of ud->start(uc) holds uc->vc.lock with IRQs disabled or runs
in hardirq, so if the immediate first poll misses, poll_timeout_us_atomic()
spins in udelay(100), adding latency spikes to sibling channels sharing the
GIC SPI.  In addition, udma_configure_statictr() populates d->static_tr.bst=
cnt
for non-cyclic TX transfers even though DMA_MEM_TO_DEV never writes
UDMA_CHAN_RT_STATIC_TR_Z_REG, so udma_chan_needs_reconfiguration() forces a
channel reset and autopair busy-wait whenever consecutive TX lengths differ.
Using a 1 us poll interval and skipping the bstcnt comparison for TX would
avoid both.

> +		if (status <=3D 0) {
> +			udma_chanrt_write(uc, UDMA_CHAN_RT_CTL_REG, 0);
> +			/*
> +			 * udma_start_desc() above already pushed uc->desc to
> +			 * the hardware ring. Since the channel never actually
> +			 * started, no completion interrupt will ever arrive
> +			 * to free it - drain the ring and free it here to
> +			 * avoid leaking it.
> +			 */
> +			udma_reset_rings(uc);
> +			vchan_cookie_complete(&uc->desc->vd);
> +			uc->desc =3D NULL;
> +			return -ETIMEDOUT;
> +		}

[Severity: Medium]
Does calling vchan_cookie_complete() on an autopair timeout report the
unexecuted transfer as successful and strand the rest of the queue?

All callers ignore the -ETIMEDOUT return value, and because hardware never
ran the descriptor, tr_resp_base->status stays 0, so udma_desc_pre_callback=
()
reports DMA_TRANS_NOERROR with zero residue (silently losing TX data or
handing uninitialized RX buffers to clients).  Any descriptors already
queued on uc->vc.desc_issued are never started, and on a cyclic channel
vchan_cookie_complete() frees the cyclic descriptor while uc->cyclic remains
true.

> +	case DMA_MEM_TO_DEV:
> +		/* Config remote TR */
> +		if (uc->config.ep_type =3D=3D PSIL_EP_PDMA_XY ||
> +		    uc->config.ep_type =3D=3D PSIL_EP_PDMA_XYMF) {

[Severity: Low]
This isn't a bug, but the DMA_MEM_TO_DEV branch duplicates about 45 lines
of static TR XY setup, FIFO_SEL programming, autopair polling, and timeout
cleanup from DMA_DEV_TO_MEM.  The only difference is writing
UDMA_CHAN_RT_STATIC_TR_Z_REG for DMA_DEV_TO_MEM, so both cases could share
a common path.

[ ... ]

> +	if (intr_status & K3_RINGACC_RT_INT_STATUS_TR) {
> +		reg =3D udma_chanrt_read(uc, UDMA_CHAN_RT_CTL_REG);
> +
> +		/* check teardown status */
> +		if ((reg & UDMA_CHAN_RT_CTL_TDOWN) && !(reg & UDMA_CHAN_RT_CTL_EN))
> +			complete_all(&uc->teardown_completed);
> +		udma_v2_udma_irq_handler(irq, data);
> +
> +		/*
> +		 * Do not also process K3_RINGACC_RT_INT_STATUS_COMPLETE here
> +		 * even if it is set: udma_v2_udma_irq_handler() may already
> +		 * have completed uc->desc above, and falling through to the
> +		 * ring-pop completion path below would complete the same
> +		 * descriptor a second time. The COMPLETE bit is left pending
> +		 * and the (level-triggered) IRQ line re-fires on its own, so
> +		 * it gets handled on the next, separate invocation instead.
> +		 */
> +		return IRQ_HANDLED;
> +	}

[Severity: High]
Can calling complete_all(&uc->teardown_completed) here race with
udma_synchronize() and double-free uc->terminated_desc?

Because COMPLETE/TDCM is left pending to re-fire on the level-triggered IRQ
line, udma_synchronize() can wake up and call udma_reset_rings() without
holding uc->vc.lock or calling synchronize_irq() while the re-fired IRQ
handles the TDCM:

CPU0                              CPU1
udma_synchronize()
  wait_for_completion_timeout()
                                  udma_v2_ring_irq_handler() [TR IRQ]
                                    complete_all(&uc->teardown_completed)
                                    return IRQ_HANDLED (COMPLETE pending)
  udma_v2_reset_chan(uc, false)
  udma_reset_rings(uc)            udma_v2_ring_irq_handler() [COMPLETE IRQ]
    k3_ringacc_ring_reset(ring2)    udma_pop_from_ring()  <-- ring state ra=
ce
    if (uc->terminated_desc)        spin_lock(&uc->vc.lock)
      udma_desc_free(...)           if (uc->terminated_desc)
                                      udma_desc_free(...) <-- double free

Both paths queue the same descriptor onto ud->desc_to_purge, corrupting the
list and double-freeing the descriptor in udma_purge_desc_work().  Calling
complete_all() outside uc->vc.lock can also race with reinit_completion()
in udma_v2_stop() on a subsequent teardown.

[Severity: Medium]
Can calling complete_all(&uc->teardown_completed) before
udma_v2_udma_irq_handler() allow the stale TR interrupt to complete a newly
submitted descriptor?

CPU0                              CPU1
udma_synchronize()
  wait_for_completion_timeout()
                                  udma_v2_ring_irq_handler()
                                    complete_all(&uc->teardown_completed)
  udma_v2_reset_chan(uc, false)
  udma_reset_rings(uc)
client submits & issues new_d
  uc->desc =3D new_d
                                    udma_v2_udma_irq_handler()
                                      spin_lock(&uc->vc.lock)
                                      d =3D uc->desc  (new_d)
                                      vchan_cookie_complete(&d->vd) <-- ear=
ly

That completes and frees new_d (or fires a spurious cyclic callback) while
DMA hardware is still transferring its buffers.

> +	ret =3D udma_pop_from_ring(uc, &paddr);
> +	if (ret =3D=3D -ENOENT && paddr)
> +		return IRQ_HANDLED;	/* RX flush descriptor, already serviced */
> +	if (ret || !paddr)
> +		return IRQ_NONE;
> +
> +	spin_lock(&uc->vc.lock);

[Severity: Medium]
Can udma_pop_from_ring() before spin_lock(&uc->vc.lock) race with
udma_reset_rings() during an autopair timeout in udma_v2_start()?

k3_dmaring_reverse_pop() has no internal lock, while udma_reset_rings()
calls k3_ringacc_ring_reset() which zeroes ring->state with memset():

CPU0                              CPU1
udma_v2_start() [uc->vc.lock]     udma_v2_ring_irq_handler() [unlocked]
                                    udma_pop_from_ring()
                                      k3_dmaring_reverse_pop()
                                        if (ring->state.occ)
  /* autopair timeout */
  udma_reset_rings(uc)
    k3_ringacc_ring_reset()
      memset(&ring->state, 0, ...)
                                        ring->state.occ--;  <-- underflows

Once u32 ring->state.occ underflows to 0xffffffff, later pops bypass
hardware occupancy reads and return garbage ring entries on that channel.

[ ... ]

> +				if (udma_is_desc_really_done(uc, d)) {
> +					ud->decrement_byte_counters(uc, d->residue);
> +					ud->start(uc);
> +					vchan_cookie_complete(&d->vd);

[Severity: Medium]
When ud->start(uc) hits an autopair timeout here (or in
udma_v2_udma_irq_handler() / udma_check_tx_completion()), can its internal
vchan_cookie_complete() roll chan->completed_cookie backwards?

ud->start(uc) pops and completes the next descriptor d2 (cookie N+1) before
the caller calls vchan_cookie_complete(&d->vd) for d1 (cookie N).  That
reverses callback order (d2 before d1) and overwrites chan->completed_cookie
from N+1 back to N, breaking dma_cookie_status() tracking for cookie N+1.

[ ... ]

> +	/*
> +	 * UDMA V2 uses a static 1:1 mapping between the virtual channel index
> +	 * (uc->id) and the hardware bchan/tchan/rchan index -- unlike V1, which
> +	 * dynamically allocates from a shared pool. Passing uc->id directly to
> +	 * __udma_reserve_*() is intentional, not a bug.
> +	 */
> +	uc->bchan =3D __udma_reserve_bchan(ud, tpl, uc->id);

[Severity: High]
Can passing uc->id directly to __udma_reserve_bchan() access ud->bchan_map,
ud->bchans, and ringacc->rings out of bounds?

On AM62L, ud->bchan_cnt is 16 and ud->chan_cnt is 128, so ud->channels has
144 virtual channels (uc->id 0..143) while ud->bchans has only 16 entries
and ringacc->num_rings is 144.  private_candidate() in dmaengine.c hands out
virtual channels sequentially from uc->id =3D 0 to slave and memcpy clients
alike, so once 16 slave channels occupy uc->id 0..15, the next
DMA_MEM_TO_MEM request gets uc->id >=3D 16.

At this commit, neither __udma_reserve_bchan() nor
k3_dmaring_request_dual_ring() checks an upper bound, so
bcdma_v2_get_bchan() returns an out-of-bounds &ud->bchans[uc->id],
bcdma_v2_alloc_bchan_resources() requests ring index 128 + uc->id (>=3D 144)
out of bounds, and bcdma_v2_alloc_chan_resources() looks up nonexistent DT
IRQ names past chan143.

Note that commit "dmaengine: ti: k3-udma: Validate resource ID and fix
logging in reservation" later in this series adds an upper-bound check in
UDMA_RESERVE_RESOURCE(), which prevents the out-of-bounds access at series
end, but bcdma_v2_get_bchan() should reserve dynamically with id =3D -1 and
index rings and IRQs via uc->bchan->id so hardware bchans are not stranded
by slave channels.

[ ... ]

> +	ucc->asel =3D filter_param->asel;
> +	ucc->tr_trigger_type =3D filter_param->tr_trigger_type;
> +
> +	if (ucc->tr_trigger_type) {
> +		ucc->dir =3D DMA_MEM_TO_MEM;
> +		goto triggered_bchan;
> +	} else {

[Severity: Medium]
Should udma_v2_dma_filter_fn() reject non-zero tr_trigger_type if triggered
block-copy channels are not yet implemented?

udma_v2_of_xlate() parses filter_param.trigger_param from DT cell 2, but
trigger_param is never stored or programmed into hardware, and
udma_prep_slave_sg_triggered_tr() passes the raw DT tr_trigger_type (1 =3D
internal channel event, 2 =3D external signal, 3 =3D timer manager event)
verbatim into enum cppi5_tr_trigger (1 =3D GLOBAL0, 2 =3D GLOBAL1, 3 =3D
LOCAL_EVENT).  Any DT consumer requesting a triggered bchan succeeds in
dma_request_chan() and then stalls indefinitely.

> +		ucc->remote_thread_id =3D thread_id;
> +		ucc->dir =3D dev_to_mem ? DMA_DEV_TO_MEM : DMA_MEM_TO_DEV;
> +	}
> +	if (IS_ERR(ep_config)) {
> +		dev_err(ud->dev, "No configuration for psi-l thread 0x%04x\n",
> +			ucc->remote_thread_id);
> +		ucc->dir =3D DMA_MEM_TO_MEM;
> +		ucc->remote_thread_id =3D -1;
> +		ucc->atype =3D 0;
> +		ucc->asel =3D 0;
> +		return false;
> +	}

[Severity: Low]
This second IS_ERR(ep_config) block is unreachable dead code: the if branch
jumps to triggered_bchan and the else branch already returns false when
IS_ERR(ep_config) is true.

[ ... ]

> +static struct dma_chan *udma_v2_of_xlate(struct of_phandle_args *dma_spe=
c,
> +					 struct of_dma *ofdma)
> +{
> +	struct udma_dev *ud =3D ofdma->of_dma_data;
> +	dma_cap_mask_t mask =3D ud->ddev.cap_mask;

[Severity: Medium]
Can copying ud->ddev.cap_mask onto the stack without dma_list_mutex cause
spurious -EINVAL failures when requesting a slave channel?

DMA_PRIVATE is set in ud->ddev.cap_mask while any private channel is held
and cleared when the last private channel is released:

CPU0                              CPU1
udma_v2_of_xlate()
  mask =3D ud->ddev.cap_mask        dma_release_channel()
  /* DMA_PRIVATE set in mask */     if (--privatecnt =3D=3D 0)
                                      dma_cap_clear(DMA_PRIVATE, cap_mask)
  __dma_request_channel(&mask, ...)
    dma_device_satisfies_mask()   <-- fails: DMA_PRIVATE missing in cap_mask

Passing &ud->ddev.cap_mask directly as k3-udma.c does avoids the stale
snapshot.

[ ... ]

> +	ret =3D udma_setup_rx_flush(ud);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does returning directly when udma_setup_rx_flush() fails leak partial
dma_map_single() mappings?

udma_setup_rx_flush() maps rx_flush->buffer_paddr and both hwdescs with
non-devres dma_map_single(), and returns -ENOMEM immediately if a later
allocation or mapping fails without calling udma_teardown_rx_flush(ud).
Calling udma_teardown_rx_flush(ud) on error inside udma_setup_rx_flush()
(or here) would unmap the earlier mappings before devres frees their
backing buffers.

[ ... ]

> +static void udma_v2_remove(struct platform_device *pdev)
> +{
> +	struct udma_dev *ud =3D platform_get_drvdata(pdev);
> +
> +	of_dma_controller_free(pdev->dev.of_node);
> +	dma_async_device_unregister(&ud->ddev);
> +	flush_work(&ud->purge_work);
> +	udma_teardown_rx_flush(ud);
> +}

[Severity: Medium]
Can dma_async_device_unregister() free chan->chan_dev before
flush_work(&ud->purge_work) finishes using uc->dma_dev?

For coherent slave channels (asel 14 or 15), uc->dma_dev points to
&chan->chan_dev->device, and udma_free_chan_resources() can schedule
ud->purge_work without flushing it:

CPU0                              kworker
udma_v2_remove()
  dma_async_device_unregister()
    device_unregister(chan_dev)
      chan_dev_release()
        kfree(chan_dev)
  flush_work(&ud->purge_work)     udma_purge_desc_work()
                                    udma_free_hwdesc()
                                      dma_free_coherent(uc->dma_dev, ...)
                                        <-- use-after-free

Flushing ud->purge_work before dma_async_device_unregister() avoids the
use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-dma-upstre=
am-v13-v14-0-016c68ce1fba@ti.com?part=3D17
