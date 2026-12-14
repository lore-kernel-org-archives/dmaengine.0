Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246810;
	b=IqDXDPYCNehe0uXWNWpN9SzpGmS6Jz/Qzx2a2ZKOAxrYnmyTedgkq7qgTPrJDVnx6x4y
	 3yuEM8YpT75NRI+sYA4X7qXz2mV2bwGtAfbND5bqSxqIoKEvUy58bSMpiekOB7tkVNhES
	 QM9S7Qg/DCrF6D88kOqjyMP6iCi4toB62EQZ60Niw0Pe0MFjA/Jx5xHg8cj54ycbXdBDy
	 f6YtBDIlXUwc1YX2LmvHTGtjNdOS15nr8W0WMPUbYY0VkKTFbl19l40FJo2AFNd6L/UrC
	 Zvi8cFbOPiTuMRNODMKOmqYn8oSCfeekU5WwgCfUc0EPFeFdD0lRkwCEyJF9hE2P3KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246810;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LOyT3XOMbSOamYg03kRnVXCYhB7tJlVmb3sR8LtKflc=;
	b=1tCPKcoYqb3i8/9ezMhxNp/hRXFL7Biyi/jm5nxSgcgmb6NhKPRcxbCG1DEfRJ+3/FnI
	 cXSNioPihZs+b1zQjJ7mYSBTRGjVupje+eN+aSSyDqNo/crKhOwDmXPFSsF4nwqTn8aLV
	 QCP7VRyREGlbbKdzQu7XiXjFGLlYxA1wT6wfKMSdkrattO7Gdq1HxZmLrlS2XFWRzOFyb
	 /icwoD3Ud2/zUgi2tiFELVcZVha+rnSiH6mBjXMZQJZGHvNTCUQice2jCbrBIP1fqqBv6
	 E7kbvwVgNyQKTk8R/BlXz/FjSxYqbv4ZsLSYjXqKDXCrTmYlJH2vPbgmIJNm8NeGteA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYMB5acd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AD7606A688;
	Mon, 14 Dec 2026 11:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYMB5acd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A54231F01563;
	Mon, 14 Dec 2026 11:13:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246810;
	bh=LOyT3XOMbSOamYg03kRnVXCYhB7tJlVmb3sR8LtKflc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RYMB5acd7vPN6XUbf8oaL2yO6xdGOgdn7bmPpK0WAd6J2FUGOw4krAAtHjfhbQoSD
	 qQEXj63v+9Y09itJT06CJq0n9VZshp4QCVIPjH9taVGT88noT9MrgVzo6ypxGSpjn9
	 H4gAnlX2QOJMgqXSJ6hrKxolFuIoCt8j1nANJ+g7acrNZ7GwWPg8rZT7rFx1KQoVZc
	 Ynggd9Ylf7wBb1esNKZKRrG/i51ZsbkAPNqDe7KiJjBM3qnq+0+Yx8gEVfawFJjbkr
	 iqwm1AUvNo+NndfME0wsWQCb7NBzgdSDOO/jxRUVDbPDX+aYORRdXP/qrcpIg6X9aD
	 Ffz5rpi5em+aA==
Message-ID: <sashiko-outbox-268406@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 12/15] dmaengine: arm-dma350: Add slave
 scatter-gather transfers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jelly Jia" <jelly.jia@cixtech.com>
Cc: devicetree@vger.kernel.org, dmaengine@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261214105632.1938335-13-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
 <20261214105632.1938335-13-jelly.jia@cixtech.com>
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
Date: Mon, 14 Dec 2026 11:13:29 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] dmaengine: arm-dma350: d350_fill_slave_cmd() ignores
  slave_config.device_fc
- [Medium] dmaengine: arm-dma350: d350_get_sg_residue() double-counts
  cmds[cmd+1]
- [Medium] dmaengine: arm-dma350: d350_get_sg_residue() returns stale
  residue
- [Medium] dmaengine: arm-dma350: O(N) uncached coherent reads in
  d350_get_sg_residue()
- [Low] dmaengine: arm-dma350: torn CH_LINKADDR read in
  d350_get_sg_residue()
- [Low] dmaengine: arm-dma350: shared cmd_pool lock contention across
  channels
