Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492360;
	b=v8Nk0m3rNimCstPkA0Zk5asDqG9WAN2S4+PGLJpyGdB0W3F/qax7uX4NaegSwQxmpoRJ
	 wXwYJeh5+KOsgp+rBgUT40GD1JZMPNxGsM52q+G+Sbl4bgbhlNnYXd53QsjXAyGCV2oMa
	 0KsqC50FWhUfhPEnI89N8SUarqTk46lyRwlo5perJHiXZ7Gypy+sFVNchqz7Dy1iCHTVl
	 9F1RiEy6eTCYtpgeXkIcfYz174nuelWP5VRRe2yjcTXrkOnaGDP5y6zu1IEHw5wx8pu9X
	 9oDeDHZDMRUIJIG7bOt9WSD90J7+U4Ka4lIuJPSpx8pTQOgrV5yKhSPFpthIuGRo1TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492360;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KS7aLoboiVdkX2QL4iP0BA8SWTCZgTo/hahwKdkJpJ0=;
	b=0kChAE7NyUtJY6qbifCMPvoavZtfbWeZj8LgYBMbO/S94Q9vwldjMavInZkOPs1/RIKR
	 LxzHwdHVvz8/K8gn0JiGm0ybG6avZSiDLzPD3rQT9zS0aIY+wq+Zqqfm/1ldDNhPxMxhq
	 4BjHGS9hG7ASZ320Ikf1fPhMKq9h5acmdWyzaMZGUsVI1sE4HS+AZQLjjAV6ZeOZnK3az
	 0h/JlUNIZfFflQ1JFBQz8VEM+a4y+snAlHB/g1fgBMisC7NQMhjKJmwOurWGuriEcYDK0
	 TWYv8z7X8UzXmnjfkdd47ogf9TGvGY9G6o0hQwsxpRwGm1eHTcZ8Pq8zSaikxfteWuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgPiRoB0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0493F606A31F;
	Mon, 28 Dec 2026 21:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgPiRoB0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6C811F000DA;
	Mon, 28 Dec 2026 21:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798492359;
	bh=KS7aLoboiVdkX2QL4iP0BA8SWTCZgTo/hahwKdkJpJ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VgPiRoB0d4fYA0fWjNA1UrwX1gcq5BVsyS6dHa1dajEZHLfMGcUNpjPeDdyU9lKQq
	 x86JaS6SW1bAnT1kYA4c6qeeGTLXFDz3IDykmOghB6oXWphHOUKNhKSsTHpQ3HLXRF
	 /7X1+CEEOezXHh8dXOtSVWM4rwIc4+HaRsT98u8p9oTmXcrctPmiq+nFUjMXihw8FG
	 C3tgjHnjBgp4jgwjYqPLZvLWT8yTjgBOLpamWE9nxPK2eB/nAzTTA0G+i3281Hyasb
	 D84HSKnHDHlfXgJeu41HoA7i2+uj9Y9R64K5ChlOktu5FivRQ1vC5L7CmE+OC7h6RI
	 2rtJzKfK3NiZw==
Message-ID: <sashiko-outbox-290888@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/8] dmaengine: virt-dma: share callback-safe
 descriptor retirement
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: dmaengine@vger.kernel.org, linux-sunxi@lists.linux.dev, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-1-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
 <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-1-1d58e487b30a@gmail.com>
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
Date: Mon, 28 Dec 2026 21:12:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: virt-dma: inconsistent list_move_tail precondition
  and single-desc limit
--

commit a185b66bc497da1898eadf8432cde5ba609ff707
Author: James Hilliard <james.hilliard1@gmail.com>

dmaengine: virt-dma: share callback-safe descriptor retirement

This commit adds vchan_terminate_engine_owned_descriptors() to clear a
pending cyclic callback, collect submitted, issued, and completed
descriptors for immediate freeing, and move an active retained
descriptor onto desc_terminated until vchan_synchronize() drains
callbacks.

> diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
> index abf2ae737c30c..5d47c330633b1 100644
> --- a/drivers/dma/virt-dma.h
> +++ b/drivers/dma/virt-dma.h
> @@ -163,6 +163,34 @@ static inline void vchan_terminate_vdesc(struct virt=
_dma_desc *vd)
>  		vc->cyclic =3D NULL;
>  }
> =20
> +/**
> + * vchan_terminate_engine_owned_descriptors - retire work until callback=
s drain
[ ... ]
> +static inline void vchan_terminate_engine_owned_descriptors(struct virt_=
dma_chan *vc,
> +		struct virt_dma_desc *retained, struct list_head *head)
> +{
> +	lockdep_assert_held(&vc->lock);
> +
> +	vc->cyclic =3D NULL;
> +	list_splice_tail_init(&vc->desc_submitted, head);
> +	list_splice_tail_init(&vc->desc_issued, head);
> +	list_splice_tail_init(&vc->desc_completed, head);
> +	if (retained)
> +		list_move_tail(&retained->node, &vc->desc_terminated);
> +}

[Severity: Low]
Is list_move_tail() on retained->node a safe precondition for a shared
virt-dma helper?

vchan_terminate_vdesc() right above uses list_add_tail() on a detached
node, so drivers such as bcm2835_dma_start_desc() detach active
descriptors with list_del().  Passing one here hits poisoned list
pointers in list_move_tail().

A single retained pointer also cannot cover drivers that retain more
than one descriptor on desc_terminated, such as
xilinx_dpdma_synchronize().

Letting callers retain descriptors with vchan_terminate_vdesc() (after
list_del() if still linked) and having this helper only clear vc->cyclic
and splice desc_submitted, desc_issued, and desc_completed would avoid
both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-submit-sun=
4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com?part=3D1
