Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951725;
	b=NG6/KCqHLwPqBlaACeefclF7MEMOH142xBHvjtaE0iVfE8S2jPerMw5VDV9pjJJjCW9t
	 jB/K1OaVBbaTdzXvBXdPOPw6tzlsK9Irv/lk+abRUZtcyqlz8HXpEyGPVGM9MAnwy9Ck5
	 59KIxTFlUEswkKQhQrMFYYJD8SsExk/XCX/537JLkpmsecSLLKmXqHz0U9E7I3CosnjRp
	 S5S0dHPIf1Lbd1PFhhU+4pOgSLUxsC6X3tjgCEat5u0sqszabqgN4DHAjou+DkioT48GH
	 k4Ne7XQiM5g5ZSMOWe6Si47MWhOsckAaJsfgv61HKVH3c3XzON4qbt7GXts8ZG3xAbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951725;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=FPaVf96sJeQJGkE4qnp1d5oxT836T3+ri/0KNCaomFU=;
	b=eSzu70e+X3Kx9LsIAned9BxV5ycDpgoYZIn3psMzLeeoHjtLrrcYfi5z8lvIPM84Gc/u
	 yl34iwyqRvNTuVr78+i729ahCPIkrTUgskAOnk5OSG0CT+OWogFrvmY2hhpxht6cZYn5s
	 Cn7pDi7qj5M7huWb8oeV+nEue7DiNdzRxV0J1GRSHU8/DtH247X9bW8Kb67LQg5cYudoP
	 KwLHXQ+fDQBHGBk2UxFaSi53CAFQjRrtZyg0Fd4Hltax7W0mVvqRBbX8CuZLwsutS6Tlk
	 v33qz05yvQ/1edyil2lH6qu5N/63BuTDVA8VTu2JK5eXv6vVQnpDDf+D81qDXZeXizg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVB+jBxj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800BC606A31D
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 01:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVB+jBxj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DDD11F0092B;
	Fri, 11 Dec 2026 01:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796951725;
	bh=FPaVf96sJeQJGkE4qnp1d5oxT836T3+ri/0KNCaomFU=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=WVB+jBxjOUvvRSfGmydBbVEOjWi9SrmojVa/xdcrjMbpd9iSnBaE10GD9rK5LiMm1
	 nI/aI9kRWVxyqHhTRBRpBU7dwwVbUsHKois44GLb9BDbOTkNByXpT30Wam9vd1qRcz
	 yyuxCjMI6M5Ju/a1lms1H5Lnh5BC2ph1lWwXneXUjwm+tYnkUkDr2kl+866HT5joDn
	 FGrlNmQEMdDwFZwDqxNixGpaYjJ/7jaSUE8o8dbqsEBXtI/1Fcwlq8aWaWxWlzKKH0
	 RZ1hyTubDPsso2Nh667YUmbslcgSHTTwt47z8NEduLXv/++ar7BQGQ3pgbWk3fIUqm
	 +s0kr270KHSbg==
Date: Thu, 10 Dec 2026 18:15:21 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Guodong Xu <guodong.xu@oss.qualcomm.com>
cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
    Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
    Yixun Lan <dlan@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
    Frank Li <Frank.Li@kernel.org>, 
    "Vincent Mailhol (Arm)" <mailhol@kernel.org>, 
    Krzysztof Kozlowski <krzk@kernel.org>, Guo Ren <guoren@kernel.org>, 
    linux-riscv@lists.infradead.org, dmaengine@vger.kernel.org, 
    Guodong Xu <guodong.xu@linux.dev>
Subject: Re: [PATCH 0/8] riscv: defconfig: refresh with savedefconfig
In-Reply-To: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
Message-ID: <035cd249-5211-0bd3-94b3-879328ba532c@kernel.org>
References: <20261129-riscv-defconfig-cleanup-v1-0-a1499084d8bc@oss.qualcomm.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Sun, 29 Nov 2026, Guodong Xu wrote:

> While bringing the RISC-V defconfig back in line with what
> 'make savedefconfig' writes, I found several entries that need more
> than a move. This series is for that work. It is grouped by them:
> 
> 1) Patches 1 and 2: entries without effect, the legacy netfilter
>    options and NFS_V4_1. Vincent Mailhol posted both removals in March
>    as part of a treewide cleanup [1], and Paul Walmsley acked them for
>    arch/riscv. Krzysztof Kozlowski asked for the series to be split per
>    architecture [2]; it was not posted again, and Vincent has since
>    said that anyone may pick up or rework its patches [3]. arm64 has
>    dropped both since: the netfilter entries through Krzysztof's
>    series [4], NFS_V4_1 through a patch in the soc tree, branch
>    soc/defconfig [5]. These two patches are the RISC-V part, each the
>    arch/riscv hunk Paul acked, with his Acked-by carried over. They
>    also carry Vincent's Co-developed-by and Signed-off-by from the
>    originals, under a new commit message. Vincent, please say so if
>    you would rather not have your tags on them.
> 
> 2) Patches 3 and 4: MMP_PDMA. It is enabled only through an imply in
>    the Kconfig entry of the SpacemiT SPI driver, although I2S uses the
>    DMA controller too. Patch 3 (drivers/dma) gives it a default of its
>    own, and patch 4 drops the defconfig entry.
> 
> 3) Patches 5 to 8: the rest of what a savedefconfig run changes, one
>    kind of change per patch.
> 
> Patch 3 is for the dmaengine tree. The defconfig patches do not depend
> on it for the result.
> 
> No patch changes the resulting .config. After patch 8 the file is what
> savedefconfig writes, except for the THEAD_C900_ACLINT_SSWI entry, which
> is not touched here.
> 
> Replacing that entry with the current name, ACLINT_SSWI, switches the
> irqchip driver on, and on a SpacemiT K3 board I saw errors from that
> driver at boot. Guo Ren posted a series for the same driver on
> 2026-11-29 [6]. I will touch the entry in a separate series after more
> analysis.
> 
> Based on riscv/for-next.

Thanks, queued for v7.5.


- Paul

