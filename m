Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680949;
	b=4DUajLtT8TR3MdkZZ42TDH8rqYFs4JbbUWxtWi45K8wQxjSJezkY/dVI4c0QRZ0jULAB
	 NhnMT/jkhQUOPm4IDVP23x1m18NwSM4I88QIi+pMobfndiFdMzTZjceZSu7cVnizTWr2+
	 8yvmH0WMOFnueUnTO/jOYTdsMRbIts8CTVXHCJTMurbRrtyUtP7vfExf/n+wMzdgleO9P
	 XrOJBPH2248VE8zXppfvJqpoe1Z4gaBkgssGMG8iyiJoLiKDiQKK1UdfYYM8ZLQjdBRGA
	 jUxxD4JoqS+ccsHgmld1gx7Wi9CUtJeOzxMkWn+klUVyVUL+hNhO9hrLWpGssXpR6Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680949;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B+ukHQP0u8VnVxtIPXpWP/OatNW7nuXGe5PU0TdHWfI=;
	b=KCiyLASK7MvrHpyr/mNHR6N1P6Pn4YJjCUK1P35rnEK6ONNP/nkbolVdLpPh7DeQJWlk
	 P63nfttNOfGib5J7GcKX2ZqJ7yak29r2E6pBtdbH5cJYrfqZu93qQbt5MUp3A93FM9T7G
	 ao3oB8Qv1j6KuXf86/D3BWdw+7ckWUjLfSU6ZsWpK+eLlxSDgReiKJMnBAPUc5PF4T72J
	 aIuRVvgACdj2WX5sC57AK6qOUKblviwYuXpo0mK+MJ86ffl01gS8cW2dQuguFuUEsBMJZ
	 UoQ/xPy61KB7ZN220/QxIpdG/eoDt/M8y495lrMhvO7U9898bBSCU2pbcXVMNgnZGBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJ5cUhD8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A12606A336;
	Sat, 19 Dec 2026 11:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJ5cUhD8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98EE61F000D9;
	Sat, 19 Dec 2026 11:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797680948;
	bh=B+ukHQP0u8VnVxtIPXpWP/OatNW7nuXGe5PU0TdHWfI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YJ5cUhD82Lo14aXl8v90L9PraKG8ihvR/B+lEsrjxKKVd/6ve6fU2tAPeNObX5NvD
	 KDCEnqTLcJG+MMcYBSYcahN7KIy//EN6E6JBhbmGgxScF0odm+52bvaFbdJSuqydNN
	 0fo808AukQFRT+G0Anx4BByY6fqODhcN5BkBNg8qzdvQ1n43bx/TRsbBTPhZtbTQN7
	 baLhfqLxQl9EBloMxCVQJ5UxxwS6FXxTD+v95lVFBHCUbsF5/nTU0QgTwoqKXQI7v2
	 jPrvrPY+C9JHCi9S8CxwrUTvqryNDwuWvByx33mcRNm2iAq/0SoDJ0voZZ3nTJocgB
	 Neruh9/A1YrQA==
Message-ID: <sashiko-outbox-279420@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 13/15] dmaengine: arm-dma350: Add cyclic transfers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jelly Jia" <Jelly.Jia@cixtech.com>
Cc: devicetree@vger.kernel.org, dmaengine@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261219113112.2900649-14-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
 <20261219113112.2900649-14-Jelly.Jia@cixtech.com>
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
Date: Sat, 19 Dec 2026 11:49:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] dmaengine: arm-dma350: d350_prep_dma_cyclic() rejects top-down
  IOMMU buffers
--

commit a110f38722ba9fdcea5da2635903d8312134becf
Author: Jelly Jia <Jelly.Jia@cixtech.com>

dmaengine: arm-dma350: Add cyclic transfers

This commit adds cyclic slave DMA transfer support to the Arm DMA-350
driver, using a coherent command ring and deriving residue from the
memory-side address register.

> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index 4927f31fa4657..8df3b84bafeaa 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c

[ ... ]

> @@ -702,6 +704,65 @@ d350_prep_slave_sg(struct dma_chan *dchan, struct sc=
atterlist *sgl,
>  	return NULL;
>  }
> =20
> +static struct dma_async_tx_descriptor *
> +d350_prep_dma_cyclic(struct dma_chan *dchan, dma_addr_t buf_addr,
> +		     size_t buf_len, size_t period_len,
> +		     enum dma_transfer_direction direction, unsigned long flags)
> +{
> +	struct d350_chan *dch =3D to_d350_chan(dchan);
> +	struct d350_desc setup =3D { .direction =3D direction };
> +	struct d350_desc *desc;
> +	enum dma_slave_buswidth width;
> +	enum ch_ctrl_donetype donetype;
> +	dma_addr_t dev_dma_addr;
> +	dma_addr_t end;
> +	size_t periods;
> +	size_t period;
> +	u32 maxburst;
> +
> +	if (!buf_len || !period_len || buf_len % period_len ||
> +	    buf_len > U32_MAX || !is_slave_direction(direction))
> +		return NULL;
> +	periods =3D buf_len / period_len;
> +	if (periods > D350_MAX_CMDS ||
> +	    check_add_overflow(buf_addr, (dma_addr_t)buf_len, &end) ||
> +	    upper_32_bits(buf_addr) !=3D upper_32_bits(end))
> +		return NULL;

[Severity: High]
Can this check reject valid top-down IOMMU allocations for cyclic buffers?

d350_probe() sets the DMA mask to DMA_BIT_MASK(aw), and
iommu_dma_alloc_iova() allocates coherent buffers top-down from that
limit.  The first power-of-2 ring buffer allocated behind an IOMMU lands at
(1ULL << aw) - buf_len, so buf_addr + buf_len reaches 1ULL << aw.

Even though the entire buffer lies within one 4 GiB window, either
check_add_overflow() (for 32-bit dma_addr_t with aw=3D32) or the
upper_32_bits() mismatch rejects it, causing cyclic DMA setup (such as
ALSA PCM) to fail on IOMMU-backed hardware.

This restriction is unnecessary because d350_get_cyclic_residue() uses
unsigned 32-bit subtraction and d350_fill_slave_cmd() reloads both
address words per period.  Checking check_add_overflow(buf_addr,
(dma_addr_t)(buf_len - 1), &end) prevents dma_addr_t wraparound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219113112.2900=
649-1-Jelly.Jia@cixtech.com?part=3D13
