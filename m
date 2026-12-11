Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022152;
	b=klFUB/pu82TcYQ3l+P1i+F929zVSXuty8Vv+whNCC/CSHY7VzfGGRq30z4KQglIDnOt5
	 T4sgaiU0oNaksqMCyk+TT10t/HpcmMHk5q7jrpaNeVrlvW6SJMFB3hz6kPBXkf8fEoujN
	 9d3fvBLXoNf30DoHDurhjIGCOSj1GA3MCB9IhOLSf/KNwNIFj3zjJrTLHj84Iod+9rCcc
	 yp0U/Db1HvMhbwE6QTJ05oq3c6dWmmKpCV+GOaGixhc8yNZI5+ChcH6Ubf2Cl6fQSEIS5
	 /s5vpEHbKQ+ryi2ublqhY5hDnSoLh1bqAA6tG8ui8mDRBLcVxaTD4bE+O44ooHyKCrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022152;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iQgbBzVDg+5SWCAuNrbnYNjg2u9Dj7P9+q2n0RmQAN4=;
	b=lxtYV+YGlEB+jI4+tDE8wTaWzLMxQXp+DE/qlCmXS9l366aP50adZrg4FqtBVXh2ZqME
	 ojQf/kgWr1wXN3xFCMzRT43SneRSdMApiINCe2tgaBhH0jTTs4yEau/B5CXDQ6cZn+CkU
	 iFNrb4kvQqqQjJhedgoXjPs64Wr3Y12hh7KVX+8r/aG0rDi2LgJQAEhPvrNNLRiCfRsil
	 CAG3utF/d6DPPaMJZGZHUYBynMfSE9TIhuXMJvaJM5OnhkcV9dZj5dIyfSWjLYMEMD8yI
	 IAd0UG7NfzRKLi3luS/jjyNaGNp0czSuy2GvOBAb8BBmP94y6VjK/8eYyQPgoJ85jCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+i6k96t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C375B606A698;
	Fri, 11 Dec 2026 20:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+i6k96t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55ADF1F01563;
	Fri, 11 Dec 2026 20:49:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022152;
	bh=iQgbBzVDg+5SWCAuNrbnYNjg2u9Dj7P9+q2n0RmQAN4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i+i6k96tdJnbNaTu+B+Qr0X3X4jTs5Hd87FHkJf3itJHZOmFi9UWb3M8ptklNO4O2
	 DppkDXerotQ1stkbsEo6VN5X8LRs2xgqbr+YGA/g7wcJOy8O26HTQn+KSh+b4v4j6u
	 3+vljnt38u+ec6Hac+MKebmmbbfzoZJk9n+0OpvIOMWweKqJ8GShpFUWkPLAj5zEah
	 84QhMfUBB+7c1Ibpd7hBArUZaeWREqfbRpybLjnBPjPKDEG040EXcxG12EpWbjaW58
	 y13PCMn2lu4HdfnssLcu4NuFTedbv8PRHPQd042TRRtAnkbO9+I4u0YnVKIyqUXzCa
	 M7TNEU1/fAS3g==
Message-ID: <sashiko-outbox-264581@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 19/20] dmaengine: ti: k3-udma-v2: Update glue layer
 to support PKTDMA V2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sai Sree Kartheek Adivi" <s-adivi@ti.com>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261212-dma-upstream-v13-v14-19-016c68ce1fba@ti.com>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
 <20261212-dma-upstream-v13-v14-19-016c68ce1fba@ti.com>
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
Date: Fri, 11 Dec 2026 20:49:11 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dmaengine: ti: k3-udma-glue writes PEER_RT_EN on PKTDMA V2 in
  disable paths
- [Medium] dmaengine: ti: k3_udma_glue_cfg_rx_chn() writes TX-only bits
  to RX RT_CFG
- [Low] dmaengine: ti: k3-udma-v2: unused IRQ includes and inaccurate
  commit message
- [Low] dmaengine: ti: k3-udma-glue breaks xudma_*() encapsulation for
  PKTDMA V2
--

commit 594e926fdddfc9a16e0efc390bea0f9f8ba1bbab
Author: Sai Sree Kartheek Adivi <s-adivi@ti.com>

