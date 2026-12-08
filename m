Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719015;
	b=GbdXLVCvRMNJV98GoyFqXObyKMtdUziUshBUTOvx2zuUsb4TRGorCMEcvkqku9h8fIa4
	 E/QzKAs+E51iMtDqWA1A12CGfw7kRu86uunlc5nrnagSoOT7G5uW1GTdXOhzS94AI/Kjx
	 i9En8kfLv9XPrw99fLiiqgeRTKutiBkGf3N3SGSoxCI+yBEPlilTo8/BjzxVWMBvpV9Tc
	 Up04X1IOuWH1ap4d6sc6TvaRP3nDMWNyTDgk6ohO0tS2st98+no63xzjMadKIre4Keum0
	 sAJG0BsVf2BuhQ+4qu/nBXNU8uhMr+vdsVYBQW2SqsG4Xfx1cJ96NxeafWjjipRk0wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719015;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=EM0zOIQDsJ9XxhHyxKnxwcRSHCJOv9gSGZij0aSCFVg=;
	b=hDI9/xj1GzJRNAfVc5RJU6btYXBErePENqluwV8+uMAc0Re9xA8qMedIv17xCXlzfNF5
	 z8c2yF6pBQMXqzi9rtYbuCxESnpFONOhdTMexDonciuL+Mc0/NPWv5eL7zRZBBndNr2Q3
	 bhUvU0PTFYMToq0GdePFIFEllZ9UMyRU7yLqNCzLWdDF6u0sGLcR3D3CCuMs1eHUOXTbj
	 Feas3VN4MlvTYTBH3nHc6bx8TkwjHvP0H2w9db7etYrAPRlTL9uQKzDHZoYqcn16c8t0t
	 yqFRYqJXuxiRIBD5WZ68jSnACYrh0COQdMC5sTIM5PjFqYDE/UwuUu8gexajmoQClGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UlKiHuko;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D9C606A32D
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 08:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21D9C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UlKiHuko
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D7FDCC08C92;
	Tue,  8 Dec 2026 08:37:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4F6C360259;
	Tue,  8 Dec 2026 08:36:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DD57B11EA0806;
	Tue, 08 Dec 2026 09:36:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796719012; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=EM0zOIQDsJ9XxhHyxKnxwcRSHCJOv9gSGZij0aSCFVg=;
	b=UlKiHuko7ixu7j/Q0EzFEZels2b8JiOJxrvL0S3MhHZZ4xWCaGbkS4r4lczGz1AJsrSPGx
	lz3w9oLXEH8RXnibaI9p3o2Q0vFXVjPR1bNvQg3cYdKjjA1GUdBE7rwAL++QjGgPgwhL3z
	iJ9HNWb9Q4av+KCLdy2SBNMxo+ywvuDnt3+A1hqT4yjhxBH3iQcUXqViKETyCimUpm6FMs
	f/vyAP8dGdkW/OWaStwk2+CgIzEYXVDKVr0Gvj7+fJMYT3vc/5BzT0J72tts4cWCrmPnof
	tirdirbwlQSoc/X6qxktnqsvETuTwqkTBzMU73v86AZUOdd5AYFdh5MTYgAzJg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: vkoul@kernel.org,  Frank.Li@kernel.org,  dmaengine@vger.kernel.org,
  vireshk@kernel.org,  andriy.shevchenko@linux.intel.com,
  ilpo.jarvinen@linux.intel.com
Subject: Re: [PATCH v4 4/6] dmaengine: dw: dmamux: Use managed DMA router
 registration
In-Reply-To: <20261207144216.935649-5-202300460064@mail.sdu.edu.cn> (Tian
	Xuechen's message of "Mon, 7 Dec 2026 22:42:14 +0800")
References: <20261207144216.935649-1-202300460064@mail.sdu.edu.cn>
	<20261207144216.935649-5-202300460064@mail.sdu.edu.cn>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 09:36:49 +0100
Message-ID: <875wx49nj2.fsf@bootlin.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3

On 07/12/2026 at 22:42:14 +08, Tian Xuechen <202300460064@mail.sdu.edu.cn> wrote:

> The RZ/N1 DMAMUX leaves its router in the OF DMA registry when the
> device is detached. The router data is then released by devres.
>
> Register the router with devm_of_dma_router_register() so that its
> registry entry is removed before the managed router data is released.
>
> Fixes: 134d9c52fca2 ("dmaengine: dw: dmamux: Introduce RZN1 DMA router support")
> Cc: stable+noautosel@kernel.org # relies on new API
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
