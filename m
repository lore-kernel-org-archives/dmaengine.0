Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244320;
	b=2eH9CkncIkIc1Qg59Ywx7Iee29xSQ+Gi/YS4VpGEz11xsk+6uKAHSb39JvfOwGqseX4a
	 IAwWMphMzF3sf0Oi/7EzNvpSZDeQ7nanv+v2RImQxB8aVin97XCvBzHOxM59xT6vi99Cm
	 fNUEO4cm3JiF/3xWgR6ZxWUjfmuHQ6Gs+kWup8NPNnXAwY6LfKt8eyoTExaxDI8HXAc5Y
	 vxZdADQEs9N8ncjkBqehXJE8q7ZBIzIZ2wY6YlgFW3cYuD7z89ZZxNsIqUS5+w5Q6DfKe
	 pYIQhPysKJft56K9Qnx6fOU4P/lsAIZF8WvIwCBvG0RP72UjhhjXgQr6iaY40yzEI1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244320;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uaQpmQN5Cyhelk3v1hR8X1SSjOujQMbQoT+xXl4TOpw=;
	b=FpxtJW1aUpE6l1HTJ/xr4xvrD7BlTC4uILnqYnOKj9K3Njq6VDXtWJnGPS+Xsx94gCbE
	 X4XcTPKV2EZw5ADR1t2caagoN3eGysXKl4Bzh3J4zu963k6SWH6zNsdLgsjAKCRD2K9F0
	 8LoAutUmDHMnGafHufBinkpafjgUl1e6SnNfFrEQa/K8UG2tf4zGXdzQm5ikJ2hqgC5t6
	 E5Os78hHwwem6W1DZZeAHWWIR9931c/dhrLumIkm2haOTOl/j2L0L2ADI4UzrHutYa/mP
	 6+nBR47+/sEIgaHz/kNq9YA/tgUY+8E4FnzN6VGg1ZsAbaKgK7mlXOhOFlMnzmRFIYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkhCiKZB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC14606A31D;
	Mon, 14 Dec 2026 10:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkhCiKZB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A454A1F00936;
	Mon, 14 Dec 2026 10:31:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244319;
	bh=uaQpmQN5Cyhelk3v1hR8X1SSjOujQMbQoT+xXl4TOpw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jkhCiKZB5c1JpdiqTDK8sEqZlHUOf7b1E7CelmcSfDfSyedqQtmQFPj1qVg0hlnyY
	 ocntRkc7dsjyyFtxafsVQOXhHIOc/PvDSoRzQWxfNO7x91nt1OqieKJWUH8ggsunbT
	 IJurPXP8Cj3ceNplfwkPbps+qMrsqb9HdTVIWA03o9W5Gzuojtkcn/0oKd8hyBCqUk
	 bKaB02HjI27f693gNx8C+CePbv3JEqJ1FNnZv4nFjqoQxqX64rqgTT6zFbBhRJU5dU
	 7Pk0GO2GmXXl6AaI2KhAMJu71lZoXqbZCJV61b8dnoODQqh3e33IX0WoN+nGHQj/Vt
	 /Zc6KhgX7isSA==
Message-ID: <sashiko-outbox-268307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] dmaengine: imx-sdma: Reclaim descriptors on idle
 channel termination
Reply-To: sashiko-reviews@lists.linux.dev
To: shengjiu.wang@oss.nxp.com, dmaengine@vger.kernel.org, imx@lists.linux.dev
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261214101810.2913059-1-shengjiu.wang@oss.nxp.com>
References: <20261214101810.2913059-1-shengjiu.wang@oss.nxp.com>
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
Date: Mon, 14 Dec 2026 10:31:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: imx-sdma: sdma_start_desc() leaves channel status
  at DMA_ERROR
--

commit 25c04c7bfd150058b16ac4aac193854bbf6a0998
Author: Shengjiu Wang <shengjiu.wang@nxp.com>

dmaengine: imx-sdma: Reclaim descriptors on idle channel termination

This patch changes sdma_terminate_all() to reclaim submitted descriptors ev=
en
when no transfer is active, while leaving prepared descriptors on
desc_allocated until submission or channel release.  It also detaches each
worker batch under vc.lock and only waits for hardware when an active trans=
fer
was stopped.

> diff --git a/drivers/dma/imx-sdma.c b/drivers/dma/imx-sdma.c
> index 049d08ee9dcef..c785e5b7af0ce 100644
> --- a/drivers/dma/imx-sdma.c
> +++ b/drivers/dma/imx-sdma.c

[ ... ]

> @@ -1200,15 +1214,24 @@ static int sdma_terminate_all(struct dma_chan *ch=
an)
> =20
>  	if (sdmac->desc) {
>  		vchan_terminate_vdesc(&sdmac->desc->vd);
> -		/*
> -		 * move out current descriptor into terminated list so that
> -		 * it could be free in sdma_channel_terminate_work alone
> -		 * later without potential involving next descriptor raised
> -		 * up before the last descriptor terminated.
> -		 */
> -		vchan_get_all_descriptors(&sdmac->vc, &sdmac->terminated);
>  		sdmac->desc =3D NULL;
> -		schedule_work(&sdmac->terminate_worker);
> +		sdmac->terminate_wait =3D true;
> +	}
> +
> +	/*
> +	 * Collect submitted work even if none is active. Leave prepared
> +	 * descriptors on desc_allocated until submission or channel release.
> +	 */
> +	list_splice_tail_init(&sdmac->vc.desc_submitted, &head);
> +	list_splice_tail_init(&sdmac->vc.desc_issued, &head);
> +	list_splice_tail_init(&sdmac->vc.desc_completed, &head);
> +	list_splice_tail_init(&sdmac->vc.desc_terminated, &head);

[Severity: Medium]
Can a preserved prepared descriptor run with sdmac->status stuck at
DMA_ERROR?

sdma_terminate_all() unconditionally calls sdma_disable_channel(), which se=
ts
sdmac->status =3D DMA_ERROR.  sdmac->status is only set to DMA_IN_PROGRESS
during descriptor preparation in sdma_transfer_init(), not when
sdma_start_desc() starts a transfer.

If a client prepares a descriptor, calls dmaengine_terminate_async() or
dmaengine_terminate_sync(), and then submits and issues that descriptor,
sdma_tx_status() returns DMA_ERROR while the transfer is running.  For cycl=
ic
transfers, DMA_ERROR persists for the entire transfer and breaks clients su=
ch
as snd_dmaengine_pcm_pointer().

Setting sdmac->status =3D DMA_IN_PROGRESS in sdma_start_desc() when startin=
g a
descriptor would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214101810.2913=
059-1-shengjiu.wang@oss.nxp.com?part=3D1
