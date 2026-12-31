Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798734926;
	b=k/FZTlC23O6/MbKNtCU9aC1m7FDAYLGdYb2TBk7SpbtRfmui1A+bTgfmYQqHtNYwf9Ko
	 vcFbNyaTBnjrjpDzJXcYW8mhxClzyFAsPoNOWo/vslsNKx+82cjTQ5N64Bob7TMk5l7TH
	 fbGwPX7718T4QN98Hkk0QUTaKi/eeiyh/mpWkOKGFNxIc4dw0KGa21xhBdFe+OYkGHJA+
	 loebZwN7o+jvnOiZ2OOh4lqZgy6WNARzhdzV2eBTZ3T5ISDd5Kaz/oGN8YCiYCXDgUUa/
	 fHIUwQ/pAB4/PlqikR4Sx9Ltc/IMpL6U6jhxKODHUnGlYHA+b2djRJAwWKvpvZp+MUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734926;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E9dYDSyas90Pj2rZyahuGUxlKIiLlFOBRQsccEi1mg0=;
	b=1Ce0r8Jc8AI4DWfCNd79ClIf85JELdj6qqYpO3/ycSlZXlO4YbbNwZa9JrVqU9sas+VT
	 gHIWnKkGyOC3pnCwQdukb68J/Awm2eehWDM2IuJPKN+PSmSfnDLEMUvg+S+UZVUyUar6U
	 CF1B+corELifWsF8stYmTcUn0ejiUc24WyZBXpzg7zM3j/EUoBeqJD60op4ICQYVCbqiR
	 KPcNHUtCQH2EoieEtuPq2dgxGd7uaxdGO+AY3BDjXcbf7U37VI+BjgY1kIC9KLT0oBIPn
	 0TTpVGqLgZlAZTw2U3b5TybIktgT7hl7IUVheryvgSys52twZdhwLX3uNByMRxcc2IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inUfSrte;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611CE606A687;
	Thu, 31 Dec 2026 16:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inUfSrte
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9FD31F000D0;
	Thu, 31 Dec 2026 16:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798734926;
	bh=E9dYDSyas90Pj2rZyahuGUxlKIiLlFOBRQsccEi1mg0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=inUfSrte9ugQStV+5cCq3PaQuCMwsKbsle8DXFMSix+q/TJilmP0UhtD4A+Oa9uDy
	 ZnmOZ5QS1DUeDgTpHCQCGTIHmCd+smubjluQOzbw14PqIAuel6XAAwi7XPTzDlYlgK
	 qTf13L7dhOEAZhCdBnSXe+s8KqWJwbiwQQ6GCE/JJapxw1sIs8CgdZqAZtFQqt8ePv
	 /bjKZiudVpkdmqJQujreOhqAs/Af4jHUcA9MbKaPlydiperSbBBpa9NphOcLU3TRG6
	 sapTS5ef42NagS0mln9mKnfgRoWp/u+qGJk/yBPfgDptL0wKCcvUeQgcQbUrETcN1q
	 M+RddZh5VRYqg==
Message-ID: <sashiko-outbox-294100@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 8/8] dmaengine: sun4i: limit IRQ redispatch to
 channels needing service
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: dmaengine@vger.kernel.org, linux-sunxi@lists.linux.dev, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-8-3f2a538ef0fa@gmail.com>
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
 <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-8-3f2a538ef0fa@gmail.com>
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
Date: Thu, 31 Dec 2026 16:35:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: sun4i: lock-drop race in
  sun4i_dma_free_chan_resources()
--

commit b22937be470e798bf35a9a800af5ae258c484aef
Author: James Hilliard <james.hilliard1@gmail.com>

dmaengine: sun4i: limit IRQ redispatch to channels needing service

This commit tracks virtual channels waiting for a physical channel in
per-pool bitmaps and limits post-completion and post-termination dispatch
to completed owners and waiting channels in released pools.

> diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
> index 1e70b19cbbee4..8e6d04934bcb3 100644
> --- a/drivers/dma/sun4i-dma.c
> +++ b/drivers/dma/sun4i-dma.c

[ ... ]

> @@ -304,10 +311,32 @@ static void sun4i_dma_synchronize(struct dma_chan *=
chan)
>  	vchan_synchronize(&vchan->vc);
>  }
> =20
> +static void sun4i_dma_clear_waiter(struct sun4i_dma_dev *priv,
> +				   struct sun4i_dma_vchan *vchan)
> +{
> +	unsigned long flags;
> +	int i =3D vchan - priv->vchans;
> +
> +	lockdep_assert_held(&vchan->vc.lock);
> +	/* Only issued work can be waiting for a physical channel. */
> +	if (!vchan_next_desc(&vchan->vc))
> +		return;
> +
> +	spin_lock_irqsave(&priv->lock, flags);
> +	__clear_bit(i, priv->waiting[0]);
> +	__clear_bit(i, priv->waiting[1]);
> +	spin_unlock_irqrestore(&priv->lock, flags);
> +}
> +
>  static void sun4i_dma_free_chan_resources(struct dma_chan *chan)
>  {
> +	struct sun4i_dma_dev *priv =3D to_sun4i_dma_dev(chan->device);
>  	struct sun4i_dma_vchan *vchan =3D to_sun4i_dma_vchan(chan);
> +	unsigned long flags;
> =20
> +	spin_lock_irqsave(&vchan->vc.lock, flags);
> +	sun4i_dma_clear_waiter(priv, vchan);
> +	spin_unlock_irqrestore(&vchan->vc.lock, flags);
>  	vchan_free_chan_resources(&vchan->vc);
>  }

[Severity: Medium]
Can dropping vchan->vc.lock before vchan_free_chan_resources() race with
sun4i_dma_dispatch() and free an active contract while DMA is running?

dma_chan_put() calls device_free_chan_resources() without calling
device_terminate_all(), so desc_issued can still be non-empty here.  A
concurrent sun4i_dma_dispatch() that already snapshotted this vchan can
acquire vchan->vc.lock in the gap and start a transfer:

CPU0                              CPU1
sun4i_dma_free_chan_resources()   sun4i_dma_dispatch()
  spin_lock_irqsave(&vc.lock)       __clear_bit(i, priv->waiting[pool])
  sun4i_dma_clear_waiter()          spin_unlock_irqrestore(&priv->lock)
  spin_unlock_irqrestore(&vc.lock)
                                    spin_lock_irqsave(&vc.lock)
                                    __execute_vchan_pending()
                                      find_and_use_pchan()
                                      configure_pchan()
                                    spin_unlock_irqrestore(&vc.lock)
  vchan_free_chan_resources()
    vchan_get_all_descriptors()
    vchan_dma_desc_free_list()
                                  <hardirq> sun4i_dma_interrupt()
                                    list_move_tail(&vchan->processing->list)
                                      <-- use-after-free

When the transfer finishes, sun4i_dma_interrupt() dereferences the freed
vchan->processing and vchan->contract pointers and leaves the physical
channel attached to the released vchan.

If the physical channel pool is full instead, find_and_use_pchan()
re-sets priv->waiting[pool] right before desc_issued is emptied.  That
stale bit is skipped by later sun4i_dma_clear_waiter() calls and can
stall dispatch if the vchan is later reassigned via sun4i_dma_of_xlate().

Holding vchan->vc.lock continuously across sun4i_dma_clear_waiter(),
vchan_get_all_descriptors(), and dmaengine_desc_clear_reuse() before
unlocking and calling vchan_dma_desc_free_list() would avoid this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-submit-sun=
4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com?part=3D8
