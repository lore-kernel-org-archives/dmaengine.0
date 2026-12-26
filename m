Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278829;
	b=PYMQFhrqxhEZ61HniRzM5Ww1SBXahiOKigPkAffH6XwycE16rDKCcF7JtEJU0fI8KCKd
	 XBcdDOg4FKFEv7q4R715HQEVlxag2tGivvajzyTMCbp+oOX427qsWw5TaQzbZ8Vo2xNTJ
	 g3zahVB8d9td0w8g9x6cPZ5ARj0VzuZvgVr8Msw/4mjn+SjI7SbxslexdRwDcuXTiM9Qd
	 3+uLp/D2SfN1yoInaFyK5O13QZQkxZtwlJl6YTxWdUNDv2AYN0Rj5U5clGPp22fgVyBbr
	 gOwr/MjNqm0RPVsXML/Wbyd40oFIGQlxhDDI1xi9O3ZabJ9PhRGFvQfD1/yujBepQDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278829;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=74iUsFFB/xVV7y0i5NHG3SuZMyeusj471StOOl8RtQk=;
	b=iVnEycAb6o7UGwgI8BJKjdB2yY499vGLUFGW0D97ysZeSYVLOM6AZ6q0L9951wgFGm6P
	 n32KgCU+Gl4/pOfmzkmPaLOxoL8oZOaEJ0KLFqem6rycRZE9cDhfvM3Pj1GGyyaQOXePg
	 pqQ7vJ/m4yKxmA7pseSH9T+lFCT9EZ0LUkT2gDH4t3/2ezzzMql9DI3yqCqL4B+h3sjgm
	 F/7Lt0qLGqUdmubjPT1Y6rA2cROG97vsOwZagY+zPlE/ejkeq+t/El8C+CXbZalfJrUmr
	 xwp4ioTVUzjm39Mv3551VzqukIeusE/bSMz8aMQfOGSUVM/xi22+uG28nnsmO1SypwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=HWVWqOpM;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0B7606A31A
	for <dmaengine@vger.kernel.org>; Sat, 26 Dec 2026 09:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E0B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=HWVWqOpM
DKIM2-Signature:  i=1; m=1; t=1798278826;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:Mzh5sqiBbFBAoYQOiFGUfrN2XBJ6
   CBtDFR3sQ9VWyHw9qXKB02TYWRX1NZvdsfZuAen1TAT4kkPMF4UNGe6/WHrFlVJDcxYDdYf4DpQ
   UtQJABFGS2rS4UrLyin0gRVYvpsZTWeiEanzSRZeL6/4+CejehKqJe3RZSrGrVmo5RkHVwxGUCw
   SDw3AYTZdVTeq3P1hfMcLENLU4u3Exc+Ut5cKUD/596wNJwex28+gz8jBRSwG2SCG+3spNc/G65
   zZSWkswvhOZvPvwU2j3gnvTYQvADaAlSCGtvkWo0Jc8F5PdEM8fTU2fj9Yc5y/pQD/ih48jESOK
   /qCPtSt9nkXSBQ==;
Message-Instance:  m=1;
 h=sha256:
   4RX1c3yPJOo+4f1fBBtMaVVT1g9bYGlXc2nGTiO64OI=:
   74iUsFFB/xVV7y0i5NHG3SuZMyeusj471StOOl8RtQk=,
  sha512:
   gMEiW09eyPNKocbNSikUe4qBh9J0ot8YYHVjxOJ2UF8Tn/+d0YRSLH3ThZnuTbDswGxPvffolO3OXOe1MyVFYQ==:
   6Ol0AlUUbjZ7dEdg2FaMov4gxqQp3ouYTyqsx8luJ0oUzRxksy+bRZmL0O4tjVBbFhIYMZS6hsWVHwu3b4rPYA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1798278786; x=1798883586; i=wahrenst@gmx.net;
	bh=74iUsFFB/xVV7y0i5NHG3SuZMyeusj471StOOl8RtQk=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:From:To:
	 Cc:References:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=HWVWqOpMtdogKoYRQwX6Y54Qkaj6jqLf5SOfprWQaKpTs1OfmHB56farMYfB4YDe
	 Uk8kuuJmyEYaedhrZxB3BmRKDL8lHG+HsdoXUr3t9tMAca02f9uICq86rVS8b2n4N
	 JZKD5FlgZ3sV+YrAaFfPcCBkxdI1QYOhpbyg8SKL9PGWViOI9aWgdgpfPQ1U5MKqT
	 p/ec84vzN4FtFVcHgiP208JWAWanuLbLqK3xb6J/st3YOaczD2epPw5dGc8gHYEtq
	 SQ5vfMelBuBAEMQKgANt+U3vNyRxEN7opvdlqBAkTdUZH7syWfNSYmOA5wv4WNjyM
	 3Znsgrb/cbfLmeoH8A==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MRCKC-1y2NG93sZQ-00Ve5A; Sat, 26
 Dec 2026 10:53:06 +0100
