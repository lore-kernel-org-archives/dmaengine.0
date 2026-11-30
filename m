Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004712;
	b=tqF8J2y06kgvAnchw2gIl1TKpKgXWbDeCER8aEd+hMr6ElMeEpk77yNkJUwTfOsJvtR2
	 PbrsEjtj2Nt0ylinBLVdQu23euHuYhXYxCrdlLASnBw7A7TntHjHTcOYJJNDvzAG6/248
	 0QbjGVznEzTrzeApW7kCl6opQoyvvFbP4Ip90psBm1j3qRRSp4IfVKA7YYNOLCy6XeBy6
	 29lPeJZt98jXTW7p4PQcdKghk9dWpuNi0bXFT3OLa/fDteCr3/H6wcaIPkFX7+w37UHRH
	 cdEq6fVNz8vcqLOc6N0RSCyvrFPKVXzdVMnnKLQVJguHeT8qWxmneben1I6LnFZzTlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004712;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kWMknUWfl1plmf6q31/O/DY0f0jatTQSS5eoMrBBw1E=;
	b=UK5xvLGVF8kQJNp40q+wgZmrONOv36LhqhTxgAjonVxhL03dK4YUmEc3bm9vzYZzo9XU
	 KXGlQGc9lnDkZgzvMABeZdentBlQAdymbfw8SvfIw2PLbyZIcBDPce9zsbfnhjtVr4xaI
	 GYqrLNjzu8UA4g/IwiEHi60ZE4SlEvpDXbbr3b+nNvq4xCuHrRL09RP2TDctIhmvRdbt3
	 Eo9+ICU78vNcf9s8iH8xx61NPD/UO5b7uL0fXkhvPUWp1WPuP2Jnn2ZOCQONz3Mc39MbT
	 Cf8MtwT+/fkjsHEmpcnHtNQwgn7+lOp+89Yd4+Od9Sn3C1MHxO7b8TMBjWeTcgYnvzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nkzk2jez;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC273606A685
	for <dmaengine@vger.kernel.org>; Mon, 30 Nov 2026 02:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nkzk2jez
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC6B81F00924;
	Mon, 30 Nov 2026 02:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796004712;
	bh=kWMknUWfl1plmf6q31/O/DY0f0jatTQSS5eoMrBBw1E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nkzk2jezQRyjziLp9cOmDQCq1JiFt01OCZR9sW7g0joQiR0fC+pqYCmX71ypCJTwa
	 snhpi8QzRXD2ubbmBe0GB16EfwBJYy8GA/D4m8HhbADdqhJHk33EcmGxFt0GvwY7RR
	 H2FSeOC1CSISTksuNe68Rose0d9386jETWiLsxxgapU8o50s5L7P0iCsbZli5qFAKF
	 hTN9Dt6Xu0xvNef1ZA2yUhiSEcoLvlASMk0soLpIvSZvuMvITyPqr8D8bJLO8PQUHL
	 F5FqIzei1T4hz0MR/BxUniETd/ypchJbbVCpSSkOUlovJmn/V7yl9cIkQ3Je1rVl1F
	 Bjh7mGyNuaRTw==
Date: Mon, 30 Nov 2026 03:11:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Andreas =?utf-8?Q?F=C3=A4rber?= <afaerber@suse.de>, 
	Manivannan Sadhasivam <mani@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	Frank Li <Frank.Li@kernel.org>, linux-actions@lists.infradead.org, dmaengine@vger.kernel.org, 
	Vinod Koul <vkoul@kernel.org>
Subject: Re: [PATCH] dmaengine: owl-dma: Handle clock enable failure in probe
Message-ID: <20261130-purple-woodlouse-of-freedom-cbecca@quoll>
References: <179598034012.2.15395740333230434940.pattern-ext-109.16@gmail.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179598034012.2.15395740333230434940.pattern-ext-109.16@gmail.com>


On Sun, 29 Nov 2026 19:25:33 +0000, Jiawen Liu wrote:
> On S900, with firmware device links disabled, the CMU driver can unbind
> after owl_dma_probe() gets the DMA clock and before it prepares it. The
> clock framework can then return -ENXIO when preparing the retained clock.
> 
> Ignoring that error can expose DMA channels without the required clock.
> A later registration failure or device removal can also attempt an
> unmatched clock disable and unprepare, which can trigger clock warnings.
> 
> Check clk_prepare_enable() and return its error after freeing the
> descriptor pool. Keep clock teardown on the registration error paths,
> where clock setup has succeeded.
> 
> Verification covered
> the probe and remove paths by source inspection, git diff --check,
> checkpatch, and an arm64 defconfig build of drivers/dma/owl-dma.o with
> CONFIG_OWL_DMA=y. Runtime and hardware reproduction were not performed.
> 
> Fixes: 47e20577c24d ("dmaengine: Add Actions Semi Owl family S900 DMA driver")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
>  drivers/dma/owl-dma.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

Best regards,
Krzysztof




