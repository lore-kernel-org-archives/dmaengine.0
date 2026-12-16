Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399601;
	b=xWuQHyRH/z/FdHRbE164l33ou0zfRaak629uj3ECanNAXA0sT7caRXRlDhym/DotWAVG
	 VYyrOGr7isoHCEqQIaGQowaF+WPc+o2lwD3Eny7JbD73DGDUw3DHMaRdlZsf7+G+5WeAX
	 zhUyTscArlBIeJ1XBcsPY3LGTABdLlJX0XMHFJPJs5L+VWDVF6YFcV7WRcq2Q3yoLKaPF
	 wJOd7xfcLZtAPCH1VFreLDSJnn1YOXbPi+7RONSyUWJ21R1S7qb+FB/56IoAgmKjpnKQ9
	 o3mnEt9uoZc0UljN8g+0q3+WFgDJL0T593qpTxje4hwQ7XJh0xuP7S8XqpbzrAYWGUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399601;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ddZ2Hfi5yL7e3d0YucIJKVsv7B5kRM9p66gEaMiPgYU=;
	b=NRFyE6EhaWXpZEuqTaCZaflLO7T8e6BfCuFAItKgVjdgnj8ekl4KzoX+VMF1t7WbbvMh
	 JCNHLut7uAzOQ6RQU8sJnVSdOYKqLik/75elxRwCy0T+V0lrUBfz4jPPmh3vPGnJhLPUu
	 994+Lwg3m6Nfbkuki28lC2vKTmL6SNIiWUCHCOSKwjkWoFv5qGw5C4PoSM8lu2f+MQPD2
	 xoIuZaTapnkAbhmxN1hQZJFUAbshXkwFLeP062X2nzIWGtKjyBpKz4IzpT9RNH1wCefOF
	 voZmgPDS3mDGvT7Y6QkYjrk+CoBq8PXOrvapPVHG6O7ywxWtZEdMwGMQ3t8gLGJMlTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhtjpT2e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3D3606A31F
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 05:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhtjpT2e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE37C1F00936;
	Wed, 16 Dec 2026 05:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399600;
	bh=ddZ2Hfi5yL7e3d0YucIJKVsv7B5kRM9p66gEaMiPgYU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UhtjpT2eefwD3qiffBcL8irDsiGrfiH7Sojbt9up/1vVKx5lwLewTr3jj4i1kmLN4
	 VPaAha51IqVTj/JBCP6dCkJOy/YVsRM1mMBeNAi2WjATfcewFTAWuAFkDW1KZVM/Ga
	 eMPTaMWgxGcu18V8tVfHieZ0DDqmRcLULq8zFxsw4CupE8u354uLX+JbaZouIjowUq
	 iM7HMn8A/JwKzq8rUYDBvKNj0Yh7PDi+8Gzb7tFlAMKG1A0UB1ExRGRoaCK+C/+bV7
	 /XtMBS6+DmP3VDp2sEV2M5cfsjnDGrXG8HIXf/kJjvg+b6kQYDAJrof3M5j0I0EMLS
	 sbWtFkOUt35nQ==
Message-ID: <sashiko-outbox-272186@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 6/9] dmaengine: dw-axi-dmac: retain descriptors
 until callbacks drain
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-6-ee1f07a2d5fc@gmail.com>
References: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
 <20261215-submit-dw-axi-dma-stop-pause-v1-v10-6-ee1f07a2d5fc@gmail.com>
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
Date: Wed, 16 Dec 2026 05:40:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] dmaengine: dw-axi-dmac: async terminate leaks non-cyclic
  descriptors
- [Medium] dmaengine: dw-axi-dmac: APB handshake not restored for
  retained descriptors
--

commit 3300d7e5ecc0eff2a24d9d04ab00095bcbf73ab3
Author: James Hilliard <james.hilliard1@gmail.com>

dmaengine: dw-axi-dmac: retain descriptors until callbacks drain

This commit switches dma_chan_terminate_all() to
vchan_terminate_engine_owned_descriptors(), placing engine-owned descriptors
on vc.desc_terminated for vchan_synchronize() to free while leaving prepared
descriptors on vc.desc_allocated.

Link: https://lore.kernel.org/r/tencent_C00D995A9F70206DFD1330DCB1222EEBCB0=
7@qq.com/
Link: https://lore.kernel.org/r/YT6PR01MB63707769A78186335441B06879D87F2@YT=
6PR01MB637077.CANPRD01.PROD.OUTLOOK.COM/

> diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma=
/dw-axi-dmac/dw-axi-dmac-platform.c
> index 05db8b191bd76..3ea291e8a5530 100644
> --- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> +++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c

[ ... ]

> @@ -1219,7 +1218,13 @@ static int dma_chan_terminate_all(struct dma_chan =
*dchan)
>  		if (chan->direction =3D=3D DMA_MEM_TO_DEV)
>  			dw_axi_dma_set_byte_halfword(chan, false);
> =20
> -		vchan_get_all_descriptors(&chan->vc, &head);
> +		/*
> +		 * A running cyclic callback can still reference a descriptor
> +		 * moved to desc_completed on error. Defer freeing the whole
> +		 * list until vchan_synchronize() drains callbacks.
> +		 */
> +		vchan_terminate_engine_owned_descriptors(&chan->vc, NULL,
> +							&chan->vc.desc_terminated);

[Severity: Medium]
Can submitting a retained descriptor after termination stall on platforms
with APB wrapper registers?

dma_chan_terminate_all() still calls dw_axi_dma_set_hw_channel(chan, false)
just above, clearing DMAC_APB_HW_HS_SEL_0 to UNUSED_CHANNEL.  Unlike
dw_axi_dma_set_byte_halfword(), dw_axi_dma_set_hw_channel(chan, true) is
only called in the prep paths and never in axi_chan_block_xfer_start().

If a client prepares a slave or cyclic descriptor before termination and
submits it afterward, the channel starts with its hardware handshake
disconnected and stalls.  Calling dw_axi_dma_set_hw_channel(chan, true) in
axi_chan_block_xfer_start() would restore it for retained descriptors.

[ ... ]

> @@ -1234,8 +1239,6 @@ static int dma_chan_terminate_all(struct dma_chan *=
dchan)
>  		return ret;
>  	}
> =20
> -	vchan_dma_desc_free_list(&chan->vc, &head);

[Severity: High]
Does deferring all engine-owned descriptors to vc.desc_terminated leak
non-cyclic descriptors across repeated dmaengine_terminate_async() calls?

vchan_complete() detaches non-cyclic descriptors onto its local list under
vc.lock and frees them itself, so any non-cyclic descriptor still on
desc_submitted, desc_issued, or desc_completed cannot be referenced by a
running callback.

Clients such as 8250_dma call dmaengine_terminate_async() on every UART RX
timeout in serial8250_rx_dma_flush() without synchronizing until port close.
Those unfreed descriptors keep chan->desc_pool growing via GFP_NOWAIT
coherent allocations until axi_desc_get() fails and UART RX drops to PIO.

Collecting into a local list, moving only cyclic descriptors onto
vc.desc_terminated, and freeing the rest with vchan_dma_desc_free_list()
would avoid retaining non-cyclic descriptors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-dw-=
axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com?part=3D6
