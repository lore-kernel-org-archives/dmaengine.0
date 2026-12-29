Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557949;
	b=N2cSoZofX5d0r/cGYyunT9pR/JwD6eYk86+vgoIIKjFxjFxW3FktsLmMOSREr6YDjP4F
	 aBLVA9BiNPkw70XA3xJnwY4si5/hOsczoz0IuX0HJJqgE3M0/daYg6fuBpYBJjavKBC8j
	 wmWCjtdfBNfF8cfMkr9SKDVgFWiNpeEppFabyXxD7QUVZLdvKruFYE+acaCHV6ZBWDPMb
	 d46zi1EV9zacuyVtZkaUURJvD32uAqcNIKIfxZBza6v7e3wK8uHjQCpaOWeMVQcr0AXcv
	 sVEzCn2OenK324nKMgSIHSRX8LILWfJoJ+keT83xNcwEe+QnWfUtN5ElsXFkdxatWnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557949;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GDvn8REH0qcgasQbr+Je5whT0XFLgr3ZQ/nQMFG6CnM=;
	b=FUeNiTsDZfIEBGy2KPyt9u5teIQK+3dFkZlJ8D91jJOt8ty2bgX+io5BwQoG/Ag5ZTtO
	 Y6YR6KFNGmiqWlIenaOug88uYg8LjuezZDrj6uZdB1H8zikLU3ZhTq5+KitQ+UBgu2sht
	 Lu546sQOiCEwacQd9KZFD3RVOTMJR14xC12BEokMmXonb0krTnnqz/SmAHogLb9rWGJza
	 gMzVASj5NHF6Tw+e7eohBhAOB0Kb/rMaeITAsQDypcqWkzsSAsN8z5PN319uYjeIkAy38
	 q2RKaby0JJgKf9+oOd53bMSb2orADWKDN8NByBflnXc+TfFej+OWBf9EH1lyBMDIwVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ny/S/fy7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D080606A31F
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ny/S/fy7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A55BC1F000D9;
	Tue, 29 Dec 2026 15:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798557948;
	bh=GDvn8REH0qcgasQbr+Je5whT0XFLgr3ZQ/nQMFG6CnM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ny/S/fy7CDPy0tFDj7vbSx5EnOnPjZcJvhiQufUNKynG9jF1vGHbWPnMULieUodeZ
	 4+4yUu7svUVbaVkeSvLo4mrEFVN7GBBAmzFV9CI0ZHoChh04rSIjzgpp0nD9moRFSH
	 sO2mRtLX1WQg5ce3Y/SaV142TgMWdM3KSa2Og7z+CN26wsYRygfx8z1FV0nSVZ6LBa
	 beuyXSfLyqFz4+UGvk+pjzD9x6hXeW2LeWr/fczsU7kMldz6Vv7je/PfBNeS5YPflF
	 VrLmjHnC+XTGuxTGlmklxHPRHJS/UPc/WNjzjZD6k74Xul+mCh8w2irUweLAdqJapb
	 UmF8Lxf1VJMKA==
Message-ID: <sashiko-outbox-291727@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 20/29] dmaengine: xilinx-dma: use dmaengine BH
 instead of tasklets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Allen Pais" <allen.lkml@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <cd1fe4ede79495a14a5612d68db150ed09ebec8d.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
 <cd1fe4ede79495a14a5612d68db150ed09ebec8d.1798555165.git.allen.lkml@gmail.com>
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
Date: Tue, 29 Dec 2026 15:25:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: xilinx-dma: duplicate container_of and redundant
  to_xilinx_chan()
--

commit 3bf39d3fc5646d3b6e31646cc646345218e8d28a
Author: Allen Pais <allen.lkml@gmail.com>

dmaengine: xilinx-dma: use dmaengine BH instead of tasklets

This commit replaces the per-channel tasklet in the Xilinx DMA driver with
the shared dmaengine BH helper, using dmaengine_init_bh_hi() for MCDMA
channels to preserve high-priority softirq scheduling.

> diff --git a/drivers/dma/xilinx/xilinx_dma.c b/drivers/dma/xilinx/xilinx_=
dma.c
> index 69f61ba1652bd..5cc15b9d06b0b 100644
> --- a/drivers/dma/xilinx/xilinx_dma.c
> +++ b/drivers/dma/xilinx/xilinx_dma.c

[ ... ]

> @@ -1230,11 +1228,12 @@ static void xilinx_dma_chan_desc_cleanup(struct x=
ilinx_dma_chan *chan)
> =20
>  /**
>   * xilinx_dma_do_tasklet - Schedule completion tasklet
> - * @t: Pointer to the Xilinx DMA channel structure
> + * @c: Pointer to the Xilinx DMA channel structure
>   */
> -static void xilinx_dma_do_tasklet(struct tasklet_struct *t)
> +static void xilinx_dma_do_tasklet(struct dma_chan *c)
>  {
> -	struct xilinx_dma_chan *chan =3D from_tasklet(chan, t, tasklet);
> +	struct xilinx_dma_chan *chan =3D container_of(c,
> +			struct xilinx_dma_chan, common);
> =20
>  	xilinx_dma_chan_desc_cleanup(chan);
>  }

[Severity: Low]
Could xilinx_dma_do_tasklet() reuse the existing to_xilinx_chan(c) macro
instead of open-coding container_of()?

Similarly, xilinx_dma_synchronize() calls to_xilinx_chan(dchan) only to
pass &chan->common back to dmaengine_kill_bh(), so it could pass dchan
directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798555165.gi=
t.allen.lkml@gmail.com?part=3D20
