Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246680;
	b=saL0S0rAjn38oE8jH+X4oduoCeTFv5Pg5kXl9Fe4Q8mMp3dQZhsNhxnvlbjG8FwICzO6
	 WtbM5lRXYRXYudhJeYxkdHPyBR8dt899fjhwoEvX42JrtAWSI9uqmsfrUEe4z1PDx1Wwu
	 Ng1zc+sm7T2EMLRTNHrlw9sPTq5wnq7QGCYNjjfzepWHikYqw6LurIF/oA8gY6AFwcCPy
	 cPU6yX0hO9j2V27LXjYY5TfGiyjOQbnR1thz1WUEfYmvj8PmeT+7rIcRkjn8/w5sUXKeC
	 S5xMu4RwfVApW9tNH17Z3ZpIHugqByQAOWoG4slhi3TFQneXERiOqVLIsnKKBoqsWnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246680;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9C2M8Zr0XSViFQy6bJwMAOxDGooJIEfihNMN0o7qmfw=;
	b=krLkog4ZyQmhPSJxfEmtl5GS0ogqL5oQgpPHvBGUh5LW9vWD6PTfVtstAEwoyQEdtLL9
	 d83xmAIcISw/DkzLHyraQyNrXPqKdvHkI/g33Zfhf6mj8a2NTvoQm55UpYBPDwtYlIVhy
	 uR6pJDfzOV5V9UTsEEfJEBcpiwn6ORY0tdev2u7QQiGFHfKB7WrHQhp3I9Wd/K0VnA84V
	 OVfpWR7wDk0mnB7J2Z2Lf0sCfHAbh+L+XIoHRDanNWxjFp0OfuAIXkdhCNajU1VSTjoFh
	 gMAv8Ac2nsGECTKYcWbkqsPNdb4mJ2MvAMN0ma9EJnbY2LBPz2nvEOOKZzzEPHQ1Y7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fu/PqCS5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC1BE606A6AE;
	Mon, 14 Dec 2026 11:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fu/PqCS5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 408D21F01564;
	Mon, 14 Dec 2026 11:11:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246680;
	bh=9C2M8Zr0XSViFQy6bJwMAOxDGooJIEfihNMN0o7qmfw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fu/PqCS5uomaj0s+xRr5G5mBthvpjsL886839v5R+7KkULSKbVsivew5yaEQDOgQ7
	 eYPDOb5KMZl0gpdUREsZ3L12TYuktNVB59UgyAxiFlglxl/fT3X5jmH0PbtD22XnVj
	 S/9W9rfEEYB3+GeurURcI+4P7vdmRReIiBSFQ1uxWOa1uLgldlgop4JiXqhT5nk5MU
	 lmzAcuVJrXdVTmodwIWAJQ1o7RLsORpSfxxGq9tGz+HUuILwVN230tkCUq/CAicm3n
	 L1l30W81XRexKT6lPJx4ZYIjtzh/wfPc2nFwL69OyIX3hYiYbRD3YNPlGJH23yulb4
	 J3eUCeK4rBFSQ==
Message-ID: <sashiko-outbox-268391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 06/15] dmaengine: virt-dma: Find submitted
 descriptors by cookie
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jelly Jia" <jelly.jia@cixtech.com>
Cc: devicetree@vger.kernel.org, dmaengine@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261214105632.1938335-7-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
 <20261214105632.1938335-7-jelly.jia@cixtech.com>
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
Date: Mon, 14 Dec 2026 11:11:19 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] dmaengine: fsl-edma: NULL deref in fsl_edma_desc_residue() on
  submitted desc
- [High] dmaengine: virt-dma: vchan_find_desc() breaks issued-only
  caller contract
- [High] dmaengine: st_fdma: NULL deref in st_fdma_desc_residue() for
  submitted desc
- [High] dmaengine: stm32-dma3: CCR corruption and bad residue on
  submitted desc
- [High] dmaengine: NULL deref of chan->desc in stm32_dma_desc_residue()
- [High] dmaengine: NULL deref of lchan->desc in
  loongson2_cmc_dma_desc_residue()
