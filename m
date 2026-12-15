Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376092;
	b=5IaWSUgYqLq0DgjTEiBmPigKvgclOBuXExCMwA/zUj3ePWJiqv0BXwA2xcU5neaA56ZJ
	 eW4vnnxj6NCVK1S16GZsLflunAX3Ii0oual8tGUSELiq+Ya1s3sOgMUtTjtnu3ZfO2XSf
	 0sCXZysiG0CKLlUNO7Xa/c97cwal0N6JP3jU4/L3nz5aFGwU64+abIaDWvRHi3H0QjMi7
	 Z8JFK2SesklT9OB3+TiX9oDA1J8tgInluL0GjwVVtlR8l0LBlKHjp98cK2R+s47mZcufT
	 a6s3046qAwY/7Nhvz2FLU8OJC4pfCOW1dphfC6nWbVySWQrohXrl8hIEuuVttvDtVrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376092;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iRCjp6SrYS/05xzmC4iK1DmxTIx0ceLX5r7CRti/r60=;
	b=5aQsphlfOoKMbL5FANMJeYX6+YikSdmAzy6SP6EuXKRIzZ5N7E5nGq8HuFiDVYGaqwiR
	 LYNxsMMO7ASB2ArDMaL7kvT3sLcsdP/C9SgcUa3AKHi0NV0eXwCCy2lTOn++OzH6TvSe3
	 yEAoSXNkVaywfAs61H7ZU988HvBeKGrcQSU1X88Vk8a2RDZL659bZ65l8MJNhzeEDT3rE
	 biwfrMDBHdMyiAGLQ5rkF3z7Di8WotVmE81gp5tjup/N1gK+Vfa3slSylzKxpRwGiOHaR
	 almB5ZVPwfIi9TAgKyEnGBti/SQYZKZQ0HiiqAo2RjQT0Q+CCD1gKLEbOwvNFCO6GBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nA8NtAoc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0E6606A31D;
	Tue, 15 Dec 2026 23:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nA8NtAoc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 231601F00936;
	Tue, 15 Dec 2026 23:08:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376092;
	bh=iRCjp6SrYS/05xzmC4iK1DmxTIx0ceLX5r7CRti/r60=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nA8NtAocP30OoMbgn5N2+5LlbuQnqwDFS1lKA21wh1qSH4DjRLTwST7jTN6+F+PTl
	 MdjHLQ0/8KzwyJUVY6JqFSskLgiMEzZ0yRsH/QQdFBQY2pV27ncgUV9yF3YFslEjgS
	 NguNwMNcb4OwQnEfPwU/jBGxuBMoJwr16nmITH5njjACcPqWGw7JetxRwyLSU1rM39
	 pHRNKnPEOHVREVVckBRrVY+l/txundQartnlqtsj8C17SW6Rer8b9jaBGRUe5RNcJM
	 ZQZapfTB6XaCNgywQHoxBS8ckRn0HEfhMxgOR6ySxXzotH41ZguAIUJkjMS+q5fNAq
	 fMFgG2Q4t/+Bg==
Message-ID: <sashiko-outbox-271563@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/8] dmaengine: virt-dma: share callback-safe
 descriptor retirement
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: dmaengine@vger.kernel.org, linux-sunxi@lists.linux.dev, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-1-e71a5e5a8994@gmail.com>
References: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
 <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-1-e71a5e5a8994@gmail.com>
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
Date: Tue, 15 Dec 2026 23:08:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dmaengine: virt-dma: vchan_terminate_engine_owned_descriptors()
  list contract
--

commit aa45f28afeeba3cc0195ee30b80acbd641176103
Author: James Hilliard <james.hilliard1@gmail.com>

dmaengine: virt-dma: share callback-safe descriptor retirement

This commit adds vchan_terminate_engine_owned_descriptors() to clear a
pending cyclic callback, collect engine-owned descriptors for immediate
reclamation, and retain an active descriptor on desc_terminated until
vchan_synchronize() drains callbacks.

> diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
> index abf2ae737c30c..6fbee63d0e16a 100644
> --- a/drivers/dma/virt-dma.h
> +++ b/drivers/dma/virt-dma.h
> @@ -163,6 +163,32 @@ static inline void vchan_terminate_vdesc(struct virt=
_dma_desc *vd)
>  		vc->cyclic =3D NULL;
>  }
> =20
> +/**
> + * vchan_terminate_engine_owned_descriptors - retire work until callback=
s drain
> + * @vc: virtual channel to terminate
> + * @retained: active descriptor which may still be used by a callback
> + * @head: receives descriptors which can be freed immediately
> + *
> + * The caller must hold vc.lock and prevent further callback publication.
> + * Submitted, issued and completed descriptors are moved to @head, excep=
t for
> + * @retained, which stays on desc_terminated until vchan_synchronize() d=
rains
> + * callbacks. The caller may free @head after dropping vc.lock. Prepared
> + * descriptors remain available for submission. The completion tasklet o=
wns
> + * descriptors it already detached.
> + */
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
Should the kernel-doc state that retained->node must still be validly
linked on a list?

Unlike the adjacent vchan_terminate_vdesc(), which uses list_add_tail(),
vchan_terminate_engine_owned_descriptors() calls list_move_tail() on
retained->node.  Most virt-dma drivers (such as bcm2835_dma_start_desc())
detach the active descriptor from vc->desc_issued with list_del(), leaving
its list pointers poisoned; passing such a descriptor as retained would
dereference those poison pointers.

Documenting that retained->node must remain on a list (or be detached with
list_del_init()) would prevent future callers from hitting that mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-sun=
4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com?part=3D1
