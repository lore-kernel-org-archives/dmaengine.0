Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763204;
	b=xvApQ4+Dz+caz/jwt9ElgElrIwejQueH6aB4xRj6cKkDRZ2zzYZVmLa83XxJPazOLZQh
	 XoVlCV2TcoTwh5WmU9+q/nOku911mKi39teguO+JurK41NkI1y0eIBo+47prpK25bGrZe
	 PxEv0ffEMxoEnjNX6E1mKKY2gcI7fxGp5fkoLp+Iv5lnZvwo8/FY+3LWPShhupNhXq7Xv
	 QBNCcd9njMQnvsFOlquKauQcEOpD5eNUxEe4NxFYpBJGGhpj4yaB5qhH3pE/XNeFmL/bE
	 6TztzYuSPcoCP1IW2jTJS2amr8bm7PjGCo1t8f7vv0tQGzwSl0EJm5cDQrxKT3Ls5+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763204;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FjHmCVjXjFHmsozlbpf+WGcF0e2TqJmiyEYgvV23Xtc=;
	b=pe7HpUdKmB7hiCm802PzvB0xME4IN4rvLFgswi9vzWZb5TTOqYsy1sHL3iK/x3ovrmur
	 9RVLqp4WcboScrfiryVVgvo+/ILUYX+kMH30HgHEkECrgbm88ahPqLShUUEuj909lZgWg
	 FsPUdZLBJPCaG2eRxd/tvz2eOqoVtcBuZIb4HEqYkBT6bHBYygaGUG/6zkutUDJU4+rmo
	 zCS5Xw7hZv/dEhuzTp9QV1nZoNEKoY+37ZrT53VGeKLpIrQebHBTHSu5+z5qOhwDJvLyn
	 V+Gc0+du6ovHMMvyoKpLE2mkhbvwH9vi3nJpu/95VDDyoPMuvYAvmJc9+TzD6eRQEGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eC9UkTep;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B127A606A325
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 10:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eC9UkTep
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E0791F000D9;
	Sun, 20 Dec 2026 10:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797763204;
	bh=FjHmCVjXjFHmsozlbpf+WGcF0e2TqJmiyEYgvV23Xtc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eC9UkTepJAILjfj+KxKqXfjlv7njd6fyYIIlYL7fz5TE/CCRdaelp2pF0Or7ixvwK
	 CGdjvYKToc86/QY0i6Gz18QgJPOpX3fvJVZf8pA97rm6saRWHJwEgFjCqpDIF4EWN/
	 fkDXGDOQePPOQ5iZY9Dv9llnCJhYhjSL29QF6xRbjniMwciPMCMwCbvzhuHByvSwQP
	 m7Yx8wkrYXSpUO4Y7P7oSn+qscw3MoxFxb62+lOyJao+3hw7yIIa2lXGoWEiJopg3w
	 D4+5d0Uh196FQzu0Dl5jZl57yvmjPmWRgtLJnebDKWr7GiVim6LtSHuze8f61WEi+c
	 Gq6+6C8evkVYw==
Message-ID: <sashiko-outbox-280269@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dmaengine: qcom: gpi: Avoid devm_request_irq() in
 IRQ/tasklet context
Reply-To: sashiko-reviews@lists.linux.dev
To: "Runyu Xiao" <runyu.xiao@seu.edu.cn>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261220102716.4083259-1-runyu.xiao@seu.edu.cn>
References: <20261220102716.4083259-1-runyu.xiao@seu.edu.cn>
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
Date: Sun, 20 Dec 2026 10:40:03 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] dmaengine: qcom: gpi: CNTXT_INTSET=3D0 sets MSI mode instead of
  masking IRQs
- [Medium] dmaengine: qcom: gpi: early IRQ in gpi_config_interrupts()
  desyncs IRQ mask
- [Low] dmaengine: qcom: gpi: missing MMIO readback flush in
  gpi_config_interrupts()
- [Low] dmaengine: qcom: gpi: gpi_config_interrupts() mixes sleeping and
  atomic paths
--

commit fd7c98a3ca301be295396c0ede90330f7de0b381
Author: Runyu Xiao <runyu.xiao@seu.edu.cn>

dmaengine: qcom: gpi: Avoid devm_request_irq() in IRQ/tasklet context

This commit reorders gpi_config_interrupts() so the MASK_IEOB_SETTINGS
branch returns early without calling devm_request_irq().  In the default
initialization path, it writes 0 to GPII_n_CNTXT_INTSET before requesting
the IRQ, initializes gpii->cntxt_type_irq_msk and gpii->configured_irq
before programming the masks, and writes 1 to GPII_n_CNTXT_INTSET last.

> diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
> index 8232ec71e97d0..8354e03dd766d 100644
> --- a/drivers/dma/qcom/gpi.c
> +++ b/drivers/dma/qcom/gpi.c
> @@ -613,17 +613,6 @@ static int gpi_config_interrupts(struct gpii *gpii, =
enum gpii_irq_settings setti

[ ... ]

>  	if (settings =3D=3D MASK_IEOB_SETTINGS) {
>  		/*
>  		 * GPII only uses one EV ring per gpii so we can globally
> @@ -635,35 +624,49 @@ static int gpi_config_interrupts(struct gpii *gpii,=
 enum gpii_irq_settings setti
>  			gpii->cntxt_type_irq_msk &=3D ~(GPII_n_CNTXT_TYPE_IRQ_MSK_IEOB);
>  		gpi_update_reg(gpii, GPII_n_CNTXT_TYPE_IRQ_MSK_OFFS(gpii->gpii_id),
>  			       GPII_n_CNTXT_TYPE_IRQ_MSK_BMSK, gpii->cntxt_type_irq_msk);

[ ... ]

> +		return 0;
> +	}

[Severity: Low]
Now that the MASK_IEOB_SETTINGS branch returns early, it shares no code with
the default initialization path.  The atomic callers gpi_process_ieob() and
gpi_ev_tasklet() ignore the return value, while gpi_ch_init() passes a dummy
mask argument of 0 just to reach the sleeping devm_request_irq() path.
Splitting MASK_IEOB_SETTINGS into a dedicated void helper would remove the
unused arguments and the atomic-to-sleeping call-graph edge.

> +
> +	gpi_update_reg(gpii, GPII_n_CNTXT_INTSET_OFFS(gpii->gpii_id),
> +		       GPII_n_CNTXT_INTSET_BMSK, 0);
> +	gpii->cntxt_type_irq_msk =3D enable;
> +
> +	if (!gpii->configured_irq) {
> +		ret =3D devm_request_irq(gpii->gpi_dev->dev, gpii->irq,
> +				       gpi_handle_irq, IRQF_TRIGGER_HIGH,
> +				       "gpi-dma", gpii);
> +		if (ret < 0) {
> +			dev_err(gpii->gpi_dev->dev, "error request irq:%d ret:%d\n",
> +				gpii->irq, ret);
> +			return ret;
> +		}
> +		gpii->configured_irq =3D true;
>  	}

[Severity: Low]
Does gpi_update_reg() guarantee the hardware write reaches the GPII
peripheral before devm_request_irq() unmasks the GIC line?

gpi_update_reg() uses writel_relaxed(), which is a posted write on ARM64
Device-nGnRE mappings.  Even once the interrupt masks are cleared before
devm_request_irq(), an MMIO readback from the GPII register is needed to
flush the write before unmasking the IRQ at the GIC.

In addition, when gpii->configured_irq is already true and devm_request_irq=
()
is skipped, no wmb() orders gpii->cntxt_type_irq_msk =3D enable before the
subsequent writel_relaxed() mask writes.

> =20
> -	gpii->configured_irq =3D true;
> +	gpi_update_reg(gpii, GPII_n_CNTXT_TYPE_IRQ_MSK_OFFS(gpii->gpii_id),
> +		       GPII_n_CNTXT_TYPE_IRQ_MSK_BMSK, enable);

[Severity: Medium]
Can an early IEOB interrupt right after devm_request_irq() desynchronize
gpii->cntxt_type_irq_msk from hardware and schedule gpi_ev_tasklet() before
the event ring is initialized?

gpi_ch_init() sets gpii->pm_state to PREPARE_HARDWARE (making
REG_ACCESS_VALID true) and drops pm_lock before calling
gpi_config_interrupts() and gpi_alloc_ev_chan().  Because devm_request_irq()
is called without IRQF_NO_AUTOEN or prior masking:

CPU0                              CPU1 (<hardirq>)
gpi_ch_init()
  pm_state =3D PREPARE_HARDWARE
  gpi_config_interrupts()
    cntxt_type_irq_msk =3D enable
    devm_request_irq()
                                  gpi_handle_irq()
                                    gpi_process_ieob()
                                      gpi_config_interrupts(..., 0)
                                        cntxt_type_irq_msk &=3D ~IEOB
                                        write TYPE_IRQ_MSK (IEOB=3D0)
                                      tasklet_hi_schedule(&ev_task)
    write TYPE_IRQ_MSK =3D enable   <-- re-enables IEOB in hardware

Writing the constant enable clobbers the IEOB mask cleared by
gpi_process_ieob(), leaving gpii->cntxt_type_irq_msk with IEOB cleared while
hardware has IEOB enabled, and lets gpi_ev_tasklet() run before
gpi_alloc_ev_chan() configures the event ring.

> +	gpi_update_reg(gpii, GPII_n_CNTXT_SRC_IEOB_IRQ_MSK_OFFS(gpii->gpii_id),
> +		       GPII_n_CNTXT_SRC_IEOB_IRQ_MSK_BMSK,
> +		       GPII_n_CNTXT_SRC_IEOB_IRQ_MSK_BMSK);
> +	gpi_update_reg(gpii, GPII_n_CNTXT_SRC_CH_IRQ_MSK_OFFS(gpii->gpii_id),
> +		       GPII_n_CNTXT_SRC_CH_IRQ_MSK_BMSK,
> +		       GPII_n_CNTXT_SRC_CH_IRQ_MSK_BMSK);
> +	gpi_update_reg(gpii, GPII_n_CNTXT_SRC_EV_CH_IRQ_MSK_OFFS(gpii->gpii_id),
> +		       GPII_n_CNTXT_SRC_EV_CH_IRQ_MSK_BMSK,
> +		       GPII_n_CNTXT_SRC_EV_CH_IRQ_MSK_BMSK);
> +	gpi_update_reg(gpii, GPII_n_CNTXT_GLOB_IRQ_EN_OFFS(gpii->gpii_id),
> +		       GPII_n_CNTXT_GPII_IRQ_EN_BMSK,
> +		       GPII_n_CNTXT_GPII_IRQ_EN_BMSK);
> +	gpi_update_reg(gpii, GPII_n_CNTXT_GPII_IRQ_EN_OFFS(gpii->gpii_id),
> +		       GPII_n_CNTXT_GPII_IRQ_EN_BMSK, GPII_n_CNTXT_GPII_IRQ_EN_BMSK);
> +	gpi_update_reg(gpii, GPII_n_CNTXT_MSI_BASE_LSB_OFFS(gpii->gpii_id), U32=
_MAX, 0);
> +	gpi_update_reg(gpii, GPII_n_CNTXT_MSI_BASE_MSB_OFFS(gpii->gpii_id), U32=
_MAX, 0);
> +	gpi_update_reg(gpii, GPII_n_CNTXT_SCRATCH_0_OFFS(gpii->gpii_id), U32_MA=
X, 0);
> +	gpi_update_reg(gpii, GPII_n_CNTXT_SCRATCH_1_OFFS(gpii->gpii_id), U32_MA=
X, 0);
> +	gpi_update_reg(gpii, GPII_n_ERROR_LOG_OFFS(gpii->gpii_id), U32_MAX, 0);
> +	gpi_update_reg(gpii, GPII_n_CNTXT_INTSET_OFFS(gpii->gpii_id),
> +		       GPII_n_CNTXT_INTSET_BMSK, 1);

[Severity: High]
Does writing 0 to GPII_n_CNTXT_INTSET_OFFS actually disable interrupts, or
does it switch the controller to MSI mode?

GPII_n_CNTXT_INTSET_OFFS is the interrupt type register, where bit 0 selects
wired IRQ (1) versus MSI (0), as in the sibling GSI driver for the same
hardware block:

drivers/net/ipa/gsi.c:gsi_irq_setup() {
    ...
	/* Writing 1 indicates IRQ interrupts; 0 would be MSI */
	reg =3D gsi_reg(gsi, CNTXT_INTSET);
	iowrite32(reg_bit(reg, INTYPE), gsi->virt + reg_offset(reg));

	/* Disable all interrupt types */
	gsi_irq_type_update(gsi, 0);
    ...
}

Writing 0 leaves GPII_n_CNTXT_TYPE_IRQ_MSK_OFFS and the source masks unmask=
ed
across devm_request_irq(), then unmasks all interrupt registers while in MSI
mode before MSI_BASE_LSB/MSB are zeroed and wired IRQ mode is restored.  An
interrupt firing in that window can trigger stray MSI DMA writes to stale or
address-0 targets or be lost.

Zeroing MSI_BASE, setting INTSET to 1, and clearing TYPE_IRQ_MSK and the
source masks before devm_request_irq() (or passing IRQF_NO_AUTOEN) would ke=
ep
interrupts quiesced across registration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220102716.4083=
259-1-runyu.xiao@seu.edu.cn?part=3D1
