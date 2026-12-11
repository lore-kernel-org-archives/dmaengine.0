Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021141;
	b=ycfU5J7ivlr0P5ZcsOgMq4C1iUZv9S2IBeywLUnUx+Kxofnm7WP5NSHvmshf61F2LE8D
	 arPKdAJrfX0dH7w/xzSOe4CoAwB5bt0FNoV3Nbb2I0NEIozAfTbST4X537wwlRqwqjFLy
	 UgPCKm2aohBaMHnDfsZGEwey5hpXOrjVzfTFfQ+xSEgwGaB/Al5Jw7W/eqXdJHdFpUI3Q
	 fdZiMVJKHFlZCbntvyXkOGasNb9yNR52W8fB9vusmHr174GFI6hdIuiThLkj7vqtifQNO
	 rUP0J3U5Qx/dX2hGoIM1uM1BOxDMY83MBcb/5WpOYEEjq+P+S4YiYo4W1jODr/d+Hjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021141;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4+mEI37feTIseVPUavXsainAg88nwk97dlDatX8eTGs=;
	b=AbN1a74bSkYHRtIza6PrcmUTP2aEp/FIsRWuuKTABcuWzS/LAJzgkVpMJZwe7MLAjJ06
	 1Z9VXCobTzTuNwi7HP2I2IScsjbC+jyOlzHWEWl0TFlR6s9G8Ef5krZNL2S6W6cij3PFE
	 BrVJl1W/gH6/JmxESCMzwFqMsPGB9Tgbb7GvUacwIi1ZhYc5dzfE382v62Oge/yjKc0iq
	 5UB4wQRsdWSB/kT09HNd7iZHbtFTxjDlG2YXApxqyExYIDVIeIcRHl40zAuxDA5oh9MHv
	 7LHNZVhwXGKSa9fg5TKNQSlXYXp8pT8xoB83+XwvV8CNLHCo1rg9vmYNziutrlwwd1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cV7vXFoz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFED606A31A;
	Fri, 11 Dec 2026 20:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cV7vXFoz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48C671F01562;
	Fri, 11 Dec 2026 20:32:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021141;
	bh=4+mEI37feTIseVPUavXsainAg88nwk97dlDatX8eTGs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cV7vXFozARNemcoKdB+GLXXKNIHo6uKrIuXSvK4bS/7JnmMSKSMJ1YxShwmeTEIkE
	 FFc365lXsdADa44yQeCoty/GtXLkeCoh661kIMnb+fCCWF6WZidmD4JeKDkK34Pctk
	 gs7PcLXSRQM0U0R3V4G+SLCqRdpmomC+8ca2fKiW/u56mv8eWuWcp3Y1nfN4UxGh2c
	 vyVlSyHKvTw/CRDm8mbQfj12EAIxYbLAGFL4MENSFUv76EqZFy7BFfvbHML8Q6t2ij
	 x1+6uGXsgjIYZEpL5G9dALExI/7Ow0eDcTqgsFEa6c/2Oy8TC64fCAZXkx214PoVOB
	 pWC11fBChPkDw==
Message-ID: <sashiko-outbox-264547@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 07/20] dmaengine: ti: k3-udma: Add variant-specific
 function pointers to udma_dev
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sai Sree Kartheek Adivi" <s-adivi@ti.com>
Cc: dmaengine@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261212-dma-upstream-v13-v14-7-016c68ce1fba@ti.com>
References: <20261212-dma-upstream-v13-v14-0-016c68ce1fba@ti.com>
 <20261212-dma-upstream-v13-v14-7-016c68ce1fba@ti.com>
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
Date: Fri, 11 Dec 2026 20:32:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dmaengine: ti: k3-udma: unnecessary non-static
  navss_psil_{un}pair() symbols
- [Low] dmaengine: ti: k3-udma: dead NULL checks in
  xudma_navss_psil_pair()/unpair()
--

