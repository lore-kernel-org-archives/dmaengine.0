Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730763;
	b=OAciExmjFmrqXNo/9nqc/D68LRi+TjzUp0+zRi6NmKdRAYGdtpaiggpEUGNpFUI1GUyO
	 XdG5Ms6Etg0LIWZvYvRAjryqDJI/evBs2CgG3Y4R9faKtxviLG7mOAFrU4F7y55RLR99S
	 YMU6ICdnZQbXR/+EvaWX3u4AHOZgidKVQkBU5472UMQv5tcBdlyv624zyrthsB/mwg8ce
	 d8zVozDFlQQMDWmATld01gHtQp2Xi3qxqmQ3HTa6cD94nglnZiUFpPIkNm5W0JYzV2w4d
	 BLe7/6dg7rvD61HU10g39kemB4J7dUJfSxsYgWRtq1BRIKVmVRmgIFRGn9hRjzhy4fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730763;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ciuU+M+E4pNGly1dZ3ZNJ3qDIyO/I5Cm+WmN4J4AG4M=;
	b=CXe9DV4BJGKvi+Vc6qoUcVJ06BVjb+RKVGsOpEdJKJb3nYw3Oze0Y1uPMVKFMscEVc+3
	 v2MBLOQwHiD8ZOxKMSfzCmXLY/mhimLzYBiOYCw/gU4F4fjirz8DDemHczGaAVAgk+Z81
	 A4wwyDt14yLyg6Q0atYLIfgnK/XOaxLfKWtVM1HouKlYOxzrB2PVvDRqX8Q8+NCawsbxt
	 zATxOeC34gohuK0LNClmnqaX1NW5BCQMX/7mr2ac8if382ZtIB3yyj34CRHeKophnRNxk
	 cxH1Eg4hio4S3COHB/i/pBq6K6uVQil1g87h0F3EvKoo01jvlcVcZrKh+G59zrtvccA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PxRVsk7H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B667606A32F;
	Sun, 20 Dec 2026 01:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PxRVsk7H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ADE51F000D9;
	Sun, 20 Dec 2026 01:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797730763;
	bh=ciuU+M+E4pNGly1dZ3ZNJ3qDIyO/I5Cm+WmN4J4AG4M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PxRVsk7HA6mlCDgbHphoFTZGIDWwqSruyF5F7jIWK04izhCx/5t6EHOPC7ArYV6CT
	 Mi0UqzOZdIvlWYkazfB/GvAI/VW4z7a2BgfjSAjavbfYyGeVRFS2S2fDjcTcW106cg
	 kOBBfPjlS8Vo+vAUN8l12vxhLfH+uAG5wNuK1KBo+vR3+hu7+skVYFlcURu3H9SRgg
	 hIByRuktbiioFmXtVlDuXXBBKZMRsvIzyt55w7qPqeQ1w6MoOZnaQqf2SiMRJ6YFLu
	 uoOHV2O545cgW0rkGXH+z7FE+4W6nMt+iWdHXQmtzBEp24OZFULFTB7LbC570htLrz
	 8H2jbkjLgKqmg==
Message-ID: <sashiko-outbox-280023@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 11/16] dmaengine: virt-dma: share the DMAengine
 synchronization callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: dmaengine@vger.kernel.org, linux-sunxi@lists.linux.dev, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-11-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
 <20261219-submit-sun6i-dma-lifetime-next-v1-v6-11-46216713522a@gmail.com>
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
Date: Sun, 20 Dec 2026 01:39:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: virt-dma: vchan_dma_synchronize() should be
  out-of-line exported
--

commit 7f164d9d510a3c10add7c20bdac69de68ef3414a
Author: James Hilliard <james.hilliard1@gmail.com>

dmaengine: virt-dma: share the DMAengine synchronization callback

This commit adds vchan_dma_synchronize() in drivers/dma/virt-dma.h so
virt-dma drivers can assign it directly to device_synchronize instead of
open-coding a wrapper around vchan_synchronize().

> diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
> index abf2ae737c30c..6329c58f285a3 100644
> --- a/drivers/dma/virt-dma.h
> +++ b/drivers/dma/virt-dma.h
> @@ -250,4 +250,19 @@ static inline void vchan_synchronize(struct virt_dma=
_chan *vc)
>  	vchan_dma_desc_free_list(vc, &head);
>  }
> =20
> +/**
> + * vchan_dma_synchronize - DMAengine callback to synchronize a virtual c=
hannel
> + * @chan: DMA channel to synchronize
> + *
> + * Use as device_synchronize when device_terminate_all has stopped the c=
hannel
> + * and prevented new callbacks from being scheduled. This waits for call=
backs
> + * and frees terminated descriptors through vchan_synchronize().
> + *
> + * Context: non-atomic context, with no locks held that callbacks need.
> + */
> +static inline void vchan_dma_synchronize(struct dma_chan *chan)
> +{
> +	vchan_synchronize(to_virt_chan(chan));
> +}

[Severity: Low]
Should vchan_dma_synchronize() be defined out-of-line in
drivers/dma/virt-dma.c and exported with EXPORT_SYMBOL_GPL() instead of
being static inline?

Because drivers take its address for device_synchronize, making it static
inline forces the compiler to emit a separate copy (with
vchan_synchronize() inlined) in every translation unit that uses it,
defeating callback sharing and growing kernel text.

Other shared callbacks such as vchan_tx_submit() and vchan_tx_desc_free()
are exported from drivers/dma/virt-dma.c, and vchan_synchronize() already
calls vchan_dma_desc_free_list() there, so exporting it adds no new
dependency.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-submit-sun=
6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com?part=3D11
