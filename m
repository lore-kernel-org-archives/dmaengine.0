Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024405;
	b=Wgc/2BCeZEG4+EO0vfT0QlAh5bVUe8HxlOKFQJqLNRxdkDh3xdb1jDKEX92U6fD2nuAh
	 /dYOt8qt0Ad2jpk8FNjS9CyUGKOOh/3370bv2DTMhl8uKdHjG3LSb8RZaqcz7D3xEMO4C
	 Pit/9NIhXHiaHWYDeeiWkaL20/2jgZRJwKoWHbtX91PIQaxDv48AnzytEeJ/TCodgwfVO
	 /Mxt3zMiSRahuzGSBiclpeiCdlhX0ArSXXtl2Ix2rPYcqfEbxVtArL5hwgVYWRasTryOx
	 n++0YW2Nd3uMlbMY4kufQBzb7cgoVioWZwJEHMgSHiTQmNK/RASUmpTfNMix2Z9mmMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024405;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZtHwjIp5zJ2ZstxnLf8hitqCrHdl1VrcSr6RVYhCXLw=;
	b=05v+4H3R566aBTbxUHgQ5/oXhcUT0ptwPnKS7QkyTfww4SVORNMQhxjtJu/8Xh0CGFsd
	 /9nQ/bv9uWgriNjYZlJSY9+pFJ72pQ4sHGQx0pQNIIkiW7QyI5EDkjGLLsSRhhQuYZCU5
	 GfUMDqFSMJYtgKzowmncZz8vQtLdsHIkGl+UdYSTq8EAtCM1P/X6HqJLYpuCcF5QQp9Cg
	 9wKSp6h5ZllAFm07phimN2bj6l/ZptXIQhvKYi+1E4CF0tj0J4Csf0JBHXXRKjVSMomw8
	 O7AGISaH6FZBRFDzHTbgH+hmtCIu7/nTlYCXFyWfvXekFtWCdjMm01MHsvUlzg8mbog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4Da7JAz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF0B606A31A;
	Fri, 11 Dec 2026 21:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4Da7JAz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 446B31F01564;
	Fri, 11 Dec 2026 21:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797024404;
	bh=ZtHwjIp5zJ2ZstxnLf8hitqCrHdl1VrcSr6RVYhCXLw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h4Da7JAzAey5bA4tBIxvQAcubO2k6FIUQvhnY5+ZQohrGr869bdk/wny8Xw/+5ylE
	 /jJRzKGSJBIWcV7Sf6n1Ia1HnragKxP7cCFrgAL37lu4wG/L9RFI6dRLW/eHb97NBP
	 Hf/xPvcKjG+vLh0ZEHfawh9bBajxXqBDRDPqdtI790JPBR97h/CJv2Ou7WOLR24RCr
	 +u072nv3tfsrY2xJTMH704EZ5y3Y8k5/j902zi//VORJcwDRzmVNPDuysDGFkowLaC
	 E8f59eX/HSliASJnEheciGZkwlm9M9qf2sxxqS3Wx60MFYUp29vYvSGHVORm7xBKSc
	 nN4M8rj/gEpGQ==
Message-ID: <sashiko-outbox-264628@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/14] net: ipa: add support for using BAM as a DMA
 transport
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261211-qcom-ipa2-support-v2-5-262afa3b27bc@mainlining.org>
References: <20261211-qcom-ipa2-support-v2-0-262afa3b27bc@mainlining.org>
 <20261211-qcom-ipa2-support-v2-5-262afa3b27bc@mainlining.org>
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
Date: Fri, 11 Dec 2026 21:26:43 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [Critical] net: ipa: bam_channel_update() retires trans before
  virt-dma callbacks run
- [High] net: ipa: undefined BAM_DMA_PREP_IMM_CMD in bam_trans_commit()
  breaks build
- [High] net: ipa: bam_channel_stop() stalls on RX and leaks terminated
  transactions
- [High] net: ipa: bam_trans_commit() error path sleeps and locks mutex
  in softirq