commit ee6675c24cb4195dc73c2102dacc1fb3a7a35500
Author: Sai Sree Kartheek Adivi <s-adivi@ti.com>

dmaengine: ti: k3-udma: Add variant-specific function pointers to udma_dev

This commit adds variant-specific operation function pointers to struct
udma_dev and updates K3 UDMA call sites to dispatch through them.

> diff --git a/drivers/dma/ti/k3-udma-private.c b/drivers/dma/ti/k3-udma-pr=
ivate.c
> index 624360423ef17..44c097fff5ee6 100644
> --- a/drivers/dma/ti/k3-udma-private.c
> +++ b/drivers/dma/ti/k3-udma-private.c
> @@ -8,13 +8,19 @@
> =20
>  int xudma_navss_psil_pair(struct udma_dev *ud, u32 src_thread, u32 dst_t=
hread)
>  {
> -	return navss_psil_pair(ud, src_thread, dst_thread);
> +	if (ud->psil_pair)
> +		return ud->psil_pair(ud, src_thread, dst_thread);
> +
> +	return 0;
>  }
>  EXPORT_SYMBOL(xudma_navss_psil_pair);
> =20
>  int xudma_navss_psil_unpair(struct udma_dev *ud, u32 src_thread, u32 dst=
_thread)
>  {
> -	return navss_psil_unpair(ud, src_thread, dst_thread);
> +	if (ud->psil_unpair)
> +		return ud->psil_unpair(ud, src_thread, dst_thread);
> +
> +	return 0;
>  }
>  EXPORT_SYMBOL(xudma_navss_psil_unpair);

[Severity: Low]
As reported by Vignesh Raghavendra on v10 [1], are these NULL checks on
ud->psil_pair and ud->psil_unpair needed?  udma_probe() always populates
both callbacks on v1, and k3-udma-glue.c never calls either wrapper on v2.

If guarding the exported wrappers against misuse on v2 is intended,
returning -EOPNOTSUPP would avoid silently reporting success.

> diff --git a/drivers/dma/ti/k3-udma.c b/drivers/dma/ti/k3-udma.c
> index 2fba734616272..fbcf976d7a668 100644
> --- a/drivers/dma/ti/k3-udma.c
> +++ b/drivers/dma/ti/k3-udma.c
> @@ -40,7 +40,7 @@ static const char * const mmr_names[] =3D {
>  	[MMR_TCHANRT] =3D "tchanrt",
>  };
> =20
> -static int navss_psil_pair(struct udma_dev *ud, u32 src_thread, u32 dst_=
thread)
> +int navss_psil_pair(struct udma_dev *ud, u32 src_thread, u32 dst_thread)
>  {
>  	struct udma_tisci_rm *tisci_rm =3D &ud->tisci_rm;
> =20
> @@ -50,8 +50,8 @@ static int navss_psil_pair(struct udma_dev *ud, u32 src=
_thread, u32 dst_thread)
>  					      src_thread, dst_thread);
>  }
> =20
> -static int navss_psil_unpair(struct udma_dev *ud, u32 src_thread,
> -			     u32 dst_thread)
> +int navss_psil_unpair(struct udma_dev *ud, u32 src_thread,
> +		      u32 dst_thread)
>  {
>  	struct udma_tisci_rm *tisci_rm =3D &ud->tisci_rm;

[Severity: Low]
Do navss_psil_pair() and navss_psil_unpair() need to be non-static?
Neither function is referenced outside drivers/dma/ti/k3-udma.c or
exported, and k3-udma-private.c now dispatches through ud->psil_pair and
ud->psil_unpair.

Keeping both functions static like the other callbacks assigned in
udma_probe() avoids exposing them in the global symbol namespace, and
their declarations in drivers/dma/ti/k3-udma.h can be dropped.

[1] https://lore.kernel.org/r/179058477448.77164.15500980311968373733.b4-re=
view@b4

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-dma-upstre=
am-v13-v14-0-016c68ce1fba@ti.com?part=3D7
