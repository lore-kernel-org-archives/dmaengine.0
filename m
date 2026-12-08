Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734030;
	b=lnH7p+KiCLYZnRiPXY1bTJ7yCQ0cUN3IbCr5fhaxPlpcvG1jpvLahGgEKnEQD4B5OCiQ
	 8gHUnuHrs+sojqQV/ull45lW3p9et2rlpvJxAR8WPwaBHRxtsQ9UYytHpXL86A/iL/eMw
	 AxM8WTsIsuIxUwApJjPy3XNEWw2otuNIlG0zE5VhUXdha+Ly/9YBiM5XgRD7Jref5z6Xo
	 8W5MibI963NGn/NikUlyRUXPbBoZlKgMVaNToR/Ol4FC0GwcfivucIJ1TymoNeTJvnr46
	 vqUsxEEBQ0PNGLFWmGNUdgFUXYpLXiiQwWbRz6SHoRLEnpsAbyebRRRTTcW9deNZn8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734030;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qbDcppt07ZAPI25Soyb7bDuEfup+ebaCOlGLGGdwUmE=;
	b=A0VXra0CxVoO74GEJpWdsuCcYP9SDnfzsfGsIs+ztds0JO1xGClJ5NSmGLbiyocHaF/t
	 UIwR2iJ0mNvQUuEDI+JJ+jhC5ppnKEmC1f0QBjtxX4R+I4SXldyeX5fHWZCf32nRRyPps
	 gxnKSNpmV8B2wCVTq5aFCZXjwkt8rshFzaWeaLB2GQGjbKSw3sdgbaRvE2h/xLrAwdigj
	 NSHtxEUVuKYkZxUmp786Ty6nV8u4VCQnNKcLvC8CN6+I5FPo50A6o59HjSAXOLkH5LvSR
	 uuYlTL8WiEJgUMlZ24hmZLMmp1BaXdQPio28Ydb23Orz9D+Cuo29uyu5lEWuUbh9/fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoDna9GU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4ED5606A6AA;
	Tue,  8 Dec 2026 12:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QoDna9GU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64F661F00A04;
	Tue,  8 Dec 2026 12:47:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734030;
	bh=qbDcppt07ZAPI25Soyb7bDuEfup+ebaCOlGLGGdwUmE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QoDna9GU6FOJsCe+1/1mSNxbEtJtPhZ6zfsfVc8yNQjH3Zp7H4YnVUCD064AcYcCN
	 r6BmlaIULLMVeePunkcKzok86GdBLArTLkCBvSh9SYOZfnmUEdfq9+q5OO9JFMQMEd
	 2R3bV9kkoqxximqd7solKejs3ANbpWvv7kctoxeLqYRyiMIw9FNJMw3iww03OkRJsm
	 6TwtdJHt1WcqG023IqmQHm0N5syblaQNi1Mo8XJ3zHEuBEbDHeG9LMdg8rNI59kfbE
	 MvpsEzhZFTJ2L0FuXpQhWd1zlNQZctS8lPRoBTEaDarAp2s36ZIPEArYrUgoLPZudo
	 b2HpwoAYaIhyw==
Message-ID: <sashiko-outbox-256514@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 13/16] net: ipa: add IPA v2.6L initialization sequence
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261207-qcom-ipa2-support-v1-13-b8c03d7f69d2@mainlining.org>
References: <20261207-qcom-ipa2-support-v1-0-b8c03d7f69d2@mainlining.org>
 <20261207-qcom-ipa2-support-v1-13-b8c03d7f69d2@mainlining.org>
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
Date: Tue, 08 Dec 2026 12:47:10 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] net: ipa: bam_suspend() fails to cancel poll_work, causing
  races and PM leak
- [High] net: ipa: unconditional 2 ms bam_poll_work() blocks BAM runtime
  autosuspend
- [Medium] net: ipa: ipa_probe() runs GSI loader logic on IPA v2.x
- [Medium] net: ipa: ipa_hardware_config() skips COUNTER_CFG setup on
  IPA v2.x