dmaengine: ti: k3-udma-v2: Update glue layer to support PKTDMA V2

This commit updates the K3 UDMA glue layer to support PKTDMA V2 without
TISCI by programming channel and RX flow configuration registers directly
and using hardware autopair and teardown sequences.

> diff --git a/drivers/dma/ti/k3-udma-glue.c b/drivers/dma/ti/k3-udma-glue.c
> index d25f8f46a4301..681e084f8893e 100644
> --- a/drivers/dma/ti/k3-udma-glue.c
> +++ b/drivers/dma/ti/k3-udma-glue.c

[ ... ]

> @@ -528,21 +546,39 @@ int k3_udma_glue_enable_tx_chn(struct k3_udma_glue_=
tx_channel *tx_chn)
>  {
>  	int ret;
> =20
> -	ret =3D xudma_navss_psil_pair(tx_chn->common.udmax,
> -				    tx_chn->common.src_thread,
> -				    tx_chn->common.dst_thread);
> -	if (ret) {
> -		dev_err(tx_chn->common.dev, "PSI-L request err %d\n", ret);
> -		return ret;
> -	}
> +	if (tx_chn->common.udmax->match_data->version =3D=3D K3_UDMA_V1) {
> +		ret =3D xudma_navss_psil_pair(tx_chn->common.udmax,
> +					    tx_chn->common.src_thread,
> +					    tx_chn->common.dst_thread);
> +		if (ret) {
> +			dev_err(tx_chn->common.dev, "PSI-L request err %d\n", ret);
> +			return ret;
> +		}
> =20
> -	tx_chn->psil_paired =3D true;
> +		tx_chn->psil_paired =3D true;
> =20
> -	xudma_tchanrt_write(tx_chn->udma_tchanx, UDMA_CHAN_RT_PEER_RT_EN_REG,
> -			    UDMA_PEER_RT_EN_ENABLE);
> +		xudma_tchanrt_write(tx_chn->udma_tchanx, UDMA_CHAN_RT_PEER_RT_EN_REG,
> +				    UDMA_PEER_RT_EN_ENABLE);
> =20
> -	xudma_tchanrt_write(tx_chn->udma_tchanx, UDMA_CHAN_RT_CTL_REG,
> -			    UDMA_CHAN_RT_CTL_EN);
> +		xudma_tchanrt_write(tx_chn->udma_tchanx, UDMA_CHAN_RT_CTL_REG,
> +				    UDMA_CHAN_RT_CTL_EN);
> +	} else {

[Severity: Medium]
Should k3_udma_glue_disable_tx_chn() and k3_udma_glue_disable_rx_chn() also
guard their UDMA_CHAN_RT_PEER_RT_EN_REG writes on K3_UDMA_V1?

On PKTDMA V2, hardware autopair manages peer enable/disable and
udma_v2_reset_chan() only clears UDMA_CHAN_RT_CTL_REG.  Without the guard,
both disable functions unconditionally write 0 to
UDMA_CHAN_RT_PEER_RT_EN_REG on V2, including during am65_cpsw_nuss probe
before channels have been enabled or autopaired (and after
UDMA_CHAN_RT_CTL_REG has already been cleared in
k3_udma_glue_disable_tx_chn()), risking PSI-L peer access timeouts or
unintended peer state changes.

k3_udma_glue_dump_tx_rt_chn() and k3_udma_glue_dump_rx_rt_chn() also
unconditionally read UDMA_CHAN_RT_PEER_RT_EN_REG when debug logging is
enabled.

[ ... ]

> @@ -728,11 +773,24 @@ static int k3_udma_glue_cfg_rx_chn(struct k3_udma_g=
lue_rx_channel *rx_chn)
>  	req.rx_chan_type =3D TI_SCI_RM_UDMAP_CHAN_TYPE_PKT_PBRR;
>  	req.rx_atype =3D rx_chn->common.atype_asel;
> =20
> +	if (!tisci_rm->tisci) {
> +		u32 val =3D 0;
> +
> +		if (!rx_chn->common.epib)
> +			val |=3D UDMA_CHAN_CFG_FILT_EINFO;
> +		if (!rx_chn->common.psdata_size)
> +			val |=3D UDMA_CHAN_CFG_FILT_PSWORDS;
> +
> +		xudma_rchanrt_write(rx_chn->udma_rchanx, UDMA_CHAN_RT_CFG_REG, val);
> +
> +		return 0;
> +	}
> +

[Severity: Medium]
Are UDMA_CHAN_CFG_FILT_EINFO and UDMA_CHAN_CFG_FILT_PSWORDS valid bits for
an RX channel's UDMA_CHAN_RT_CFG_REG?

Across the TI DMA definitions (such as TISCI_UDMA_RCHAN_VALID_PARAMS vs
TISCI_UDMA_TCHAN_VALID_PARAMS), FILT_EINFO and FILT_PSWORDS are TX-only
channel configuration fields, while RX EINFO and PSINFO presence are
configured per-flow in UDMA_RX_FLOWRT_RFA (which k3_udma_glue_cfg_rx_flow()
and pktdma_v2_alloc_chan_resources() already program).  Writing those TX
bit positions into RX UDMA_CHAN_RT_CFG_REG when epib is false or
psdata_size is 0 risks misconfiguring unrelated RX channel settings.

Also, unlike k3_udma_glue_cfg_tx_chn() and k3_udma_glue_cfg_rx_flow(),
k3_udma_glue_cfg_rx_chn() zeroes and populates the entire TISCI req struct
before checking !tisci_rm->tisci.

[ ... ]

> @@ -781,8 +839,11 @@ static int k3_udma_glue_cfg_rx_flow(struct k3_udma_g=
lue_rx_channel *rx_chn,
>  	}
> =20
>  	if (xudma_is_pktdma(rx_chn->common.udmax)) {
> -		rx_ringfdq_id =3D flow->udma_rflow_id +
> +		if (tisci_rm->tisci)
> +			rx_ringfdq_id =3D flow->udma_rflow_id +
>  				xudma_get_rflow_ring_offset(rx_chn->common.udmax);
> +		else
> +			rx_ringfdq_id =3D flow->udma_rflow_id;
>  		rx_ring_id =3D 0;
>  	} else {
>  		rx_ring_id =3D flow_cfg->ring_rxq_id;

[Severity: Low]
Should xudma_get_rflow_ring_offset() return 0 for K3_UDMA_V2 instead of
bypassing it here with an if (tisci_rm->tisci) check?

On PKTDMA V2, udma_v2_probe() allocates a single unified ring array of size
ud->rflow_cnt, so xudma_get_rflow_ring_offset() currently returns an
incorrect offset (ud->tflow_cnt) on V2 and this check conflates hardware
ring layout with TISCI presence.

Similarly, this patch reaches directly into udmax->match_data->version in
six places across k3-udma-glue.c instead of adding an xudma_*() helper in
k3-udma-private.c alongside xudma_is_pktdma().

> diff --git a/drivers/dma/ti/k3-udma-private.c b/drivers/dma/ti/k3-udma-pr=
ivate.c
> index dcc70888c6bf3..bbca0e8bf7299 100644
> --- a/drivers/dma/ti/k3-udma-private.c
> +++ b/drivers/dma/ti/k3-udma-private.c
> @@ -3,6 +3,10 @@
>   *  Copyright (C) 2019 Texas Instruments Incorporated - http://www.ti.com
>   *  Author: Peter Ujfalusi <peter.ujfalusi@ti.com>
>   */
> +#include <linux/irq.h>
> +#include <linux/irqchip.h>
> +#include <linux/irqdomain.h>
> +#include <linux/interrupt.h>
>  #include <linux/of.h>
>  #include <linux/of_platform.h>

[Severity: Low]
Are these four IRQ headers used anywhere in k3-udma-private.c?

None of the symbols in this file require them, and k3-udma-private.c is
textually included at the bottom of k3-udma-common.c after MODULE_LICENSE.
The commit message also lists "Direct IRQs" as one of the updates, even
though direct IRQ lookup was already added in commit "dmaengine: ti:
k3-udma-v2: Add support for PKTDMA V2" and this patch makes no functional
IRQ changes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-dma-upstre=
am-v13-v14-0-016c68ce1fba@ti.com?part=3D19
