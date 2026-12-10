Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934322;
	b=4rnAqHdKlQaXWRzdkG3iOh89RVuKK1nAkgf/ZHKgKDmwHu1UY+ekjl7vvKKnXNn4yVSf
	 cRSZk7fTgw2ZKey7PzNyuAl92D3Z+FVX0ulufPGJcb8VUkdaNdbneDkCGNwn+J6XTchhe
	 64+6IXOrSoHU9ol6QI9FbMxtHEOaW7GWU/Z4iy56S6mkLXEoQFpN3urWDUAKJPvZHpZwa
	 Z+20VvJMJfyDtO/7Px2aX9lhisR6qLwYbRIqkmsyrzWzEvW/HqWcjkx+kaKcHB9c27DdP
	 Yih8RGbnA660cKLA/5NiH/NzW2Czps7lA0CH88gpIecuFCxWJR5ZLvVycPcipUPv9nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934322;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r+U8AtrKHEc1yXWW7v0er5CafHrEQ9ACZ8GAPWOtA6Y=;
	b=4u4wRW3nWsdzTU7ycQJHAEAxbt7N9dhv1PfXdmO+DjFbHdr21QbX6YJ3YsJhgsZ3PZm5
	 8xichykGKjNhW6i4Llr9mWlBbdt6eiXTHGN60bPXPU7RmkIbiwbqP+/qmJSow+0wT2OCN
	 EWVJbVnfF6jsOoeorQqIugOsy5dhTjY+iFDf1SRAQaapdrobrryWuVDIYiUo6PbxdInT1
	 nAZaxk66yYfQlz5wb4UhM4SGXnopBLSZHlJFhDZwu0mBOGjFxoKzic1Y6MTOnutx0P6+/
	 2e92tRsHbZ+U1cwFBckiaLWB/eqJF1iQw0A7J0oKKeo3ui+o5QDlX32BZRr62i17tGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jeE8otbU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E13A606A31A
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 20:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jeE8otbU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 131901F0092B;
	Thu, 10 Dec 2026 20:25:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934322;
	bh=r+U8AtrKHEc1yXWW7v0er5CafHrEQ9ACZ8GAPWOtA6Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jeE8otbUht+Aa7hVrbSaF7NGMGWs7VL5OUfEWHi+SoJMKMe6qfCCxM8qyTFdjZpQR
	 uPExJQ0TIbC8qECErCgjruae/b295+daBecdOkg4BR20MvR5T0k4fB/OcyIufuAhhG
	 Mc65pCqCSdLwb/4GkngEwbkDcEMaA+LSL8EEFuHjdeToPxLTtnf1//E9dRTBAn8dgd
	 XUDCMBT7PEsjLhVTHUqCVM+fSqGLJaSQPfyNPAdRgjaFlObpEe6ihKANJWC40zW/Tv
	 bsmEcXrQj8+GEl2ve7ivLnNewss4lek/1Gi1POSCeVqa3wrm033Z0KSxiKoew+Bq06
	 LprOzgbdZk6mg==
Message-ID: <sashiko-outbox-262022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RESEND v2 03/11] dmaengine: ae4dma: Unregister DMA engine in
 ae4_pci_remove()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261210200719.3541000-4-lee@kernel.org>
References: <20261210200719.3541000-1-lee@kernel.org>
 <20261210200719.3541000-4-lee@kernel.org>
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
Date: Thu, 10 Dec 2026 20:25:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] dmaengine: ae4dma: slab destroy and devres free with active
  clients
--

commit 728ba2c2e5b2f6abed6e987b3174d94d281226a6
Author: Lee Jones <lee@kernel.org>

dmaengine: ae4dma: Unregister DMA engine in ae4_pci_remove()

This commit unregisters the DMA device and destroys the descriptor slab
cache in ae4_pci_remove() after stopping the per-queue completion work.

> diff --git a/drivers/dma/amd/ae4dma/ae4dma-pci.c b/drivers/dma/amd/ae4dma=
/ae4dma-pci.c
> index 8ca34d4457cc0..53a667ac94740 100644
> --- a/drivers/dma/amd/ae4dma/ae4dma-pci.c
> +++ b/drivers/dma/amd/ae4dma/ae4dma-pci.c
> @@ -131,8 +131,14 @@ static int ae4_pci_probe(struct pci_dev *pdev, const=
 struct pci_device_id *id)
>  static void ae4_pci_remove(struct pci_dev *pdev)
>  {
>  	struct ae4_device *ae4 =3D dev_get_drvdata(&pdev->dev);
> +	struct pt_device *pt =3D &ae4->pt;
> +
> +	dma_async_device_unregister(&pt->dma_dev);
> =20
> +	/* Completion processing frees descriptors into the cache, so stop it f=
irst */
>  	ae4_destroy_work(ae4);
> +	kmem_cache_destroy(pt->dma_desc_cache);
> +
>  	ae4_deinit(ae4);
>  }

[Severity: High]
Can calling dma_async_device_unregister() and kmem_cache_destroy() here
trigger a slab warning and use-after-free when a DMA client still holds a
channel?

Sysfs PCI unbind runs ae4_pci_remove() even with active clients, since
dma_chan_get() only holds a module reference.  pt_dmaengine_register()
does not set dma_dev->device_release, so dma_async_device_unregister()
warns and leaves pt->dma_dev.global_node on dma_device_list.

ae4_destroy_work() also stops work without draining queued descriptors, so
kmem_cache_destroy() warns about live pt_dma_desc objects.  Devres then
frees ae4 and pt->pt_dma_chan on return, causing a use-after-free when the
client later calls dma_release_channel() -> pt_free_chan_resources().

Deferring the teardown of ae4, pt->pt_dma_chan, and pt->dma_desc_cache to
a dma_dev->device_release callback would keep them alive until all channel
references are dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210200719.3541=
000-1-lee@kernel.org?part=3D3
