Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619562;
	b=Sgx54VrWPxOr+Lr7lQYbl+ftpzO6lFJZnNLRxVIWQkTuBpT8UQs0zWvp2t0ZRyE5bu9X
	 VH4yYOQ/zVYRwZ5PyMYZu2Alrx+lsOkpvQVNEIH/DDIOtnBYyPRb844sD7Met2jMs6f88
	 ZURkq7QMeDCMzhXbRRx1mGChY7/4hnt+Lmn0EPvSnycr88Zjvfsq283p99JJT4GeKXVp2
	 ps3BtgF3ItYTtE9diYFDL+dK15UsuWkUjT05F31a8y3tS37eVbXgRw03BLTgIi2C7GR+d
	 NIsyZ55C0bgk3DaPXpOZ8dFZS2US5af8CkP4r5y3sI8kQwGIc9XxlMk2r3ziSofq7MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619562;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s6Rm26UokSryXNAp2d6Sg3oNcrhD3jWtI0F3oXItuxM=;
	b=eEa7zEdLc4nfqmh/nxfK/Q4gm5XAkDYUow+IL4btFNRkgG+/nXvi+bjDcw+Q033VjoUw
	 w9b1LFGpu/kXpJWQydbkKDCRowGFY8kOleIQcRYK4EcOPh3tBvMx4JKR+GJwGPDxcsu/b
	 6ALe6TSNFZpWdl4MEMm6qxHAzzOjPCNRMFysDkJsGqzRZDgBY3R8MjPat+USjg9yR3tod
	 mv9vK/xkTwMaVeJCZZ4Lvtj945VXbV0QwuZhooqZHbXP0u0WWoYSnB4PMrYBiyRpAoQhN
	 5Jp/WcJFtDZhzyLm5oF7X5aoSk32evm4VM6G+ddjfle+Q6siSeTN7uUnpONTV/QPIJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XeWeIL90;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2230A606A32D
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 18:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XeWeIL90
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 764A71F000D9;
	Fri, 18 Dec 2026 18:46:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619561;
	bh=s6Rm26UokSryXNAp2d6Sg3oNcrhD3jWtI0F3oXItuxM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XeWeIL90Y2wQcatbBUUkI3iOAWVQCdSNwBDX9X1DeJ1WC2Mg+fd0fqcJp8nB9qQlS
	 U3Q6qny3kxA59S0/eb04ApXSgyIhH5u8X/0kgnswCTXIbPex0F3K7QlyvQFANa4EI5
	 5hobXhrUXmrokbK6sPcHFH90JbY9JbsV/PZmQsTeQN/lfJdiwGrEJEZmZFcV8qxFYT
	 4PRt72HYvOZdmcdFaIdMNNAYkHLLsT3dwhSOn9jCQEpqo2RPUCbjF6/ahYJRGUwMCy
	 ROfZ76H8z4yTh/exiXzMt+VcKJKiwwidsWjZW5XG2tmdnVCXNTGu8eZOuJ/b618aLF
	 CfM6JbrRtaErw==
Message-ID: <sashiko-outbox-278442@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] dmaengine: dw-axi-dmac: Bound the cyclic LLP
 search to the descriptor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roland Dreier" <rolanddreier@rivian.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218-dw-axi-fixes-v3-1-0ef4bc58e0d7@rivian.com>
References: <20261218-dw-axi-fixes-v3-0-0ef4bc58e0d7@rivian.com>
 <20261218-dw-axi-fixes-v3-1-0ef4bc58e0d7@rivian.com>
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
Date: Fri, 18 Dec 2026 18:46:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: dw-axi-dmac: missing Fixes trailer for cyclic LLP
  bounds fix
--

commit 77c69a60fef8468d04762d1764f14b7ad91c3349
Author: Roland Dreier <rolanddreier@rivian.com>

> dmaengine: dw-axi-dmac: Bound the cyclic LLP search to the descriptor
>
> For a cyclic transfer, axi_chan_block_xfer_complete() looks for the
> LLI whose address matches CH_LLP by walking the descriptor's hw_desc
> array, but it bounds the walk by chan->descs_allocated. That counts
> the LLIs of every descriptor allocated on the channel, not just this
> one. If CH_LLP matches none of the descriptor's LLIs (should never
> happen, but...) while another descriptor is allocated, the loop reads
> past the end of the array.
>
> Bound the walk with the descriptor's nr_hw_descs, as was already fixed
> in axi_chan_list_dump_lli() by commit e6b49f8016ee ("dmaengine:
> dw-axi-dmac: Fix LLI dump out-of-bounds access").
>
> Signed-off-by: Roland Dreier <rolanddreier@rivian.com>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>

[Severity: Low]
This fixes an out-of-bounds read in axi_chan_block_xfer_complete() when
searching the cyclic descriptor's hw_desc array.  Should this include:

  Fixes: 1deb96c0fa58 ("dmaegine: dw-axi-dmac: Support device_prep_dma_cycl=
ic()")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dw-axi-fix=
es-v3-0-0ef4bc58e0d7@rivian.com?part=3D1
