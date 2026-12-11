Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012185;
	b=poZFEhbbw5QoXfpfE2K40qoxnAOxvPDe1IQh4pevSig0vZJTYDXn7pRL3QUszNESiP85
	 OtuWDqcC23V/7zj97Rp9WSkPwAqt4fjjDE5/USj0kzFN3p7uKitdL2unnMtBk9dRthuVJ
	 cj9KFB95t1mskHJok7GCSIiEyzEmA+OQE0wwcz2aCM8754yhrOqak7qYK8BNT2JpVx+aN
	 JnkP8M6eK0SM9LhRIvgEG8AizdIQSB8RHJTzUL4c+xoZwhQYi1L5res2uy8J/SMNfs0dc
	 FUCkI9FcuAhlxga/gt0HQDwDzqwX4/yYLeoJ+c5Bf2jn13Bztz1+uKT2dorCJgZ+qvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012185;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=60IQ5weLf3hJAi90zzmc0m5b8zgSDQ9Ubl7kvAG8fLA=;
	b=cFY9iColFJmvYQDw1DknIqN+Me4Hh70gTrqsLxkHpRx5qP3KWmuAQnUjRX2f0mYVF3dT
	 4ZEYIPlOsARYGjz8etvEzVlu7wJGdkxoM7dIIBthdHChV4FgfnRk7a0t2O7PFaE75+BzH
	 0eCJkruT1jmEGgEkF0GznUmNqgH064qA9ALnaERf+8ORalXa3AAprGvVjs302CGlxABQ7
	 aeHmlDVQhSVEXoMimrEQ6wrAP7ckMtntSY4zEQlOwEyyIm0VI1uSZ29/KIJT0uLe/+ynv
	 bDbz7NpO9+ByV8PM+GjrC9F792Ltt0lTqYYnBECcrURUSWRY3ch9wnGeKEABrPdFuow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.net;
	spf=pass smtp.mailfrom=gmx.net;
	dkim=pass header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=cLbjhqdr;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97591606A31A
	for <dmaengine@vger.kernel.org>; Fri, 11 Dec 2026 18:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97591606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=cLbjhqdr
DKIM2-Signature:  i=1; m=1; t=1797012182;
 mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGRtYWVuZ2luZUB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.net;
 s=s31663417:rsa-sha256:FlWDx3xY+RLUaQYsBrQTGXgcBLQQ
   4RP4wsek2WqJfA9xuOoj0Kp0PCgg+PAi/NIcPouaeLAGqqV1ZWZhFH4A8cq0bCTb+CD9BXkHjkP
   9J2WJJdThwLl8Z1JPYEMPuIygHFD5X06J0+XjecbzbT6RnKmPdEgsD7cJEb0yQCZuFOq/F0cIPN
   a3tZVDYIqgg3b43iFHv68kqIq3d1GYB3LrSHzSAWk1bfwXksWCXjQ2l2n1o54yYR3gtMEh1nIX1
   Dst3Emr3jzeh0dfIx0L2RMaGr+JEcM55qHWaB3MYOAVYfTrwMBNaYuk1RW4WWamEj9wFiTDsX0P
   usT3+rUVvdQySw==;
