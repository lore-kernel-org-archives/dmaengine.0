Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680949;
	b=rYm8/RC2qeYsKNeD5x13ynqWABNaBjvh/qrbI+Es7TltuM2wh4yBJtdF3AQ5BIdOKZ62
	 eTBFW9avoASvcU1pNUjpXtDLQcglZxIfEOWQ6esKUbUeOPyLMRM1pld0naI9miVzYUnh0
	 wvtkNQLS21/GHjOcr/GPXVSeSt8EojMbIrZCsKnnp7PDjArOxIEcjlQltWYyeajWHCtEr
	 MJJ41ieTuxkLG6yBcPW/R1ZU0ho447mL8oPPj7x9rQR8h8THSWdcsji2a/E0vxBdMvAxA
	 FVKwYu4LxiKF2LeGyreQMCCuzozOlb1Z+FyNxMld1yBV/d/H+MaK8qcir+ChAq/1m1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680949;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X/jNHL8a91VE3neW1oT1OelbWSFzEXcE788PAnZl0fA=;
	b=dM4tYlMuIqu5JALvatO+RqVv4+RXVTLmie9LTMCQtf7bxoYHz0Hc0R/0ePIT58Y5RdbV
	 B6OX8ZUZzQ4bIL+cJJTQZ7zhPrf2EiY1tdBLQwOT3CW9/2fsWNdhvJLQMkogWRluEP8UU
	 qZDbHXBrA29P/qnNl3Pqww/Vcw4mcSubt7tJAKDo5ehZWIdel/aQva9AHvr/IxMtdu5Cl
	 tqv5PJ/7vZ+fVOdT01XN3iVOeREjgfaEqqPDeZcR2DTb2k30Pzug2GN8Cq6ZnfUAe/3hP
	 GLzVnyzrWF9iCT3K1chXwW1AlQ0i2PdEgbJKE3OVnPQKBqPchcK8EF4z433hPkhmxng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6sQHB3g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D35BD606A334;
	Sat, 19 Dec 2026 11:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6sQHB3g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D0F51F008B4;
	Sat, 19 Dec 2026 11:49:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797680949;
	bh=X/jNHL8a91VE3neW1oT1OelbWSFzEXcE788PAnZl0fA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y6sQHB3gK56aCAFEa0g9TI3M2axou5VK9vaZH/evU1vbElM0tSfKD0XLm9KbSMrRg
	 44bRQAaoe8iFlE07JvLK5/mTV2zun/5sr6RAjNOQ0Wnc9z6TILkaQ3jOzw4SWJYRfR
	 f+k13vNmX6JiJOJklvX9TfO+qAmrAYeRHAnUI3icpe0a3Jf/NNBiDEt5AfNUzXDhB+
	 YAu47PQ9dNpIp0FnN+DoE0qOtAm4mmmJIj6p93qrAInup1U9xq1Rcol2eHHUq5vVza
	 Her/MI4lxmZdYJ8uURKVdmqIKT5Xe/rn1+xCHTFDJIxTcFzpKSkavrxnGrM/YnRMvL
	 tvwt9XKOVOeWg==
Message-ID: <sashiko-outbox-279421@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 12/15] dmaengine: arm-dma350: Add slave
 scatter-gather transfers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jelly Jia" <Jelly.Jia@cixtech.com>
Cc: devicetree@vger.kernel.org, dmaengine@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261219113112.2900649-13-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
 <20261219113112.2900649-13-Jelly.Jia@cixtech.com>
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
Date: Sat, 19 Dec 2026 11:49:09 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dmaengine: arm-dma350: d350_get_sg_residue() under-reports TX
  residue
- [Medium] dmaengine: arm-dma350: d350_read_phase() fails if LINKADDREN
  clears on fetch
- [Medium] dmaengine: arm-dma350: per-descriptor dma_map_resource()
  causes IOMMU churn
- [Low] dmaengine: arm-dma350: 32-bit phase tag aliasing fails 64-bit
  prep_slave_sg()
--

commit 39c47a4ffdc405f7872098869d8d58a6114ae2cc
Author: Jelly Jia <Jelly.Jia@cixtech.com>

dmaengine: arm-dma350: Add slave scatter-gather transfers

This commit adds peripheral slave scatter-gather transfer support to the Arm
DMA-350 driver using hardware command linking, phase-tagged residue trackin=
g,
and per-descriptor peripheral resource mapping.

> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index 4585259f4e97b..4927f31fa4657 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c

[ ... ]

> @@ -439,6 +474,234 @@ static struct dma_chan *d350_of_xlate(struct of_pha=
ndle_args *dma_spec,
>  	return NULL;
>  }

[ ... ]