- [High] net: ipa: bam_trans_commit() issues commands before
  ipa_trans_move_pending()
- [High] net: ipa: bam_channel_trans_cancel() races with NAPI on
  pending_id
- [High] net: ipa: missing memory ordering on committed_id and cookie in
  BAM
- [High] net: ipa: bam_channel_suspend() and bam_suspend() omit quiesce
  and NAPI sync
- [High] net: ipa: sleep in atomic context on bam_trans_commit() error
  path
- [Medium] net: ipa: unconditional QCOM_BAM_DMA dependency breaks
  COMPILE_TEST builds
- [Medium] net: ipa: bam_channel_exit_one() UAF due to missing bam_dma
  device_synchronize
- [Medium] net: ipa: refcount UAF race in bam_channel_trans_quiesce()
- [Medium] net: ipa: cancelled BAM commands return 0 in
  ipa_trans_commit_wait()
- [Medium] net: ipa: NAPI poll exit scans BAM descriptors under IRQ-off
  lock
- [Medium] net: ipa: missing BQL completion on bam_trans_commit() TX
  cancel
--

commit 12d92dd227ea1728d9a020761c3c58545f9b1f5b
Author: Nickolay Goppen <setotau@mainlining.org>

net: ipa: add support for using BAM as a DMA transport

This commit adds a BAM-based DMA transport backend for IPA v2.x using the
dmaengine API and integrates it into IPA's transaction and NAPI layers.

> diff --git a/drivers/net/ipa/Kconfig b/drivers/net/ipa/Kconfig
> index a9aff1b7977de..e66a06dbf648f 100644
> --- a/drivers/net/ipa/Kconfig
> +++ b/drivers/net/ipa/Kconfig
> @@ -5,6 +5,7 @@ config QCOM_IPA
>  	depends on INTERCONNECT
>  	depends on QCOM_RPROC_COMMON || (QCOM_RPROC_COMMON=3Dn && COMPILE_TEST)
>  	depends on QCOM_AOSS_QMP || QCOM_AOSS_QMP=3Dn
> +	depends on QCOM_BAM_DMA
>  	select QCOM_MDT_LOADER

[Severity: Medium]
Does an unconditional dependency on QCOM_BAM_DMA break COMPILE_TEST coverage
for QCOM_IPA?

In drivers/dma/qcom/Kconfig, QCOM_BAM_DMA depends on ARCH_QCOM ||
(COMPILE_TEST && OF && ARM), which drops QCOM_IPA from non-ARM COMPILE_TEST
builds.  It also disables QCOM_IPA (or prevents QCOM_IPA=3Dy when
QCOM_BAM_DMA=3Dm) on GSI-only Qualcomm configurations where QCOM_BAM_DMA is=
 not
enabled; making BAM support optional when QCOM_BAM_DMA is disabled would
avoid both regressions.

> diff --git a/drivers/net/ipa/bam.c b/drivers/net/ipa/bam.c
> new file mode 100644
> index 0000000000000..4a205f8fd22a0
> --- /dev/null
> +++ b/drivers/net/ipa/bam.c

[ ... ]