Message-Instance:  m=1;
 h=sha256:
   DgikKlJXYNXKBemxPAO3zVhgZRXGj4XrFKt+EPBQQzU=:
   htfKN54v1pP8NqFZTlC1LdlRcUHnr/tdebeYpyuIG8A=,
  sha512:
   AbaCX4FDV1b+A/qIR9wTBv6rML9g5AU8Nxs9biZ3FhrKfD561xJP+aavPG+p+X4azZD4p27OcFMIruFq2ygt4g==:
   ixN93Kd6YYyksOqYZ8HQmadiIu6qRjj2xFZtzsyA8liLHgBkQuNv6NgL47zP52XPi0jCdcaWo45O+r6Anx0ClQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
	s=s31663417; t=1797012175; x=1797616975; i=wahrenst@gmx.net;
	bh=60IQ5weLf3hJAi90zzmc0m5b8zgSDQ9Ubl7kvAG8fLA=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=cLbjhqdrTymrUY9Vt/RhWpqeE/yQ+Gq/jjglE0oL6e2mQtzF1+VaLJ+cjbm0rGpJ
	 QrMwl6b1kj7P7dO9dzxL0Xr10SwijoEJSUPldpTFKCIExTm3jR+kEbhChyctFHBbR
	 cUiR930PYnZOYQW7bUXOmBRDzhWnC0syeQQ/Jn/etfSf9+qudvDI93f9AjLXgQxHr
	 leAPqRy0KGvzmrxGgUysZ4wjbCkyhAEHGH3sfCUSDw28owCxtonpsfjdgudevuGjV
	 egbQg1MYJRa1TYMyB9fDlPkDpnUnbOBuUhICzgOANVHZXzHTgvWNlmSCnj/bxz8C4
	 EWTbUVUbU8BmF8qBpw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MtfNl-1yQbJ336id-00v9WB; Fri, 11
 Dec 2026 19:02:54 +0100
Message-ID: <6547dce8-ab5c-4163-b54c-172f75da375c@gmx.net>
Date: Fri, 11 Dec 2026 19:02:53 +0100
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
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
 dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, devicetree@vger.kernel.org,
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
 <fbb80edd-66d2-46d6-9819-b9a218c4f711@gmx.net> <axlGTCowjV_hYpHy@apocalypse>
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
In-Reply-To: <axlGTCowjV_hYpHy@apocalypse>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:bCn1Stp6KNRRiR1HSav+Q8uZHAveJHIxMJVYpluzxGaL4RGUtUH
 CBGexmfHPw+M54/fL/URqlHZOjPxIdlrvJscIg0je9ddCYnb4C+PEdPtULVgX73iZ3NXN7k
 jCuPYV+r3z9Dqx8VjxsxmE1lSfpZS+0LMcu/ostIK4b6cMMrCdQnNUdfrZu8FoteSEzk8sQ
 Xx+jzCCu9Ayx5xFSvv4sg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Pc02993g7g8=;0a7pvSkYuou2uoBRC/e4F/MI86v
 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
 QaE=

Hi Andrea,

Am 09.12.26 um 13:15 schrieb Andrea della Porta:
> Hi Stefan,
>
> On 22:03 Mon 30 Nov     , Stefan Wahren wrote:
>> Hi Andrea,
>>
>> Am 27.11.26 um 13:22 schrieb Andrea della Porta:
>>> On BCM2711 the last four channels of the DMA block use a different, 40=
-bit
>>> programming model, and are going to be described by a separate DT node
>>> whose reg property only covers those channels. The driver however
>>> assumes that the register range always starts with channel 0.
>>>
>>> Derive the index of the first channel from the physical address of the
>>> register range, which is possible since the DMA block is 4 KiB aligned=
,
>>> and only consider the channels covered by it. Channel numbers, and thu=
s
>>> the dma-channel-mask and interrupt-names properties, keep referring to
>>> the whole DMA block.
>>>
>>> Also describe in the platform data which channels of the block use its
>>> programming model, and ignore the other ones: some device trees, e.g. =
the
>>> downstream BCM2712 one, describe channels with different programming
>>> models using the same compatible, and driving them with the wrong one
>>> could corrupt memory.
>> Is this a real issue with upstream BCM2712 DT including this series?
> Upstream DT has currently no issue with this, that check has been
> added to avoid memory corruption in case someone is trying to use
> the downstream DT with upstream kernel, which could likely happen in
> practice.
during my time as BCM2835 maintainer, I didn't spend any effort in=20
downstream DT compability. I understand the benefits, but this isn't=20
something we want to support/maintain.

Best regards
>
> Many thanks,
> Andrea
>
>> Best regards

