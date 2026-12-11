Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021546;
	b=VKLxs44ScFMsg92741/HixhFF9v/uw9yocw+VHGIlkrODEUZerxBbwy/5rW7uIclzKWt
	 Vsx4ZpvrlzCIkaJeUJj/pPAiQA4OrStfkxbFu1GH2jm5ml4RJix2Ro3Y/xDzpbYrdsqI2
	 iOeKkB0dC+apVBz9/I9YOp738Hog063Ykp5yWrpc+XxQrluFQ9OXTjQJ6DqPJ0c20/M+A
	 zZVJeIDj2hcwp8pHxHcdD7qDQwaXIG2bdYiUD+n+pXp5vdhPrAR8T/ZUkoO45ikWvLSb0
	 nsUfZWv069Tg7bP6Kk7aSOFqmpx7tLbxKgisTiOWH0aVOnWut0mme/zx08quxyhFMNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021546;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LE0mpGWT88/UwrxYDc/6jW9JkvHOG3piA8TlLeXmj4U=;
	b=eUUMDO2J61ORlxgbYs4wORPeYkaPZMZ9NIyml4gnHAEU6gop1IfhEJA4VR4ebwy46QbY
	 VGbdHsWKkGL9YyeFmJZBlluEhRIm+UF2dCXFTQw/P7pWdq9fFy2fiTQEIiML6eSl3KL+P
	 xBlVXqC8PY4+JRFzgWNQIrHYNq3kmyrtes8uSkg7gDQ4GPfEDAyn2RgHQRzWVyjJjfoDy
	 jVWrFlakyXxYagT0lyt/inE2rIiaLIEdO0YaNl27Zwhfi0Sk3ggPw6jgLPw80FsNR5o65
	 U49PON/H9ZtNFu/TQFaH+DfNGLMgw/ufRZDtFYxjVsjgwh3j50bYG5d7MhnjLVdVT1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BoacVeHL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D598606A325;
	Fri, 11 Dec 2026 20:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BoacVeHL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62CBD1F01562;
	Fri, 11 Dec 2026 20:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021545;
	bh=LE0mpGWT88/UwrxYDc/6jW9JkvHOG3piA8TlLeXmj4U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BoacVeHLXhyFXkvZ4+A6LGvF06qdue5izOfdFEdTIyJtM9dGqpnZYmHNDTar+Tjkj
	 cwGyA+mmzfNqbh38CE7vA/cEbEEA6I3AoAxlQyXeFJjZXNfc/dny/t1O7U/zrChEBB
	 Bv7DtMthzp2fLObjH56pQcbj1SwonnaPCiUr+GOjGSwzvp1gI/G6lpNmIv6Ty4SfSu
	 qNyfEE6h7s198vbqFZW5UMbm4ue+SeTxzG3f5HvBy1Po+lue4F/a9li0wVD43j8hLo
	 Wa8TucT4uJm/+ekTcuWKveIEVVMZnAS09Y9WPhZ4fZwtS2YC0BtXFc79m0Qdg4bk1v
	 4uBylTgAW7Krw==
Message-ID: <sashiko-outbox-264565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 05/20] dmaengine: ti: k3-udma: move descriptor
 management to k3-udma-common.c
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sai Sree Kartheek Adivi" <s-adivi@ti.com>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261212-dma-upstream-v13-v14-5-016c68ce1fba@ti.com>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
 <20261212-dma-upstream-v13-v14-5-016c68ce1fba@ti.com>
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
Date: Fri, 11 Dec 2026 20:39:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: ti: k3-udma: undisclosed -ENOTSUPP to -EOPNOTSUPP
  change in refactor
--

commit 35b22da2f567a9101b7418af0b92e3576a94bdba
Author: Sai Sree Kartheek Adivi <s-adivi@ti.com>

dmaengine: ti: k3-udma: move descriptor management to k3-udma-common.c

This commit moves the DMA descriptor management functions from k3-udma.c
into a new k3-udma-common.c library behind CONFIG_TI_K3_UDMA_COMMON.

> diff --git a/drivers/dma/ti/k3-udma-common.c b/drivers/dma/ti/k3-udma-com=
mon.c
> new file mode 100644
> index 0000000000000..a2fcfa2462b53
> --- /dev/null
> +++ b/drivers/dma/ti/k3-udma-common.c
> @@ -0,0 +1,1245 @@

[ ... ]

> +int udma_attach_metadata(struct dma_async_tx_descriptor *desc,
> +			 void *data, size_t len)
> +{
> +	struct udma_desc *d =3D to_udma_desc(desc);
> +	struct udma_chan *uc =3D to_udma_chan(desc->chan);
> +	struct cppi5_host_desc_t *h_desc;
> +	u32 psd_size =3D len;
> +	u32 flags =3D 0;
> +
> +	if (!uc->config.pkt_mode || !uc->config.metadata_size)
> +		return -EOPNOTSUPP;

[ ... ]

> +void *udma_get_metadata_ptr(struct dma_async_tx_descriptor *desc,
> +			    size_t *payload_len, size_t *max_len)
> +{
> +	struct udma_desc *d =3D to_udma_desc(desc);
> +	struct udma_chan *uc =3D to_udma_chan(desc->chan);
> +	struct cppi5_host_desc_t *h_desc;
> +
> +	if (!uc->config.pkt_mode || !uc->config.metadata_size)
> +		return ERR_PTR(-EOPNOTSUPP);

[ ... ]

> +int udma_set_metadata_len(struct dma_async_tx_descriptor *desc,
> +			  size_t payload_len)
> +{
> +	struct udma_desc *d =3D to_udma_desc(desc);
> +	struct udma_chan *uc =3D to_udma_chan(desc->chan);
> +	struct cppi5_host_desc_t *h_desc;
> +	u32 psd_size =3D payload_len;
> +	u32 flags =3D 0;
> +
> +	if (!uc->config.pkt_mode || !uc->config.metadata_size)
> +		return -EOPNOTSUPP;

[Severity: Low]
Should udma_attach_metadata(), udma_get_metadata_ptr(), and
udma_set_metadata_len() keep returning -ENOTSUPP instead of -EOPNOTSUPP?

The original functions in k3-udma.c returned -ENOTSUPP, and the commit
message states no functional changes are intended.  The dmaengine core
metadata wrappers (e.g. dmaengine_desc_attach_metadata()) also return
-ENOTSUPP, so changing these callbacks diverges from the subsystem.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-dma-upstre=
am-v13-v14-0-016c68ce1fba@ti.com?part=3D5