> +/* Consult hardware, move any newly completed transactions to completed =
state */
> +static void bam_channel_update(struct ipa_channel *channel)
> +{
> +	struct ipa_trans_info *trans_info =3D &channel->trans_info;
> +	struct ipa_trans *trans;
> +	enum dma_status status;
> +	u16 trans_id;
> +
> +	/* Nothing to do if there are no pending transactions */
> +	if (trans_info->pending_id =3D=3D trans_info->committed_id)
> +		return;
> +
> +	trans_id =3D trans_info->pending_id % channel->tre_count;
> +	trans =3D &trans_info->trans[trans_id];
> +
> +	status =3D dma_async_is_tx_complete(channel->dma_chan, trans->cookie,
> +					  NULL, NULL);

[Severity: High]
Is there a missing memory barrier between ipa_trans_move_pending() and
bam_channel_update()?

CPU0 (bam_trans_commit)           CPU1 (bam_channel_update)
trans->cookie =3D desc->cookie
ipa_trans_move_pending(trans)
  committed_id +=3D delta           if (pending_id =3D=3D committed_id) // =
false
                                  read trans->cookie  // sees 0
                                  dma_async_is_tx_complete(..., 0, ...)
                                    -> DMA_COMPLETE   <-- premature complete

ipa_trans_move_pending() updates trans_info->committed_id with a plain stor=
e,
and bam_channel_update() reads committed_id and trans->cookie with plain
loads.  On weakly-ordered ARM/ARM64 SoCs, CPU1 can observe the updated
committed_id before trans->cookie is visible and read the zeroed cookie left
by ipa_channel_trans_alloc().

Because dma_async_is_complete() treats cookie 0 as <=3D last_complete
(DMA_MIN_COOKIE is 1), it returns DMA_COMPLETE, causing NAPI to unmap and
free an active or not-yet-issued transfer.  Pairing smp_store_release() in
ipa_trans_move_pending() with smp_load_acquire() in bam_channel_update()
would order these accesses.

[Severity: Medium]
Can this use dmaengine_tx_status(channel->dma_chan, trans->cookie, NULL)
instead of dma_async_is_tx_complete()?

Even with NULL last/used pointers, dma_async_is_tx_complete() passes a
non-NULL local &state to bam_tx_status().  Whenever a transfer is still
DMA_IN_PROGRESS (on every NAPI poll exit of an active channel), that bypass=
es
bam_tx_status()'s lockless !txstate fast path, acquires bchan->vc.lock with
IRQs disabled, and linearly walks vc.desc_issued and bchan->desc_list to
compute a residue that is immediately discarded.

> +	if (status !=3D DMA_COMPLETE)
> +		return;
> +
> +	/* For TX channels report what this completion represents up the
> +	 * network stack before marking the transaction complete.  (For RX
> +	 * channels the received byte count has already been recorded in
> +	 * trans->len by the DMA completion callbacks.)
> +	 */
> +	if (channel->toward_ipa)
> +		gsi_trans_tx_completed(trans);
> +
> +	ipa_trans_move_complete(trans);
> +}

[Severity: Critical]
Can bam_channel_update() retire and free trans before virt-dma invokes its
completion callbacks?

CPU0 (bam_poll_work / IRQ)        CPU1 (bam_channel_poll)
bam_chan_process_done_locked()
  vchan_cookie_complete()
    dma_cookie_complete()
    tasklet_schedule(&vc->task)
                                  bam_channel_update()
                                    dma_async_is_tx_complete() -> COMPLETE
                                    ipa_trans_move_complete(trans)
                                  ipa_trans_complete(trans)
                                    ipa_trans_free(trans)
                                  ipa_channel_trans_alloc()
                                    memset(trans, 0, sizeof(*trans))
vchan_complete() (tasklet)
  bam_rx_last_result_callback()
    trans->dma_subsys->channel... <-- NULL pointer dereference

vchan_cookie_complete() advances chan->completed_cookie before scheduling
vchan_complete() in TASKLET_SOFTIRQ, so bam_channel_update() sees
DMA_COMPLETE while the descriptor callbacks have not yet run.

On RX channels, bam_channel_poll() then sees the unsubtracted buffer size in
trans->len (triggering skb_over_panic() or parsing uninitialized page bytes)
and misses trans->cancelled on DMA errors.  Once ipa_trans_free() returns t=
he
slot to the ring and ipa_channel_trans_alloc() zeroes and reuses it, the
deferred vchan_complete() tasklet either corrupts the reused transaction or
dereferences a NULL trans->dma_subsys.

[ ... ]

