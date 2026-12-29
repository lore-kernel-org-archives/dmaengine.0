Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557354;
	b=cpYqOOo9HFU/HauVlRVzPh5pj4intE0gjH7FLzi5418ME49z7bGH+mIo3xk2oIQdaySB
	 2oHSH2MZgpPCeIlt8cKV6URH/TQPPZ2LGXcrIqKlyJJm2A02UdswqAb9cRR7hjPRTEw2N
	 rsHVBTL1mdNUuvGtpcg+e7gFkWwSRvRZ08Z3tn0BEZkFA8UgJZmkQ11N5slg0Kg3DbnBE
	 XgD9eNZ5uzushsOE4LPuLYg/P6nw0VCcrfw6S7fKY77aV/yoGi5E/ZrMObCgiAzcMTVDs
	 IUtsz/FQ12EPM1WXYYR8SC/aJ0zwu4fWNsMDohCtwYM66EieJCc71OcNGDBziTM4gjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557354;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L8wI6OG0rqW6cHiZVMqY3nuEzewTSeqlwDuat6/Nc2A=;
	b=MmQxapXwkWVRgY2jlZwVy/Y3rYOw6K1M1wFtAcQSsXlSKrisxiT354NxTFp7ZXWU6Pz7
	 kIBJJhhSQ9KyTqtYZWxKTIi1LonZe9VcAftHlh7Cn9R4U8EA6lFEU+tabUqF3ltvbnaPF
	 kjb1BCQp5q2q1vhapI7AVTdToVqYzslZ+TY8X35egWsuomxHiCccpkmzylw7daEkWDz3Q
	 vBWD/oGC9GdKG7/mebGCuRTFd8txF2PYTSbxyg/MYUL4pWWfINJFb5DZq0xxbGJaX7a0z
	 ia8iQrIfh0+AIht2iX76uV8u0FIqP1CKrfrvpPQ1kizWRn380rU7PwX0ucBbry9AIPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nstLvA1Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF039606A31F
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nstLvA1Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 823A01F000DA;
	Tue, 29 Dec 2026 15:15:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798557354;
	bh=L8wI6OG0rqW6cHiZVMqY3nuEzewTSeqlwDuat6/Nc2A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nstLvA1YHD/DVwSpoKnNIs7GvqNQmRE0dyr2iwKMnnKj+J0kjpQ18aPelNeNa8DZp
	 rI4hGwMmyETrbWZLxinVXCiuaiD06iXnjIhqNvglQDbBE2a3hGymy/lZi7pWEyJNsb
	 5sQsLwbYnA1r8H6fBUozvOdlI64m545AAFvishg9Dc1pN1IeQuZNP6oTWXTOde4ZsU
	 fgl3ufKhtvp0sZ4Z+93C1tIwBPcO4lkjoGAwYIH/0GbM5sTnwdEq3AAexusUD4AhTW
	 A/ClmoMAxsao8K9ysU/3oL4uGWyjyzmGO9GJDgObOB3EV/txluIKeaOlkUl7QWF3ZO
	 AWHSqb0o6LgWg==
Message-ID: <sashiko-outbox-291698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 12/29] dmaengine: mmp_tdma: hook completions to
 dmaengine BH
Reply-To: sashiko-reviews@lists.linux.dev
To: "Allen Pais" <allen.lkml@gmail.com>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <9b95b24cab84761cec2fc229c4ecdc62f2961916.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
 <9b95b24cab84761cec2fc229c4ecdc62f2961916.1798555165.git.allen.lkml@gmail.com>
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
Date: Tue, 29 Dec 2026 15:15:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] dmaengine: mmp_tdma: missing dmaengine_kill_bh() on teardown
- [Low] dmaengine: mmp_tdma: open-coded container_of() in
  dma_do_tasklet()
--

commit 48e9b00487ecbd3fbd49ecd8b06aea43d99396ec
Author: Allen Pais <allen.lkml@gmail.com>

dmaengine: mmp_tdma: hook completions to dmaengine BH

This commit replaces the per-channel tasklet in mmp_tdma with the shared
dmaengine bottom-half helper.

> diff --git a/drivers/dma/mmp_tdma.c b/drivers/dma/mmp_tdma.c
> index ba03321eeff79..d20aaa7567a6d 100644
> --- a/drivers/dma/mmp_tdma.c
> +++ b/drivers/dma/mmp_tdma.c

[ ... ]

> @@ -346,9 +345,9 @@ static irqreturn_t mmp_tdma_int_handler(int irq, void=
 *dev_id)
>  		return IRQ_NONE;
>  }
> =20
> -static void dma_do_tasklet(struct tasklet_struct *t)
> +static void dma_do_tasklet(struct dma_chan *c)
>  {
> -	struct mmp_tdma_chan *tdmac =3D from_tasklet(tdmac, t, tasklet);
> +	struct mmp_tdma_chan *tdmac =3D container_of(c, struct mmp_tdma_chan, c=
han);
> =20
>  	dmaengine_desc_get_callback_invoke(&tdmac->desc, NULL);
>  }

[Severity: Low]
Can this use the existing to_mmp_tdma_chan(c) macro instead of open-coding
container_of()?  The rest of drivers/dma/mmp_tdma.c already uses that helpe=
r.

[ ... ]

> @@ -583,7 +582,7 @@ static int mmp_tdma_chan_init(struct mmp_tdma_device =
*tdev,
>  	tdmac->pool	   =3D pool;
>  	tdmac->status =3D DMA_COMPLETE;
>  	tdev->tdmac[tdmac->idx] =3D tdmac;
> -	tasklet_setup(&tdmac->tasklet, dma_do_tasklet);
> +	dmaengine_init_bh(&tdmac->chan, dma_do_tasklet);
> =20
>  	/* add the channel to tdma_chan list */
>  	list_add_tail(&tdmac->chan.device_node,

[Severity: High]
Does this leave chan->bh_work queued when a channel is released or the devi=
ce
is unbound?

dmaengine_init_bh() requires callers to invoke dmaengine_kill_bh() before t=
he
channel is freed, as neither dma_async_device_unregister() nor dma_chan_put=
()
drains bh_work automatically.  Neither mmp_tdma_free_chan_resources() nor
mmp_tdma_remove() calls dmaengine_kill_bh(&tdmac->chan).

If a completion interrupt queues chan->bh_work onto dmaengine_bh_wq just
before mmp_tdma_remove(), devres frees tdmac while the work item is still
pending or running, resulting in a use-after-free.

Also, the commit message states that dmaengine owns the teardown mechanism,
which does not match dmaengine core behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798555165.gi=
t.allen.lkml@gmail.com?part=3D12
