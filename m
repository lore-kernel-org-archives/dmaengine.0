Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718944;
	b=xAE/2jANZ3t4e13c4HP9DjYizCX4KFG/OilEFBZjuY0Thi97DseqwM1cq8apIjNg/x1F
	 8ZcZEahW3O2VZs1pKqewfU2zV3YbmbKFoKoxzHzXAPmQCT/wL/5H8zUr3TgvBJZStiP9u
	 alns3cggVKWdiyul0Suiw6Eqsl4fr7fQM83PgDTV53rYeBMB4gdoZD1EE6luoC1Ft7+OB
	 bI+4f3zG6n1yUkudHvG7YXwRw39Ryccm3YhO4EpeTamskYHfh5PFXdYacmHTiOWbMUmWH
	 +u+b+U1xt8VjlVW75NWK9lfsMcm9uQqOuJrkoT5VjRYDj7jyOFBQ7n6TAEkcc5Yaz3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718944;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=WmECYV1g1O1+meplEOoHBxmHPaQQ8WFc9vpHagLpSmc=;
	b=iGP3+ZkcxTu+OCyHqPgxF9rUhOwqhBVTNMpli48mTrGUX8gs0Puc8CNbsHDE5li74zDq
	 ZjPK197a6xzwX0rjrENSgWXZSNId/5XHyRxVADs5C3H8Y7W1BGfLrSzvdUhb6VK3Zjd1g
	 l4BpRAjdUZTOuqm+sDGDNssm7EWGSkhBYro5Was5pTwfurAMGxANS8toXNgGbk7Wsh7ZD
	 Lgj86noT4ha9+aTFwvRUq83YogGl93yx4fDeKM/eNnylAlGrLKVI9pd71UWsDr5BLTlpC
	 bHv67kV7OEgF5vPjPA/rMJd0r3T481sVlhZKPKV42QWUHavT8/YNbL9lRlwJm8XV3sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Yc78EOvB;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD51606A69A;
	Tue,  8 Dec 2026 08:35:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD51606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Yc78EOvB
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 561B9C08C92;
	Tue,  8 Dec 2026 08:35:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BD2D460259;
	Tue,  8 Dec 2026 08:35:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 19AA111EA0A2C;
	Tue, 08 Dec 2026 09:35:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796718940; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=WmECYV1g1O1+meplEOoHBxmHPaQQ8WFc9vpHagLpSmc=;
	b=Yc78EOvBvYs6DUKzXAQ61Udi7gQ7uF5yHRG67Ul7aC0qsohZ4kURAonBMHGv+yzGSx+Kxg
	46pqwChOPSrXiYxWMPMnYMoG1wAOJ/vCmgjJAj0wFS1lC4VXDYBZV4/ak5l7GPSf+8nx+Y
	ufvhfRWJ6dxRrkOCzbPngP98fed6dkd6AxhKk7S1QpVYYnTFbVZJyLnW0DHtIH2WMhxxB8
	JtMPB7PbiWhctguItOLL7I8504j/qRfkw//2OIUph2VxRPXgIhDslL6feGhj4o517zOycm
	ScdwZydxJFb2BKfRoR3rl3tCaeLs21eMeJHYAeEZjV/5iSgWOdJBiFiRrVnAbQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Nickolay Goppen <setotau@mainlining.org>
Cc: Vinod Koul <vkoul@kernel.org>,  Frank Li <Frank.Li@kernel.org>,
  Jonathan Corbet <corbet@lwn.net>,  Shuah Khan
 <skhan@linuxfoundation.org>,  Randy Dunlap <rdunlap@infradead.org>,
  Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  dmaengine@vger.kernel.org,  linux-doc@vger.kernel.org,
  linux-kernel@vger.kernel.org,  linux-arm-msm@vger.kernel.org,
  linux-mtd@lists.infradead.org
Subject: Re: [PATCH v2 1/2] dmaengine: bam_dma: Move control-word flags out
 of the generic API
In-Reply-To: <20261207-qcom-bam-dma-immediate-v2-1-a34c1063100f@mainlining.org>
	(Nickolay Goppen's message of "Mon, 07 Dec 2026 14:27:50 +0300")
References: <20261207-qcom-bam-dma-immediate-v2-0-a34c1063100f@mainlining.org>
	<20261207-qcom-bam-dma-immediate-v2-1-a34c1063100f@mainlining.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Tue, 08 Dec 2026 09:35:36 +0100
Message-ID: <87bj6w9nl3.fsf@bootlin.com>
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

Hello,

>  drivers/mtd/nand/qpic_common.c                  |  5 +++--

The driver has received quite a few changes this cycle already, can you
please split the commit so that the mtd changes come in one release
later?

Thanks,
Miqu=C3=A8l