> +/* Inverse of bam_channel_init_one() */
> +static void bam_channel_exit_one(struct ipa_channel *channel)
> +{
> +	if (!channel->dma_subsys)
> +		return;
> +
> +	/*
> +	 * Terminate and release the channel before freeing the command
> +	 * and transaction pools: descriptors may still be queued or
> +	 * in flight, and their completion callbacks (or a tasklet) must
> +	 * not be able to touch freed memory.
> +	 */
> +	dmaengine_terminate_sync(channel->dma_chan);
> +	dma_release_channel(channel->dma_chan);
> +	channel->dma_chan =3D NULL;
> +
> +	if (channel->command)
> +		ipa_cmd_pool_exit(channel);
> +
> +	ipa_channel_trans_exit(channel);
> +	channel->dma_subsys =3D NULL;
> +}

[Severity: Medium]
Does dmaengine_terminate_sync() actually wait for an in-progress
vchan_complete() tasklet on BAM channels?

CPU0 (bam_channel_exit_one)       CPU1 (vchan_complete)
                                  spin_lock_irq(&vc->lock)
                                  list_splice_tail_init(&vc->desc_completed)
                                  spin_unlock_irq(&vc->lock)
dmaengine_terminate_sync()
  device_synchronize is NULL
dma_release_channel()
ipa_channel_trans_exit()
  kfree(trans_info->trans)
                                  dmaengine_desc_callback_invoke()
                                    bam_trans_callback(trans)
                                      <-- use-after-free

bam_dma_probe() in drivers/dma/qcom/bam_dma.c does not populate
device_synchronize, so dmaengine_synchronize() is a no-op, and
vchan_free_chan_resources() does not synchronize vc->task.  A running
vchan_complete() tasklet can therefore touch trans_info->trans or
bam->dummy_dev after teardown frees them (or mutate transactions after
bam_channel_reset()).  Adding a device_synchronize callback calling
vchan_synchronize() in bam_dma.c would close this window.

[ ... ]

