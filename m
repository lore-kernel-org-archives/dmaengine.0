Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935886;
	b=nu3XRNjJWziLTrVCKR/Inc2o1IvEyOVgZArbC2PtugdZJYJL9xLyuBE8KEdOyg21qTL0
	 wcn5yhy9RuuiMFIN6IYSK6g1TFqdVG4pJo6/xV73Iy2PPqJBdBNGmfX45S7Q0ie07xwsF
	 C2fpmLdCNM4vwyRZG92PLgU7a2iV6fIrgE9WRvxUXM+W/wCzyFlU6qST8BPmZv6luu5Y4
	 7rvYHKKCQnRBqvTvmIXrmH1dHyubhbPUKJ+44blUcu61r+4ee+MZfbFxJehpqHVk1XPes
	 YHlEXrl42vffGd/yrVwfEoWquOFWJ1ynSSb47OYeq/muaL4U8gbBTxl9pgxu1gAprig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935886;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=YF/NlWAvJIwrtfNNcSLJydScFSKkMHZpPPxxuR2JC2g=;
	b=ddf1fUo2cHFqSrnfTchdThFlpMVUQc+0+7+CB41ehBQhyawo8/u/Pgu8HCN3nMJ2x9AJ
	 QwxBdyCsiCqjT7OEv9B0cKlpF7JgbARLnep/GQKy08kT8ZaGv/ozZkJ2U7iVLkU7KEP/y
	 lJuglOEWxbThkgkVqClq36v7Aa6yo29TF5d8SxaUQuXvV+Um2M3/j1uA8YrKyK/Tumk3+
	 aFdNR+kBJRtqG94nu33Mnkd2Zr1qvwowx11JoIPOG1b0l/Q8NxxO5jdhZ9fEd7HzoIaM/
	 86HPsf0Bu2bPVHQEHnfQ6PjYSquS/fTRihxScwEybrZR2CTrkvJ0YB+kC3/5ZKA6VOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=spgvd13p;
	arc=none smtp.remote-ip=212.227.17.11
Received: from mout.web.de (mout.web.de [212.227.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B074606A31A
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 10:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B074606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=spgvd13p
DKIM2-Signature:  i=1; m=1; t=1797935883;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:wLMEaoonP95SfuFbqwktmMOW6l8A
   VVssil+HxA602raBDDZkGqXnp6W+O9VlMBai1R+Efs41/hFZHSiA9uqqgaft82WstqANBXwyuPx
   p4XjzXQVgMwitaAmAtev98jehMoNIDp27HaPzFmr1BTznlbUb0xL9BiVaQUPe7FxawEM92y8ZYi
   Lm+Rr7NKmX27GFQu1bU+8fh2zRXGyacUqQcABOKWcMFGIplGW+8P0EC0jHfuPe8cWdNdMLXsLgL
   qAr8oJR9vX1lvTE3Djepx8IwTQ/26rNmoVXMzMFnTtLwzeB9ftTCb1lk1BdOl3dFoDSdDFpL8Mu
   NmayCzT9Qba17Q==;
Message-Instance:  m=1;
 h=sha256:
   Et41QAgVeeKgMc+fd9sP24Jc/DJ+voL9hIpLvEDEIhE=:
   TIJGxXRfbv5qj/W0C2CyxFySmlpcwIMe6yDcoBFYmyc=,
  sha512:
   jDut8jlUSeYtUWQhzJ6BihWHVBOoFi1pOkXkUbBwo1zy5fqbuklEIQpPGeqm9PYbUR8JfAkee1w2bt1c/7sIfA==:
   lUsTDRJTM+SL9XmR1YuJ2QABVaLVhjAal/MO7aj/zSCAakkalJ/Ifatuhh3qooZ4wkNPgTGJdb/wnuBrJ4ayTA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797935882; x=1798540682; i=markus.elfring@web.de;
	bh=YF/NlWAvJIwrtfNNcSLJydScFSKkMHZpPPxxuR2JC2g=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=spgvd13p7JoMm5FQQoPD4Fv5GpD97dE+/gEb2jWTeuIC2LbVQt6IEaKb3Mn71m3Z
	 YXyEgoCdFT4x2vgrMTTnjkYHVcnEXzgAsg0S4mUnT879FEQzH6vShTBBlZufrfczc
	 VsWje3wYEVVQ0081L+k+ppnyEIqF6+HtrJPvRmk//7I9BqUr1tGqgGeews6e/+W4c
	 Y+YEj7/P4g3cu0w0Bg7/AU/8/po8r2j7e9sbN3dOV3dZpG/hh9OQmyar54j8VfHFP
	 fHdsi3jHs1ndbw/tT71qJ+UYom87QFjYyo6LKwQbUhEZJi/PfEyolBO4Uln1VQC3/
	 2O1SzyzvJr0+H3vzNQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1M6pUK-1xihLY1BKY-001k1f; Tue, 22
 Dec 2026 11:38:02 +0100
Message-ID: <32fc2b51-96e4-4f52-9f77-81d8cabb0432@web.de>
Date: Tue, 22 Dec 2026 11:38:00 +0100
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] dmaengine: switchtec_dma: check ioremap() return value
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
 dmaengine@vger.kernel.org, Kelvin Cao <kelvin.cao@microchip.com>,
 Logan Gunthorpe <logang@deltatee.com>, Vinod Koul <vkoul@kernel.org>
Cc: linux-kernel@vger.kernel.org
References: <CADy8qZi_9=oL2Su_dpmWan-=sYz137OhzS3XbWBhPRRRUdscGA@mail.gmail.com>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <CADy8qZi_9=oL2Su_dpmWan-=sYz137OhzS3XbWBhPRRRUdscGA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:fVjgZ6FHif1JegCdi/016QkDPhjYybvsZa21Jbd51KnivpEY6QW
 i50GZbLp1mV8pnrjHs9en+iDdzsBRniueVrowrNoCgo1MXdH++yDDADM/QLDWaLcjXj89ab
 4ZWKffl7sv4+wScJTgAIR9voPE5Ry9c1uEp5m23V8FgZxySnRhaCfFoXK3elwJ81BKMY7hw
 TQNaKnu2ElJWrDXPvn+uQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:66wvkTSrVCs=;UGcodaoyHY3nrt+fBEuoWMZTkGZ
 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

=E2=80=A6
> +++ b/drivers/dma/switchtec_dma.c
> @@ -1263,6 +1263,11 @@ static int switchtec_dma_create(struct pci_dev *p=
dev)
>         swdma_dev->bar =3D ioremap(pci_resource_start(pdev, 0),
>                                  pci_resource_len(pdev, 0));
>=20
> +       if (!swdma_dev->bar) {
=E2=80=A6

I suggest to omit a blank line here.

Regards,
Markus
