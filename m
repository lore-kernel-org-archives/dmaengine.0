Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747637;
	b=2k/iRpWHH/heesOAps5YTGpVA5DscSsMBUMQ/vRs50DnyS3sjDmPhZO5mvdH6YcySG8H
	 tCrPu5owEBo2XMAM+qQ5AWqtcF1ro622GBE9RAxMvhWd7AqmT9e9RQjm/oDNjw0N5Jxq0
	 3LI1BN7CsD7L6N2YGVS3IFMkR//hRcyhwXeGmdiEZHKmVrOSNwSsoruG9ZLf5vxEVUzDr
	 4EmL3Mwcv4mllR5FOVz4dK4YGOUyO54epS5Wv/Ms7m9Slv/+6Sl8R7mQRyW+KyQdrjN9w
	 SWBrpwI6UXK0QZakl6i1D7nJ6ayoHrDJ4WwGIZijgYjF+NxhYWuLhPdUC3qVrY1mnjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747637;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B9uCDfNRceFxj4G7+K/rS84eGcwk67WQ0RXNZ11r16s=;
	b=hmQr7XDi92B1PfSoK/yS38CdJcX5m9jD6J/m0CEIousPR1X6QyPHLs28kybpMu/W3Z9L
	 576IjD50rZLeyHm/T3OZ7VXDqv5mpj7LPxjMTxEbg6v4uQ8rgTNZol4h/RyMS4SOuupLp
	 bISkZTNDWxdmcWT/3C7FFhLbW/rvBr5EcckTjfMOXHNBCsBJfgLjXeg4WlbflejQuZg8H
	 y5euXEwTK0sRPZwUtgJbSWV6Jz6LLdyXts2Gxe0nEAkr/RKAe29eo/6FqnCGlb2G3B7ez
	 rdr2VWm38PlRoOSwXw2E1wkJM5Oii/IdLuXSgtDKSxjcISbeUs1zZPE6rm7Z0FuthxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QwFiJjO5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20EDD606A31D
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 16:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QwFiJjO5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 791B71F0092B;
	Tue,  8 Dec 2026 16:33:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747636;
	bh=B9uCDfNRceFxj4G7+K/rS84eGcwk67WQ0RXNZ11r16s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QwFiJjO55ib4rFJNMPxcBNjUzmsKlbpmYkmFOlOVxWStqJiyfkYyXPCBs0p39A3p0
	 lHLr6sRM6IvX5ea6vCrWGlKOotl7YdTXxMJR/uqyyBNZg6e23L4rF+VddMA0naApwq
	 qvtDaeqZZqjQjuHPzvvnvDFF7EqNp7Fv3mBf5LdModCF9m2NG2dVOh1bYBZMfmI1qm
	 KPn7JqPWeXHIJtSdAdoABh7thRJflJnIVwIZHIs+qd/DJF9b+7HJjdCeLTVlkOIkyX
	 lqThQRd0oaQKiW1rSr3i1X/vcTpp7AMPWKdn2DaFpYisASMVLE6ZtAWWJ3kqsSKYU7
	 BzP7OsxMZbhlA==
Message-ID: <sashiko-outbox-257037@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] dmaengine: stm32-dma3: validate LLI pool
 allocations and fix cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Amelie Delaunay" <amelie.delaunay@foss.st.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261208-dma3-fixes-v3-3-72c3911f23a4@foss.st.com>
References: <20261208-dma3-fixes-v3-0-72c3911f23a4@foss.st.com>
 <20261208-dma3-fixes-v3-3-72c3911f23a4@foss.st.com>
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
Date: Tue, 08 Dec 2026 16:33:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] dmaengine: stm32-dma3: window check wedges LIFO lli_pool and
  breaks >128 LLIs
--

commit 4de97994c69cec1a46af746dcbb5e9a3cb3d9232
Author: Amelie Delaunay <amelie.delaunay@foss.st.com>

dmaengine: stm32-dma3: validate LLI pool allocations and fix cleanup

This patch checks that all hardware descriptors allocated for a linked
list in stm32_dma3_chan_desc_alloc() fall in the same 64 KiB CLBAR_LBA
window, updates the error path to free the descriptor that failed the
check, and simplifies swdesc->ccr initialization.