> +static void bam_channel_trans_quiesce(struct ipa_channel *channel)
> +{
> +	struct ipa_trans_info *trans_info =3D &channel->trans_info;
> +	struct ipa_trans *trans;
> +	u16 trans_id;
> +
> +	/*
> +	 * Transactions retire in order, so waiting for the last one that
> +	 * is allocated but not yet retired also covers everything before
> +	 * it.  bam_channel_stop() has issued all allocated transactions
> +	 * by this point, so "allocated" covers everything in flight.
> +	 */
> +	if (trans_info->free_id =3D=3D trans_info->polled_id)
> +		return;
> +
> +	trans_id =3D trans_info->free_id - 1;
> +
> +	trans =3D &trans_info->trans[trans_id % channel->tre_count];
> +
> +	/* Caller will wait for this, so take a reference */
> +	refcount_inc(&trans->refcount);

[Severity: Medium]
Can refcount_inc(&trans->refcount) run after NAPI has already dropped the
refcount to zero?

CPU0 (bam_channel_trans_quiesce)  CPU1 (bam_channel_poll)
                                  ipa_trans_complete(trans)
                                    ipa_trans_free(trans)
                                      refcount_dec_and_test() -> 0
                                      ipa_gsi_trans_release(trans)
if (free_id =3D=3D polled_id) // false
refcount_inc(&trans->refcount)    <-- REFCOUNT_WARN (add on 0)
                                      trans_info->polled_id++

Because channel->napi remains enabled during bam_channel_stop(),
ipa_trans_free() decrements trans->refcount to 0 and runs
ipa_gsi_trans_release() before incrementing polled_id, triggering
REFCOUNT_WARN and saturating trans->refcount.

On RX channels, bam_channel_stop() also reads free_id without waiting for an
already-running ipa_endpoint_replenish() to finish (clearing
IPA_REPLENISH_ENABLED does not wait for IPA_REPLENISH_ACTIVE), so it can mo=
ve
an allocated-but-uncommitted transaction to pending.

[ ... ]

> +static void bam_channel_trans_cancel(struct ipa_dma *bam,
> +				     struct ipa_channel *channel)
> +{
> +	struct ipa_trans_info *trans_info =3D &channel->trans_info;
> +
> +	if (trans_info->committed_id !=3D trans_info->free_id) {
> +		struct ipa_trans *trans;
> +
> +		trans =3D &trans_info->trans[(trans_info->free_id - 1) %
> +					   channel->tre_count];
> +		ipa_trans_move_pending(trans);
> +	}
> +
> +	mutex_lock(&bam->mutex);
> +	ipa_channel_trans_cancel_pending(channel);
> +	mutex_unlock(&bam->mutex);
> +}

[Severity: High]
Can ipa_channel_trans_cancel_pending() race with bam_channel_update() on
trans_info->pending_id?

CPU0 (bam_channel_trans_cancel)   CPU1 (bam_channel_update)
                                  // pending_id =3D 10, committed_id =3D 12
                                  trans =3D &trans[10]
                                  dma_async_is_tx_complete() -> COMPLETE
mutex_lock(&bam->mutex)
ipa_channel_trans_cancel_pending()
  pending_id =3D committed_id (12)
mutex_unlock(&bam->mutex)
                                  ipa_trans_move_complete(trans[10])
                                    delta =3D (10 - 12 + 1) % tre_count
                                    pending_id +=3D tre_count - 1
                                      <-- wraps past committed_id

Unlike GSI, BAM leaves channel->napi enabled until bam_channel_teardown_one=
(),
and bam_channel_update() does not hold bam->mutex.  Once pending_id wraps
forward by tre_count - 1, bam_channel_poll() invokes ipa_trans_complete() on
unallocated or already-freed slots, crashing the kernel.

> +
> +static int bam_channel_stop(struct ipa_dma *bam, u32 channel_id)
> +{
> +	struct ipa_channel *channel =3D &bam->channel[channel_id];
> +	struct ipa_trans_info *trans_info =3D &channel->trans_info;
> +
> +	/*
> +	 * Transactions committed for batching have not been issued to
> +	 * hardware yet.  Issue them (and account for them) so that the
> +	 * quiesce below can wait for them to complete.
> +	 */
> +	if (trans_info->committed_id !=3D trans_info->free_id) {
> +		struct ipa_trans *trans;
> +
> +		trans =3D &trans_info->trans[(trans_info->free_id - 1) %
> +					   channel->tre_count];
> +
> +		if (channel->toward_ipa)
> +			gsi_trans_tx_queued(trans);
> +
> +		ipa_trans_move_pending(trans);
> +		dma_async_issue_pending(channel->dma_chan);
> +	}
> +
> +	/* Drain in-flight transactions, then flush the channel. */
> +	bam_channel_trans_quiesce(channel);
> +
> +	return dmaengine_terminate_sync(channel->dma_chan);
> +}

[Severity: High]
Does bam_channel_stop() stall for a second on every idle RX channel and leak
all terminated transactions?

On an active RX channel, posted receive buffers sit idle waiting for incomi=
ng
packets with tre_avail at 0.  Because bam_channel_trans_quiesce()
unconditionally waits on free_id - 1 (unlike gsi_channel_trans_last(), which
only waits on already-completed transactions for RX), bringing rmnet_ipa0
down via ipa_stop() always stalls 1000 ms under RTNL and logs a warning.

dmaengine_terminate_sync() then discards all queued BAM descriptors without
invoking completion callbacks, and bam_channel_stop() never cancels the
pending ipa_trans entries.  Since ipa_stop() does not call
ipa_channel_reset(), every posted RX page, DMA mapping, and tre_avail credit
is leaked, and a subsequent ipa_open() leaves RX permanently wedged with ze=
ro
descriptors queued.

[ ... ]

> +static int bam_channel_suspend(struct ipa_dma *bam, u32 channel_id)
> +{
> +	struct ipa_channel *channel =3D &bam->channel[channel_id];
> +
> +	return dmaengine_pause(channel->dma_chan);
> +}
> +
> +static int bam_channel_resume(struct ipa_dma *bam, u32 channel_id)
> +{
> +	struct ipa_channel *channel =3D &bam->channel[channel_id];
> +
> +	return dmaengine_resume(channel->dma_chan);
> +}
> +
> +static void bam_suspend(struct ipa_dma *bam)
> +{
> +	/*
> +	 * Stop polling: the BAM clock and the IPA power are going away,
> +	 * and retiring descriptors would hand transactions to the
> +	 * endpoint layer after ipa_power_disable() turns the IPA clocks
> +	 * off.
> +	 */
> +	mutex_lock(&bam->mutex);
> +	bam->poll_disabled =3D true;
> +	mutex_unlock(&bam->mutex);
> +
> +	cancel_delayed_work_sync(&bam->poll_work);
> +}

[Severity: High]
Can BAM tasklets, NAPI replenishment, and in-flight TX transfers continue
across ipa_power_disable() during suspend?

Neither bam_channel_suspend() nor bam_suspend() calls
napi_synchronize(&channel->napi) or drains vchan_complete and dma_tasklet
(which the final bam_poll_work() run or an unmasked BAM IRQ can schedule).
An in-flight ipa_endpoint_replenish() that already checked
IPA_REPLENISH_ENABLED, or a pending dma_tasklet(), can therefore call
bam_start_dma() and write BAM_P_EVNT_REG after ipa_power_disable() turns off
IPA clocks and interconnects, while vchan_complete() can still schedule NAPI
and hand packets to the endpoint layer after power-off.

In addition, ipa_start_xmit() drops its runtime PM reference before TX
completes, so bam_channel_suspend() pausing a TX channel without issuing
batched descriptors (committed_id !=3D free_id) or quiescing in-flight TX
transactions cuts IPA power mid-transfer and strands outbound skbs until
resume.

[ ... ]

> +		if (opcode !=3D IPA_CMD_NONE) {
> +			len =3D opcode;
> +			dma_flags |=3D BAM_DMA_PREP_IMM_CMD;
> +		}

[Severity: High]
Is BAM_DMA_PREP_IMM_CMD defined anywhere?  include/linux/dma/qcom_bam_dma.h
only defines BAM_DMA_PREP_CMD, so this fails to compile whenever
CONFIG_QCOM_IPA is enabled.

[ ... ]

> +		/*
> +		 * The downstream SPS command path submits one immediate command
> +		 * per doorbell; ring the command channel for every command.
> +		 */
> +		if (channel->command)
> +			dma_async_issue_pending(channel->dma_chan);
> +	}
> +
> +	/*
> +	 * For TX, the transaction length is the number of bytes submitted.
> +	 * For RX, start from the total number of bytes submitted; each
> +	 * completion callback subtracts the DMA residue (the bytes the BAM
> +	 * did not receive), so trans->len is the number of bytes received
> +	 * by the time the last descriptor completes.
> +	 */
> +	trans->len =3D byte_count;
> +	if (channel->toward_ipa)
> +		gsi_trans_tx_committed(trans);
> +
> +	/*
> +	 * Hand the transaction to hardware: mark it pending and issue the
> +	 * queued descriptors.  Like the GSI transport, transactions
> +	 * committed for batching are issued with the last transaction of
> +	 * the batch, or when TRE credits run out; command channels were
> +	 * already issued per command in the loop above.
> +	 */
> +	if (channel->command || ring_db ||
> +	    !atomic_read(&channel->trans_info.tre_avail)) {
> +		if (channel->toward_ipa)
> +			gsi_trans_tx_queued(trans);
> +
> +		ipa_trans_move_pending(trans);
> +
> +		if (!channel->command)
> +			dma_async_issue_pending(channel->dma_chan);
> +	}

