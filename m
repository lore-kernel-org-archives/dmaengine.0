Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881593;
	b=0CLJ/JIfyboQHX4eaKXeFrtFX9VpX0bLdubHYmON3Bhdgwtcyyv+xxKYa6Co9TWfqNkh
	 o2NPY4xi9Nrb/KOaG0yJ5PtcQUasQUwNUrzrVfWBFQ5ln7QAQhKWK3JKAGYoNokGVX7mE
	 Uu3HP/mbUcdRoZzlF5pKS8VhXeOY2yajCzijmS+my7A6sS/FGcjHUPN3BRaZ64eMTBm2w
	 a2yyUe3FVkAZmPO69tbFZywZSCJ7C43paSgmEButR/WimPPj1W7h6nnjYTQkqzNxxp1mE
	 RujpWDk0+uPjdNmZ6L+CCTLgWk8gF9ON74SH+2qCy01LtfybzJLTC/gYAdC/kj56ZlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881593;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=cyb/OCKABQYpXjloeSNtHDe3pZ88ezw2ruN35PA6niY=;
	b=MmnqRTddtwmg2q6qrllLPtTEGxig8smjAn4NZ2jyo0wJb38F+k3KDcxOXBNPAQ+AhtEb
	 Cvvu5y0ZQ563GCH9mbCHkPYs/+EzAxtl246Sd86pH8gZmLvhPpkyb7UYUmD0l477uHUCQ
	 4qqOCMgrI3q67NCMQChL67XBtCUsU1U8fD1P/dnptVKP9iBnQJnrboyHR28qvJIpHOhgD
	 Rn4SE3onkt2+5Us5wKWJdwJ1Hi5L8rGMgOXIWxZu0ZSTBT+ySFMZWWxpWr9FfinDvTign
	 VGx8WuLwrWMAdRvS0MATlHad5sIIXJBHlqs96DcyhnJXCDRsDR+IgNwkmsxk1N9nrNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=YsMvXphu;
	arc=none smtp.remote-ip=212.227.15.14
Received: from mout.web.de (mout.web.de [212.227.15.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22252606A31A
	for <dmaengine@vger.kernel.org>; Mon, 21 Dec 2026 19:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22252606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=YsMvXphu
DKIM2-Signature:  i=1; m=1; t=1797881584;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:v9e8rHcOgwHXgWnQP0FC+URIjufb
   sfhkQzda3LhGTfOjeEa5PMoW1y7/rW9JN6F3YFM1PZgwehVzRrsT9IAbiNoc23R+LRoJBXF6jvp
   4A61KOlyL1zKG13tYEvXIZdPrBXnLFY/U4CGMEK9liy0PI1yng5YazuU0892ssLFzgNaqdzVIsH
   UoY9WuOjCeJBfbSbTXY2FLlQhIGUxGG/rn8EeNOp4iv0o5o1IJoS0slawiidN9KpzYXaySftWfK
   jmtR/ZqSDbGd1JmADP0Y00sgFxKygXQm9p6taKQeWXOtDfQL4BBuLKX4yHIcSEt27DKFTzlmTPZ
   kAtaxGcm6MaavQ==;
Message-Instance:  m=1;
 h=sha256:
   qIEcWz/dtFAQNPndoc7jwyvFg+9PSxQEZWbnTEIDPKg=:
   1elGY/ghMDK8vwKnQNzGQchXlImIsoCV0mKfj1sxB9o=,
  sha512:
   Tl/MtGvE8pLPuLk4y7pEN57IVYrNHf3DmdkdW8gBPOyD7PUZHaiRDik7LF5PaUtmB93qQCa0Md4bNL3WywwL8w==:
   ahWjfMN3O51M/mdh2Wr3WW2GSrf3uYN8rZhiqUjfLnkNbWCEz8VSSj9f+pREQspsOakFArQWffB0UO1sawpZlg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797881564; x=1798486364; i=markus.elfring@web.de;
	bh=cyb/OCKABQYpXjloeSNtHDe3pZ88ezw2ruN35PA6niY=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=YsMvXphu65+Ce8naGYw/3okAXJpf/DKXkW32piNndgpdrBmy3ErMahB9vJaWSVRh
	 vvRhS4+kCj3lGEPpI6EILgblhkemcJfa2ZGGxJTt0xmtgGFQie82sybTGpIAeXAWy
	 NWYhbhlMGc7/Pn6g4xjGiPm4WG1L2sgefPZttkfwmVqrAopxa7LMoLgkvVWgsz9t3
	 cRbuDf3wHc1yDvdqXO1PxBNWbKzcUCPJk/A10zM73frmmnPGrJImPFcxfChtLXBa8
	 Xe0Tx+SXWFgmqC090WumN37AoP23QeTrzuYvwllD0JFcQy51geMwkiPdiC/o7Dfpu
	 HlZnOWcac+PEA/lWVQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MxHUC-1yYlVr38Bc-00ss78; Mon, 21
 Dec 2026 20:32:43 +0100
Message-ID: <63fde767-936d-437d-9809-413f9c4a397a@web.de>
Date: Mon, 21 Dec 2026 20:32:31 +0100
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
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
 dmaengine@vger.kernel.org, Kelvin Cao <kelvin.cao@microchip.com>,
 Logan Gunthorpe <logang@deltatee.com>, Vinod Koul <vkoul@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
References: <20261220122106.4009-1-davemadmaxxx@gmail.com>
Subject: Re: [PATCH v2] dmaengine: switchtec_dma: check ioremap() and put
 device on error
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261220122106.4009-1-davemadmaxxx@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:TqvGp8CjgOoB0uHNDpPtgjM57YEbw2UCdd7wrGoR06L/a9MSd7y
 xJP99UJMFyFL66CztvqiTTufbl+rfpJMxsqww2KnjtlEDON2jRy/iw/RhqcP3AltnqlpMJ2
 uSRJWuX/JITzfHKcBKSMzN8MveEM/VPujCG4Vgagrio8/dwcwvq0Fj1zWsN7U4ZIH4gpnY+
 sMqYxhXS/KZYFEwNiH8WA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:o88+Gq/ANJA=;3YRSG/6Uo10kM3XjdfrLZxzWe4Q
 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
 41w=

=E2=80=A6
> +++ b/drivers/dma/switchtec_dma.c
> @@ -1262,6 +1262,10 @@
> =20
>  	swdma_dev->bar =3D ioremap(pci_resource_start(pdev, 0),
>  				 pci_resource_len(pdev, 0));
> +	if (!swdma_dev->bar) {
> +		kfree(swdma_dev);
> +		return -ENOMEM;
> +	}
> =20
>  	RCU_INIT_POINTER(swdma_dev->pdev, pdev);
=E2=80=A6

How do you think about to avoid duplicate source code a bit more
also in the implementation of the function =E2=80=9Cswitchtec_dma_create=
=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4-rc4/source/drivers/dma/switchtec_dma=
.c#L1247-L1344
https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Do=
cumentation/process/coding-style.rst?h=3Dv7.4#n526

Regards,
Markus
