Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534996;
	b=Qcd2YEG0tkSHrRijYzcYIJoMH9A3VWPTBiwcIJwVhM1eM8MPEghVBG6AtyzYq/Nvmu0P
	 5jI9Hk2y+7cyNfcdXoLsVjLN0vmKcgEzxximGcnG4qe24BzbMY/w7AdfHiaD2bBSBxuIy
	 jaWlHzA2A4ZsO6Uw63YV1QbUQ5dSFnSmi7+SHboqj83zSEj7q8LNk6XQoziW5jjKEl8eJ
	 0if46crLzXUXrh1N8PmZ7oY+FHfqyU4gT0O0zN8x9QosDxBu/tJeQnmnJCuYsAw990Ee/
	 vzWRu2YxyQjRigbdWXKaKRFZtwTAXBgp+dBOW12KCivrvitV2UAmlcOaKsR/5MJng8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534996;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UCOYiNRUQkZfCEuZJlLRnV6cARzIpbGW+2pw+pCf66Y=;
	b=0x12OybebODGNQmbGnTgEsLubWPpEMPpBpk7+Xvo5s7GgNqDJy7WPG2j5h08VlkI8/4G
	 i0FQVto0ld6HDxn2iEftPjkgWj00OClDfsJUl1AXzVZFGFYFHwopVLtFtwUZ0nM6mrjJg
	 ++hEcxvUtF4kpA3ZEe3FCxGuAfSrJOCr7Zb/9Fkp6ITwm2BJHIUh2NtU2xXzu0psAQWFS
	 EDniNRCV+vIAbaeJJ8u3MN9y6MGDLdv2C2W8A3KxPPJmU609p7n4esiBA5EljIMxHEB9P
	 AvRd2Mdf+OOWwfchvzgtWA6YFUU23hUoNMAmj7wCqLHtXMP6UgBM+4thQ90jHCt2BVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXQCpgdP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3246C606A323
	for <dmaengine@vger.kernel.org>; Thu, 17 Dec 2026 19:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXQCpgdP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 890321F000D9;
	Thu, 17 Dec 2026 19:16:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534995;
	bh=UCOYiNRUQkZfCEuZJlLRnV6cARzIpbGW+2pw+pCf66Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SXQCpgdPM9l+02x47MvXwCCiJ24Vq6U2jPetj3ZvYj7EePKAhhrdoJINQ4dzcdfFk
	 FehVasHE3plFG2nrKaehfwynfA4+iMVuIT7xFoZOYfba4S3fqkrAGCMoUkzgML0oJH
	 PILABEm5ICfu7NxfpLK1U2ibtJEzB8JMDFoi2p7bZ/6idHjmZ1iCUFB0c6LWtknKwz
	 k97c1iz+yqZz600x4tLwvJXwPUAjV4tIQ9jbSH65Ky4fL4DvuIAKIo1XlIiYcHvte8
	 36NEByMdSA9yfswkr0MU7mHv1u4qq/y3kHeakCJ3OiCtAxftBJ6Ffvqd0aBlP+a5Mb
	 RoNWnSvfEzf7Q==
Message-ID: <sashiko-outbox-276026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dmaengine: ti: k3-udma-v2: wait for channel teardown on
 suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?S2V2aW4gSGlsbWFuIChUSSk=?= <khilman@baylibre.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261217-k3-udma-v2-suspend-teardown-v1-1-0a2ddf635933@baylibre.com>
References: <20261217-k3-udma-v2-suspend-teardown-v1-1-0a2ddf635933@baylibre.com>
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
Date: Thu, 17 Dec 2026 19:16:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: ti: k3-udma-v2: duplicate unsynchronized teardown
  on suspend
--

commit 805e750265c9d50957e9228cf64c4c8c4c3c7d47
Author: Kevin Hilman (TI) <khilman@baylibre.com>

dmaengine: ti: k3-udma-v2: wait for channel teardown on suspend

This commit calls udma_terminate_all() and udma_synchronize() on each
in-use channel in udma_v2_pm_suspend() before freeing its resources.

> diff --git a/drivers/dma/ti/k3-udma-v2.c b/drivers/dma/ti/k3-udma-v2.c
> index ec604e9db8f4f..14995e59e720c 100644
> --- a/drivers/dma/ti/k3-udma-v2.c
> +++ b/drivers/dma/ti/k3-udma-v2.c
> @@ -1533,6 +1533,13 @@ static int __maybe_unused udma_v2_pm_suspend(struc=
t device *dev)
>  			       sizeof(struct udma_chan_config));
>  			dev_dbg(dev, "Suspending channel %s\n",
>  				dma_chan_name(chan));
> +			/*
> +			 * Wait for the teardown to complete before freeing the
> +			 * channel, so its completion cannot reach the ring after
> +			 * the ring and its interrupt are released.
> +			 */
> +			udma_terminate_all(chan);
> +			udma_synchronize(chan);
>  			ud->ddev.device_free_chan_resources(chan);
>  		}
>  	}

[Severity: Medium]
Can calling udma_terminate_all() and udma_synchronize() directly before
device_free_chan_resources() start a second, unsynchronized teardown inside
udma_free_chan_resources()?

udma_free_chan_resources() already calls udma_terminate_all() unconditional=
ly:

drivers/dma/ti/k3-udma-common.c:udma_free_chan_resources() {
    ...
	udma_terminate_all(chan);
	if (uc->terminated_desc) {
		ud->reset_chan(uc, false);
		udma_reset_rings(uc);
	}
    ...
}

If teardown times out in udma_synchronize(), udma_v2_reset_chan(uc, true)
starts an unwaited forced teardown on DMA_DEV_TO_MEM channels, and
udma_reset_rings() clears uc->terminated_desc to NULL.

When udma_free_chan_resources() then runs while the channel is still runnin=
g,
the second udma_terminate_all() calls udma_v2_stop() again, pushing an RX
flush descriptor and setting UDMA_CHAN_RT_CTL_EN | UDMA_CHAN_RT_CTL_TDOWN.

Because uc->terminated_desc is NULL, the reset block is skipped and the IRQ
and ring are freed without waiting for the new teardown, leaving the ring
interrupt latched on resume.

Separately, if a client called dmaengine_terminate_async() without
dmaengine_synchronize(), the new udma_terminate_all() re-enters
udma_v2_stop() while uc->state is UDMA_CHAN_IS_TERMINATING, reinitializing
uc->teardown_completed and pushing a duplicate RX flush descriptor.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-k3-udma-v2=
-suspend-teardown-v1-1-0a2ddf635933@baylibre.com?part=3D1