Message-ID: <96c9ac49-0c8e-468a-a72e-974e6a79332b@gmx.net>
Date: Sat, 26 Dec 2026 10:53:04 +0100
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
From: Stefan Wahren <wahrenst@gmx.net>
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
 <a2d72262-88c4-4bf7-a8cc-ac3a2054b060@gmx.net>
Content-Language: en-US
Autocrypt: addr=wahrenst@gmx.net; keydata=
 xjMEZ1dOJBYJKwYBBAHaRw8BAQdA7H2MMG3q8FV7kAPko5vOAeaa4UA1I0hMgga1j5iYTTvN
 IFN0ZWZhbiBXYWhyZW4gPHdhaHJlbnN0QGdteC5uZXQ+wo8EExYIADcWIQT3FXg+ApsOhPDN
 NNFuwvLLwiAwigUCZ1dOJAUJB4TOAAIbAwQLCQgHBRUICQoLBRYCAwEAAAoJEG7C8svCIDCK
 JQ4BAP4Y9uuHAxbAhHSQf6UZ+hl5BDznsZVBJvH8cZe2dSZ6AQCNgoc1Lxw1tvPscuC1Jd1C
 TZomrGfQI47OiiJ3vGktBc44BGdXTiQSCisGAQQBl1UBBQEBB0B5M0B2E2XxySUQhU6emMYx
 f5QR/BrEK0hs3bLT6Hb9WgMBCAfCfgQYFggAJhYhBPcVeD4Cmw6E8M000W7C8svCIDCKBQJn
 V04kBQkHhM4AAhsMAAoJEG7C8svCIDCKJxoA/i+kqD5bphZEucrJHw77ujnOQbiKY2rLb0pE
 aHMQoiECAQDVbj827W1Yai/0XEABIr8Ci6a+/qZ8Vz6MZzL5GJosAA==
In-Reply-To: <a2d72262-88c4-4bf7-a8cc-ac3a2054b060@gmx.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Oxm6qgiKaeKi9AxUDJNwwFXY8GxTFvxchIEmizSO5MA9KJb1A8s
 dHGLVFJ6Z9etwmsgyrFuRzXqUQd3Iky3b3VFUg4TYevKnbeDxAyyso6bv2Pb/Ixucp5upOb
 8N0wM04Ob9Jvy2uB9JSYNT9P65mBjTEu8p1aipIqv/qfZokRTka+1BvXGe5jNX+UohHhtje
 hilGHtwLhPNe96Sc3BFog==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:3ERYk+Yg8aA=;U24K2ZDDpKffTxubFfPPH1N/KUa
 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

Am 26.12.26 um 10:41 schrieb Stefan Wahren:
> Hi Andrea,
>
> Am 27.11.26 um 13:21 schrieb Andrea della Porta:
>> From: Dom Cobley <popcornmix@gmail.com>
>>
>> Use bit 30 of the dreq value to enable multi-beat bursts on a channel.
>> This improves DMA performance and is required for HDMI audio.
>>
>> Signed-off-by: Dom Cobley <popcornmix@gmail.com>
>> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> in order to provide more context for "required for HDMI audio" this=20
> applies to the vc4 part [1] ?
> Maybe we should provide at least a link to this pull request.
>
> After this:
>
> Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
>
> [1] - https://github.com/raspberrypi/linux/pull/5458

Sorry, I missed the conversation with Frank, so please go for his=20
suggestions. So please ignore just my RB.
