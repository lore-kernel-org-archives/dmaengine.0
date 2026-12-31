Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798734586;
	b=cGf3WZPrzTC+C50E8S6oqzKlKAmhMSKULT4n/tFriQ3VyuGuY/kCu4jWf0Bn+qV+AnNo
	 7es+V/iaBS/UFdgRKzPM/LX4VvmHqIzmGSdbeT0EXBqFrEgLa8l1R1EBYv8veIuIR279J
	 oifKCIZiChVFk+++ToAn3/W2yZQR6RofHYL0fgCs4K6nz7sgovAcGdkaFdc0fZw1Mi07v
	 tYdbF4AeOO4eszm/334NcTvGOpUeV+MIyTd0lAT6OiOPPgW1/rmIsSeO5M/TKAQg1NEmx
	 BBIjl7u7kfQQb6qIBcwNVyvGQZhHWkR7RUrKeQR/jbcl43pYCE0t/xKTdX8HeNSRQGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734586;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n1tc94leSAXJzq/tA2iUTql2aLnrqfXoA68j1G6UXwc=;
	b=jwp0zWLHStuywdHXwKEuCAusbd9yE6X1tMEduCvxFTykrYf+h8ZBxpFPodFPT4TJ10uf
	 kcj6SQqJuk3jqyrZzlDLKfP5o61fcpph4SNSxDurJrmRQtNO03Dmjt0ppIfDRP00sbRx1
	 GJYS1KwoQfwBPKgcb+qxLTNtZewNAP8GFHfoHZjuGP7pfCFe3Pt0I8yubccoqDhk6bDCk
	 oTDFY4xOtVauhBHvUIoTrnWIpEY2+EmpBbqsxwMsUdAGVDdCspcUs85j19CV7jmvZPGXV
	 1DX9CXSsp3j+CpfPq9+nctvrAjPfXgskYLIdjL69CrrmEeLag3DuXh/TPSlEAH2UyaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfHm7pfy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0637C606A31F;
	Thu, 31 Dec 2026 16:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfHm7pfy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 570C11F000C4;
	Thu, 31 Dec 2026 16:29:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798734585;
	bh=n1tc94leSAXJzq/tA2iUTql2aLnrqfXoA68j1G6UXwc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kfHm7pfyK1CZqauOr2/j6PebiEfoIxb6eMLPSYt2sa9qNc39FA5Vw8Ao/0X+nt77P
	 5q0DBCTE68Opop9M6hn0bgElMSpT/jxYP8Vy5pe8KzGaysKhaSKA4dGxgoM4M7JYYC
	 LvmJRdOWMqNndyxoImH5XkBJ5WIu3uMEbGcCGG2bV7ggvvOzXnCBy/P1il5Lj63nxD
	 lrkcMl6c10mKaDNtA7W8It6aCGzha/koUgIqBnAs+8bOjShVA0luTX+megr0X51GvP
	 rIDsbrxJSNzN7I3frgUOod0pPqStzapmuNGDctsUMShvUXHlUFAFP8oLdNxQckN2km
	 bQ2Qupl08HczQ==
Message-ID: <sashiko-outbox-294097@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/8] dmaengine: virt-dma: share callback-safe
 descriptor retirement
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: dmaengine@vger.kernel.org, linux-sunxi@lists.linux.dev, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-1-3f2a538ef0fa@gmail.com>
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
 <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-1-3f2a538ef0fa@gmail.com>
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
Date: Thu, 31 Dec 2026 16:29:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dmaengine: virt-dma: new terminate helper leaks prepared
  descriptors
--

commit 3917e90cec7de32cf35f91b67f729ca38498dd90
Author: James Hilliard <james.hilliard1@gmail.com>

dmaengine: virt-dma: share callback-safe descriptor retirement

This commit adds vchan_terminate_engine_owned_descriptors() to clear
vc->cyclic and collect submitted, issued, and completed descriptors for
reclamation while leaving desc_allocated and desc_terminated untouched.

> diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
> index abf2ae737c30c..41d7ab557f5ce 100644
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
> + * @head: receives descriptors which can be freed immediately
> + *
> + * The caller must hold vc.lock and prevent further callback publication.
> + * Before calling, detach any descriptors still needed by callbacks and =
retain
> + * them with vchan_terminate_vdesc(). They stay on desc_terminated until
> + * vchan_synchronize() drains callbacks.
> + *
> + * Clear any pending cyclic callback and move submitted, issued and comp=
leted
> + * descriptors to @head. The caller may free @head after dropping vc.loc=
k.
> + * Prepared descriptors remain available for submission. The completion =
tasklet
> + * owns descriptors it already detached.
> + */
> +static inline void vchan_terminate_engine_owned_descriptors(struct virt_=
dma_chan *vc,
> +		struct list_head *head)
> +{
> +	lockdep_assert_held(&vc->lock);
> +
> +	vc->cyclic =3D NULL;
> +	list_splice_tail_init(&vc->desc_submitted, head);
> +	list_splice_tail_init(&vc->desc_issued, head);
> +	list_splice_tail_init(&vc->desc_completed, head);
> +}

[Severity: Medium]
Can omitting vc->desc_allocated leak prepared, unsubmitted non-reusable
descriptors?

dmaengine_desc_free() returns -EPERM unless DMA_CTRL_REUSE is set, so
clients rely on channel termination to free abandoned non-reusable
descriptors.  For example, sun6i_spi_prepare_dma() calls
dmaengine_terminate_sync() on host->dma_rx if txdesc preparation fails.

Leaving vc->desc_allocated untouched strands those descriptors until
channel release.  Splicing vc->desc_allocated onto head lets
vchan_dma_desc_free_list() -> vchan_vdesc_fini() free non-reusable
descriptors while returning DMA_CTRL_REUSE ones to vc->desc_allocated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-submit-sun=
4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com?part=3D1
