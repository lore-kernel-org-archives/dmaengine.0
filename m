Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775072;
	b=UPrA+nFFV6vabXMA2IdRuA/Ay/axd6X9UOlYgQFvQ8rNhubpa1g53fPmeslQrlk9FPhL
	 4V0X3mN7jImhsTaL8q1vqa/WqICD9JH1xJPUqgqmVcUBuLdJkxbeB+53YTG2t7JhsZAuv
	 gjZeika4ocydKumcRdgU9Wy/qsftYbcmlpZVDW6p15krkQgiA7NOHVVbn9rhxo9hHNZm9
	 4Qpbssh2OrE/skm2pF9y/7COjW35g2FY7bHISPOf0SoF6nqzjzM+9TlzP6dvxkDJQ0+gE
	 Ao1DlHEnTxcK8i7Ap+01g2hgyzDFaKYlP489ebiVMIz8dY0OqgQu99lEuoSr4E6gXbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775072;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=26TOVNtjyarWivgZY9e27Wf13r7oMoT10wlwiM9O6zQ=;
	b=wthA4if0KM19QTR9UpLxhU4J18Pn8YWhOAHOII9U1rbB8/uUUUGI94gDWCRSMyAl9DC0
	 5NJsxYeHO0+UcJmSKYtNAi7iCrFi1XSkmpmiIBfOL6376bBsBZfFcL4vLgHvwSCmr5TkG
	 32au6Ombn92RsPKok2VBv6IUQG2XFRlHodlqrWKlVujDcgQ1BkPpvwAeFjVTit6MkamXV
	 hzhW1eQfULUfFpYi0IPuDuWZJmE18KjAgw9MXRRm9WhuY99suf8riAl+0v35+Eaz1ZwHd
	 dmU2lSfUVR+Q7KOhNNLjIkIAHqj0zc+UTiq/o+sbPGYGPqRtcBXDLUalscHhsvTNhCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QdwhIzfT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F7C1606A31A
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 13:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QdwhIzfT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13BFF1F000D9;
	Sun, 20 Dec 2026 13:57:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797775072;
	bh=26TOVNtjyarWivgZY9e27Wf13r7oMoT10wlwiM9O6zQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QdwhIzfT3ES6W6dN+w/y6fJqK//5lvTWUrvy2IfXK9oIaoeHjPUgqiwigq0qQrykk
	 iw4UvSwCaSQ9CYXWDgqcZwMVxHoEsisY/e3pjpGbuF2HXSGUrrpfhqmRB9I+ThgJI7
	 Hvt0drikrm0cbOZusmeLE4hx6MrTnWcUraHd3mD2YjAQI0hWgsIuNF9G40TGFbQTp2
	 GU0GyRUADHX9hXFbMXk/12eOkrSVkZ4kZqjErwL4DAZwooe1ujlZgegW5sjxxZmVGc
	 +CkKqDs0bEA3nEiip49Xq00jCLEbh6441IgRs2UxrmcgFN8O99zD5o5YM54wEWfqg+
	 KrqShNCDHbwRA==
Message-ID: <sashiko-outbox-280407@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dmaengine: txx9dmac: Protect dc->free_list in
 txx9dmac_terminate_all()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Runyu Xiao" <runyu.xiao@seu.edu.cn>
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261220134236.4173393-1-runyu.xiao@seu.edu.cn>
References: <20261220134236.4173393-1-runyu.xiao@seu.edu.cn>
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
Date: Sun, 20 Dec 2026 13:57:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dmaengine: txx9dmac: txx9dmac_terminate_all() completes
  cookies before unmap
- [Low] dmaengine: txx9dmac: txx9dmac_terminate_all() runs deps before
  callback
--

commit 0377196ba9d578d62144d80728a46ab1686b7b99
Author: Runyu Xiao <runyu.xiao@seu.edu.cn>

dmaengine: txx9dmac: Protect dc->free_list in txx9dmac_terminate_all()

This commit moves dma_cookie_complete() under dc->lock in
txx9dmac_terminate_all() and replaces txx9dmac_descriptor_complete()
with an unlocked cleanup loop that returns descriptors to dc->free_list
via txx9dmac_desc_put().

> diff --git a/drivers/dma/txx9dmac.c b/drivers/dma/txx9dmac.c
> index 04de7f7ef31d8..56a2a01ecd623 100644
> --- a/drivers/dma/txx9dmac.c
> +++ b/drivers/dma/txx9dmac.c
> @@ -904,11 +904,23 @@ static int txx9dmac_terminate_all(struct dma_chan *=
chan)
>  	list_splice_init(&dc->queue, &list);
>  	list_splice_init(&dc->active_list, &list);
> =20
> +	list_for_each_entry(desc, &list, desc_node)
> +		dma_cookie_complete(&desc->txd);
> +
>  	spin_unlock_bh(&dc->lock);
> =20
>  	/* Flush all pending and queued descriptors */
> -	list_for_each_entry_safe(desc, _desc, &list, desc_node)
> -		txx9dmac_descriptor_complete(dc, desc);
> +	list_for_each_entry_safe(desc, _desc, &list, desc_node) {
> +		struct dmaengine_desc_callback cb;
> +		struct dma_async_tx_descriptor *txd =3D &desc->txd;
> +
> +		list_del(&desc->desc_node);
> +		dmaengine_desc_get_callback(txd, &cb);
> +		dma_descriptor_unmap(txd);

[Severity: Medium]
Can calling dma_cookie_complete() for every descriptor before
dma_descriptor_unmap() expose stale cached data to callers polling
txx9dmac_tx_status()?

txx9dmac_tx_status() checks dma_cookie_status() without dc->lock and
returns DMA_COMPLETE as soon as chan->completed_cookie advances.  On
DMA_NONCOHERENT TXx9 platforms, dma_descriptor_unmap() performs the
cache invalidation that dmaengine requires before dma_cookie_complete().

After spin_unlock_bh(), a preempting task or an earlier descriptor's
callback polling a later descriptor can see DMA_COMPLETE and read stale
data before dma_unmap_page() runs.

Calling dma_descriptor_unmap() before dma_cookie_complete() avoids this,
as dmaengine_unmap_put() is atomic and does not take dc->lock.

> +		dma_run_dependencies(txd);
> +		txx9dmac_desc_put(dc, desc);
> +		dmaengine_desc_callback_invoke(&cb, NULL);

[Severity: Low]
Should dmaengine_desc_callback_invoke() run before
dma_run_dependencies(), matching txx9dmac_descriptor_complete()?

Previously txx9dmac_terminate_all() invoked the descriptor's callback
before submitting dependent transactions.  Reversing this lets dependent
work from clients like raid5 (ops_run_compute5()) run and complete
before the parent's callback updates state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220134236.4173=
393-1-runyu.xiao@seu.edu.cn?part=3D1