> +static int d350_slave_params(struct d350_chan *dch,
> +			     struct d350_desc *desc, dma_addr_t *dev_dma_addr,
> +			     enum dma_slave_buswidth *width, u32 *maxburst)

[ ... ]

> +	desc->dev_addr =3D dma_map_resource(dev, addr, *width,
> +					  tx ? DMA_FROM_DEVICE : DMA_TO_DEVICE, 0);
> +	if (dma_mapping_error(dev, desc->dev_addr))
> +		return -ENOMEM;

[Severity: Medium]
Does mapping and unmapping the peripheral FIFO on every descriptor cause
unnecessary IOMMU churn?

d350_slave_params() calls dma_map_resource() on every d350_prep_slave_sg(),
and d350_desc_free() calls dma_unmap_resource() in softirq completion
context.  Behind an IOMMU such as SMMUv3, every small UART or SPI transfer
allocates an IOVA, updates page tables, and performs a synchronous IOTLB
invalidation on the shared iommu_domain across all channels.

Other dmaengine drivers such as pl330 cache the peripheral resource mapping
across descriptors until the slave configuration changes.

[ ... ]

> +static int d350_build_phases(struct d350_desc *desc)

[ ... ]

> +	/* Use one atomic APB word and reject low-word aliases. */
> +	sort(desc->phases, desc->nphases, sizeof(*desc->phases),
> +	     d350_phase_cmp, NULL);
> +	for (i =3D 1; i < desc->nphases; i++) {
> +		if (desc->phases[i - 1].tag =3D=3D desc->phases[i].tag)
> +			return -EINVAL;
> +	}

[Severity: Low]
Can 32-bit phase tag truncation cause valid 64-bit d350_prep_slave_sg()
calls to fail?

d350_probe() sets the coherent DMA mask to DMA_BIT_MASK(aw), so blocks
from dch->cmd_pool can sit above 4 GiB and alias in their lower 32 bits.

When that happens, d350_build_phases() returns -EINVAL and d350_free_cmds()
puts the same blocks back on the dma_pool freelist, so later retries can
repeatedly hit the same collision until the channel is released.

[ ... ]

> @@ -565,6 +828,54 @@ static u32 d350_get_residue(struct d350_chan *dch)
>  	return res << dch->desc->tsz;
>  }
> =20
> +static const struct d350_phase *d350_read_phase(struct d350_chan *dch)
> +{
> +	struct d350_desc *desc =3D dch->desc;
> +	struct d350_phase key =3D { .tag =3D readl(dch->base + CH_LINKADDR) };
> +
> +	return bsearch(&key, desc->phases, desc->nphases,
> +		       sizeof(*desc->phases), d350_phase_cmp);
> +}

[Severity: Medium]
Will d350_read_phase() trigger a spurious DMA_ERROR if hardware clears
CH_LINKADDR_EN while fetching a linked command?

d350_build_phases() sets CH_LINKADDR_EN on every non-final phase tag, and
d350_read_phase() matches raw CH_LINKADDR without masking bit 0 or
retrying.  Because linked registers load in header-bit order, LINK_LINKADDR
is not reloaded until near the end of d350_slave_cmd.

If hardware clears LINKADDREN at fetch start, a d350_tx_status() poll
during that AXI fetch window gets NULL from d350_read_phase() and returns
DMA_ERROR while leaving dch->status as DMA_IN_PROGRESS and the channel
running.

> +static bool d350_get_sg_residue(struct d350_chan *dch, u32 *residue)
> +{
> +	struct d350_desc *desc =3D dch->desc;
> +	const struct d350_phase *before;
> +	const struct d350_phase *after;
> +	const struct d350_hw_cmd *hw;
> +	u32 reg =3D desc->direction =3D=3D DMA_MEM_TO_DEV ? CH_SRCADDR : CH_DES=
ADDR;
> +	u32 offset;

[ ... ]

> +	/* Ordered reads bracket a memory-side AR/AW address with phase tags. */
> +	offset =3D readl(dch->base + reg) - lower_32_bits(hw->mem);

[Severity: Medium]
Does d350_get_sg_residue() under-report TX residue for DMA_MEM_TO_DEV
transfers?

For DMA_MEM_TO_DEV, d350_fill_slave_cmd() only gates destination writes
with CH_CTRL_USEDESTRIGIN, so source reads can prefetch into the channel's
internal data buffer ahead of peripheral writes.  Sampling CH_SRCADDR
counts those buffered bytes as delivered, unlike d350_get_residue().

Because the driver advertises DMA_RESIDUE_GRANULARITY_BURST and supports
device_pause, TX clients such as serial drivers that pause, query
dmaengine_tx_status(), and terminate will advance past buffered bytes
discarded on terminate and silently lose data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219113112.2900=
649-1-Jelly.Jia@cixtech.com?part=3D12
