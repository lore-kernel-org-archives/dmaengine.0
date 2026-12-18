Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563358;
	b=akSg7A7veMPE89ewMYVYQP2nZ++wG6mkuxAvn5Yyz+KfnhVJhSfW1E98dx8cXBSzoQjw
	 ZE4Ltl4f5UXY1G3nbik7L6FmY/2TpA6qDBfKQNT/kgfIWRtnAl9n27tGZ9gfNu0qsiMEc
	 qnOIhwB7/aU+FfFmNnknGzwoKlYbYpxVVgG2Zi71mzxcTOkkS6W3u3Hrr2fzD2BKWOlNo
	 B2JbLj4fbcW2U6WGsLTQNTcJUsMc6UKdSgP9hUo1PchR/PIigy6PNXraBncLduRFX7A9+
	 xmMNgM6O0+0tpfrpiQxRl2o11RhLsbvj91zjm285S1EEXZoYofzQEW7WHFriVC2ToeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563358;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M/zwyk3C889Kb1FPCtQfkUuqszl/zlE5FY+0dOg4nZ0=;
	b=Mh3yoXU7BW1SEc7fyZIyFNDewVjXunvFHzl0SwC4lq9odfFc7KK1bD8/TvP+F/9FF2MI
	 s9Mbbd95JFlQVJ5jpp0deHFubTeUGPPk5Rk0lJxS46uxP8GGbm4LBE7WbnqSiuG5u7gft
	 /VO3VaB41IoPNcMA1sUQhQnUzL6msBHC/RBSwXxruNli8BqkvkCnIRCbduBlwuY+2JQzN
	 81DUjS93PAG27SJpNKaUhz56R4gTnd6zK0AfeGuzpZ/N/KUH+xI9nlGIX+daFXni93HjB
	 5jsee+IbQDn8QKmWZd2KW9AH7l+EOkAOyt5Ll/HYmbuXAunqgsh9Jzi41RdgGWVZolw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyEii9T3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A45606A31D
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 03:09:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyEii9T3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CB521F000D9;
	Fri, 18 Dec 2026 03:09:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797563357;
	bh=M/zwyk3C889Kb1FPCtQfkUuqszl/zlE5FY+0dOg4nZ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oyEii9T35VUu9tE29kvZYLXVe4EChJj6qwrbnEEo7F/TI46rubz0RIg6sCIqS8jHn
	 ns5EkHKUQzDFYa4p9cuWFcGQUSde3YKzjFDKgCiO2Pt2Szu5bqCq1Y+Rf4KbObRNkM
	 df+syI11pLBR9zWUjOlOUUYdJdK53WbN70UoBC4tYHUYVJe0/ECMSQ3TsNlbqXzXm2
	 NM25sWbqtqRkI7kFeplgM0+uvM8YyzfAblPLzOD+S7s0PKBC6lTgCC50VTdcV3f8bR
	 sprrV+tU1kmC/RDbIWFXIc/jZPdCxWUZes4TJFeE4DbI4rMYGE9ruAY6WCnRLpuPzc
	 RNSCEqKe+d1CA==
Message-ID: <sashiko-outbox-276604@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] dmaengine: dw-axi-dmac: Bound the cyclic LLP
 search to the descriptor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roland Dreier" <rolanddreier@rivian.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261218-dw-axi-fixes-v2-1-aab5b5ae0998@rivian.com>
References: <20261218-dw-axi-fixes-v2-0-aab5b5ae0998@rivian.com>
 <20261218-dw-axi-fixes-v2-1-aab5b5ae0998@rivian.com>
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
Date: Fri, 18 Dec 2026 03:09:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: dw-axi-dmac: missing Fixes trailer for cyclic LLP
  bounds fix
--

commit 5972974d9ea55c87cb3b0d2f26091ba464b6a98c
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
This fixes an out-of-bounds read in axi_chan_block_xfer_complete()
introduced when cyclic DMA support was added.  Should this include:

  Fixes: 1deb96c0fa58 ("dmaegine: dw-axi-dmac: Support device_prep_dma_cycl=
ic()")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-dw-axi-fix=
es-v2-0-aab5b5ae0998@rivian.com?part=3D1
