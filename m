Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330641;
	b=m5Ie0KglCaWm74Ae0PNDE+1v0C81OLbg9d6OVgW8ROFm+M6Z6UyigT7XCHL5qrDRiTGN
	 DB0mYDlMWAb8QkCMBcjsDkLrH5het4oOYiXij6RVmDkTsR7F6yZc4kAi7XYlsj1KMfFva
	 onYW4WFDaPhP1/TPu07+INq44hYW840XniubtNu25umQphRcL4lh9S6R7JfydgwDzobfM
	 SIeYFLz9ubiALo24n+aMxrAk8fbjMa8EMi1wK2S1vF2uwXhy0whjKoxggRlZRpl/uvykd
	 FxaKiTN7cGBNLmlrWoqwXZitAzIzL4oRzqrD9vE8m4VB5K55zGRlmkPdsCx4my7t5/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330641;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=csbQVudtv3xHya/uIT6Y/ak8c+1DsQ5/QMxDJXWhmWo=;
	b=BCwjFOBkz2UkO5AoyQ8KivanqFTT5JrWRXNkPv8a7dJRtdwoC9Lv0FYo7aEH3FMLFxMj
	 ryyp6338I2+yy4UqAB9jJSBsp68IyoCIDmovodSE42jBXFs1Lvo7Ij4cDJM3JcbWN0sgo
	 UGmsV3s/nKviaP80Imm3GTByGJVs+czT1LchAASnZ6Aw2eZ+WsdgGBr+BgAi1ayOaQb4Q
	 6eHIbh7Jy30Jm5yTZCZojOzuuidfR4TS4kiNmGQuUvsVDObUxcYyemWD/v3GtuUukEx62
	 PUsKqk+zhiRROdxaI085TrtVy8twU6lOyGdbSkV/TJY7dbb/wM7baFFVPylICzvPRfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xb+VOHFj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03C4606A326;
	Tue, 15 Dec 2026 10:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xb+VOHFj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 533301F00936;
	Tue, 15 Dec 2026 10:30:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797330640;
	bh=csbQVudtv3xHya/uIT6Y/ak8c+1DsQ5/QMxDJXWhmWo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xb+VOHFjlmh+o2CJQODk8vZOLLRO0DLwf11qmmdjTqy/EHEfNuGpUzIQLzu/yVxLx
	 21V1TlfMIS6Jt/auVtmiaQfqpwnMKJl3heUAqd9WiwBW0e1gXIHmYca7QZXmEyOHDv
	 DBkv/T2aNSyO6BKz+3zCf+sMAWDH1RzcO7DfCZi1s/AL5PIEe/uR9mdLFtm8XdrLpk
	 166uvNi1daBqZg02Bsm5rigxIXlb7E+QKRhQkjQLse6Ge58tv6oKkTva4dK+yf+k3l
	 GIVje/VBhNa+iXTrevflbUl7yuFBINCDa+BytsorsfV6uqfxdmUPN2NT9BHa/1+FRz
	 zaiuyBa/RQ44g==
Message-ID: <sashiko-outbox-270382@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] dmaengine: imx-sdma: Reclaim descriptors on idle
 channel termination
Reply-To: sashiko-reviews@lists.linux.dev
To: shengjiu.wang@oss.nxp.com, dmaengine@vger.kernel.org, imx@lists.linux.dev
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261215101838.3028132-3-shengjiu.wang@oss.nxp.com>
References: <20261215101838.3028132-1-shengjiu.wang@oss.nxp.com>
 <20261215101838.3028132-3-shengjiu.wang@oss.nxp.com>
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
Date: Tue, 15 Dec 2026 10:30:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: imx-sdma: missing Fixes trailer for commit
  4e2b10be1f4f
--

commit 92037e693a6e3c2b0805d8846622288da130ff47
Author: Shengjiu Wang <shengjiu.wang@nxp.com>

> dmaengine: imx-sdma: Reclaim descriptors on idle channel termination
>
> sdma_terminate_all() only collects descriptors when a transfer is
> active. This leaves submitted descriptors queued if the client
> terminates the channel before issuing them. When a transfer is active,
> vchan_get_all_descriptors() also collects descriptors that the client
> has prepared but has not submitted, leaving the client with stale
> pointers.
>
> Use vchan_get_engine_owned_descriptors() to cancel submitted work even
> when no transfer is active. At channel release, synchronize the
> termination worker and reclaim any remaining prepared descriptors.
>
> Detach each worker batch under the channel lock and wait for hardware
> only if the batch includes an active transfer that was stopped.
>
> Fixes: 57b772b86871 ("dmaengine: imx-sdma: add virt-dma support")
> Fixes: b8603d2a5795 ("dmaengine: imx-sdma: implement channel termination =
via worker")
> Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>

[Severity: Low]
sdma_channel_terminate_work() now detaches sdmac->terminated under
sdmac->vc.lock, fixing the unlocked list traversal introduced when
sdmac->terminated was added.  Should this also include:

  Fixes: 4e2b10be1f4f ("dmaengine: imx-sdma: add terminated list for freed =
descriptor in worker")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215101838.3028=
132-1-shengjiu.wang@oss.nxp.com?part=3D2
