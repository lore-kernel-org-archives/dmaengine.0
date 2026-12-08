Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734021;
	b=E7DHzoxwynoxTJkNelbau/6OR7vD/gcvvbqmMKvkBPFYPcxwvy33cNTA5SyKCqluZj+w
	 jwGoeSnZnRruM/R1TSdOPa3CNrANQ98GiEtUAmg2PvLN62E6c1FSXt9HB7gjvlLSOtPec
	 OStPjfDNXbu2gQT8IKaW/0qtirgnDL8UIRC8kOeiMD3DBXzPgxhemZLm866PUwRU99DHi
	 fW9risaOvn41zgT7BFBmOtX1BpuH9OqSgT/tUMNb5tLy8Mjer/BVUc5WbI4DmVXqg8Odj
	 egNhm/jJI5gUnC/tlJACkzqvz403fXl2rIMo5+Di/wnOgzIaU9Gl40RAV3ylBzlcQCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734021;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/a02Dt0XTZ5pnenZ4nVRLCCAwWXW1cigmnZ0nTzTFVY=;
	b=bDENMI2FBV0+hMnDepam3d8O9/rzutCqdTNBJ6VcHI/lbjY+JZGdoHDE1hf0USpSMxjv
	 SstTb6Fjw+KHiV5pHCjjg4fec1wBxZKLl3g422j6ptcpTfsxge7glX2G7WkW644Ksc/rk
	 VK4+ncFrbhAeUuG6RVNVa4A8Nvhf4PiVgAIz4NzX4ab6VUUBo8xOCVVxH/z9P8TUhGfRr
	 Nz+qLkCVjyiIGQ4y7r8Y+SNx57f6joFZP9jOVbY5eRLvXM1AKtpeHwJiTxZBy+hNRJqUJ
	 /1biG/F6RiijH8vuA7WteIUmxATYO+rD4fV/Tp2nJYPG5o3kFfAp0h7SRG75Ju8wMYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfKCUMmg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB98D606A696;
	Tue,  8 Dec 2026 12:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LfKCUMmg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47CD71F0092B;
	Tue,  8 Dec 2026 12:47:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734020;
	bh=/a02Dt0XTZ5pnenZ4nVRLCCAwWXW1cigmnZ0nTzTFVY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LfKCUMmgSzK+OQfPVBIXvIOMfO+RY5u3ufVuG+e0GMRH3hPsJXjJYLf1FGdxbXWyW
	 bdXNbO/EdamFrh0vR9hTdKH0lz1oSq53Y/m5UC9FP1FRnAbSc4IgoaA4Mwj/1hZazM
	 GcD275usNoaks0jn8L+3Ytkb0jt4vznbQh7+HCe87d8vkSqDOVH5kcKaBJytAfYywP
	 Aw/1XeB9k6oMR3mBye1lUbsuhNjmy54U5dZysxxmbmftOI39yL4p52pZtb1WFBMIBK
	 DqFpTIdGmcBqhcvM+u9sgTxhqsgUZRJ91wV9AYf1M6rUERKTm/C/bpCSh59/TTrr8Z
	 smqNwrD+3ev9Q==
Message-ID: <sashiko-outbox-256505@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/16] dmaengine: qcom: bam_dma: add the IPA BAM
 configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207-qcom-ipa2-support-v1-4-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-4-b8c03d7f69d2@mainlining.org>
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
Date: Tue, 08 Dec 2026 12:46:59 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] dmaengine: qcom: bam_dma: bam_dma_poll() stalls queued or split
  transfers
- [Medium] dmaengine: qcom: bam_dma: runtime PM leak on error in
  bam_dma_poll()
- [Medium] dmaengine: qcom: bam_dma: unlocked init check and MMIO in
  bam_dma_poll()
- [Medium] dmaengine: qcom: bam_dma: bam_dma_poll() defeats autosuspend
  on idle pipes
- [Medium] dmaengine: qcom: bam_dma: missing IS_REACHABLE stub for
  bam_dma_poll()
- [Low] dmaengine: bam_apply_new_config() clobbers DT desc-threshold on
  non-IPA BAM
--

commit f61d0479594aae81c12edb1692397bbb0c9402db
Author: Nickolay Goppen <setotau@mainlining.org>

