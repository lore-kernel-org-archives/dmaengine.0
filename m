Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910079;
	b=UfZAbHGwJwLHZJX9rZr5uxRyYSjDtJuUXcw1Xw0MxGC4KzrbPTcnLAnr/JvftyzrHLOH
	 7lRSeikNEjrZMJNMsomP5KR0O52augimhQaiLMNlQJkhkYN13njxuFP/oFFwVxT+ExD89
	 yKgIDX2+AwJyNFL3H6G1lUm24Vw4C9ox3dsY4o1OIVvCzQ7N1MRC4H3/mRasQES+64sTB
	 u5HQBHJU3x+EH4nX1bpoyftMqB3THyFvvMPYzPhq7QerkXsdt135Gef4vxquDVqdlzC0z
	 trBYKO3/hbkLQ5URylZvx+6YprCwypKh/lOGmIVtiPlbFzCuv4IBUeXGJW0ulfVaOXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910079;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tNceCj0LLBwxobaD91tN1VTNdtmDkxc76E0yq8NbV5M=;
	b=fI81RaUos6y3D52jhCNuJAzFH3n0A0fkFlA+yXop2HFcPDeX9RjR6fyofCTMk7VeY3+h
	 BrYYfns20d859cvcg2SPGS6ANIUfE7kwTMoMNsKwvNtICdJqfgAKQp0duqT1nZ9vAhWZ9
	 RismnQhZTERtFhTjHdJi3goaj8CghmwLldCDFMgYlhNO8yHFNHc4hI9UqzWgguF4TuFmu
	 SLu+x4xukSUOY4D6QdWd3o+Nx+G3TPrerWGaVojcMpVXRGa1pPi6p2Hj+WgGlHDU0hw2n
	 4gLJr1azMWtXsYxNXkqEN4yPolnTLsEEqcXuNbfZVXhq4jFuHHxFi9O4rE9gSrdNnCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+QuV1gM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF9D606A31A
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 03:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+QuV1gM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42A921F000DA;
	Tue, 22 Dec 2026 03:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797910079;
	bh=tNceCj0LLBwxobaD91tN1VTNdtmDkxc76E0yq8NbV5M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F+QuV1gMxRI2LXCsHo+1pVaYuIuYBa/JV1uw3qLs5LdcOWMfOD5b+N3zQgoqq3Gcz
	 31rfumAi2kpD8uIRr/Pl77J/icCjbbLPY9KKVWSvJ/CohJZD+OQYm4pAdGedllIll5
	 7YSdJTr+y4y31tPv2yyKjuw4fVISdlE/yzkaQqSG7/KZkMYHG8Q9wdH8D6X/XluVUe
	 QuwYhYmMUFhxRTls5Tp5/bGnJRkQoq0XKTNBvOZoARCzOFEgdKEeJtBev5dKmWuiun
	 ORJiuYp90X+jwpv8bloiT0v1AWh/+HWTv1bE0NGUWd7HFDPDR68n9h8LBjGuwH+oo1
	 QRhX5BNVm9YFA==
Message-ID: <sashiko-outbox-283695@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/2] i2c: i2c-qcom-geni: use GPI immediate DMA for
 short writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xueyao An" <xueyao.an@oss.qualcomm.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261222-b4-i2c-imm-dma-v2-v1-2-1037500e2a26@oss.qualcomm.com>
References: <20261222-b4-i2c-imm-dma-v2-v1-0-1037500e2a26@oss.qualcomm.com>
 <20261222-b4-i2c-imm-dma-v2-v1-2-1037500e2a26@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 03:27:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] i2c: qcom-geni: zero-length writes program unmapped DMA TRE
  in geni_i2c_gpi()
--

commit f16a2ef81d1ac9ec5d0f7155bbd9eeb0a12dcb78
Author: Xueyao An <xueyao.an@oss.qualcomm.com>

i2c: i2c-qcom-geni: use GPI immediate DMA for short writes

This commit embeds short TX writes of up to 8 bytes into the GPI TRE using
immediate DMA mode instead of mapping a DMA buffer.

> diff --git a/drivers/i2c/busses/i2c-qcom-geni.c b/drivers/i2c/busses/i2c-=
qcom-geni.c
> index d2f5055b0b108..1c0d02c9030f5 100644
> --- a/drivers/i2c/busses/i2c-qcom-geni.c
> +++ b/drivers/i2c/busses/i2c-qcom-geni.c

[ ... ]

> @@ -648,6 +650,16 @@ static int geni_i2c_gpi(struct geni_i2c_dev *gi2c, s=
truct i2c_msg msgs[],
>  		goto skip_tx_dma_map;
>  	}
> =20
> +	/*
> +	 * For short TX writes (up to 8 bytes), embed the data directly in the
> +	 * TRE (immediate DMA mode) to avoid the IOMMU map/unmap overhead.
> +	 */
> +	if (op =3D=3D I2C_WRITE && msgs[msg_idx].len <=3D sizeof(peripheral->im=
m_data)) {
> +		peripheral->imm_len =3D msgs[msg_idx].len;
> +		memcpy(peripheral->imm_data, msgs[msg_idx].buf, msgs[msg_idx].len);
> +		goto skip_tx_dma_map;
> +	}

[Severity: Medium]
Can a zero-length write take this branch and program an unmapped DMA TRE?

Because geni_i2c_probe() sets no adapter quirks, a zero-length write (for
example from i2cdev_ioctl_rdwr()) can reach geni_i2c_gpi().  Previously,
i2c_get_dma_safe_msg_buf() returned NULL for len =3D=3D 0 and the transfer =
failed
with -ENOMEM.

With this change, len =3D=3D 0 leaves peripheral->imm_len at 0, calls memcp=
y()
with a potentially NULL buf, and jumps to skip_tx_dma_map with addr =3D=3D =
0.
gpi_create_i2c_tre() then takes the non-immediate path and programs a
TRE_TYPE_DMA with unmapped address 0 and length 0, risking an IOMMU fault.

Checking msgs[msg_idx].len > 0 here avoids this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-i2c-imm=
-dma-v2-v1-0-1037500e2a26@oss.qualcomm.com?part=3D2
