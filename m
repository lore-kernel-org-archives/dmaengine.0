Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278116;
	b=GxNG5/ySc9rSbC2bStoMsYgk1Ht7BoLFLoQ7f7LPowxA4LRbvWduJ0aWtK9uT4XvPIID
	 ihwS1YMgim3VCQIerprtws8zF1nn9O9XLgIubizUeH8aBT7kiYuUPUVFMxpJlR6+Wq+f8
	 NxqID0UhHPWysPPF12ASKkfnLKvWNDZBBpWGRwzuxCp/QfTF1yZGx0T3ru+K8uPRpLpKh
	 h7dw23IvpoXRk52w0iDhJ6fgNht70/6PzFxrZiCcPit2DbEr4TR1DLKUT6Q6PYTB2R83Z
	 dyV1VxKElwdVJze6CAt/Ytrdyndf1qZHAc1o+49ozhTKvtxEa17i/JQ1i+/1LLRipIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278116;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=5BkiPPVTNbzfi8pt/Y+BjOgZ0JbIZy7N2WSrzoGIeC0=;
	b=kC3g6pb8icAE8EhsuDU3qUgnPdw/pJ2eZsfygE9eKvQ+0Q9QuIHTSBJOoMa3EhbTUF91
	 NI5xaoMVeY0tvMdM0Z/1VpbFJP8ja8hip/Yo8XCQsMadp9ZXccqAVSd7bo+MmUk/VWNEg
	 qf9VXZFVXQ8vbUIUAtTsAMyPPlnvgJHFBUeVUL3jx32i6LAX6jN4z0H2Z23GemxfmBl20
	 uEPZKqKq0qqQBZKbHcIZL3F/yhfMoYZ8QKLGMg9YCKmN685yWcUdptRJgOtrlki8IQlHT
	 SC58h0CZEuU2QLrwyDDS49/XmHGBKW5vrZ+il12Q0UFfFDUUFaIzFrolzkTXSz/7p2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=G3TQ0reh;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7ADA606A31A
	for <dmaengine@vger.kernel.org>; Sat, 26 Dec 2026 09:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7ADA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=G3TQ0reh
DKIM2-Signature:  i=1; m=1; t=1798278113;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:U4SYBCtBkImCZ1z/WQvjREQwIO/O
   kiSHe1PX82hjHzAwESPcI4joaVBdDO5Gkd57Bq+Zk6uVUyNzRteoMIYJoJ1gjitKE1KuNPqYDqt
   RW0L6rGgL+Doi4WeB7dUnsFRCWPDjv1+qXBtCGkmglcbnQj5qEClacuzPIrnSKoat7j1vKQL2xp
   i1Zd6AHOAL9einuV6W6Zs+gbpqy1mHKuIdhTJxrkogRmGSquPOn5UaOFT4XOqX3V27cPOFmXKIR
   EIWC8TqMIGe7ehPykM8JzdD1b0ZFNWFuM1lAOmse19ASKa2aiL2hCxLunqeFHlavSHCBvk1VX3u
   IKsZDGxUJv42BA==;
Message-Instance:  m=1;
 h=sha256:
   96IdtTK2HKabuPyLUsh2ianU1tufhQko6DYoGDrvq8c=:
   lzVykv24INIcUM2sa+u7Z25b9JgG3rn49Yz0XrWHZX0=,
  sha512:
   Xhp1IpaHFYK92pkj4UCcCwIDIe+97FeNVwjcLLrqnNVBfHY6kkSukxg67SuFQIa1erBaKiiUmK7GP7BO7lGh9g==:
   bxsoDkzgST9axdj6VNmVJ7jV5pAYxACt3X20qSiMCuxQ2Qoh3z+wtSbjY8qN3SgNkKavWNmejMvtO83W759i8w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1798278073; x=1798882873; i=wahrenst@gmx.net;
	bh=5BkiPPVTNbzfi8pt/Y+BjOgZ0JbIZy7N2WSrzoGIeC0=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=G3TQ0rehYtK4OUs0mi31JN+235GMMLIgAq84Vf65JzYTkMESicuLu9hegiw6Qd2/
	 CrztwchaP575sJb5aFwnRmUzoZ4kqGCfiC9FVc1OuSTQEkur907s7oyCHZbwrff55
	 FNKZwFRmAXrOglGKfVN5d2Nc1v4DtPfP6XDG89N3+O0xwGpkyb0GGqmWbpruqtiIq
	 HtH5krqvYQYAWOs24Z3mD7yccfrWVPeEcaWUnKvNHe8aWzgx6g+QG+aPTmlO+jol+
	 1e+xWZHkg0bJMhQuz5/JZco4dwXWSMcc15869XSUvbDx0cTtam+nF4018bicPsjA3
	 OXDXENhx2VewNMBQxg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1M3DJl-1xdoIv39bB-000T70; Sat, 26
 Dec 2026 10:41:12 +0100
Message-ID: <a2d72262-88c4-4bf7-a8cc-ac3a2054b060@gmx.net>
Date: Sat, 26 Dec 2026 10:41:11 +0100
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
Subject: Re: [PATCH v4 05/28] dmaengine: bcm2835: Support dma flags for
 multi-beat burst
To: Andrea della Porta <andrea.porta@suse.com>, Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 Florian Fainelli <florian.fainelli@broadcom.com>, Ray Jui
 <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Saenz Julienne <nsaenz@kernel.org>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>,
 Phil Elwell <phil@raspberrypi.com>, Dom Cobley <popcornmix@gmail.com>,
 Maxime Ripard <mripard@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-6-andrea.porta@suse.com>
