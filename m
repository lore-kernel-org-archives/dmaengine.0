Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734024;
	b=qE7wNnFrbupQ+dBWErs0WQFwoPTkS4BaaLij1g7TgUgmMYl84svtpUxJLKpPOZfpsYT9
	 WrPPMh5MqLrZ1dU94I5uWUjW+zS9eRg1eLP4DTKGMnU0jzEuhrTomHdyBK/joA7BBESbN
	 jxQmmLf5V0G73N3Hr2nqAwX91vpAOTchx9RnKwJyaHG1lAJUbQpEIDDHRzp28ECPK9SG5
	 +7J3vpK5CERBbuAtKk3U1CNDhXFytiuzwc3k9DPMDjhQdTChboqL0IWvfIz7s3LmWB9OA
	 fwlHFN/az2IB+TFnduw8GKl2QIuGX03mZzPjVUfM1iDblYv/TbV7N6oK+pxRt1H7Htg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734024;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1l2u2qg/RfDsOeuP1QBl/ZVkBohX/SdaXtSwS0q4fpo=;
	b=GMDsn/UUINxVu1wOP2JSkrwwwQtIIgpUffDEX9g4tx+rwaMO/TNCLUi1WazE194KZso8
	 KbsbhHgFKXIKsolpE0ykswSfAVOR8+2sXykYVASanS+kj5plXcYuusziXtVXHlRJKEk9a
	 DTWIr4KSAMZ9wDLjXAWVBcQs01IM0IJVucpZVnjSrxfxSCcaL6HVc4UF4MPOB3kS7iuN7
	 Vn96vY+suQtjpn4AYJUQ8znjNsVX5JUlVvek5kL9lkohPPawNmsVDcoZIxQqwqqMX46FM
	 UwptefsuB9CJz0WiZFe1FvCQLoxWuPp+6gsfWjGLRdsx4WBJ+AAuakUvXorjgi/4aMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J5f+w/OE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03CD606A69E;
	Tue,  8 Dec 2026 12:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5f+w/OE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77E211F00A06;
	Tue,  8 Dec 2026 12:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734023;
	bh=1l2u2qg/RfDsOeuP1QBl/ZVkBohX/SdaXtSwS0q4fpo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J5f+w/OEXZzOO8wWFvjTVqG7MiEdK2NhFmdrhGQrJWByXbHvZL3/CNW0eKyupeXtl
	 rEmfnSc1LIXk902a4zmm3X6zvcN4mnKz1ItqvBSg60F/stMUkCYWAhBewL5h4agAFy
	 7kf4WUURcplT/Ve/ROGtn2vsOU+fK05YDS7GvXeDdedcYikeEeE7ESvV1PJMrPmZ9A
	 8ac/tGD1F0w8cYZvfpITC+fk6PUlmQ2KILqBlWQKEUdRpqLwylVUsaxmfbJJNKjzhz
	 41o72RhcB1AfGJGtOxgTI9GJrdWaed+P/KT/2R+rU9wTNzZx4HmqKgpPcNJ6icALIW
	 6/AOpGUk++p/Q==
Message-ID: <sashiko-outbox-256507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/16] net: ipa: add support for using BAM as a DMA
 transport
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207-qcom-ipa2-support-v1-6-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-6-b8c03d7f69d2@mainlining.org>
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
Date: Tue, 08 Dec 2026 12:47:03 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] net: ipa: unconditional bam_dma_poll() call breaks builds
  without QCOM_BAM_DMA
- [High] net: ipa: bam_channel_stop() and reset() leak pending trans and
  wedge RX
- [High] net: ipa: early returns in bam_trans_commit() leak trans and
  orphan descs
- [High] net: ipa: bam_suspend() leaves 2 ms bam_poll_work() active
  during suspend
- [Medium] net: ipa: BAM direct callbacks bypass NAPI, desync
  trans_info, and omit BQL
- [Medium] net: ipa: bam_channel_exit_one() frees pools before
  terminating DMA channel
- [Medium] dmaengine: qcom: bam_dma: pm_runtime refcount leak on error
  in bam_dma_poll()
- [Medium] net: ipa: bam_rx_result_callback() ignores DMA errors and
  delivers full buffer
- [Medium] net: ipa: bam_channel_exit_one() frees pools before
  dmaengine_terminate_sync()
- [Medium] net: ipa: bam_trans_commit() ignores ring_db batching and
  double-rings commands
- [Medium] net: ipa: bam_rx_result_callback() ignores DMA errors on RX
  completion
- [Low] net: ipa: bam_channel_init_one() passes uninitialized
  dma_slave_config