- [Low] dmaengine: arm-dma350: unused coherent cmds[0] block in
  d350_prep_slave_sg()
--

commit e38a4679fcf577b41d83640a0d290ffa378bc28d
Author: Jelly Jia <Jelly.Jia@cixtech.com>

dmaengine: arm-dma350: Add slave scatter-gather transfers

This commit adds peripheral scatter-gather transfer support to the Arm
DMA-350 driver, using linked commands allocated from the coherent pool
for multi-entry transfers and computing residue from CH_LINKADDR and
CH_XSIZE.

Link: https://lore.kernel.org/axMZG43wX_tu2Qu7@SMW015318/

> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index 67a101bed2362..dea89099aa3f6 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c

[ ... ]

> @@ -310,6 +327,26 @@ static void d350_desc_free(struct virt_dma_desc *vd)
>  	kfree(desc);
>  }
> =20
> +static int d350_alloc_cmds(struct dma_chan *dchan, struct d350_desc *des=
c,
> +			   size_t ncmds)
> +{
> +	struct d350 *dmac =3D d350_chan_to_dmac(to_d350_chan(dchan));
> +	size_t i;
> +
> +	desc->ncmds =3D ncmds;
> +	for (i =3D 0; i < ncmds; i++) {
> +		desc->cmds[i].cmd =3D dma_pool_alloc(dmac->cmd_pool, GFP_NOWAIT,
> +						   &desc->cmds[i].dma);

[Severity: Low]
Will sharing a single dmac->cmd_pool across all channels cause lock
contention under concurrent multi-channel SG workloads?

Every dma_pool_alloc() here and dma_pool_free() in d350_free_cmds() takes
the controller-wide pool->lock with IRQs disabled, serializing up to 64
channels 2 * sg_len times per transfer.  Per-channel dma_pools or a
contiguous command array per descriptor would avoid cross-channel
contention.

[ ... ]

> +	trigcfg =3D FIELD_PREP(CH_TRIGINCFG_BLKSIZE, maxburst - 1) |
> +		  FIELD_PREP(CH_TRIGINCFG_MODE, CH_TRIGINCFG_MODE_PERIPH_FC) |
> +		  FIELD_PREP(CH_TRIGINCFG_TYPE, CH_TRIGINCFG_TYPE_HW) |
> +		  FIELD_PREP(CH_TRIGINCFG_SEL, dch->req);

[Severity: High]
Should trigcfg select CH_TRIGINCFG_MODE_PERIPH_FC vs
CH_TRIGINCFG_MODE_DMA_FC based on desc->config->slave.device_fc?

This hardcodes CH_TRIGINCFG_MODE_PERIPH_FC even though enum
ch_trigincfg_mode defines CH_TRIGINCFG_MODE_DMA_FC and most slave DMA
clients leave device_fc false for DMA flow control.  Peripherals that rely
on DMA-controlled CH_XSIZE termination rather than peripheral LAST
handshaking can stall or terminate early as a result.

[ ... ]

> +	if (sg_len > 1 && d350_alloc_cmds(dchan, desc, sg_len))
> +		goto err_free_desc;

[Severity: Low]
Why allocate sg_len coherent pool entries when cmds[0].dma is never
referenced by hardware?

Command 0 is always loaded by the CPU via MMIO in d350_load_slave_cmd()
while holding dch->vc.lock in hardirq context, and link_addr only points
to cmds[1..sg_len - 1].dma.  Using the embedded cacheable desc->slave for
the first segment would save one pool block, two pool->lock acquisitions,
and 10 uncached reads on non-coherent platforms per multi-entry transfer.

[ ... ]

> +	/* The channel may step the link pointer between the two reads */
> +	hi_new =3D readl_relaxed(dch->base + CH_LINKADDRHI);
> +	do {
> +		linkaddrhi =3D hi_new;
> +		linkaddr =3D readl_relaxed(dch->base + CH_LINKADDR);
> +		hi_new =3D readl_relaxed(dch->base + CH_LINKADDRHI);
> +	} while (linkaddrhi !=3D hi_new && --retries);
> +
> +	next_cmd =3D (linkaddr & ~CH_LINKADDR_EN) | ((u64)linkaddrhi << 32);
> +
> +	if (!next_cmd) {
> +		cmd =3D desc->ncmds - 1;

[Severity: Low]
Can this hi-lo-hi loop return a torn 64-bit link address when DMA
addresses are above 4GB?

In struct d350_slave_cmd, CH_LINKADDR (BIT(30)) precedes CH_LINKADDRHI
(BIT(31)), so hardware writes the low word before the high word during a
link fetch.  Reading hi, lo, hi can therefore observe (old_hi, new_lo,
old_hi) and exit with a torn pair, and it also falls through with a
mismatched pair if retries reaches 0.

Separately, stripping CH_LINKADDR_EN and testing !next_cmd instead of
!(linkaddr & CH_LINKADDR_EN) misclassifies a torn 4GB-boundary link
(old_hi =3D 0, new_lo =3D CH_LINKADDR_EN) as the final command, dropping all
remaining segments from the residue.

[ ... ]

> +	residue =3D d350_get_residue(dch);

[Severity: Medium]
Can d350_get_sg_residue() double-count cmds[cmd + 1] during a command-link
fetch?

In struct d350_slave_cmd, xsize and xsizehi precede link_addr by six
32-bit words, so hardware reloads CH_XSIZE/CH_XSIZEHI for cmds[k + 1]
before overwriting CH_LINKADDR/CH_LINKADDRHI:

DMA-350 hw                        CPU (d350_get_sg_residue)
fetch cmds[k + 1]
  write CH_XSIZE/CH_XSIZEHI
                                  read CH_LINKADDR -> cmds[k + 1].dma
                                  cmd =3D k
                                  d350_get_residue() -> cmds[k + 1] size
                                  re-read CH_LINKADDR (unchanged)
                                  sum cmds[k + 1 .. ncmds - 1]
                                    <-- cmds[k + 1] counted twice
  write CH_LINKADDR/CH_LINKADDRHI

Because CH_LINKADDR has not changed yet, the post-read check passes and
the reported residue jumps backwards (potentially exceeding desc->bytes or
wrapping u32).  The same happens in d350_irq() if an AXI read error halts
the link fetch between CH_XSIZE and CH_LINKADDR.

> +	/*
> +	 * If the channel stepped to the next command while CH_XSIZE was read,
> +	 * the size belongs to the command which just finished and the sum below
> +	 * would count the bytes left in it twice. Keep the residue from the la=
st
> +	 * completion in that case.
> +	 */
> +	hi_new =3D readl_relaxed(dch->base + CH_LINKADDRHI);
> +	lo_new =3D readl_relaxed(dch->base + CH_LINKADDR);
> +	if (hi_new !=3D linkaddrhi || lo_new !=3D linkaddr)
> +		return dch->residue;

[Severity: Medium]
Should this retry sampling instead of returning dch->residue when
CH_LINKADDR changes?

Intermediate SG commands use CH_CTRL_DONETYPE_NONE and raise no
interrupts, so dch->residue still holds the initial full desc->bytes set
in d350_start_next() rather than the residue from a previous completion.
Returning it when a status query overlaps a segment transition reports an
arbitrarily stale residue.

> +	for (i =3D cmd + 1; i < desc->ncmds; i++) {
> +		const struct d350_slave_cmd *cmd =3D desc->cmds[i].cmd;
> +		u32 count;
> +
> +		count =3D FIELD_GET(CH_XY_DES, le32_to_cpu(cmd->xsize));
> +		count |=3D FIELD_GET(CH_XY_DES, le32_to_cpu(cmd->xsizehi)) << 16;
> +		residue +=3D (u64)count << desc->tsz;
> +	}

[Severity: Medium]
Is it necessary to read xsize/xsizehi back from coherent pool memory under
dch->vc.lock with IRQs disabled?

d350_tx_status() holds dch->vc.lock with IRQs disabled, and on
non-coherent platforms dma_pool pages are mapped non-cacheable, so this
loop performs up to 2 * (ncmds - 1) uncached reads while blocking
d350_irq().  In addition, the earlier linear scan over desc->cmds[].dma
runs inside the CH_LINKADDR/CH_XSIZE snapshot window, widening the window
for a link step.  Precomputing suffix byte counts in cacheable
desc->cmds[] during d350_prep_slave_sg() and finishing the hardware reads
before scanning would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214105632.1938=
335-1-jelly.jia@cixtech.com?part=3D12
