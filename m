Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021644;
	b=RQORLO8B8wl47RPu/D/iIZ7BUTrjCPT0FgJsqyc4G8Y8tvHFdQsc9tHvwTRsSXeJREUx
	 5zFTHExPtDLCBtJ2OlDkxeqG+VCm70JzdK3ySXRv2igsEWDmoYRitVSivRJogC4yWONyE
	 hZxdyY2f8cWaTvKNE2AcYs72OX2AESD8qUp1JI8Hxl/aH4WXiBWs8CgymOBxA5Z3ciCLw
	 pc0tE8EeSgbiqGAJsnkPyfPn6c+hZqkqbXA4eM0hNTxQjgX1vFhS7K6/R6ZH+HGWiYTxf
	 clRsK9oIaEqjrmpp7Ie0dyYx1RKWMdoVKbB0Qv0qqRM4e9SRd4KgXLdSEBMWOwEfM/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021644;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/5+PBMwwNxTYJQAi+yWgaMyTXSXFt5ppabvIAGFGSc4=;
	b=lYrK0IWVlac/cpcnGwu17aaVEGiqcZs0IEJffwZlzbAynynRck6jaVfrw912CQgdzpEV
	 Aph0PBY3+RS6qJW+bkqLlpFegw/cwd/8thw7LTw+brWJercBp0OOfM6VqsTr8AKa8q0yy
	 BmQ6JiPNv3kuLsuNqJyyHIDMeOWRWH1JCrtqprqZen5K4JZKEmM5v8bjk4DN0ihhXpw9F
	 CxIRo/L63+2dZskx/jy/qY2foTUsXog8CwwjBhzCLQ2mJ8oLKnxjcuk+G8ZV/2PTcD8bx
	 Mv+3SC25aWmHAEbPzgUUDm8kfkOa06g2zmqUpVdNDdhZ+AUF0tc/PPQnXW37dj+CuTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eja6mgcB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E733A606A31D;
	Fri, 11 Dec 2026 20:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eja6mgcB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5F7B1F01562;
	Fri, 11 Dec 2026 20:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021643;
	bh=/5+PBMwwNxTYJQAi+yWgaMyTXSXFt5ppabvIAGFGSc4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Eja6mgcBIsgrJhauSTe3YxU4wyunCAT4chnf8XwSpLkmwaNODT/TknOFBllC9NVIC
	 vcKHWTPfa4lFz7yY0VP5lNOvKVfo8k8xAeiK6KEph57g3CPMw+wEtEJgUMaDSgzGIh
	 TuwQDXKVTGxOLbV/ZcWT9S5w3BaCpZ4b6rEkxxNDzHtihxS1Xemi4DedcjsQDrI6X+
	 npyMwCt5zwBW8UTeczxGeW7CL2HPy7RztO5YcN3M53TFXVrflSkvrZt9eTd4qZaDGs
	 Pq/QNTMg36sOUjzcqRDXyIqddfsXAaaW5WEwvk4Fhmym0NmoB4lP9eW3QGccCJvd/C
	 ZBPbdIGjIkMEQ==
Message-ID: <sashiko-outbox-264566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 13/20] drivers: soc: ti: k3-ringacc: handle absence
 of tisci
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sai Sree Kartheek Adivi" <s-adivi@ti.com>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261212-dma-upstream-v13-v14-13-016c68ce1fba@ti.com>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
 <20261212-dma-upstream-v13-v14-13-016c68ce1fba@ti.com>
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
Date: Fri, 11 Dec 2026 20:40:39 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] soc: ti: k3-ringacc: 4-bit addr_hi mask truncates 48-bit DMA
  ring addresses
- [Medium] soc: ti: k3-ringacc: stale IRQ status not cleared on ring
  cfg/free
- [Medium] soc: ti: k3-ringacc: missing size-zero reset in
  k3_ringacc_ring_cfg_sci()
- [Low] soc: ti: k3-ringacc: unreachable CONFIG_TI_SCI_INTA_MSI_DOMAIN
  check in probe
- [Low] soc: ti: k3-ringacc: redundant MMIO write and duplicate size
  mask on ring free
--

commit 215ad58ea3c72a17d682a24eb86607ffa0b2107a
Author: Sai Sree Kartheek Adivi <s-adivi@ti.com>

drivers: soc: ti: k3-ringacc: handle absence of tisci

This commit adds direct register-access fallbacks for configuring,
resetting, freeing, and managing interrupts on K3 DMA rings when TI SCI
firmware is absent, and allows callers to pass a pre-mapped base_rt
address into k3_ringacc_dmarings_init().

