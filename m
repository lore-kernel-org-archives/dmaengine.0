Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619727;
	b=t6E1jJINg0graLBqYVU2y9VKguHHL/Rn6DlKZFwXfgI4skYWRZr1a5G9WBWhW4dVVGg9
	 NY12FZegCy6Z8Fjz/LQtaIQYc5bPzHcGe9k6pysOdgKP63PNIf0V1+M1oU6X1SidnLC6T
	 c+mHfdZm9xQIf3/BgyZYfp00D+rVu+L6G9eV2moLDSzTA9hU93DPENNdXIFD4s/p99CdT
	 1uNl0CkfCifTQy+8TZo4NOnSLoQ+4ccBcnrylCIyX9L3v88+RagWs+83DAqmnV3emDG4C
	 lsXBbGxSROWbq9ojc5v5YcD7045prjagVdCSEVDSWzcCki53nIkJguhg62SLJJsM8lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619727;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KOusaeC/fSSfIOaLsXj6xxHutp+CpmOIN+WrTGWPSRQ=;
	b=wh7FYR/b1bnvi0QhdyhmqJcdqk3ey24iKdvU/gN+tUefEEOPs/LZkFSkBl6X5wSjeMOs
	 ncoWqub2Xci/NyktJhtBFow0iD/D7ZIYjfVT31Itfrmxo1Qi4yJEJMXc40q5M3n8pUMi/
	 418HfjCKBGo5PQl1x7T/TTiMCVfOTF5ZOMuT8SuiLaAjIw6uA488G1SuXoGvi1QIB2oBd
	 ndmPVBqOeH4R9fLUidBdGR5tBrSjvETYq08lvPQcNSWrpQVDyMTbyfzEWSQO8SlcOmgmW
	 LGRKtBm+9JqD9SBkivqDpqZfW/tpLVXe06cmvKAYFrp/ZDTqF9SzakythSM11dDPBRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9cYDRSP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB17606A33D
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 18:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9cYDRSP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E4A31F000D9;
	Fri, 18 Dec 2026 18:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619726;
	bh=KOusaeC/fSSfIOaLsXj6xxHutp+CpmOIN+WrTGWPSRQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c9cYDRSPhTyR7GS5VEdyTsskNSeG5GNrqSSGa7u9mV7YIE7wc7GESV1GRo3eWjoT+
	 tYnfkCfRbuVpsQsvGvhe7C3SNm3DORUW3hFSzni1nF3zSRYu++xDHfC5XEaX/nsro9
	 S53nIzvTXZjGj9mTDgW45KolWSTXBWve2m5qM3xXYFynLCp5MBCRBVso9rNp2rbMV6
	 ck0wAtZhsM2PiviJ7oEGR666Cs8SVNjUWgIZKAq7tdJ6uEGGTNrjdodHZMyT7SNEMN
	 9dPMwNIMXZ6zrZ48JKhhi3gMC6sRC5RJcGLL+h/wf0dVAMEUqRQkBVpIz/HWbzxdzy
	 6WA3JQhYfvbFQ==
Message-ID: <sashiko-outbox-278448@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] dmaengine: dw-axi-dmac: Report failed transfers
 in the descriptor result
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roland Dreier" <rolanddreier@rivian.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218-dw-axi-fixes-v3-2-0ef4bc58e0d7@rivian.com>
References: <20261218-dw-axi-fixes-v3-0-0ef4bc58e0d7@rivian.com>
 <20261218-dw-axi-fixes-v3-2-0ef4bc58e0d7@rivian.com>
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
Date: Fri, 18 Dec 2026 18:48:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: dw-axi-dmac: data race on chan->cyclic in
  axi_chan_handle_err()
--

commit c8403b51f83abc08b665799ddf4cc96663f61049
Author: Roland Dreier <rolanddreier@rivian.com>

dmaengine: dw-axi-dmac: Report failed transfers in the descriptor result

This commit updates axi_chan_handle_err() to populate vd->tx_result.result
based on the error interrupt status for non-cyclic transfers before complet=
ing
the cookie.

> diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma=
/dw-axi-dmac/dw-axi-dmac-platform.c
> index 0b27ad4798af2..d59bebd36daef 100644
> --- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> +++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> @@ -1083,6 +1083,16 @@ static noinline void axi_chan_handle_err(struct ax=
i_dma_chan *chan, u32 status)
>  		axi_chan_name(chan), vd->tx.cookie, status);
>  	axi_chan_list_dump_lli(chan, vd_to_axi_desc(vd));
> =20
> +	/* A cyclic period callback may still be reading vd->tx_result. */
> +	if (!chan->cyclic) {
> +		if (status & (DWAXIDMAC_IRQ_SRC_DEC_ERR | DWAXIDMAC_IRQ_SRC_SLV_ERR))
> +			vd->tx_result.result =3D DMA_TRANS_READ_FAILED;
> +		else if (status & (DWAXIDMAC_IRQ_DST_DEC_ERR | DWAXIDMAC_IRQ_DST_SLV_E=
RR))
> +			vd->tx_result.result =3D DMA_TRANS_WRITE_FAILED;
> +		else
> +			vd->tx_result.result =3D DMA_TRANS_ABORTED;
> +	}

[Severity: Medium]
Does reading chan->cyclic here race with dw_axi_dma_chan_prep_cyclic()?

chan->cyclic is not protected by chan->vc.lock: dw_axi_dma_chan_prep_cyclic=
()
sets chan->cyclic =3D true without taking any lock before the descriptor is
submitted.  If a cyclic descriptor is prepared while a non-cyclic transfer =
is
still active and hits an error IRQ:

CPU0                              CPU1
dw_axi_dma_chan_prep_cyclic()     dw_axi_dma_interrupt()
  chan->cyclic =3D true               axi_chan_handle_err()
                                      spin_lock_irqsave(&chan->vc.lock, ...)
                                      vd =3D vchan_next_desc(&chan->vc)
                                      if (!chan->cyclic)  <-- data race

In addition to the data race, CPU1 can observe chan->cyclic as true for the
in-flight non-cyclic descriptor, skip updating vd->tx_result.result, and
report DMA_TRANS_NOERROR for the failed transfer.

Checking an immutable per-descriptor field such as
!vd_to_axi_desc(vd)->period_len instead would avoid reading chan->cyclic he=
re.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dw-axi-fix=
es-v3-0-0ef4bc58e0d7@rivian.com?part=3D2
