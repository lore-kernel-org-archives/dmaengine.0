Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563405;
	b=Kh9tESh6z/bHCsLFGvFN+tBKSQABJTZN+Zy820xCmwVkbiGFkyJyUJPXmJSyhfM0HJTA
	 /1o+LULacTB1O1L4bsDPp/zyNA433Vcq0MX5Lv3Sz2vcHXQjaJ0eEOqHqi/sDlzH2vCXp
	 QMTSuIh5fQnU1lK5kDpijbpFLdIfMvVZkx3wKvWZ8JKJcqKcYLA8vBVfBxbIuvFUVuU+p
	 2mmb0IKome8cUc/52IXgveLfTCU84cAnVog5/KJAxW6SpDeIpqEPbyxHR+PRVz6F5+3Lu
	 h0slQpgF4tvhHsGnIXKczwSGyJNROrtc8iGNlikIa77+Cr39s/nNp26pn3HVKjbpscg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563405;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aHLD4RKlXPLPNstki37S4/YWvKhpE6Kslc9CzJ4ad5k=;
	b=xXWPJI3J5XKUPz1p7d5D5bSn9R3gjcbS73B+Mjmp4nciNYBS+W3odv6emp8gcnyga0Jb
	 y83OcbWWcf7l5mGyjlFi0bDVp7EUmCQp9wLVI8ihAQoq4iI3PkaDa67fP/Yy9vFuwRoc3
	 +EdtMA9+BYFoFLsmtfdyShhIkEFfijlM+1dMSJhS8NEZArUJLmyYlADIC2ffSxr80KonW
	 bXzplQonhl0bGZriUJn/T0ryVOH4/rRVEY5CDSkGPWib3EH1fGu7LDNFKwbd60/i4ItvV
	 3DzR+u+7Bq1wy63r1PDvrkZd7Q65RdrvBiJALJNh/t86UrMFPPYx4W2ERF2Ulywbr9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lEVhN/Gl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C549F606A31D
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 03:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEVhN/Gl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B48F1F000D9;
	Fri, 18 Dec 2026 03:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797563405;
	bh=aHLD4RKlXPLPNstki37S4/YWvKhpE6Kslc9CzJ4ad5k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lEVhN/GlTDBsN70KEUaNJL+yndkPS3nlss8Z2OrgHtcbcwHOimoPPk9h+rTy0O1iE
	 V8u1qcC1QqN5vMD2dAxiniQ0PDz+1svn+UkgKWS6yqIV8XXAN6UCwzmV0mWNpLntXF
	 gvuJgKfq/WrjEp6q8KHX1CdwksBdFwB/yp2F39YG0KQqRK9m/8a43iK9n6gcEb+MxJ
	 /ev4qFmA6jjMmAKmzOGT8k9j/NNzcOJoVCOH+xlIWqAgPvYj+9Rf19eoSPWymQ7Va0
	 DGCh7ZKabGtO4EDTkh6ivCgwy4Io3n53TSZP37uXTWT4VjRcbSOJtfnA6ZR2psOedR
	 UfgCayUOhp5UA==
Message-ID: <sashiko-outbox-276605@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] dmaengine: dw-axi-dmac: Report failed transfers
 in the descriptor result
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roland Dreier" <rolanddreier@rivian.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218-dw-axi-fixes-v2-2-aab5b5ae0998@rivian.com>
References: <20261218-dw-axi-fixes-v2-0-aab5b5ae0998@rivian.com>
 <20261218-dw-axi-fixes-v2-2-aab5b5ae0998@rivian.com>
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
Date: Fri, 18 Dec 2026 03:10:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: dw-axi-dmac: data race on vd->tx_result.result in
  cyclic error
--

commit 599d0bc84e904374e5af19a39b94e37120cbef3b
Author: Roland Dreier <rolanddreier@rivian.com>

dmaengine: dw-axi-dmac: Report failed transfers in the descriptor result

This commit updates axi_chan_handle_err() to populate vd->tx_result.result
based on the channel error status bits before completing the failed
descriptor.

> diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma=
/dw-axi-dmac/dw-axi-dmac-platform.c
> index 0b27ad4798af2..1ca0a9e472487 100644
> --- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> +++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> @@ -1083,6 +1083,13 @@ static noinline void axi_chan_handle_err(struct ax=
i_dma_chan *chan, u32 status)
>  		axi_chan_name(chan), vd->tx.cookie, status);
>  	axi_chan_list_dump_lli(chan, vd_to_axi_desc(vd));
> =20
> +	if (status & (DWAXIDMAC_IRQ_SRC_DEC_ERR | DWAXIDMAC_IRQ_SRC_SLV_ERR))
> +		vd->tx_result.result =3D DMA_TRANS_READ_FAILED;
> +	else if (status & (DWAXIDMAC_IRQ_DST_DEC_ERR | DWAXIDMAC_IRQ_DST_SLV_ER=
R))
> +		vd->tx_result.result =3D DMA_TRANS_WRITE_FAILED;
> +	else
> +		vd->tx_result.result =3D DMA_TRANS_ABORTED;
> +
>  	vchan_cookie_complete(vd);
> =20
>  	/* Try to restart the controller */

[Severity: Low]
Can writing vd->tx_result.result here race with vchan_complete() during a
cyclic transfer?

During cyclic operation, axi_chan_block_xfer_complete() calls
vchan_cyclic_callback(vd) and re-enables the channel for the next period
while vd remains on chan->vc.desc_issued.  vchan_complete() drops vc->lock
before passing &vd->tx_result directly to cb->callback_result().

CPU0                             CPU1
axi_chan_block_xfer_complete()
  lock(&vc->lock)
  vchan_cyclic_callback(vd)
  axi_chan_enable(chan)
  unlock(&vc->lock)
                                 vchan_complete()
                                   lock(&vc->lock)
                                   vd =3D vc->cyclic
                                   vc->cyclic =3D NULL
                                   unlock(&vc->lock)
axi_chan_handle_err()
  lock(&vc->lock)
  vd =3D vchan_next_desc(...)
  vd->tx_result.result =3D ...
                                   dmaengine_desc_callback_invoke()
                                     cb->callback_result(..., &vd->tx_resul=
t)
                                       <-- data race on vd->tx_result.result

If a DMA error occurs in the next period while the prior period's callback
runs on another CPU, axi_chan_handle_err() writes vd->tx_result.result
concurrently with the unlocked read in callback_result().  The completed
period's callback can also observe the subsequent period's error status.

Copying vd->tx_result into a local variable under vc->lock in
vchan_complete() before invoking the callback would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dw-axi-fix=
es-v2-0-aab5b5ae0998@rivian.com?part=3D2