> diff --git a/drivers/soc/ti/k3-ringacc.c b/drivers/soc/ti/k3-ringacc.c
> index 8c5f685e10f68..f3e90710b8c8c 100644
> --- a/drivers/soc/ti/k3-ringacc.c
> +++ b/drivers/soc/ti/k3-ringacc.c

[ ... ]

> @@ -46,6 +47,53 @@ struct k3_ring_rt_regs {
>  	u32	hwindx;
>  };
> =20
> +#define K3_RINGACC_RT_CFG_REGS_OFS	0x40
> +#define K3_DMARING_CFG_ADDR_HI_MASK	GENMASK(3, 0)
> +#define K3_DMARING_CFG_ASEL_SHIFT	16
> +#define K3_DMARING_CFG_SIZE_MASK	GENMASK(15, 0)

[Severity: Medium]
Does K3_DMARING_CFG_ADDR_HI_MASK silently truncate 48-bit DMA ring
addresses?

K3 DMA controllers configure DMA_BIT_MASK(48), K3_ADDRESS_ASEL_SHIFT is 48,
and struct ti_sci_msg_rm_ring_cfg_req in drivers/firmware/ti_sci.h
documents RING_BA_HI addr_hi as 16 bits, matching K3_DMARING_CFG_ASEL_SHIFT
at bit 16.  When dma_alloc_coherent() returns an address at or above
64 GiB (such as top-down 48-bit IOVA allocation), k3_ringacc_ring_cfg_sci()
drops bits 47:36 and programs an aliased ring base address, causing DMA
memory corruption or bus faults.

If hardware supports 16 upper address bits in ba_hi, should this mask be
GENMASK(15, 0), or otherwise should k3_ringacc_ring_cfg_sci() return an
error when bits above the mask are set?  Combining addr_hi and asel in
k3_ringacc_ring_cfg_sci() should also use bitwise OR with a masked asel
rather than addition.

[ ... ]

> @@ -576,10 +665,42 @@ static void k3_ringacc_ring_free_sci(struct k3_ring=
 *ring)