- [High] dmaengine: slab OOB read and stale MMIO in
  usb_dmac_get_current_residue()
- [Medium] dmaengine: ls1x-dma: invalid query and iterator deref in
  ls1x_dma_tx_status()
- [Medium] dmaengine: at_hdmac: hw reg read and u32 underflow in
  atc_get_residue()
- [Medium] dmaengine: stm32-mdma: wrong residue and in_flight_bytes for
  submitted desc
--

commit c592102ded17acc9ce55aa718bb43a0805e88460
Author: Jelly Jia <Jelly.Jia@cixtech.com>

dmaengine: virt-dma: Find submitted descriptors by cookie

This commit extends vchan_find_desc() to also search vc->desc_submitted
in addition to vc->desc_issued when looking up a descriptor by cookie.

Link: https://lore.kernel.org/axMSOE878y14TYUM@SMW015318/

> diff --git a/drivers/dma/virt-dma.c b/drivers/dma/virt-dma.c
> index 7961172a780dd..05a32a9079587 100644
> --- a/drivers/dma/virt-dma.c
> +++ b/drivers/dma/virt-dma.c
> @@ -72,6 +72,10 @@ struct virt_dma_desc *vchan_find_desc(struct virt_dma_=
chan *vc,
>  		if (vd->tx.cookie =3D=3D cookie)
>  			return vd;
> =20
> +	list_for_each_entry(vd, &vc->desc_submitted, node)
> +		if (vd->tx.cookie =3D=3D cookie)
> +			return vd;

[Severity: High]
Does broadening vchan_find_desc() to search vc->desc_submitted break the
issued-only contract that existing dmaengine callers rely on?

Since fe045874aaf4 ("dmaengine: virt-dma: vchan_find_desc()"), drivers
have assumed desc_issued is empty whenever no transfer is active, or that
any descriptor returned by vchan_find_desc() has already been issued.
Returning unissued descriptors triggers NULL pointer dereferences,
hardware register corruption, and wrong residue reports in several
drivers (detailed below), and the Fixes: tag would carry those
regressions into stable trees.

Should the affected drivers be updated first, or should this be a
separate opt-in helper for drivers that can query desc_submitted?

[Severity: High]
Can this trigger a NULL pointer dereference in fsl_edma_desc_residue()?

When dmaengine_tx_status() queries a submitted descriptor on an idle
channel (fsl_chan->edesc =3D=3D NULL), fsl_edma_tx_status() now gets a
non-NULL vdesc and calls fsl_edma_desc_residue(fsl_chan, vdesc, false).
That function ignores vdesc and dereferences fsl_chan->edesc->dirn and
fsl_chan->edesc->n_tcds directly, crashing the kernel.

If another transfer is active, fsl_edma_desc_residue() also computes the
length of fsl_chan->edesc instead of the queried submitted descriptor.

[Severity: High]
Will st_fdma_desc_residue() dereference a NULL fchan->fdesc for a
submitted descriptor?

Before this change, desc_issued was always empty when fchan->fdesc was
NULL.  Now st_fdma_tx_status() receives a non-NULL vd on an idle channel
and calls st_fdma_desc_residue(fchan, vd, false), which ignores vd and
dereferences fchan->fdesc->n_nodes, causing a NULL pointer dereference.

[Severity: High]
Can stm32_dma_desc_residue() dereference a NULL chan->desc here?

When dmaengine_tx_status() queries a submitted descriptor before
stm32_dma_issue_pending() while chan->desc is NULL, stm32_dma_tx_status()
enters else if (vdesc) and calls stm32_dma_desc_residue().  That function
unconditionally dereferences chan->desc->cyclic, causing a NULL pointer
dereference.

If another transfer is active, it also reads the active channel's
hardware remaining bytes and checks chan->desc->cyclic, corrupting the
reported residue for the queued descriptor.

[Severity: High]
Does loongson2_cmc_dma_desc_residue() hit a NULL pointer dereference on
lchan->desc for an unissued descriptor?

On an idle channel (lchan->desc =3D=3D NULL), loongson2_cmc_dma_tx_status()
now gets a non-NULL vdesc from desc_submitted and calls
loongson2_cmc_dma_desc_residue(), which unconditionally dereferences
lchan->desc->cyclic.

When another transfer is active, it reads the active channel's CCR and
CNDTR registers and folds that hardware state into the queued
descriptor's residue.

[Severity: High]
Can usb_dmac_get_current_residue() read out of bounds past desc->sg[] on
a recycled submitted descriptor?

When a transfer finishes in usb_dmac_isr_transfer_end(), desc->sg_index
is left at desc->sg_len (up to desc->sg_allocated_len).  Pooled
descriptors reused by usb_dmac_prep_slave_sg() keep that stale sg_index
until usb_dmac_chan_start_desc() zeroes it.  Because
usb_dmac_chan_get_residue() now matches desc_submitted while chan->desc
is NULL, it passes that stale sg_index to usb_dmac_get_current_residue(),
reading past the end of the flexible desc->sg[] array.

Even for a fresh descriptor with sg_index =3D=3D 0,
usb_dmac_get_current_residue() subtracts stale idle-channel USB_DMADAR
or USB_DMASAR register values from sg->size, corrupting the residue.

[Severity: High]
Can stm32_dma3_chan_set_residue() corrupt the active transfer's
STM32_DMA3_CCR register when querying a submitted descriptor?

stm32_dma3_tx_status() passes any descriptor returned by
vchan_find_desc() directly to stm32_dma3_chan_set_residue().  When
another transfer is running on the channel, that function suspends the
channel and writes the unissued descriptor's swdesc->ccr into
STM32_DMA3_CCR(chan->id) on both suspend and resume, overwriting the
active transfer's hardware configuration.

It also reads the active or idle channel's CLLR, CBR1, and CDAR
registers, producing a bogus or zero residue (or a dev_err() failure).

[Severity: Medium]
Does ls1x_dma_tx_status() issue an invalid hardware query and dereference
a list-head sentinel for a submitted descriptor?

When vchan_find_desc() matches an unissued descriptor,
ls1x_dma_tx_status() calls ls1x_dma_query() under chan->vc.lock with
interrupts disabled, writing LS1X_DMA_ASK_VALID and busy-polling up to
3 ms on an unstarted or unrelated channel.

Because hardware next_phys does not match any LLI in the unissued
descriptor, list_for_each_entry() exits on the list-head sentinel:
dev_dbg() then dereferences a bogus &lli->phys inside desc->vd when
enabled, and list_for_each_entry_from() runs zero iterations, returning
a residue of 0 instead of the descriptor's length.

[Severity: Medium]
Will atc_get_residue() read unrelated hardware registers and underflow
the residue for a submitted descriptor?

atc_get_residue() treats any descriptor returned by vchan_find_desc() as
actively running on hardware and reads DSCR and CTRLA.  For linked-list
transfers, hardware DSCR matches none of the unissued descriptor's LLIs,
so atc_get_llis_residue() subtracts len down to 0 and
atc_calc_bytes_left(0, ctrla) returns 0 or underflows u32 when CTRLA is
non-zero.

Single transfers similarly subtract an idle or unrelated active transfer's
CTRLA count from desc->total_len, yielding a corrupted or underflowed
residue.

[Severity: Medium]
Does stm32_mdma_desc_residue() report wrong residue and in_flight_bytes
for an unissued descriptor?

stm32_mdma_tx_status() passes any vchan_find_desc() match to
stm32_mdma_desc_residue(), which ignores its curr_hwdesc argument and
reads hardware CISR, CLAR, and CBNDTR.  On an idle channel where CLAR is
0, the final node's hwdesc->clar =3D=3D 0 matches immediately and returns a
residue of 0 instead of the descriptor's length.

When another transfer is active, the loop sums the full descriptor and
adds the active transfer's CBNDTR on top, while also populating
state->in_flight_bytes from that unrelated transfer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214105632.1938=
335-1-jelly.jia@cixtech.com?part=3D6
