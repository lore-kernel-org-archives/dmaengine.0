Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338317;
	b=bO+KUOMoAfewWRSEmTHigNAdRzlPmhlaCfpdMaht/kOhFZl6rXQzb7OkW8844fxR2COL
	 ZaVOSlwV6+BZ4hLB36vv//NCHn24C3aFBN7RbsX/jtz4rtCnjXPpL840B5YwqRZBaUl2R
	 EHGicxFkbJcxQg1J48dOp8g8BzlJusIRVh08tivHx6aCOOo8DDDXEPpzg1HjHSVUsol0b
	 i1Ip57+nqIlO4YOg9kD2gX4lUNheTMyZQUHfI4aGBn9h6u+kLNnzcYkH4tlLUIP9fCeU3
	 yhk7z3LD08NJk80Cik+1zYquGgCufTa8/PePI62SZKheYmbHAvuYRxmAlVtAVziMInw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338317;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=2XcPJ4AQ7Ex/QrDCcrbLMswPZXJ2OdBUgGwzoZSF5bc=;
	b=vB6a/80iTa+f2lEqiL/ZaKVLIBKWL19hgQuyo9y9hHy7HXBxDtL0H5WPptDqEqOKrGno
	 s/BS5q6P3lW86asJVq11tdFfcyLV+/+nQ0FLoaJn/Xi1TkN3QvJw+uGJv9qc+0P/urqld
	 9TGHaShQaArxujkGwuMZu0bIJgmuJFrAEFPz+cv4sgao1lNvLjUl/+KOgOO6IL3aiumLr
	 8C11UXuhYoayEp7H8eQ6ZUSjSSq6sXEOprUfL1rzaE0H/v0nqlAcWWLEda4aOUkV9joea
	 Iziyvedvcyr6a8Ooqmf0a23eP3OCiWr8kXiV1MafETbSB0WrgV7Hk5RtPFWInLD5gjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUJZwTqU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE036606A329;
	Tue, 15 Dec 2026 12:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FUJZwTqU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3AA81F0156A;
	Tue, 15 Dec 2026 12:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338317;
	bh=2XcPJ4AQ7Ex/QrDCcrbLMswPZXJ2OdBUgGwzoZSF5bc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=FUJZwTqUsLjV7EFsIRQ0FCqVUdkdN38XeAh9jO+Z9Uxa26wVucouVP4h1nkIw3sud
	 bd6omTASDDKpQ4fdx6Q/M/V0HEpQR4jIn2+eEWtz1z+4nmgtY4kaV+SxB7Hsc0NOFS
	 anaUBbCM3ZjBUXn4B7GuzszB149+cfQADKyqmnYwNAjjAXnsrcvu1/s4OTqh843c8P
	 NeLLXexAIBYmHY7OYbQZyMnXYeCDIC1zwLXi33kmoHM2ii783q9bQhoMU/KTl7538X
	 qMUSWBlY4GFfk8TewxqiWDtuMK+P0l7XLx5BGxzwpOs7QO9jWSklZ7D+8LhdDYJg8a
	 Is0M5nwIVoPFw==
From: Vinod Koul <vkoul@kernel.org>
To: Frank Li <Frank.Li@nxp.com>, "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Cc: Frank Li <Frank.Li@kernel.org>, imx@lists.linux.dev, 
 dmaengine@vger.kernel.org, Peng Fan <peng.fan@nxp.com>
In-Reply-To: <20261123-edma-fixes-v1-0-59d5da374a16@nxp.com>
References: <20261123-edma-fixes-v1-0-59d5da374a16@nxp.com>
Subject: Re: [PATCH 0/3] dmaengine: edma: fix vchan cleanup and improvement
Message-Id: <179733831536.276377.13921883701468741818.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:08:35 +0530
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3


On Mon, 23 Nov 2026 09:32:52 +0800, Peng Fan (OSS) wrote:
> To avoid delaying the fix because of the iommu discussion [1], I separate three
> patches that not relavant to iommu from patchset [2].
> 
> Patch 1 is a fix, patch 2,3 are for cleanup.
> 
> All three patches have been reviewed by Frank Li. There might be a sashiko
> warning about BIT_ULL in patch 2, that is false alarm, ignore it.
> 
> [...]

Applied, thanks!

[1/3] dmaengine: fsl-edma: unregister channels before vchan cleanup
      commit: 83e163c1bfd93378308ce44dc71bc0ac35e74e72
[2/3] dmaengine: fsl-edma: use BIT_ULL for 64-bit channel mask
      commit: 7aa84922fb69001437bc973adc2de17ab0781f1c
[3/3] dmaengine: fsl-edma: use dmaengine_get_dma_device()
      commit: 01a6cad6dad50c9227c66d6ed1cb60b3c70712c7

Best regards,
-- 
~Vinod


