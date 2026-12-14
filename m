Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246639;
	b=xNblf7o+6lY9AERn9Sgbouei45V4sb4HIRqqNVjSTcnrItOBG2HYfIG4wll78WCmEO0c
	 iBY7HsPJpuDDxcSuuLiRMoDoVbacarhVJXpsQNrre36pRwOnxhPnc/WqdEnK/GgOFaBiM
	 6Tne2wo+drayV3AskYlWmItfpf16ZPaMqTcCkJ+4Nw3y2PA//VvLDeiZ6xDTGXcB9/tu+
	 PQXUqw10Ni5xZxYJu82dhcwmuPs4bEvhFpHgGJa5aI/Luy5tuvjuZSV54gHXEDZQytXnC
	 cDdLVZRJxSGqFSMKZb/1bXTUVpHe7HFnfDcUyPSxaXYuw0NDbnuqvLyNIk6VtA4ULfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246639;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/dSOHgcxU8bAzM0d9mX+37Ew3Pq4Wj/6Q6B7TUXIa8M=;
	b=IALTFnlFERJKYuzsWKRjxtGXFzeK+wYGhWE5mBy9d1giuq61bdqdRcqp2cC3gApoDXar
	 acYciQUUeHiYgZGjvcmkXig+7wB2Iq9d6fAh7IB8B0GnwuR2DUSa8uW83dEMfj++p8XTH
	 dXI+BeaVJbfMy2kMbHofEWYwLfR8d17BmVR7a9V8EZ0KioY5VsU4lHuoV2j13CQCy9P2G
	 vfTjiRFVVi4tZUp9Y8dpeo47abQl7CgYYrPcgmfM7BhAIznVyKo2bt9pKv5vjej6ED5vn
	 TRM3LyViXPOdZeRKcsZcgkoucQS7jKnXpycgZdk+ix/PFWXyJG64Pf48vf1yiMeNhEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEEO0Wq0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7AC7606A6A1;
	Mon, 14 Dec 2026 11:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WEEO0Wq0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63AD31F01563;
	Mon, 14 Dec 2026 11:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246639;
	bh=/dSOHgcxU8bAzM0d9mX+37Ew3Pq4Wj/6Q6B7TUXIa8M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WEEO0Wq0GKXdTiakLAfjl1j6hK3bDCfCpUGrq5MMbQlCsvcvdP5+FFhxsW1vfHqPF
	 Fru5qQ2FLcOIEQfKv4J+GYurK9lsepP9eZ6xTpdqB3bl5ZHlUAQSvlbf2/+j7u/Mwi
	 xMk/s9m8OnLwNvvwW7MdnMjBe+wmUtGPgQXuriL6fuLs0+kZXvKlj5cBLdwZgtILms
	 VVYbT3sQep5nm7NSA7x3+WWVjX6WeUhHyw8f5zKamWzHYmpEWxoS92ZA9BqccIBn3/
	 EvuOhA/n4qML4kiCoaylBKsY7wLExnPxidYk7Gg0sKuD0HLNw2S53hEfDA6nblJq9c
	 DQnuihlX2L+yA==
Message-ID: <sashiko-outbox-268389@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 11/15] dmaengine: arm-dma350: Configure peripheral
 transfers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jelly Jia" <jelly.jia@cixtech.com>
Cc: devicetree@vger.kernel.org, dmaengine@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261214105632.1938335-12-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
 <20261214105632.1938335-12-jelly.jia@cixtech.com>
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
Date: Mon, 14 Dec 2026 11:10:39 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] dmaengine: arm-dma350: device_config() misinterprets non-zero
  addr_width
- [Medium] dmaengine: arm-dma350: missing min_burst and max_burst
  capability reporting
- [Low] dmaengine: arm-dma350: d350_device_config() mixes goto and
  scoped_guard()
--

commit 75cb4ead635002455a6dc5b3ea9e63a49036cf8c
Author: Jelly Jia <Jelly.Jia@cixtech.com>

dmaengine: arm-dma350: Configure peripheral transfers

This commit adds peripheral slave configuration, per-channel capability
reporting, reference-counted resource address mapping, and OF request-line
translation for Arm DMA-350.

Link: https://lore.kernel.org/axMZG43wX_tu2Qu7@SMW015318/

> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index 0144b6ed8f8d2..67a101bed2362 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c

