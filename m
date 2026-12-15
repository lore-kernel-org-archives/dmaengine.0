Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338320;
	b=TUMK1a+JxiXIr3WtGyRTzKWbBvOgYtSZhUcO3lpivQSgdwQg6faTfQlF3M56mQzwEgDf
	 eBduTXBAqHu5r5DP0oVMvg3XBDrnQuPbCKTyDJEg8MWrcBWG8EZuzK6L6oF6V3MhHawMF
	 MhdBadHsGIZzRnwKuya2NxbYkyFv6/fXavjcPcHHDmN/PQbJrm3BaHWT7LxIeFD+Gd2Yh
	 KfmCAQnbzIkoBU1C3Pqm+mSzjZGcXWJlxmy3m4imCqIq1ieXl6OAfz83T4jaAjMVOm/EI
	 0CzHMvditYFL6jq5LpxhfMEx84PhKmZeX+KQouwPdeHPRSiyc7o+7SI0fAemnWI+nkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338320;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=DlZXORB8AvN2zFUjc+CBE2YSeldmH4EZuwGAEK9FL4I=;
	b=0YhqasQhxeqqCCQF4qOt9PmECbQFbJacbT6Li2xpTKOjJUxIuoKPXQTrRng4soIkHAXR
	 TajuTqOvtAIthlhl+6LTO0T0GFAp0Uku6CbA23ZLeBeJ9W+QtTrBeZvV+1KKZP10Yli5k
	 1FsUIszAx3McE+y4gc9CDNY5BinLOMSchz8U62IoGRCxXpVw8o90Ic1+ro2FWoDHw47Q+
	 F3e5fn4bippq8wvzu9r/1yD8w5oiXQPcqPZ3WnuMeWn7JWgTGs5t32UXNSbnoa6c0A3kz
	 ijyO+p9lW3DPSkW80NKLjRC5ffwUeV7WKesCuVcrf9GOiyzYJ6MgzK/Cu+Ui9t3EiEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6BgTkq2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE5A1606A31D;
	Tue, 15 Dec 2026 12:38:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6BgTkq2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AD851F01568;
	Tue, 15 Dec 2026 12:38:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338319;
	bh=DlZXORB8AvN2zFUjc+CBE2YSeldmH4EZuwGAEK9FL4I=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=a6BgTkq2GS/3IhfKi9CBsX9U6GR2MyMZ391CJfU7Rak257xtqgVUVH44F2h4937Dh
	 zcJ4zHluLbfsz2gvvkIiO1RuXQxn/j1616lepx70BmVVwdSPTriNlkFe/10d9BKScV
	 8IOZQ+EDAiYZ2168UexDU3CYyoGTSxkEoCoZhfECh4TlNIS3qCTMimnLTVBYpytTI4
	 5EzUwbuqPCUiRWs8BXR8qpsPazxmETlF8FmVAzFubNNkwqnCfF8v600thdasVGcXMA
	 oNfy0dxnJMK+8kEoSSS5icQnzKMLObDUlj8LtcQ1it6MObK+HVnyDIjfK5GgGO8ZmN
	 XBn1L5itbSZOw==
From: Vinod Koul <vkoul@kernel.org>
To: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Logan Gunthorpe <logang@deltatee.com>
Cc: Frank Li <Frank.li@nxp.com>
In-Reply-To: <20261124180132.922222-1-logang@deltatee.com>
References: <20261124180132.922222-1-logang@deltatee.com>
Subject: Re: [PATCH v4 0/6] plx_dma fixes
Message-Id: <179733831799.276377.12770732523300856440.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:08:37 +0530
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


On Tue, 24 Nov 2026 12:01:26 -0600, Logan Gunthorpe wrote:
> This is a rebased version of my plx_dma fixes series with the review
> tags from Frank.
> 
> Also, this series is not a high priority to me, I'm just trying to
> fix Sashiko warnings. If there's spare review bandwidth I'd prefer
> the time spent on my other series[1].
> 
> [...]

Applied, thanks!

[1/6] dmaengine: plx_dma: don't call pci_irq_vector() under rcu_read_lock()
      commit: 18bb0d1897eeff23fd6cd131344dda8d1f086580
[2/6] dmaengine: plx_dma: fix descriptor ring leak in alloc_chan_resources()
      commit: fbd4dac41167dd27380e261d7a0ee67ecf87e18c
[3/6] dmaengine: plx_dma: use writel() for the 32-bit PLX_REG_CTRL register
      commit: 633b8a5477432c428e9f2eb9984d9884d2dc9d66
[4/6] dmaengine: plx_dma: add dma_rmb() after observing write-back status
      commit: 67c6a8d12e458912294a4a2bbe36de18869a5776
[5/6] dmaengine: plx_dma: use spin_lock_bh() in plx_dma_process_desc()
      commit: 2f25276c459bbe812e5e17241673d71bf9986717
[6/6] dmaengine: plx_dma: don't invoke client callbacks with ring_lock held
      commit: aa87fca19b232da913ceff669c8d1a41a2ec7ea7

Best regards,
-- 
~Vinod


