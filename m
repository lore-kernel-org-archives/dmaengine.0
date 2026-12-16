Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429931;
	b=fCXhK6ftsCmOxbAZDVsWF2aCKQyVm+ccgrsDuvOtGQk7zkb4XLdBPU6dnONkFmQ0vGuZ
	 MWj1lKa3jBaeX2dbGwVT0RissdJ8KClx926aJRCbVz+zy8qmk6PH/Y/aofg2pwIAdOVmH
	 vahJ4QmZ4Uyqrk0Gf3SuyvyEJS6IcruEfWgqMTkczvwMat2+M5UahvEHEkxLlEeqhAQPI
	 +KaG0HtcOpzJbG75Hop5wYXWZAPVcmcNB56rk4ZVJFwyTUXsGn/+bD0Wk5EiVLMWoIQeu
	 q3ABlYM0lm14tBoqxsz+E6cHRDLItLrgfysUUCU97c4GOadY3InPnEjehp7eRzV529Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429931;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=mYr6LLbrSJ4tMS6qoBdyLIwt+oDvku9msMdjoXX0B7Q=;
	b=cyTZUBdifQMwq3j8cdTxPN6S56xMceHUbozp7AuuyNuIIybaR3Hrj10aNXjEl3ncC/96
	 EYxcDPIpGGUMDK/w+N8zgQq67sGArclRprbjQpTYQ5PLlFgS8VaZMHn5QG4c4ie8btxo1
	 GuUkfq0+tDscbEVZzzTOIsjHlTA8ySuBofJFACVZyl9p7ezPvVYvxr207kDo5eYP+uSRu
	 9egX88h2ds4xLVbz22Ccwd4/pltKPIENLkJwO8skM5RmzwZ3f/05m+mMTsN4ZekhhOBgT
	 tzWb4vw8g1/qY6cbcQuRni+15LvBgwDi8WxiWvNDf1F2SDyebdgcRN5j3VW4DiWDxmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EUED4wQq;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86337606A332;
	Wed, 16 Dec 2026 14:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86337606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EUED4wQq
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 0B8C44E419E1;
	Wed, 16 Dec 2026 14:05:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D25E360887;
	Wed, 16 Dec 2026 14:05:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2A97C103C1D48;
	Wed, 16 Dec 2026 15:05:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797429927; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=mYr6LLbrSJ4tMS6qoBdyLIwt+oDvku9msMdjoXX0B7Q=;
	b=EUED4wQqMqycsTWcEso3k+CyRI2QokL6/IhhMEmkvcLZIEGOtqlrVtnQvmuU2CvQl7qAfD
	bDZpY+BJE9PDK9eewyoL616ihPghMahWiW2zrsuaR4/aZq3Z10ny7pwAvERmwsVZz3eTgT
	+cIJjijn0WjZ9t8njZeQBAjF3lXbYbQW8/QQJcdKTqYY/7Zax2fF0yoTKmEKOzaz88ZjFN
	F2jZtfUQInH1Lrz3VEt9N+c16sEDcLCooqV1dpi3R3xVi4vPYXF2IrcM96QCGz/yqkCcG+
	lZuq/p+9Kk5jf17OIO3M3tzeknhVzLxc3htPwUaDEux7/4YeXFx4392vm2VICw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Nickolay Goppen <setotau@mainlining.org>
Cc: Vinod Koul <vkoul@kernel.org>,  Frank Li <Frank.Li@kernel.org>,
  Jonathan Corbet <corbet@lwn.net>,  Shuah Khan
 <skhan@linuxfoundation.org>,  Randy Dunlap <rdunlap@infradead.org>,
  Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  dmaengine@vger.kernel.org,  linux-doc@vger.kernel.org,
  linux-kernel@vger.kernel.org,  linux-arm-msm@vger.kernel.org,
  linux-mtd@lists.infradead.org
Subject: Re: [PATCH v3 0/3] dmaengine: Add support for immediate commands
In-Reply-To: <20261211-qcom-bam-dma-immediate-v3-0-16e37f15a672@mainlining.org>
	(Nickolay Goppen's message of "Fri, 11 Dec 2026 00:13:05 +0300")
References: <20261211-qcom-bam-dma-immediate-v3-0-16e37f15a672@mainlining.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 15:05:23 +0100
Message-ID: <871p7hb9ss.fsf@bootlin.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 11/12/2026 at 00:13:05 +03, Nickolay Goppen <setotau@mainlining.org> wro=
te:

> The IPA v2.x block, found on some older Qualcomm SoCs, uses BAM DMA to
> send and receive packets from the AP. It also uses BAM to receive
> commands from the AP (and possibly the modem). These commands are
> encoded as "Immediate Commands".

How should these patches be applied? Can I take the mtd patch alone or
will it break? If I cannot, hopefully the first dma patch can be applied
this cycle, otherwise I'll need an immutable tag.

Thanks,
Miqu=C3=A8l
