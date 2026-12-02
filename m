Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796193956;
	b=yosJ5fbwp+qQJ9D4oHLRu9V1qgfOGLd5zYuVGSAZ36flN74Wp2p52BdhbgNacXxeZaQ1
	 WrZq4EmD9TDLi6piWxcyJpODOCkB6BCz8stO4vred3baVTx6/23DaAOcZgzBKy2p2dQ/4
	 7Ww1/g7iUfQJbPpqlLuwN757wqfHQ4oonZwl59fywqNx2NGtDFsyyeIrQ2iw5NDTL4cGp
	 IL4Vjmung4F0SV5blFQfaheB9CSJxG63mFewB7uM22LchiHnQNjRxaNwKAVJZT9rQ7NWV
	 +RBR8tzINJeHz+Cvha/eDrn+fjgkpuMt8DMUdaWrraw3CA0ioB31LVzrsuCNqyXoWHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796193956;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=XAeRMXneTpKy9L/FwnWyWTiNqakS93sb5762CC+BOwY=;
	b=BgA73abAsg/hT3NbkNROG0K7UxHvTLxutn2h4qEu2HJ7wdI1tF1En9Tz8HR5aV7VeeNO
	 nHxOZYk7KfXDCVHs/EWE2/+TuQS2nyf7Za3j9WEm+mIvxjclkx6mQHyvznFacqpsk0oSa
	 Ud5Ahr29RBaj+9z42PK2pV9DgM5sgxQ2DGiva8dIAYcxkG+7NV8Ua8j1YWS+GcTaq0GCz
	 XLrqeJRT+N48gwUIDuaQQ7hcUV6ICCa1nO0gKCb3YHq2oa2C8t9bj1BvFEbFo2dLC4jMJ
	 vG/j7YwybkNr6J8NHqxmBWYfAy6L0Nky0ZR1nBELFPpcKL/lqSDjU2TEKUKmUNSrgSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SmHBwZq8;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E144A606A31A;
	Wed,  2 Dec 2026 06:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E144A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SmHBwZq8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=XA
	eRMXneTpKy9L/FwnWyWTiNqakS93sb5762CC+BOwY=; b=SmHBwZq8AtCTQFRaV7
	qr7xf680UzpqiyLA+t3hOFioaxeohKNlH19aTP2CBWJLpmyL5mCs4j1YDD38W4vQ
	Wg2c3H8rBqvwswkuUl3Om4x4zDMzyMDi6sK/b4ZVSV9Xw9jFcd2nqFA0ffbPa02t
	0OTMdtmjOoImxWMtnOxTykCDs=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDXP9iAvg9rI6nUMg--.17351S2;
	Wed, 02 Dec 2026 14:45:21 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] dmaengine: mediatek: mtk-cqdma: fix list entry type, channel check, and locking in tx_status
Date: Wed,  2 Dec 2026 14:45:17 +0800
Message-ID: <20261202064517.1605347-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aw8raE-BcEerThlO@SMW015318>
References: <20261130134245.1412154-1-zihengw03@163.com> <aw8raE-BcEerThlO@SMW015318>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDXP9iAvg9rI6nUMg--.17351S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zr1kWF1DAF48Zw1fWr4rKrg_yoW8Jw45p3
	98tr1Utay8trs7ur4DGr4jqrWftay5JFZ8Jw4ruF13CrZ8Zryrur17CFWY9FyxK3Z3Arnx
	Aa1jq3sxA3WDC3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jIGQfUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gFuvmsPvoFtpQAA3s

Hi Frank,

On Tue, Dec 01, 2026 at 02:17:44PM -0600, Frank Li wrote:
> On Mon, Nov 30, 2026 at 09:42:45PM +0800, Ziheng Wei wrote:
> > mtk_cqdma_issue_vchan_pending() links active descriptors onto pc->queue
> > via struct mtk_cqdma_vdesc::node, whereas mtk_cqdma_find_active_desc()
> > walks pc->queue using struct virt_dma_desc::node.
>
> how it work previously?

It was silently masked in normal use:
1) mtk_cqdma_tx_status() returns early when ret == DMA_COMPLETE or
   txstate == NULL, which covers most DMA_MEMCPY callers.
2) Even when it does walk pc->queue, the shifted vd pointer makes
   vd->tx.cookie read an unrelated field inside struct mtk_cqdma_vdesc,
   so the cookie check almost always fails. mtk_cqdma_find_active_desc()
   then returns NULL and mtk_cqdma_tx_status() silently reports residue
   as 0 without crashing. The slab-out-of-bounds read on cvd->residue
   only triggers if that misread field happens to equal cookie.

> > +	if (vd) {
> > +		cvd = to_cqdma_vdesc(vd);
> > +		bytes = cvd->residue;
> > +	}
> > +	spin_unlock(&cvc->vc.lock);
> > +	spin_unlock_irqrestore(&cvc->pc->lock, flags);
>
> Use two patches to fix it. one patch only fix one problem.

Makes sense. I will split the pc->queue lookup fix and the locking fix
into two separate patches and send v3 shortly.

Thanks,
Ziheng