- [Medium] net: ipa: ipa_mem_init() leaks system_window_page and IOMMU
  map on error
- [Medium] net: ipa: ipa_smp2p_init() skips panic notifier registration
  on IPA v2.x
- [Medium] net: ipa: ipa_table_exit() passes wrong size to
  dma_free_coherent() on v2.x
- [Medium] net: ipa: unsynchronized uc_loaded/uc_powered access leaks PM
  runtime ref
- [Low] net: ipa: bam_channel_init_one() passes uninitialized
  dma_slave_config
- [Low] net: ipa: empty commit message body for IPA v2.6L init changes
--

commit 8874225043e4fb8bf05633b4e1ecac8b67737939
Author: Nickolay Goppen <setotau@mainlining.org>

> net: ipa: add IPA v2.6L initialization sequence support
>
> Co-developed-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Sireesh Kodali <sireeshkodali1@gmail.com>
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>

[Severity: Low]
The commit message has no body explaining the changes.  This patch adds
several distinct IPA v2.x initialization paths across ipa_main.c,
ipa_resource.c, and ipa_smp2p.c (software reset and COMP_CFG setup,
selecting bam_init(), skipping GSI firmware load, resource group config,
and SMP2P); a short changelog summarizing what changes and why would help
reviewers and future readers.

> diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
> index 3c05fadbd4522..5cee1b2bf4d4a 100644
> --- a/drivers/net/ipa/ipa_main.c
> +++ b/drivers/net/ipa/ipa_main.c
> @@ -509,6 +509,22 @@ static void ipa_hardware_dcd_deconfig(struct ipa *ip=
a)
>   */
>  static void ipa_hardware_config(struct ipa *ipa, const struct ipa_data *=
data)
>  {
> +	const struct reg *reg;
> +
> +	/* IPA v2.x requires a software reset and the core clock enabled */
> +	if (ipa->version <=3D IPA_VERSION_2_6L) {
> +		reg =3D ipa_reg(ipa, COMP_SW_RESET);
> +		iowrite32(1, ipa->reg_virt + reg_offset(reg));
> +		iowrite32(0, ipa->reg_virt + reg_offset(reg));
> +
> +		reg =3D ipa_reg(ipa, COMP_CFG);
> +		iowrite32(1, ipa->reg_virt + reg_offset(reg));
> +
> +		ipa_hardware_config_bcr(ipa, data);
> +
> +		return;
> +	}
> +
>  	ipa_hardware_config_bcr(ipa, data);
>  	ipa_hardware_config_tx(ipa);
>  	ipa_hardware_config_clkon(ipa);

[Severity: Medium]
Should this early return call ipa_hardware_config_timing(ipa) before
returning?

COUNTER_CFG is defined and valid for IPA v2.5 and v2.6L, and
aggr_time_limit_encode() computes TIME_LIMIT assuming
ipa_hardware_config() programmed COUNTER_CFG.AGGR_GRANULARITY to
IPA_AGGR_GRANULARITY (500 us).  Leaving it at its post-reset value of 0
makes RX aggregation timers run at ~31.25 us per tick instead of 500 us,
closing aggregation windows 16x early.

[ ... ]

> @@ -878,8 +895,12 @@ static int ipa_probe(struct platform_device *pdev)
>  	if (ret)
>  		goto err_mem_exit;
> =20
> -	ret =3D gsi_init(&ipa->dma_subsys, pdev, ipa->version, data->endpoint_c=
ount,
> -		       data->endpoint_data);
> +	if (IPA_HAS_GSI(ipa->version))
> +		ret =3D gsi_init(&ipa->dma_subsys, pdev, ipa->version,
> +			       data->endpoint_count, data->endpoint_data);
> +	else
> +		ret =3D bam_init(&ipa->dma_subsys, pdev, ipa->version,
> +			       data->endpoint_count, data->endpoint_data);
>  	if (ret)
>  		goto err_mem_exit;

[Severity: High]
Does wiring up bam_init() leave bam->poll_work running across runtime and
system suspend?

bam_setup() schedules bam->poll_work every BAM_POLL_MS (2 ms) on the
non-freezable system_wq, and bam_suspend() is a no-op that never calls
cancel_delayed_work_sync(&bam->poll_work).

CPU0 (suspend)                  CPU1 (kworker)
ipa_runtime_suspend()
  ipa_endpoint_suspend()
  ipa_dma_suspend() -> no-op
  ipa_power_disable()
                                bam_poll_work()
                                  bam_dma_poll()
                                    bam_trans_callback() <-- unclocked IPA

During runtime suspend, DMA completion callbacks can run against paused
endpoints while IPA clocks and interconnects are disabled.  During system
suspend, bam_poll_work() also races with bam_dma_suspend() and calls
pm_runtime_get_sync(bdev->dev) in bam_dma_poll(), which returns on error
without pm_runtime_put_noidle(), leaking the BAM runtime PM usage count
on every 2 ms poll and breaking BAM runtime PM after resume.

[Severity: High]
Can the unconditional 2 ms bam_poll_work() timer prevent BAM DMA from
ever entering runtime autosuspend?

Once bam_setup() starts bam->poll_work, it iterates over every BAM
channel every 2 ms and calls bam_dma_poll() without checking for pending
transactions or suspend state.  Each call acquires BAM runtime PM, calls
pm_runtime_mark_last_busy(), and puts with autosuspend; because
BAM_DMA_AUTOSUSPEND_DELAY is 100 ms, the autosuspend timer is reset every
2 ms and never expires, keeping bamclk enabled and waking a CPU 250-500
times per second even when IPA is completely idle.

[Severity: Low]
Does bam_channel_init_one() pass an uninitialized struct dma_slave_config
to dmaengine_slave_config()?

Now that ipa_probe() calls bam_init(), bam_channel_init_one() declares
bam_config on the stack without zero-initializing it and sets only
direction and one of dst_maxburst or src_maxburst before calling
dmaengine_slave_config().  bam_slave_config() copies the entire struct
into bchan->slave with memcpy(), copying uninitialized stack bytes and
triggering KMSAN diagnostics.  Initializing bam_config =3D {} avoids this.

[Severity: Medium]
Can ipa_mem_init() leak ipa->system_window_page and its IOMMU mapping on
error paths during IPA v2.x probe?

After allocating 1 MiB of GFP_DMA32 pages and mapping them at
IPA_V2_SYSTEM_WINDOW, neither the early returns (if ipa-shared lookup or
memremap() fails) nor the err_unmap label unmap IPA_V2_SYSTEM_WINDOW or
free ipa->system_window_page, and ipa_probe() jumps to err_reg_exit
without calling ipa_mem_exit().  The leaked fixed IOVA mapping will also
cause subsequent probe retries to fail iommu_map().

[Severity: Medium]
Does ipa_table_exit() pass the wrong size to dma_free_coherent() on IPA
v2.x?

ipa_table_init() allocates space for (1 + max(filter_count, route_count))
entries, whereas ipa_table_exit() computes:

drivers/net/ipa/ipa_table.c:ipa_table_exit() {
    ...
	u32 count =3D max_t(u32, 1 + ipa->filter_count, ipa->route_count);
    ...
	size =3D IPA_ZERO_RULE_SIZE(ipa->version) +
	       (1 + count) * IPA_TABLE_ENTRY_SIZE(ipa->version);
    ...
}

Because IPA v2.5 and v2.6L have filter_count (21) > route_count (15),
ipa_table_init() allocates 92 bytes while ipa_table_exit() frees 96
bytes, triggering a CONFIG_DMA_API_DEBUG size-mismatch warning on driver
removal or probe unwind.

[ ... ]

> @@ -914,8 +935,11 @@ static int ipa_probe(struct platform_device *pdev)
>  		goto done;
> =20
>  	if (loader =3D=3D IPA_LOADER_SELF) {
> -		/* The AP is loading GSI firmware; do so now */
> -		ret =3D ipa_firmware_load(dev);
> +		/* The AP is loading GSI firmware; do so now.  IPA v2.x
> +		 * (BAM) has no GSI firmware to load.
> +		 */
> +		if (ipa->version > IPA_VERSION_2_6L)
> +			ret =3D ipa_firmware_load(dev);
>  		if (ret)
>  			goto err_deconfig;
>  	} /* Otherwise loader =3D=3D IPA_LOADER_SKIP */

[Severity: Medium]
Should ipa_probe() bypass ipa_firmware_loader() altogether when
!IPA_HAS_GSI(data->version) instead of only guarding ipa_firmware_load()?

Because ipa_firmware_loader() still runs unconditionally on IPA v2.x, two
broken paths remain depending on the Device Tree: if modem-init or
qcom,gsi-loader =3D "modem" is set, ipa_probe() jumps to done and returns 0
without calling ipa_setup(), while ipa_smp2p_init() skipped registering
the ipa-setup-ready IRQ, leaving IPA permanently uninitialized.  If
qcom,gsi-loader is omitted or "self" and qcom_pas_is_available() is
false, ipa_firmware_loader() returns IPA_LOADER_DEFER even though IPA
v2.x has no GSI firmware to load.  Treating non-GSI versions as
IPA_LOADER_SKIP avoids both.

[Severity: Medium]
Can unsynchronized access to ipa->uc_loaded and ipa->uc_powered between
ipa_uc_check_ready(), ipa_uc_response_hdlr(), and ipa_uc_power() leak the
proxy PM runtime reference?

ipa_setup() (called right after the loader check) runs
ipa_uc_check_ready() after ipa_config() has already enabled the uC IRQs
and registered the modem SSR notifier:

CPU0 (probe / SSR)              CPU1 (uC IRQ thread)
ipa_uc_power()
  pm_runtime_get_sync()
  ipa->uc_powered =3D true
ipa_uc_check_ready()
  !ipa->uc_loaded -> true
  ipa->uc_loaded =3D true
                                ipa_uc_response_hdlr()
                                  if (ipa->uc_loaded)
                                    break;  <-- PM ref never put

Because ipa_uc_check_ready() does not check ipa->uc_powered or call
pm_runtime_put_autosuspend(), the proxy PM runtime reference stays leaked
until driver removal.  Concurrent execution of ipa_uc_check_ready() and
ipa_uc_response_hdlr() can also both observe !ipa->uc_loaded and invoke
ipa_power_retention() and ipa_qmi_signal_uc_loaded() twice.

> diff --git a/drivers/net/ipa/ipa_smp2p.c b/drivers/net/ipa/ipa_smp2p.c
> index 331c00ad02c05..ebec1ef6cf73c 100644
> --- a/drivers/net/ipa/ipa_smp2p.c
> +++ b/drivers/net/ipa/ipa_smp2p.c
> @@ -228,6 +228,10 @@ ipa_smp2p_init(struct ipa *ipa, struct platform_devi=
ce *pdev, bool modem_init)
>  	u32 valid_bit;
>  	int ret;
> =20
> +	/* IPA v2.x uses plain IPA interrupts instead of SMP2P */
> +	if (ipa->version <=3D IPA_VERSION_2_6L)
> +		return 0;
> +
>  	valid_state =3D qcom_smem_state_get(dev, "ipa-clock-enabled-valid",
>  					  &valid_bit);
>  	if (IS_ERR(valid_state))

[Severity: Medium]
Does returning early here leave IPA v2.x without any panic notifier for
the microcontroller?

ipa_smp2p_panic_notifier() is the sole caller of ipa_uc_panic_notifier(),
so skipping ipa_smp2p_panic_notifier_register() prevents IPA v2.x from
sending IPA_UC_COMMAND_ERR_FATAL on AP panic and leaves the v2.x
send_uc_command() support added in commit "net: ipa: add support for IPA
v2 microcontroller" unreachable.  Decoupling the microcontroller panic
notifier from SMP2P (checking pm_runtime_get_if_active() before touching
IPA registers) would allow v2.x to notify the microcontroller on panic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-qcom-ipa2-=
support-v1-0-b8c03d7f69d2@mainlining.org?part=3D13