[ ... ]

> @@ -267,10 +305,160 @@ static void d350_desc_free(struct virt_dma_desc *v=
d)

[ ... ]

> +static void d350_device_caps(struct dma_chan *chan, struct dma_slave_cap=
s *caps)
> +{
> +	struct d350_chan *dch =3D to_d350_chan(chan);
> +	u32 widths =3D d350_chan_widths(dch);
> +
> +	caps->src_addr_widths &=3D widths;
> +	caps->dst_addr_widths &=3D widths;
> +	if (!d350_slave_supported(dch))
> +		caps->directions &=3D ~(BIT(DMA_MEM_TO_DEV) | BIT(DMA_DEV_TO_MEM));
> +}

[Severity: Medium]
Should min_burst and max_burst be reported in dma_slave_caps (or on
dmac->dma in d350_probe())?

d350_check_slave_config() enforces a 1..16 burst limit, while min_burst
and max_burst remain 0 in dma_get_slave_caps().  Clients that derive
burst lengths from caps.max_burst, such as drivers/spi/spi-stm32-ospi.c,
end up passing 0 or a value above 16 and fail with -EINVAL.

> +static int d350_check_slave_config(struct d350_chan *dch,
> +				   struct dma_slave_config *config)
> +{

[ ... ]

> +	if ((config->src_addr_width && !config->src_maxburst) ||
> +	    (config->dst_addr_width && !config->dst_maxburst))
> +		return -EINVAL;
> +
> +	return 0;
> +}
> +
> +static int d350_device_config(struct dma_chan *chan,
> +			      struct dma_slave_config *config)
> +{

[ ... ]

> +	if (config->src_addr_width) {
> +		new->src_dma =3D dma_map_resource(dma->dev, config->src_addr,
> +						config->src_addr_width,
> +						DMA_TO_DEVICE, 0);
> +		if (dma_mapping_error(dma->dev, new->src_dma))
> +			goto err_free_config;
> +	}
> +	if (config->dst_addr_width) {
> +		new->dst_dma =3D dma_map_resource(dma->dev, config->dst_addr,
> +						config->dst_addr_width,
> +						DMA_FROM_DEVICE, 0);
> +		if (dma_mapping_error(dma->dev, new->dst_dma))
> +			goto err_unmap_src;
> +	}

[Severity: High]
Does treating any non-zero src_addr_width or dst_addr_width as a
peripheral endpoint reject valid slave configurations and map physical
address 0?

In struct dma_slave_config, src_addr is unused for DMA_MEM_TO_DEV and
dst_addr is unused for DMA_DEV_TO_MEM, while clients may still populate
the memory-side width with maxburst =3D=3D 0 (as in dw_spi_dma_config_tx()
in drivers/spi/spi-dw-dma.c), causing -EINVAL here.

Clients that set both widths and maxbursts while leaving the memory-side
address at 0 (such as starfive_aes_dma_init() in
drivers/crypto/starfive/jh7110-aes.c) pass validation and call
dma_map_resource() on physical address 0.

That installs an IOMMU mapping for physical page 0 in the DMA-350 domain
(and trips CONFIG_DMA_API_DEBUG if PFN 0 is RAM, or fails with -ENOMEM
when dma-ranges excludes address 0).

> +	new->slave =3D *config;
> +	kref_init(&new->ref);
> +
> +	/* Prepared descriptors retain the mappings of their configuration. */
> +	scoped_guard(spinlock_irqsave, &dch->vc.lock) {
> +		old =3D dch->config;
> +		dch->config =3D new;
> +	}
> +	d350_config_put(old);
> +
> +	return 0;
> +
> +err_unmap_src:
> +	if (config->src_addr_width)
> +		dma_unmap_resource(dma->dev, new->src_dma,
> +				   config->src_addr_width, DMA_TO_DEVICE, 0);
> +err_free_config:
> +	kfree(new);
> +	return -ENOMEM;
> +}

[Severity: Low]
This isn't a bug, but d350_device_config() mixes goto-based error
unwinding with scoped_guard() in a new function.  Cleanup API
conventions prefer either spin_lock_irqsave() / spin_unlock_irqrestore()
with the goto labels, or converting the function to scope-based cleanup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214105632.1938=
335-1-jelly.jia@cixtech.com?part=3D11