Content-Language: en-US
From: Stefan Wahren <wahrenst@gmx.net>
Autocrypt: addr=wahrenst@gmx.net; keydata=
 xjMEZ1dOJBYJKwYBBAHaRw8BAQdA7H2MMG3q8FV7kAPko5vOAeaa4UA1I0hMgga1j5iYTTvN
 IFN0ZWZhbiBXYWhyZW4gPHdhaHJlbnN0QGdteC5uZXQ+wo8EExYIADcWIQT3FXg+ApsOhPDN
 NNFuwvLLwiAwigUCZ1dOJAUJB4TOAAIbAwQLCQgHBRUICQoLBRYCAwEAAAoJEG7C8svCIDCK
 JQ4BAP4Y9uuHAxbAhHSQf6UZ+hl5BDznsZVBJvH8cZe2dSZ6AQCNgoc1Lxw1tvPscuC1Jd1C
 TZomrGfQI47OiiJ3vGktBc44BGdXTiQSCisGAQQBl1UBBQEBB0B5M0B2E2XxySUQhU6emMYx
 f5QR/BrEK0hs3bLT6Hb9WgMBCAfCfgQYFggAJhYhBPcVeD4Cmw6E8M000W7C8svCIDCKBQJn
 V04kBQkHhM4AAhsMAAoJEG7C8svCIDCKJxoA/i+kqD5bphZEucrJHw77ujnOQbiKY2rLb0pE
 aHMQoiECAQDVbj827W1Yai/0XEABIr8Ci6a+/qZ8Vz6MZzL5GJosAA==
In-Reply-To: <20261127122236.4976-6-andrea.porta@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:zrlZ/I2FL0mq5VDt/GGAQnAfiRvZXsY2pAeT5Z0IaEaiFnJ7L50
 I0h22lXuZygY2MZCApatbvYETFx78p5QwgpywJCBsytde3nZKkw7FAztUHBGtJIkv1bzbpg
 zVsv90lf3T1KvudyOKYMnWxMkFm+svUOQWVtcLYNJyoY0gjtrclfj/m+ukpwpXY6EH27L5W
 WCvxQOiTSCc9v7A3KdNrQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:tBsHVvJpl0Q=;3zfVeWtVira5enD+k1oEioaUhZj
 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
 jXRIEKorjynpbCOEF69737qXNQAg==

Hi Andrea,

Am 27.11.26 um 13:21 schrieb Andrea della Porta:
> From: Dom Cobley <popcornmix@gmail.com>
>
> Use bit 30 of the dreq value to enable multi-beat bursts on a channel.
> This improves DMA performance and is required for HDMI audio.
>
> Signed-off-by: Dom Cobley <popcornmix@gmail.com>
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
in order to provide more context for "required for HDMI audio" this=20
applies to the vc4 part [1] ?
Maybe we should provide at least a link to this pull request.

After this:

Reviewed-by: Stefan Wahren <wahrenst@gmx.net>

[1] - https://github.com/raspberrypi/linux/pull/5458
> ---
>   drivers/dma/bcm2835-dma.c | 12 ++++++++----
>   1 file changed, 8 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> index 7bd1fbb2c36d..d65a93be5fa1 100644
> --- a/drivers/dma/bcm2835-dma.c
> +++ b/drivers/dma/bcm2835-dma.c
> @@ -165,6 +165,8 @@ struct bcm2835_desc {
>   			BCM2835_DMA_S_WIDTH : 0)
>   #define WIDE_DEST(x) (((x) & BCM2835_DMA_FLAG_WIDE_DEST) ? \
>   		      BCM2835_DMA_D_WIDTH : 0)
> +#define BURST_LENGTH(x) (((x) & BCM2835_DMA_FLAG_BURST) ? \
> +			 BCM2835_DMA_BURST_LENGTH(3) : 0)
>  =20
>   /* debug register bits */
>   #define BCM2835_DMA_DEBUG_LAST_NOT_SET_ERR	BIT(0)
> @@ -630,7 +632,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_p=
rep_dma_memcpy(
>   	struct bcm2835_chan *c =3D to_bcm2835_dma_chan(chan);
>   	struct bcm2835_desc *d;
>   	u32 info =3D BCM2835_DMA_D_INC | BCM2835_DMA_S_INC |
> -		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> +		   WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> +		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
>   	u32 extra =3D BCM2835_DMA_INT_EN;
>   	size_t max_len =3D bcm2835_dma_max_frame_length(c);
>   	size_t frames;
> @@ -661,8 +664,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_p=
rep_slave_sg(
>   	struct bcm2835_chan *c =3D to_bcm2835_dma_chan(chan);
>   	struct bcm2835_desc *d;
>   	dma_addr_t src =3D 0, dst =3D 0;
> -	u32 info =3D WAIT_RESP(c->dreq) |
> -		   WIDE_SOURCE(c->dreq) | WIDE_DEST(c->dreq);
> +	u32 info =3D WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> +		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
>   	u32 extra =3D BCM2835_DMA_INT_EN;
>   	size_t frames;
>  =20
> @@ -714,7 +717,8 @@ static struct dma_async_tx_descriptor *bcm2835_dma_p=
rep_dma_cyclic(
>   	struct bcm2835_chan *c =3D to_bcm2835_dma_chan(chan);
>   	struct bcm2835_desc *d;
>   	dma_addr_t src, dst;
> -	u32 info =3D WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) | WIDE_DEST(c->=
dreq);
> +	u32 info =3D WAIT_RESP(c->dreq) | WIDE_SOURCE(c->dreq) |
> +		   WIDE_DEST(c->dreq) | BURST_LENGTH(c->dreq);
>   	u32 extra =3D 0;
>   	size_t max_len =3D bcm2835_dma_max_frame_length(c);
>   	size_t frames;