[Severity: High]
Can issuing the last command descriptor inside the loop lose the completion
wakeup?

CPU0 (bam_trans_commit)           CPU1 (bam_channel_poll)
// last_tre on command channel
dma_async_issue_pending()
                                  bam_trans_callback() -> napi_schedule()
                                  bam_channel_update()
                                    if (pending_id =3D=3D committed_id) // =
true
                                      return;  <-- completion missed
                                  napi_complete()
ipa_trans_move_pending(trans)
// skips dma_async_issue_pending()

Because the hardware descriptor is already retired, neither interrupts nor
future bam_poll_work() runs will schedule NAPI again, so
ipa_trans_commit_wait() times out after 100 ms with -ETIMEDOUT and leaks the
transaction and its TRE credits.  Issuing inside the loop only when
!last_tre and issuing last_tre after ipa_trans_move_pending() would avoid
this race.

> +
> +	return;
> +
> +err:
> +	/*
> +	 * Descriptors submitted before the failure are orphaned on the
> +	 * channel (their callbacks reference this transaction); terminate
> +	 * the channel and retire everything in flight, including this
> +	 * transaction, as cancelled.
> +	 */
> +	dmaengine_terminate_sync(channel->dma_chan);
> +	bam_channel_trans_cancel(trans->dma_subsys, channel);
> +}

