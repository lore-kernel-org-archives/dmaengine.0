Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796072683;
	b=yeZ8gywBU0228wjUzsiC0DopNclFwjytF4qLPuGZIPf9zzzY/QApoJ29AYhr5Jpn/DBf
	 HccF3mtK4o9ta0uB21IX0aHxSKHvY13TgObjy+/KIBtF215Frg1gZh420eRqRnVgLbiIT
	 piCuX1gq8kM3fEwfG5UinSZZsM5BAKGz29R7jlid+ZD2JXK5hG1unDTLTdIhyvq1zCJu6
	 yY677WXcNc6CERbZQaAk8OaCw5HC1MX9aQpjPzVdS+mLDeZUplNfK795wR7jftICxbA6f
	 SMAumsi6PIT/2zkKejjMEFT+vukkIKTV/pkrPwSElIqRnuofK+1bg4pH8K91zrI26RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072683;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=jubYra/MunoyuOr+z+rs6ZAPAcx5Wz3ctGLAM3SCGRs=;
	b=2pG6yRSosLYy5ayFAxsnspyjMTMXoahnycnuGs/7NjVm1dEYfP/gVyS4Pt9C02JL+wdM
	 AZRZX8h/npAu3YXBngQaNrZgJRO/3Vaehopc7P1nRgEAFB26Vy6j4Pm9Tx9HCGsy3weq8
	 iOX6+Utn1DHWamUitMIPRoeaZprANoFfigRyiXhSEkqkhhvqsLCoZ+U9yMUf8K/TbJx+h
	 cxUF16O9wZWZbQTODMvNGZXr/XnIhhXwDKeaK196qvn+L0a/BBVS8qQ0x5RjP4thadQQ3
	 AKCPlLHDc/CE8SWd8p102Zpem987OvYDT/tTtFd5ALaan267W9+7Xjh7PYzmCnKIepA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=kMKK5kcy;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E30606A320
	for <dmaengine@vger.kernel.org>; Mon, 30 Nov 2026 21:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E30606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=kMKK5kcy
DKIM2-Signature:  i=1; m=1; t=1796072680;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:hRp+lhJW9MKd1aP2d6fGdeVVZcVu
   P3t5y9v+O8yW0fN0n2VksTFC7mKznvQeasUcW4ZjicAb3XuKAtIlpTxVAJKqQJWrQlEcTL5X89z
   3wo1WnCLULoVTPbiNBQf19AwACZbtW5gjiH3FuxMO2UAdUUVoq7iljgVIEvwKMbfqGiqSYkwdU4
   UwJwZ2ilGnD6+yvxWrDAOGDFKfVR/pSl2j/5EKAhYXKgOC8HU/ollHbG6+sYhQq5nMU6TV8gK9L
   GI7qpvGMOMTPENrYkYd5VQGxCK3OCQ/58HFlh1hyRo8Df7Y8KAm87Orz+qy5QSenv5VozbamiTx
   6q7u96eIJp2bGg==;
Message-Instance:  m=1;
 h=sha256:
   wbGne47WapsIugMh1D+EXQd6jK+sbO62ANXdKg9eTYo=:
   jubYra/MunoyuOr+z+rs6ZAPAcx5Wz3ctGLAM3SCGRs=,
  sha512:
   R8/r9vNSW4ayrnskFKQT861c7EgCqiSRgZ+KBeKO2dwXBm9sXMwaHx3T8JtN0Fv24pOdfD7wUWHATFiqIROUaA==:
   chr9SR7YwBKenbu1ymjVoEhXtrAp84dQDbCUP6Vn9k8fEUPiMUbExIzbEnP0YXbNlNM2gR1pMbW9VI4yDNfkaw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1796072593; x=1796677393; i=wahrenst@gmx.net;
	bh=jubYra/MunoyuOr+z+rs6ZAPAcx5Wz3ctGLAM3SCGRs=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=kMKK5kcyVarn1Lwie8DZCamzVOmcB4PigbfItBudAJc8jAXYCBoPt+MfiOCgUaPL
	 7KWCMFwon7QmTUbWQa4qwwTqKb+NCoOpI1Vru3vd/BTOyic0y5YYg9uVGgF/XRlds
	 qXC7yL8G78Cf3r5PecLJFI8Y1fPF/ovoBNvjHOCU7qEqFJ8mdjpL+eOvaWt+s6yfr
	 4wPGq3PIcpyAn63fFZGczLHYoWG7tQEt0cEyMm4Jihe+E0vBOWRc08HLZ40PWcX62
	 LhiX2Tm2zQMSS4h9Vtyb5PF4Zp/0CS/xvarM8FeAtTBy4pKHaJv0LmT8fQ0UCSezf
	 pMKw6NImwtF7U9lvCw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N2V4J-1yUTUM17SJ-015Sqf; Mon, 30
 Nov 2026 22:03:13 +0100
Message-ID: <fbb80edd-66d2-46d6-9819-b9a218c4f711@gmx.net>
Date: Mon, 30 Nov 2026 22:03:11 +0100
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
Subject: Re: [PATCH v4 20/28] dmaengine: bcm2835: Support channel subsets in a
 controller instance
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
 <20261127122236.4976-21-andrea.porta@suse.com>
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
In-Reply-To: <20261127122236.4976-21-andrea.porta@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:d5UJmWFmzZCbI4dYPvSMrwLDKgq1vwuLxKxJcXFg5HjwFs5JGrm
 L9kHnyCug8FTJkM8rF6zogKp8uFQR3XS3+Trb3EHdAqQ+AnllGS3R6gaJa0nUAPaUd6Kb0A
 P58ye1rcrZO3e0HInyY6563ZtcHVO14YI5HDY1J6by9PEKdHltl3XmBNB3wL54FqT94AQG6
 wIUIFkwGkNLNBPeAoo0hQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:meGXeqUuku4=;shdz3FTHb1BsbmknFM4LxKAXvDm
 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
 ZJApLQ+PA==

Hi Andrea,

Am 27.11.26 um 13:22 schrieb Andrea della Porta:
> On BCM2711 the last four channels of the DMA block use a different, 40-bit
> programming model, and are going to be described by a separate DT node
> whose reg property only covers those channels. The driver however
> assumes that the register range always starts with channel 0.
>
> Derive the index of the first channel from the physical address of the
> register range, which is possible since the DMA block is 4 KiB aligned,
> and only consider the channels covered by it. Channel numbers, and thus
> the dma-channel-mask and interrupt-names properties, keep referring to
> the whole DMA block.
>
> Also describe in the platform data which channels of the block use its
> programming model, and ignore the other ones: some device trees, e.g. the
> downstream BCM2712 one, describe channels with different programming
> models using the same compatible, and driving them with the wrong one
> could corrupt memory.
Is this a real issue with upstream BCM2712 DT including this series?

Best regards
