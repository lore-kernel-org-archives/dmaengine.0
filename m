Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744944;
	b=qffAdNXPv2VsW42Bzfk3iFzmzzfnlaG2fqzA68jcO5NVdNE4uC3uVAb12x7JnNhXehWq
	 t1MJL2V19m3BXjJcpJzp4cBRcEwr5MHH5w8sB+R1HSDrTSLBBcarq5UdZJdk4ovAsOU+1
	 BwR6Gy9I9nXD1/Hkx3DVKrslfQ2oL7FxstjHDrV+hKQE2c1Uir+kZ9j1xn7+wKZGFg1v/
	 CiNUaBQrnR1Q07PE2K0cqpXpoU/FpjbafNAFUwex7YcVcy83PO2yKppu5NznyprKcdIW/
	 UzxExXN8b5QytLrioBESD/X+xpJxQtwgX8pPDxQmddnBx1LrThNfhmhCW9zKHRCjY4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YhPIoRBPSiWJ80atLxxRijCheoO2WfNSropUE3zPWg8=;
	b=3ALKVx97qs7qo+g7nrvs85gYFncE0+BaQsfiugMACHHZd4K6VB6L7RvXXRYOboW85HGU
	 ZjNEy7XhpMFsyDru3C5KGqEwNrmrcDv2zUs/bUl6Z4kcJdAtpywHAy8px1/YhI9XERbBs
	 w7ihSDdXh9NRVwsEtrVD/5WJhxe7b+pBqtrOKbE+gDZy/8HORpSioVszUP3fCK4vyqgaq
	 DbJqcBnyOYyOV23ZqWvgbeJ12QpbEW1MvDmf5rFQzPmxtyl0CSJMBLMNf55bBijrjZCQf
	 F+MvtmTstOML7FwYDbqjxT7Qa93B9MzuE6egCkmjWznZu5Xm84w8bol7MNH3Qk4BVYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=enGKuBIu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FF3606A31D;
	Tue,  8 Dec 2026 15:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=enGKuBIu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C03B1F00A07;
	Tue,  8 Dec 2026 15:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744943;
	bh=YhPIoRBPSiWJ80atLxxRijCheoO2WfNSropUE3zPWg8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=enGKuBIuNx2PKrXxTSC5rMw9l1S50okQUmBceSZwJGS3w8u+PBn+QvMfWsq4DWL0V
	 L6keZyY+fypfbbOx6LvEXuLDf5kn60BKyTW0GanqPh2NRxmrBsWKnktyLKC1T1wSFQ
	 cql6ve5PicBNe+kjWsUZI1s5xfnA9IH4agsoTbynpZV+b5Axm5vNFMTm7du6k0Fucu
	 vtF83wMnbjxOGz+MlJDNjESN41kzRHptBRHkdxJUUqOujYXGd+rkSa8ucfhVOPR942
	 LTZq6JZ2UNfOlOlgRxRegXlYGT1ArLjfyPImO3dIKzGD4bojeUcH66lGnmXzhYPVha
	 2qep4n2ThYNzQ==
Message-ID: <sashiko-outbox-256939@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 09/30] dmaengine: imx-dma: flip per-chan tasklet to
 dmaengine BH
Reply-To: sashiko-reviews@lists.linux.dev
To: "Allen Pais" <allen.lkml@gmail.com>
Cc: dmaengine@vger.kernel.org, imx@lists.linux.dev, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <763838c7a347989abac3c47358b5ec3050d470c5.1796741956.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
 <763838c7a347989abac3c47358b5ec3050d470c5.1796741956.git.allen.lkml@gmail.com>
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
Date: Tue, 08 Dec 2026 15:49:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: imx-dma: imxdma_tasklet() duplicates to_imxdma_chan()
  helper
--

commit 228eefa20ece6aacb664f2d6c1fd8779a349cf60
Author: Allen Pais <allen.lkml@gmail.com>

dmaengine: imx-dma: flip per-chan tasklet to dmaengine BH

This commit replaces the per-channel tasklet in the i.MX DMA driver with
the shared dmaengine bottom-half helper.

> diff --git a/drivers/dma/imx-dma.c b/drivers/dma/imx-dma.c
> index 81c6276436f81..308fe407fe161 100644
> --- a/drivers/dma/imx-dma.c
> +++ b/drivers/dma/imx-dma.c

[ ... ]

> @@ -592,9 +591,10 @@ static int imxdma_xfer_desc(struct imxdma_desc *d)
>  	return 0;
>  }
> =20
> -static void imxdma_tasklet(struct tasklet_struct *t)
> +static void imxdma_tasklet(struct dma_chan *chan)
>  {
> -	struct imxdma_channel *imxdmac =3D from_tasklet(imxdmac, t, dma_tasklet=
);
> +	struct imxdma_channel *imxdmac =3D container_of(chan, struct imxdma_cha=
nnel,
> +						      chan);

[Severity: Low]
Could this use the existing to_imxdma_chan(chan) helper instead of
open-coding container_of()?  The rest of the driver uses to_imxdma_chan()
for converting struct dma_chan to struct imxdma_channel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796741955.gi=
t.allen.lkml@gmail.com?part=3D9