>  	ring_cfg.index =3D ring->ring_id;
>  	ring_cfg.valid_params =3D TI_SCI_MSG_VALUE_RM_ALL_NO_ORDER;
> =20
> -	ret =3D ringacc->tisci_ring_ops->set_cfg(ringacc->tisci, &ring_cfg);
> -	if (ret)
> -		dev_err(ringacc->dev, "TISCI ring free fail (%d) ring_idx %d\n",
> -			ret, ring->ring_id);
> +	if (!ringacc->tisci) {
> +		u32 reg;
> +
> +		writel(K3_RINGACC_RT_INT_ENABLE_SET_COMPLETE | K3_RINGACC_RT_INT_ENABL=
E_SET_TR,
> +		       &ring->intr->clr);
> +
> +		reg =3D readl(&ring->cfg->size);
> +		reg &=3D ~K3_DMARING_CFG_SIZE_MASK;
> +		writel(reg, &ring->cfg->size);
> +
> +		ret =3D readl_poll_timeout(&ring->cfg->size, reg,
> +					  !(reg & K3_DMARING_CFG_SIZE_MASK),
> +					  1, 100);
> +		if (ret) {
> +			dev_err(ringacc->dev, "ring %d size clear timeout\n",
> +				ring->ring_id);
> +			writel(0, &ring->cfg->ba_lo);
> +			writel(0, &ring->cfg->ba_hi);
> +			return;
> +		}
> +
> +		reg =3D readl(&ring->cfg->size);
> +		reg |=3D ring_cfg.count & K3_DMARING_CFG_SIZE_MASK;
> +
> +		writel(reg, &ring->cfg->size);
> +
> +		writel(ring_cfg.addr_lo, &ring->cfg->ba_lo);
> +		writel((ring_cfg.addr_hi & K3_DMARING_CFG_ADDR_HI_MASK) +
> +				(ring_cfg.asel << K3_DMARING_CFG_ASEL_SHIFT),
> +				&ring->cfg->ba_hi);

[Severity: Low]
Are the size read-modify-write and ring_cfg field calculations after
readl_poll_timeout() redundant?

ring_cfg.count, addr_lo, addr_hi, and asel are always 0 here, and the
poll already confirmed the size bits in ring->cfg->size are clear.  The
extra MMIO read-modify-write of ring->cfg->size can be dropped, and ba_lo
and ba_hi can be written with 0 directly as in the timeout path.  Also,
K3_DMARING_CFG_SIZE_MASK duplicates K3_DMARING_CFG_RING_SIZE_ELCNT_MASK
defined earlier in this file.

[ ... ]

> @@ -689,6 +831,24 @@ static int k3_ringacc_ring_cfg_sci(struct k3_ring *r=
ing)
>  	ring_cfg.size =3D ring->elm_size;
>  	ring_cfg.asel =3D ring->asel;
> =20
> +	if (!ringacc->tisci) {
> +		u32 reg;
> +
> +		writel(ring_cfg.addr_lo, &ring->cfg->ba_lo);
> +		writel((ring_cfg.addr_hi & K3_DMARING_CFG_ADDR_HI_MASK) +
> +				(ring_cfg.asel << K3_DMARING_CFG_ASEL_SHIFT),
> +				&ring->cfg->ba_hi);
> +
> +		reg =3D readl(&ring->cfg->size);
> +		reg &=3D ~K3_DMARING_CFG_SIZE_MASK;
> +		reg |=3D ring_cfg.count & K3_DMARING_CFG_SIZE_MASK;
> +
> +		writel(reg, &ring->cfg->size);

[Severity: Medium]
Should k3_ringacc_ring_cfg_sci() clear ring->cfg->size to 0 and poll for
completion before writing ba_lo, ba_hi, and the new ring count?

When a ring already has a non-zero size in hardware (such as after
bootloader DMA use or kexec), writing the base address and new size
directly without resetting size to 0 leaves hardware occupancy and indices
stale relative to the freshly allocated ring buffer.  On
am65_cpsw_nuss_register_ndevs(), k3_udma_glue_reset_tx_chn() then pops
zeroed entries from the new ring and passes desc_dma 0 to
am65_cpsw_nuss_tx_cleanup(), causing a NULL pointer dereference in
cppi5_hdesc_get_swdata().

> +		writel(K3_RINGACC_RT_INT_ENABLE_SET_COMPLETE | K3_RINGACC_RT_INT_ENABL=
E_SET_TR,
> +		       &ring->intr->enable_set);
> +		return 0;
> +	}

[Severity: Medium]
Can stale latched interrupt bits in ring->intr->status survive ring
teardown and fire immediately when ring->intr->enable_set is written here?

k3_ringacc_ring_free_sci() masks interrupts via ring->intr->clr without
clearing the write-1-to-clear ring->intr->status register, and
udma_free_chan_resources() calls free_irq() before k3_ringacc_ring_free().
Any late TR event that latches after free_irq() (or from the bootloader)
stays pending until k3_ringacc_ring_cfg_sci() unmasks interrupts before
request_irq().

On channels sharing a level-triggered high GIC SPI, asserting the line
before the channel's handler is registered makes sibling handlers return
IRQ_NONE and can trigger an unhandled IRQ storm that disables the shared
IRQ.  Clearing the mask in ring->intr->status during both
k3_ringacc_ring_free_sci() and k3_ringacc_ring_cfg_sci() before unmasking
would avoid this.

[ ... ]

> @@ -1347,6 +1507,11 @@ static int k3_ringacc_probe_dt(struct k3_ringacc *=
ringacc)
>  		return PTR_ERR(ringacc->rm_gp_range);
>  	}
> =20
> +	if (!IS_ENABLED(CONFIG_TI_SCI_INTA_MSI_DOMAIN)) {
> +		dev_err(dev, "TI_SCI_INTA_MSI_DOMAIN is required for a DT-probed ringa=
cc with ti,sci\n");
> +		return -ENODEV;
> +	}
> +
>  	return ti_sci_inta_msi_domain_alloc_irqs(ringacc->dev,
>  						 ringacc->rm_gp_range);
>  }

[Severity: Low]
Is this CONFIG_TI_SCI_INTA_MSI_DOMAIN check unreachable?

k3_ringacc_init() calls of_msi_get_domain() for DOMAIN_BUS_TI_SCI_INTA_MSI
and returns -EPROBE_DEFER when dev->msi.domain is NULL, before calling
k3_ringacc_probe_dt().  When CONFIG_TI_SCI_INTA_MSI_DOMAIN is disabled,
probe therefore defers indefinitely instead of reaching this -ENODEV
check (and CONFIG_TI_K3_RINGACC currently still depends on
TI_SCI_INTA_IRQCHIP).

If that Kconfig dependency is relaxed for MSI-less builds, direct access
to dev->msi.domain in k3_ringacc_init() and the unconditional
msi_get_virq() call in k3_ringacc_get_ring_irq_num() would also fail to
build when CONFIG_GENERIC_MSI_IRQ is disabled.  Moving this check to the
start of k3_ringacc_init() and guarding the MSI calls would avoid both
issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-dma-upstre=
am-v13-v14-0-016c68ce1fba@ti.com?part=3D13