dmaengine: qcom: bam_dma: add the IPA BAM configuration

This commit adds IPA v2.x BAM configuration options via device tree
properties and exports bam_dma_poll() so clients on BAM instances without
completion interrupts can poll for finished descriptors.

> diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> index b273808864a7e..77bc657c22ccb 100644
> --- a/drivers/dma/qcom/bam_dma.c
> +++ b/drivers/dma/qcom/bam_dma.c

[ ... ]

> @@ -890,75 +925,106 @@ static void bam_update_rx_result(struct bam_chan *=
bchan,
>  }
> =20
>  /**
> - * process_channel_irqs - processes the channel interrupts
> - * @bdev: bam controller
> - *
> - * This function processes the channel interrupts
> - *
> + * bam_chan_process_done - retire descriptors the hardware has finished =
with
> + * @bchan: BAM channel to process
>   */
> -static u32 process_channel_irqs(struct bam_device *bdev)
> +static void bam_chan_process_done(struct bam_chan *bchan)
>  {
> -	u32 i, srcs, pipe_stts, offset, avail;
> +	struct bam_device *bdev =3D bchan->bdev;
> +	u32 pipe_stts, offset, avail;
>  	struct bam_async_desc *async_desc, *tmp;
> +	u32 i =3D bchan->id;
> =20
> -	srcs =3D readl_relaxed(bam_addr(bdev, 0, BAM_IRQ_SRCS_EE));
> +	/* clear pipe irq */
> +	pipe_stts =3D readl_relaxed(bam_addr(bdev, i, BAM_P_IRQ_STTS));
> =20
> -	/* return early if no pipe/channel interrupts are present */
> -	if (!(srcs & P_IRQ))
> -		return srcs;
> +	writel_relaxed(pipe_stts, bam_addr(bdev, i, BAM_P_IRQ_CLR));
> =20
> -	for (i =3D 0; i < bdev->num_channels; i++) {
> -		struct bam_chan *bchan =3D &bdev->channels[i];
> +	guard(spinlock_irqsave)(&bchan->vc.lock);

[ ... ]

> +void bam_dma_poll(struct dma_chan *chan)
> +{
> +	struct bam_chan *bchan =3D to_bam_chan(chan);
> +	struct bam_device *bdev =3D bchan->bdev;
> +	int ret;
> +
> +	if (!bchan->initialized)
> +		return;

[Severity: Medium]
Can bam_dma_poll() race with pipe reset and initialization on
bchan->initialized and the per-pipe IRQ registers?

Every other access to bchan->initialized is serialized by bchan->vc.lock
(including bam_reset_channel() and bam_chan_init_hw()).  Here
bchan->initialized is read without the lock, and bam_chan_process_done()
accesses BAM_P_IRQ_STTS and BAM_P_IRQ_CLR before taking bchan->vc.lock
and never rechecks bchan->initialized under it:

CPU0                              CPU1
bam_dma_poll()
  if (!bchan->initialized) // 1
                                  bam_dma_terminate_all()
                                    lock(&bchan->vc.lock)
                                    bam_reset_channel()
                                      writel_relaxed(1, ...BAM_P_RST)
  bam_chan_process_done()
    readl_relaxed(...IRQ_STTS)    <-- races with pipe reset
    writel_relaxed(...IRQ_CLR)
                                      bchan->initialized =3D 0
                                    unlock(&bchan->vc.lock)
    lock(&bchan->vc.lock)
    readl_relaxed(...SW_OFSTS)    <-- bchan->initialized not rechecked

Taking bchan->vc.lock before checking bchan->initialized and accessing
the pipe IRQ registers would serialize polling with pipe reset and
reinitialization.

> +
> +	/* Register access requires the BAM clock, held via runtime PM */
> +	ret =3D pm_runtime_get_sync(bdev->dev);
> +	if (ret < 0)
> +		return;

[Severity: Medium]
Does returning directly on a pm_runtime_get_sync() error leak the runtime
PM usage count on bdev->dev?

pm_runtime_get_sync() leaves dev->power.usage_count incremented even when
it returns an error, so a failed call (for example during system suspend)
permanently prevents BAM from runtime-autosuspending and keeps
bdev->bamclk enabled.  Using pm_runtime_resume_and_get() instead avoids
the leak.

> +
> +	bam_chan_process_done(bchan);

[Severity: High]
Can bam_dma_poll() stall queued or split transfers on bchan->vc.desc_issued?

When a transfer is split across FIFO batches, bam_chan_process_done()
pushes the remaining descriptors back onto bchan->vc.desc_issued, and
subsequent transfers issued while the channel is busy also wait there.
In the interrupt path, bam_dma_irq() schedules bdev->task so
dma_tasklet() calls bam_start_dma() to submit them:

drivers/dma/qcom/bam_dma.c:bam_dma_irq() {
	...
	/* kick off tasklet to start next dma transfer */
	if (srcs & P_IRQ)
		tasklet_schedule(&bdev->task);
	...
}

Because bam_dma_poll() returns without scheduling bdev->task or calling
bam_start_dma(), those descriptors stay stranded on bchan->vc.desc_issued
on polled channels that never raise completion interrupts.

> +
> +	pm_runtime_mark_last_busy(bdev->dev);
> +	pm_runtime_put_autosuspend(bdev->dev);
> +}

[Severity: Medium]
Does bam_dma_poll() prevent BAM from runtime-autosuspending whenever an
initialized channel is idle?

Even when bchan->desc_list is empty, every poll resumes bdev->dev,
performs pipe MMIO, and re-arms the 100 ms autosuspend timer.  If a
client polls more often than BAM_DMA_AUTOSUSPEND_DELAY, any initialized
idle channel keeps bdev->bamclk enabled continuously.  Returning early
when bchan->desc_list is empty before acquiring runtime PM would avoid
waking the device for idle channels.

Also, pm_runtime_put_autosuspend() already calls
pm_runtime_mark_last_busy(), so the explicit call right before it is
redundant.

[ ... ]

> @@ -1065,7 +1131,12 @@ static void bam_apply_new_config(struct bam_chan *=
bchan,
>  	struct bam_device *bdev =3D bchan->bdev;
>  	u32 maxburst;
> =20
> -	if (!bdev->controlled_remotely) {
> +	/*
> +	 * The descriptor-count threshold is a global BAM setting.  The IPA
> +	 * BAM has a fixed value from its device tree configuration, so do
> +	 * not let the per-channel slave maxburst overwrite it.
> +	 */
> +	if (!bdev->controlled_remotely && !bdev->ipa_bam) {

[Severity: Low]
Can bam_apply_new_config() clobber a device tree qcom,desc-threshold on a
non-IPA BAM instance?

bam_dma_probe() parses qcom,desc-threshold unconditionally and bam_reset()
writes it to BAM_DESC_CNT_TRSHLD, but bam_apply_new_config() still
overwrites BAM_DESC_CNT_TRSHLD with per-channel slave maxburst whenever
bdev->ipa_bam is false.  Tracking whether qcom,desc-threshold was set in
device tree (or restricting it to qcom,ipa-bam nodes) would keep the
driver consistent with the property.

[ ... ]

> diff --git a/include/linux/dma/qcom_bam_dma.h b/include/linux/dma/qcom_ba=
m_dma.h
> index 0f76b04c75846..0d99c2e436f1d 100644
> --- a/include/linux/dma/qcom_bam_dma.h
> +++ b/include/linux/dma/qcom_bam_dma.h
> @@ -9,6 +9,10 @@
>  #include <asm/byteorder.h>
>  #include <linux/bits.h>
> =20
> +struct dma_chan;
> +
> +void bam_dma_poll(struct dma_chan *chan);
> +

[Severity: Medium]
Can an unconditional declaration of bam_dma_poll() break builds when
CONFIG_QCOM_BAM_DMA is disabled or built as a module?

CONFIG_QCOM_BAM_DMA is tristate and depends on ARCH_QCOM || (COMPILE_TEST
&& OF && ARM), whereas clients like CONFIG_QCOM_IPA can be built-in with
QCOM_BAM_DMA=3Dm or built under non-ARM COMPILE_TEST where QCOM_BAM_DMA is
unavailable, resulting in an undefined reference to bam_dma_poll.
Guarding this declaration with IS_REACHABLE(CONFIG_QCOM_BAM_DMA) and
providing a static inline no-op stub would prevent those link failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qcom-ipa2-=
support-v1-0-b8c03d7f69d2@mainlining.org?part=3D4
