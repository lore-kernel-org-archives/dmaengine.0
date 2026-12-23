Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042756;
	b=d+VbyB13lpGKq6u6/trjPtCLTaXO7OakIhQ2Qhkb/fqagUTceo5wPZbhl+rC66ud+HBc
	 kcJF/uqMYIkJxGwlUwfPdgpGrc3NhOGm8iHRLGFkAZysnMkxpTmmv1BTbxTv0VMH8T0Lt
	 u94nwjtflyk68a88Bw526Py4D9/fs2NjS0Zj8pYu0YhwLO1YY8cAKNBo5F5ugGiQcRDxS
	 AMA7HjRL0iNQ909nXyeVzHPEP+b1VcWKOPUPEjCNmpfPIuVlMdr7HGhvBo3PORO/AtHgq
	 x384gBXbyNx3bMB83oM1Te7dA0wATUPR3Z/LHb+djbc7PGc7NiQcCJUcUB5Be7ndv1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042756;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EP75QOmIfF00dZqe33SfXJXhttQMVLcsRYCSzfxvlIk=;
	b=eav/d9VczjdO7BJOyuciyqm9wgZLLfOy6oC2WTPYWya888nCHp43gma8oaacXVO0i8p7
	 U/Q8tQGGFPSTgftTFH22+iON4PrwDFgEe7yNsra6M8bB7zRAiJ456Bzcv0zQKMsVEekpb
	 /h7SwM3jU15h9UuOmxGCysvqwedNIQq9Y1BJ2skkNNG1p9OI2SV6teIMrbEKlYFH8BhHr
	 U/aRFuKa/HpkWKn1utaxNYleWr9Uvy+eNknpuEYld/9YnL+4eaxDvmPNCK17J79pDLiCB
	 wOq68cXlhtToQAM4gJxW5boT+crBPHenugFeXHp4X2AzcjJtxQ/osgu0r3SITbzTGcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kl3G2bf0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A286606A31A
	for <dmaengine@vger.kernel.org>; Wed, 23 Dec 2026 16:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kl3G2bf0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A5651F000DE;
	Wed, 23 Dec 2026 16:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042756;
	bh=EP75QOmIfF00dZqe33SfXJXhttQMVLcsRYCSzfxvlIk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kl3G2bf0conYEs5z3neHUXS/WutXDh9RecYdMiqulPKf7srQcTWd5Jrg0Mkf1hWXu
	 oqXSiEq38G22+PdHO1ke3QDRznJvaVenYzeZ6403Fc3xhVC/iDqix/CvWFnRgUjr/y
	 pNWVTA8Gq8/66bHfjkpPC5pKd0ZdXXn9IiJJRmRYrkr9z6YgIsz1cFnECjxOUZ0Avr
	 DY8q9E2Pa5XJkIDQ9diaA3fRu5moIotmj507CMfjjJNtYt5IDe6kj1f/tgmwhg7IxS
	 L14BO1BjrmlnJBSegibYnVBNKK0GKPjFOI/6nFOpGSiFc9nz2Us12YdM6CR/KYhQd2
	 7Itjlo6nCfYGw==
Message-ID: <sashiko-outbox-286368@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dmaengine: sh: rz-dmac: calculate residue using
 CRSA/CRDA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261223-tm-ssgrlpcsrc-3223-overrun-audio-v1-1-66a05e245434@bp.renesas.com>
References: <20261223-tm-ssgrlpcsrc-3223-overrun-audio-v1-1-66a05e245434@bp.renesas.com>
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
Date: Wed, 23 Dec 2026 16:19:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: rz-dmac: 32-bit CRSA/CRDA wrap to zero fails residue
  range check
--

commit 887786c3a1b496a6806ad9933249c0a059018925
Author: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>

dmaengine: sh: rz-dmac: calculate residue using CRSA/CRDA

This commit replaces CRTB with CRSA/CRDA when calculating the remaining
bytes in the current LM descriptor in rz_dmac_calculate_residue_bytes_in_vd=
().

> diff --git a/drivers/dma/sh/rz-dmac.c b/drivers/dma/sh/rz-dmac.c
> index adad6e34d16bb..576b0d5e7ee76 100644
> --- a/drivers/dma/sh/rz-dmac.c
> +++ b/drivers/dma/sh/rz-dmac.c

[ ... ]

> @@ -943,6 +945,24 @@ static u32 rz_dmac_calculate_residue_bytes_in_vd(str=
uct rz_dmac_chan *channel,
>  			return 0;
>  	}
> =20
> +	/*
> +	 * Calculate the bytes remaining in the current LM descriptor from the
> +	 * address that advances during the transfer.
> +	 */
> +	if (lmdesc->chcfg & CHCFG_DAD)
> +		start =3D lmdesc->sa;
> +	else
> +		start =3D lmdesc->da;
> +
> +	residue =3D lmdesc->tb;
> +
> +	/*
> +	 * Only take progress into account if CRSA and CRDA are in range based
> +	 * on CRLA.
> +	 */
> +	if (craddr >=3D start && craddr - start <=3D lmdesc->tb)
> +		residue -=3D craddr - start;

[Severity: Low]
Can this range check reject a completed transfer when a 32-bit DMA buffer
ends at 0xffffffff?

On RZ SoCs with RAM spanning the 4 GiB boundary (such as RZ/G3E), the page
at 0xfffff000..0xffffffff is valid 32-bit DMA memory.  When the final beat
wraps the 32-bit CRSA/CRDA register to 0, craddr >=3D start is false and the
residue jumps back to lmdesc->tb instead of 0.

Relying on unsigned subtraction alone (craddr - start <=3D lmdesc->tb)
handles the wraparound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-tm-ssgrlpc=
src-3223-overrun-audio-v1-1-66a05e245434@bp.renesas.com?part=3D1
