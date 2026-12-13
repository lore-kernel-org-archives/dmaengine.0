Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181715;
	b=oDkFRiUFLLlikbK5Ia4njh75gUNhkAhDschhGw5d/rCrGjTu0wE+Mrku3L/DEqwr2kTW
	 /AokXEIuh0zPXjRK3A1+N5PQOliAeheynGtuB/utwE38fI5Es1ffbrqLdsSJV9DK4D0d/
	 Whl6HWJlSBABTRE2S0e0BIGNxQQXJGQOWX920u7bnWR6pNEqkG1K6FZ7Ci1rm3T+d08oL
	 IOp9s9HXwAOViqbSc4H/FRzGQppJYvUk1moqAB14riHRXSzhaJNnvEVkiqHTr3WwO0wzM
	 GDZWio5UGm4SlcSD/8Vo9ggqycH8hMwnzk0/mOz2QTsh8jvT2t1Cb+yrNsfL5LIjYHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181715;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0H1werJWEEVz06ARcItHv/ZsD9HSRmaExRdLVRyVSF8=;
	b=TKscSQHR+MCcwJV3bP5WIJBqt5ERvO+YUrUrTXCwZIOwEq0rbDpRIUJkYn4NUayTGesz
	 GASZjnO7TVgEkxLW118XjdPl5BcMR7CFYjD5bwsXe3Gc9sEe22qbByxxzcYdrVvA+k885
	 2hZh+eO5P3/2MzqhpkphcOxSgma5WClRV7WA/oq0cb4EBx/ItiNKpzcXi8L/izE1JlyMU
	 RXPPWDN+WdFjfGUOaf6xms2n4QsHbgjszIazOBsX6Q6AjrTzdTQMcqFqBUlsWth27QmZ+
	 Qx+xCbu2SP4k+w/G2CLvMwAnoLL6tGmUB8kCQJSPd8EtqD0/duymMTayvFBSdKO7GZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQitF5+H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1E2606A31D
	for <dmaengine@vger.kernel.org>; Sun, 13 Dec 2026 17:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQitF5+H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9CA81F0156B;
	Sun, 13 Dec 2026 17:08:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181715;
	bh=0H1werJWEEVz06ARcItHv/ZsD9HSRmaExRdLVRyVSF8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CQitF5+Hr5tAWwj0F8cGf5RS096qtEgpGWKl96L/HyA2uffRZm9uK2cLFpjHq1Cb2
	 MyESlldddJoXgkoJTFRu9DvmW1OXkcyzchRSxPI4TNz1Y3QNNHOHgnnOC/dVbaXsyH
	 RXk5uH1fx8byx3mZK98j7Eb5NKWBpPVYVSybE5Ny/W7kenEgVAtSmAUsD8iUUXx+46
	 42/0YmlQcIP82aq8rvOI9VAmrHEg/AGduz2FLgT//8SBHmXR/QQeEewbiK6shNaYqb
	 vGcBlHddXGA9Q9HjLA5T3CFKJiIuQaNsLLvKEKjbF208/dxBW1PxVgiC6GLrBgnrRp
	 H2Q9H/VI30iQA==
Message-ID: <sashiko-outbox-267039@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/9] dmaengine: amlogic: Destroy free_wq after devres
 DMA device unregistration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-amlogic@lists.infradead.org, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261213165545.3432049-5-lee@kernel.org>
References: <20261213165545.3432049-1-lee@kernel.org>
 <20261213165545.3432049-5-lee@kernel.org>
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
Date: Sun, 13 Dec 2026 17:08:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: amlogic: commit message misstates
  dma_async_device_unregister()
--

commit 6009bd704ed389a2a168fc01bb2d6c0f0e686a1e
Author: Lee Jones <lee@kernel.org>

dmaengine: amlogic: Destroy free_wq after devres DMA device unregistration

This commit switches aml_dma->free_wq from alloc_ordered_workqueue() to
devm_alloc_ordered_workqueue() in aml_dma_probe() and drops the explicit
destroy_workqueue() call from aml_dma_remove().

> aml_dma_probe() registers the DMA device with
> dmaenginem_async_device_register(), so dma_async_device_unregister() is
> deferred until devres release after aml_dma_remove() returns.  However,
> aml_dma_remove() destroys aml_dma->free_wq directly, causing
> aml_dma_free_desc() to queue work onto a destroyed workqueue when
> channels and descriptors are released during devres teardown, and early
> error returns in aml_dma_probe() also leak aml_dma->free_wq.

[Severity: Low]
Is the commit message accurate about dma_async_device_unregister()
triggering aml_dma_free_desc() during devres teardown?

dma_async_device_unregister() unregisters the channels and drops the DMA
device reference, but it never calls dma_chan_put() or
device_free_chan_resources().  Descriptors are only freed when clients
release channels via dma_chan_put(), or from in-flight IRQ/tasklet work.

The change still fixes the probe error-path leak and keeps free_wq alive
through devres IRQ teardown, so the commit message could describe that
instead of attributing descriptor freeing to
dma_async_device_unregister().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213165545.3432=
049-1-lee@kernel.org?part=3D4