[Severity: High]
Can this error path sleep in atomic context and ABBA-deadlock with
bam_channel_teardown()?

bam_trans_commit() is called in softirq context from ipa_start_xmit() and
from NAPI RX replenishment (bam_channel_poll() -> ipa_endpoint_replenish()).
If bam_prep_slave_sg() fails its GFP_NOWAIT allocation under memory pressur=
e,
this error path calls dmaengine_terminate_sync() (which invokes
might_sleep()) and bam_channel_trans_cancel() -> mutex_lock(&bam->mutex),
which also deadlocks with bam_channel_teardown():

CPU0                              CPU1
----                              ----
lock(&bam->mutex)
                                  [NAPI running bam_channel_poll()]
napi_disable(&channel->napi)
                                  lock(&bam->mutex)

 *** DEADLOCK ***

CPU0: bam_channel_teardown() -> bam_channel_teardown_one() -> napi_disable()
CPU1: bam_channel_poll() -> ... -> bam_trans_commit() -> bam_channel_trans_=
cancel()

[Severity: High]
Can this error path also self-deadlock on the same CPU against
bam_poll_work()?

bam_poll_work()
  mutex_lock(&bam->mutex)
  <softirq>
    ipa_start_xmit() / bam_channel_poll()
      ...
        bam_trans_commit()
          bam_channel_trans_cancel()
            mutex_lock(&bam->mutex)  <-- self-deadlock / sleep in atomic

bam_poll_work() acquires bam->mutex every 2 ms in process context, so a TX
or RX softirq hitting a prep or submit failure on that CPU will attempt to
acquire bam->mutex while it is already held on the same CPU.

[Severity: Medium]
Does cancelling a failed command transaction here make
ipa_trans_commit_wait() return 0?

bam_channel_trans_cancel() schedules NAPI, which calls
complete(&trans->completion) on the cancelled transaction, and
ipa_trans_commit_wait() never checks trans->cancelled before returning 0.
Callers then proceed as if the command succeeded; in particular,
ipa_endpoint_modem_exception_reset_all() enters an unbounded
wait_for_completion(&ipa->completion) in ipa_cmd_pipeline_clear_wait() for a
pipeline-clear command that was never sent to hardware.

[Severity: Medium]
Does cancelling pending TX transactions here leak BQL byte accounting and
wedge rmnet_ipa0?

ipa_channel_trans_cancel_pending() advances pending_id straight to
committed_id, bypassing bam_channel_update() and gsi_trans_tx_completed()
(netdev_completed_queue()).  If __QUEUE_STATE_STACK_XOFF is already set when
this error path runs (reachable via dev_hard_start_xmit() batching or
dev_direct_xmit(), which only check DRV_XOFF), the TX queue stalls
permanently because ipa_modem_ops has no ndo_tx_timeout and neither
ipa_stop() nor ipa_open() calls netdev_reset_queue().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-qcom-ipa2-=
support-v2-0-262afa3b27bc@mainlining.org?part=3D5