- [Low] net: ipa: commit message lacks body explaining BAM transport
  design
--

commit bdd156451efe6215d776dd68551f22c0a6895e17
Author: Nickolay Goppen <setotau@mainlining.org>

> net: ipa: add support for using BAM as a DMA transport
>
> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>

[Severity: Low]
This adds a 580-line BAM DMA transport with several non-obvious design
choices and hardware workarounds (a 2 ms polling workqueue via
bam_dma_poll(), per-descriptor doorbell ringing for immediate commands,
residue-based RX byte counting, and no-op suspend/resume), but the commit
message has no body.  Could a short changelog be added explaining the
transport design and why these workarounds are needed?

> diff --git a/drivers/net/ipa/bam.c b/drivers/net/ipa/bam.c
> new file mode 100644
> index 0000000000000..7f3a44c268734
> --- /dev/null
> +++ b/drivers/net/ipa/bam.c
> @@ -0,0 +1,580 @@

[ ... ]

> +/* Get and configure the BAM DMA channel */
> +static int bam_channel_init_one(struct ipa_dma *bam,
> +				const struct ipa_gsi_endpoint_data *data,
> +				bool command)
> +{
> +	struct dma_slave_config bam_config;

[ ... ]

> +	if (data->toward_ipa) {
> +		bam_config.direction =3D DMA_MEM_TO_DEV;
> +		bam_config.dst_maxburst =3D channel->trans_tre_max;
> +	} else {
> +		bam_config.direction =3D DMA_DEV_TO_MEM;
> +		bam_config.src_maxburst =3D channel->trans_tre_max;
> +	}
> +
> +	ret =3D dmaengine_slave_config(channel->dma_chan, &bam_config);

[Severity: Low]
Should bam_config be zero-initialized before passing it to
dmaengine_slave_config()?  bam_slave_config() copies the full struct via
memcpy(&bchan->slave, cfg, sizeof(*cfg)), so uninitialized stack bytes are
copied into bchan->slave, which trips KMSAN and is fragile if qcom_bam_dma
starts reading additional fields.

[ ... ]

> +/* Inverse of bam_channel_init_one() */
> +static void bam_channel_exit_one(struct ipa_channel *channel)
> +{
> +	if (!channel->dma_subsys)
> +		return;
> +
> +	if (channel->command)
> +		ipa_cmd_pool_exit(channel);
> +	ipa_channel_trans_exit(channel);
> +	dmaengine_terminate_sync(channel->dma_chan);
> +	dma_release_channel(channel->dma_chan);

[Severity: Medium]
Can freeing the command and transaction pools before terminating and
releasing the DMA channel cause a use-after-free?

ipa_cmd_pool_exit() frees coherent DMA command memory and
ipa_channel_trans_exit() frees trans_info->trans and sg_pool before
dmaengine_terminate_sync() and dma_release_channel() run.  Even after
bam_teardown() cancels poll_work, bam_dma_irq() stays enabled until
dma_release_channel() masks the channel IRQ, so any remaining transfer or
completion tasklet can touch freed DMA or ipa_trans memory.

> +	channel->dma_subsys =3D NULL;
> +}

[Severity: Medium]
Does bam_channel_exit_one() also leave a use-after-free window on the
ipa_remove() error path and leave channel->dma_chan dangling?

When pm_runtime_get_sync() fails in ipa_remove(), execution jumps past
ipa_teardown() straight to ipa_dma_exit(), so transfers and vchan_complete()
callbacks can still be active when ipa_cmd_pool_exit() and
ipa_channel_trans_exit() free their buffers before
dmaengine_terminate_sync().  Neither bam_channel_exit_one() nor the error
paths in bam_channel_init_one() clear channel->dma_chan to NULL, leaving a
stale or ERR_PTR pointer behind.

[ ... ]

> +static void bam_poll_work(struct work_struct *work)
> +{
> +	struct ipa_dma *bam =3D container_of(to_delayed_work(work),
> +					   struct ipa_dma, poll_work);
> +	u32 channel_id;
> +
> +	for (channel_id =3D 0; channel_id < bam->channel_count; channel_id++) {
> +		struct ipa_channel *channel =3D &bam->channel[channel_id];
> +
> +		if (channel->dma_chan)
> +			bam_dma_poll(channel->dma_chan);

[Severity: High]
Does calling bam_dma_poll() unconditionally break builds when
CONFIG_QCOM_BAM_DMA is disabled or built as a module?

drivers/net/ipa/Makefile always links bam.o into ipa.o, and
include/linux/dma/qcom_bam_dma.h declares bam_dma_poll() without a stub for
!IS_REACHABLE(CONFIG_QCOM_BAM_DMA).  CONFIG_QCOM_IPA has no dependency on
CONFIG_QCOM_BAM_DMA (which also depends on ARCH_QCOM || (COMPILE_TEST && OF
&& ARM)), so CONFIG_QCOM_IPA=3Dy with CONFIG_QCOM_BAM_DMA=3Dn/m or non-ARM
COMPILE_TEST builds fail to link with an undefined reference to
bam_dma_poll.

[Severity: Medium]
Can calling bam_dma_poll() here leak a runtime PM reference on bdev->dev on
every poll failure?

bam_dma_poll(), added in commit "dmaengine: qcom: bam_dma: add the IPA BAM
configuration", returns early on error without dropping the usage count
incremented by pm_runtime_get_sync():

drivers/dma/qcom/bam_dma.c:bam_dma_poll() {
    ...
	ret =3D pm_runtime_get_sync(bdev->dev);
	if (ret < 0)
		return;
    ...
}

Because bam_poll_work() runs every 2 ms on each channel, a persistent failu=
re
prevents the BAM controller from runtime-suspending and can overflow
usage_count; using pm_runtime_resume_and_get() fixes the leak.

[ ... ]

> +static int bam_channel_stop(struct ipa_dma *bam, u32 channel_id)
> +{
> +	struct ipa_channel *channel =3D &bam->channel[channel_id];
> +
> +	return dmaengine_terminate_sync(channel->dma_chan);
> +}
> +
> +static void bam_channel_reset(struct ipa_dma *bam, u32 channel_id, bool =
doorbell)
> +{
> +	bam_channel_stop(bam, channel_id);
> +}

[Severity: High]
Do bam_channel_stop() and bam_channel_reset() leak all pending transactions
and permanently wedge RX after an interface down/up cycle?

bam_dma_terminate_all() dequeues and frees all submitted, active, and
completed descriptors without invoking completion callbacks.  Because BAM
never cancels or frees the corresponding ipa_trans objects, all queued RX
pages, in-flight TX skbs, DMA mappings, and trans_info->tre_avail credits
are leaked.  When rmnet_ipa0 is reopened, gsi_channel_trans_idle() remains
false and tre_avail stays depleted, so RX replenishment never restarts.

[ ... ]

> +static void bam_suspend(struct ipa_dma *bam)
> +{
> +	/* No-op for now */
> +}
> +
> +static void bam_resume(struct ipa_dma *bam)
> +{
> +	/* No-op for now */
> +}

[Severity: High]
Can leaving bam_poll_work() running during suspend race with BAM clock
unprepare and block runtime PM?

Because bam_suspend() does not cancel bam->poll_work, the 2 ms work item
continues running on system_wq during system suspend and can race with
bam_dma_suspend():

CPU0                              CPU1
ipa_suspend()
  pm_runtime_force_suspend()
    bam_suspend()  /* no-op */
bam_dma_suspend()
  pm_runtime_force_suspend()
  clk_unprepare(bdev->bamclk)
                                  bam_poll_work()
                                    bam_dma_poll()
                                      bam_chan_process_done() <-- unclocked=
 MMIO

During IPA runtime suspend, bam_poll_work() can also retire descriptors and
trigger RX replenishment after ipa_power_disable() turns off IPA clocks and
interconnects.  During idle, polling every 2 ms continuously refreshes BAM's
last_busy timestamp against its 100 ms autosuspend delay, preventing BAM
from runtime-suspending.

> +static void bam_trans_callback(void *arg)
> +{
> +	struct ipa_trans *trans =3D arg;
> +
> +	ipa_trans_complete(trans);
> +}

[Severity: Medium]
Why do bam_trans_callback() and bam_rx_last_result_callback() call
ipa_trans_complete() directly instead of scheduling NAPI?

bam_channel_setup_one() registers and enables bam_channel_poll() on
bam->dummy_dev, but napi_schedule() is never called anywhere in bam.c.
Running ipa_trans_complete() directly from virt-dma's vchan_complete()
drains all retired descriptors in an unbounded TASKLET_SOFTIRQ loop without
NAPI budget throttling and bypasses TX BQL (gsi_trans_tx_queued() is never
called).

This also leaves allocated_id, pending_id, and completed_id stuck at 0 while
free_id, committed_id, and polled_id advance.  If bam_channel_update() or
ipa_channel_trans_cancel_pending() is ever invoked, it would operate on
already-freed slots and hit BUG_ON(count > num_queued - dql->num_completed)
in dql_completed().

> +/* RX: the BAM reports how much of each buffer it did not receive as the
> + * DMA residue; subtract it from the expected total in trans->len.  On a
> + * failure result the residue is undefined, so leave trans->len alone.
> + */
> +static void bam_rx_result_callback(void *arg,
> +				   const struct dmaengine_result *result)
> +{
> +	struct ipa_trans *trans =3D arg;
> +
> +	if (result->result =3D=3D DMA_TRANS_NOERROR)
> +		trans->len -=3D result->residue;
> +}

[Severity: Medium]
When result->result is not DMA_TRANS_NOERROR, does leaving trans->len at the
full buffer size without setting trans->cancelled deliver uninitialized RX
memory or panic?

bam_trans_commit() initializes trans->len to buffer_size - NET_SKB_PAD.  On
a DMA error, trans->cancelled stays false, so on status-enabled RX endpoints
ipa_endpoint_status_parse() parses uninitialized page memory as IPA status
frames and can forward it to the network stack.  On non-status RX endpoints,
ipa_endpoint_skb_build() hits WARN_ON(len > SKB_WITH_OVERHEAD(buffer_size -
NET_SKB_PAD)) and triggers skb_over_panic() in skb_put().

> +/* RX, last descriptor of a transaction: account for the residue, then
> + * hand the transaction to the transaction layer.  Intermediate
> + * descriptors complete before the last one, so trans->len is final by
> + * the time this runs.
> + */
> +static void bam_rx_last_result_callback(void *arg,
> +					const struct dmaengine_result *result)
> +{
> +	bam_rx_result_callback(arg, result);
> +	ipa_trans_complete(arg);
> +}

[Severity: Medium]
Should bam_rx_last_result_callback() mark the transaction cancelled when
bam_update_rx_result() reports DMA_TRANS_WRITE_FAILED?

Because bam_rx_last_result_callback() unconditionally calls
ipa_trans_complete() with trans->len still equal to byte_count and
trans->cancelled false, ipa_endpoint_trans_complete() passes the
uninitialized RX page into ipa_endpoint_status_parse().  Commit "net: ipa:
add support for IPA v2.x endpoints" later in the series adds a bounds check
in ipa_endpoint_status_parse() that prevents out-of-bounds reads, but bam.c
still feeds uninitialized page contents into packet parsing instead of
setting trans->cancelled =3D true to drop the failed buffer.

[ ... ]

> +		desc =3D dmaengine_prep_slave_single(channel->dma_chan, addr, len,
> +						   direction, dma_flags);
> +		if (!desc) {
> +			dev_err_ratelimited(trans->dma_subsys->dev,
> +					    "BAM prep failed: channel %u, %u bytes, flags 0x%lx\n",
> +					    trans->channel_id, len, dma_flags);
> +			return;
> +		}

[ ... ]

> +		desc->cookie =3D dmaengine_submit(desc);
> +		if (dma_submit_error(desc->cookie)) {
> +			dev_err_ratelimited(trans->dma_subsys->dev,
> +					    "BAM submit failed: channel %u, error %d\n",
> +					    trans->channel_id, desc->cookie);
> +			return;
> +		}

[Severity: High]
Do these early returns leak trans, its DMA mapping, and its TRE credits, and
leave orphaned descriptors on multi-SG transfers?

bam_prep_slave_sg() allocates with GFP_NOWAIT and can fail under memory
pressure.  Returning early skips dma_unmap_sg(), leaks the owned TX skb or
RX page and trans->rsvd_count from tre_avail, stalls ipa_trans_commit_wait()
callers for 100 ms, and lets free_id % channel->tre_count in
ipa_channel_trans_alloc() eventually wrap and zero-overwrite the leaked slot
while waiters still reference it.  On multi-SG transfers, failing after the
first segment leaves earlier descriptors queued without an EOT or callback,
so the next doorbell issues them concatenated with the following transfer.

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
> +	ipa_trans_move_pending(trans);
> +
> +	dma_async_issue_pending(channel->dma_chan);
> +}

[Severity: Medium]
Should bam_trans_commit() honor its ring_db parameter instead of ringing the
doorbell on every transaction?

Ignoring the second parameter defeats IPA_REPLENISH_BATCH (16-buffer RX
replenishment batching) and netdev_xmit_more() TX batching, calling
bam_issue_pending() -> bam_start_dma() (spinlock, runtime PM get/put, wmb(),
and a BAM_P_EVNT_REG MMIO write) on every single transaction.  Command
transactions also call dma_async_issue_pending() inside the scatterlist loop
and then a redundant second time at the end of bam_trans_commit().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qcom-ipa2-=
support-v1-0-b8c03d7f69d2@mainlining.org?part=3D6