> diff --git a/drivers/dma/stm32/stm32-dma3.c b/drivers/dma/stm32/stm32-dma=
3.c
> index f7e3ad61c8237..afd6b61cbecdc 100644
> --- a/drivers/dma/stm32/stm32-dma3.c
> +++ b/drivers/dma/stm32/stm32-dma3.c

[ ... ]

> @@ -419,18 +420,38 @@ static struct stm32_dma3_swdesc *stm32_dma3_chan_de=
sc_alloc(struct stm32_dma3_ch
>  							&swdesc->lli[i].hwdesc_addr);
>  		if (!swdesc->lli[i].hwdesc)
>  			goto err_pool_free;
> +
> +		last_alloc_idx =3D i;
> +
> +		if (i =3D=3D 0) {
> +			base_addr =3D swdesc->lli[0].hwdesc_addr & CLBAR_LBA;
> +			continue;
> +		}
> +
> +		/*
> +		 * dma_pool boundary=3DSZ_64K only guarantees that one allocation does=
 not span a 64KB
> +		 * boundary. It does not guarantee that all allocations of a given lin=
ked-list land
> +		 * in the same 64KB address window required by CLBAR/CLLR addressing.
> +		 */
> +		if (base_addr !=3D (swdesc->lli[i].hwdesc_addr & CLBAR_LBA)) {
> +			dev_err(vchan_chan_dev(&chan->vchan), "LLI crosses a 64KB window (%pa=
d)\n",
> +				&swdesc->lli[i].hwdesc_addr);
> +			goto err_pool_free;
> +		}
>  	}
> -	swdesc->ccr =3D 0;
> =20
>  	/* Set LL allocated port */
> -	swdesc->ccr &=3D ~CCR_LAP;
> +	swdesc->ccr =3D FIELD_PREP(CCR_LAP, 0);
> =20
>  	return swdesc;
> =20
>  err_pool_free:
>  	dev_err(vchan_chan_dev(&chan->vchan), "Failed to alloc descriptors\n");
> -	while (--i >=3D 0)
> -		dma_pool_free(chan->lli_pool, swdesc->lli[i].hwdesc, swdesc->lli[i].hw=
desc_addr);
> +	while (last_alloc_idx >=3D 0) {
> +		dma_pool_free(chan->lli_pool, swdesc->lli[last_alloc_idx].hwdesc,
> +			      swdesc->lli[last_alloc_idx].hwdesc_addr);
> +		last_alloc_idx--;
> +	}
>  	kfree(swdesc);
> =20
>  	return NULL;

[Severity: High]
Can this window check and reverse-order rollback wedge chan->lli_pool on
4 KiB page kernels and break valid transfers with more than 128
descriptors?

chan->lli_pool uses 32-byte blocks, which dma_pool_create_node() backs
with PAGE_SIZE pages (128 descriptors per page on 4 KiB kernels).  All
free blocks across pages share a single LIFO freelist (pool->next_block),
and backing pages stay in the pool until dma_pool_destroy().

If k free blocks (1 <=3D k < count) from a page in window A sit at the head
of pool->next_block while an active or reused descriptor holds the rest
of that page, index k gets a block from window B and jumps to
err_pool_free.

Freeing last_alloc_idx down to 0 pushes the window-B block first and the
k window-A blocks back on top, restoring the exact failing prefix.  Every
retry with count > k then fails with two unratelimited dev_err() messages
until smaller transfers drain the prefix or the channel is released.

Separately, stm32_dma3_chan_desc_alloc() permits up to CLLR_LA / 32
(2047) descriptors, so any transfer needing more than 128 descriptors
must span multiple 4 KiB pool pages and will fail whenever two of those
pages land in different 64 KiB windows.

Allocating each linked list as a single contiguous coherent buffer (or
backing the pool with a 64 KiB allocation) would keep all descriptors in
one window without poisoning a shared LIFO pool.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dma3-fixes=
-v3-0-72c3911f23a4@foss.st.com?part=3D3
