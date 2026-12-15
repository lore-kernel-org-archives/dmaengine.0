Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338310;
	b=AeXSE1E8jOgL57uacERu0nRfXgKZRZ2UqcwNdY7e2dRDlEtTrfOhiAQYPJ2XYwfBEb3F
	 Hfm0kK/T1rd/AF1YqFhl/E4+RwBaOe7WiJsY7etzHG5zVjJCIIuq1rq5APd8Mocm8aujA
	 omepYy6TGREXqH8hSm9NmTo6Ruh/AfDmiKRDtmDrYII7o6rkP2AeJKhPZzm/i9yEYmoNm
	 yyPuXTNsxmLFIIZ68KzAYMjpb83hYThwccju4TExVFAZkt7GM4OoJMrBfW4otimx92IU7
	 dtThsCpKCvBfSixZnMPxUeKkGtSM501QyrU0GxkYKED34DQV1awGDdZ1hBsG2EMTBjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338310;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=VZJlLrHZNaUKq+F8t3qHat/e58m3Y9jPaqrFQOl5nrc=;
	b=EYTNIj3kFwpCHBxDOVaT/DfbtaIgnxeBrgPccrh2+yQEQIVWJpH3V7y9JcfPaATAd0Wi
	 NfTKjLKCWpiBoxXPWh2C82cWgacnZ78atFmChLRlP6ux8tuaTXhWLzgF6F7JinTl/9Uuh
	 gZzVJBSCUr7LXFBbbADTk1p9FVBovsuti6Dh6w1zUK3p+tQQ5fF2h/obT4GrTYo9vzLbs
	 Nzyryt2yZR9X/MH1kW1cWNXCy7zG1C/dH/+IAbj8Cdqh70cCE0kCYaHTO5smqNVHAXl+1
	 dcSJFAaiwf9TqyVegwH1TynOINdQU92oqlGO15LPSpzrtIHUHZ1SvPHohk0u1ks7fRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANNdwIqS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4796F606A327;
	Tue, 15 Dec 2026 12:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANNdwIqS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5EDB1F00936;
	Tue, 15 Dec 2026 12:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338310;
	bh=VZJlLrHZNaUKq+F8t3qHat/e58m3Y9jPaqrFQOl5nrc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ANNdwIqSuP6ULlONK4gwMdzzP6FBbDfQJZwC2fRnqJZRd+6TjjslN84lbSyd/Ai7Y
	 iuuRd1QIuiJBJAcNTwWo6Yp91qfpOTjQc/GsR55Bl9VJ3GVgF3+dAOIA4gVM0fBvAB
	 6WTWBwa5ZBja2bgpeEoo9lvLop8K960XTXejNBWA3U6P2e3dfttMMTEewtGjlpAl8m
	 9zEjbrtxqQZqjlPZnzyUzTrpCcMD8NKZpPiLWadeW+QcvZ4fnXM2jzUzfkeYb+XiK9
	 VURGzyNXPpvxxMFtyQWKPuU1V8rWlGya2S5YzJT+2FrHzSS5Q0rku4nXvISW6VDohV
	 ixlQTcVkxBATQ==
From: Vinod Koul <vkoul@kernel.org>
To: dmaengine@vger.kernel.org, "Jeff C. Jensen" <kernel@nullptr.com>
Cc: Frank Li <Frank.Li@kernel.org>, Michal Simek <michal.simek@amd.com>, 
 Suraj Gupta <suraj.gupta2@amd.com>, 
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, 
 Alex Bereza <alex@bereza.email>, 
 Folker Schwesinger <dev@folker-schwesinger.de>, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261115-xilinx-dma-work-v2-0-681ed00c15a1@nullptr.com>
References: <20261115-xilinx-dma-work-v2-0-681ed00c15a1@nullptr.com>
Subject: Re: [PATCH v2 0/3] dmaengine: xilinx_dma: Fix AXI DMA descriptor
 ring ordering
Message-Id: <179733830630.276377.1428119797461492879.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:08:26 +0530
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


On Sun, 15 Nov 2026 19:43:03 -0800, Jeff C. Jensen wrote:
> This series fixes descriptor handling problems in the AXI DMA driver
> that I ran into while streaming from programmable logic into a single
> S2MM channel on a Zynq-7020.
> 
> Patches 1 and 2 are small fixes to the preparation paths. A transfer
> whose entries are all zero length built a descriptor with no segments,
> and the cyclic period count could be truncated on 64-bit builds.
> 
> [...]

Applied, thanks!

[1/3] dmaengine: xilinx_dma: Reject transfers that map no data
      commit: 0dce3ce985e86f62a2b73cb7ed193f3d7a951277
[2/3] dmaengine: xilinx_dma: Fix cyclic period count truncation
      commit: e93c9b0d5f7d731bf15ea7835ede1c633cd1f282
[3/3] dmaengine: xilinx_dma: Allocate AXI DMA segments in ring order
      commit: 2b6e4a69e43061bccff1e697578cf2b7c2f03058

Best regards,
-- 
~Vinod


