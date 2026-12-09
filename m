Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828079;
	b=AwhdZ0GermhBqXuCQT/Tn8k3Dku/bxX9USuaDk1WY9Ill+92VmG/W0G5lNCd/Uz8hOGJ
	 w50tLm7aliKHo/SzBiH0omLWyBi8MhUhAWhnvxZfBQjCIdwQOBTnAbPhRdeixVALr1x/5
	 UtRY5eU2XZNs/hgFnUs+ZJZSAE1u3kiwk7KDTvqeYfMWOHak1PvKcP87CZj+I5HdvvW8q
	 zmbJ9xM2kG3tcAYb3lDPcMai/sZN1luVqXdbttjiROqloDMqsjnhItRFl4yR32oykZt81
	 n34T9ycQjlX+lMeYkUvIxYqRGSH5AGWtHx9cbjmT1rGmzWbSmXaQmZAHQ5HhLQL0pfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=ifZ8hsiWQzvv2SBYNTaEitV8xBPYG/nvoq14cOVBZd0=;
	b=yKFOJmQBpnqC0+5ZblAkiY5w3ipBsNNWdQ+oqkITzrtvqVB6lxU8LYFjOfKmBYoqXYTV
	 z4GfL/OM1hZGJJC459XEl6HFA5yKpy8jskW0q2SdQnqo/U3J0KpjWt266don9cz5ayzqA
	 UNTUfpVn5p3Ne9/15yEIsVbElZd1uGUGDNmAnh7Dlutn2zatDBZjTojCcUbjEUqqnsnrT
	 +FrSz/AsHXMowRINdXr/les82EV7YzGOpPMWViTExgLz3w8+MkveIBupO3wpMLIJ/YuJU
	 k2moWCOfCE4U9/hcGyEu0ocIU9TFmb0g6n1HIE0oaV6T+h/6KXKjBfELEh15W35xfFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nLLVSSGX;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C473606A690
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 14:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C473606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nLLVSSGX
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a018493d57so61445e9.0
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 06:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796828078; x=1797432878; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ifZ8hsiWQzvv2SBYNTaEitV8xBPYG/nvoq14cOVBZd0=;
        b=nLLVSSGXDv1MJJli5pbFPlAfbRqqRE9NjNW+n2gMuj5Pa6vuJCcYbQasJZ5quPE6+y
         d1tUEos1169XYfZqeXSGEYTd5Lxu/kSDoDusO7znQvF6iWVVffwigTxkCOdt1r7Sg1ma
         cFNJuby2w32AekTm4N6rwW8lVGn3/LUd9jndDJDRqZakinbT795qib1xYTsXWufHfljK
         /DTCz9uofmuHezHQOtsgDBMFiOAOsNv4WyrPeM9EmUn5ydhJyiyn93nwbY4JE2rONbXH
         cDLwHrakHbYddpBogKLXZfzmMAI8n54X4q+qTsRkHNUwpYz7aV1KR33twHYgtmbNuKOU
         ZZYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828078; x=1797432878;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ifZ8hsiWQzvv2SBYNTaEitV8xBPYG/nvoq14cOVBZd0=;
        b=2mhd6gRlxpBxT4aadPcBzlRXpEIiJbQ7GWcCDP6tT4o06N9kRmV4aSJPOIiUFQ8TUb
         t7HuSRcyozSkfTYxR2dzIzsGqRJApKyn6L6fAj08YgrXLNMlseOKAlQZaOgXx7vJ/B/I
         mhx2RWXuEw3BurEXmItYqDZGcsfSAemvsOXev0+ER4uXj6RHwQwrQA2DjlpmzsmD/5xl
         CgWJocUbWO8ZFPX6F1iZv5nbcXfAQwXD3uSJO6vrcQHnrwee1ZA9V4RfmXQ/aijS9EXa
         mb/BCWmgBAngIwWsWKsIaAOZIOlisvMdDC4V36YsGBgQhcQESMwqWflU19Um71PWo3se
         SuFQ==
X-Gm-Message-State: APuU4Z+jae5JR8x08MGY3MsrV+lXPhRwVQiXgCruy86FHv3yRVedKsjc
	oHGNXIqRJzgau1gHEPGmgybPd8UyD5ebtWbsIQnjlVJ2DpoAnZOMGtNZsAnsEm8YUZyiqkCqxRJ
	rExEbKw==
X-Gm-Gg: AZFdTZezsZ1pFkxs3VzK2XEniICPLoPUaFQXVxxxaLKTQB+gy2kZWjXu8VMj4Vb8+JN
	17ElcWf+6UfJNgUX59yb3zIGBs+++IR1SiZF5ErtSuvpGTiuwtthnXEDqtUo6T04/OQ8Wr1a78J
	3MEIewEGQcGxX6LuBmBOR5IiUmhtOuQkoMNVgP2FpkP93jU2Qp5tTXtxisv3o9cg88VVXcO3tdr
	MybQ1U02zH+W9nbQvdqd4U2mVIjJw+/OOQXhvLB8hI97eLn5b9JC/AQZb38R/FEU4maLmue56F5
	OO6EHnxheNWqsbQtsgFf6k5NsFEgUEnSTW8mXDJ2U4PdKlu5x3bkK2pBgHm0jm7++uF+5wS4se7
	+DymKisqHFVPqPf2IO7t3E6VDx8cSMFHHrz6Gfwj1XzkkxkxWoo11Y3sOItcTUfyaKTqwBemxXF
	v8oE4DMh7wWAE+Gvpr9QkEvvcRbFpbF0DM9XPr0uHx6SngZd7NKR6kcimBA2cYPdIgl9CZdH85Z
	dnis2jtScs3TJcbTDYZWaMojNCvR085D6X9nBRimVpmeCM51hVQf9gjTECJEEMr/PsQmBZvpm4d
	HjwHz0Qiqw79Rgr7i5QQAry3ZSAZzeW1U9fV6h1CCLXU8d75AFzyxCy7lynOKh4pXyyWGtc+w0F
	iKXoA0y9BD49TAhM=
X-Received: by 2002:a05:600c:1d91:b0:4b6:24ca:8848 with SMTP id 5b1f17b1804b1-4bc0f775ebdmr485795e9.11.1796828077336;
        Wed, 09 Dec 2026 06:54:37 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm54199895e9.5.2026.12.09.06.54.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:54:36 -0800 (PST)
Date: Wed, 9 Dec 2026 14:54:33 +0000
From: Mostafa Saleh <smostafa@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH RESEND v3 2/2] dmaengine: qcom: bam_dma: Do not touch
 remote BAM in remove()
Message-ID: <axlrqSHIV-EXtZV1@google.com>
References: <20261209125839.203681-1-smostafa@google.com>
 <20261209125839.203681-3-smostafa@google.com>
 <sashiko-outbox-258788@kernel.org>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-258788@kernel.org>

On Wed, Dec 09, 2026 at 01:16:27PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dmaengine: qcom: bam_dma: unchecked pm_runtime_get_sync() in
>   bam_dma_remove()
> --
> 
> commit 11ad438dfdb16977f2030eeb9345e3b2ddb284ed
> Author: Mostafa Saleh <smostafa@google.com>
> 
> dmaengine: qcom: bam_dma: Do not touch remote BAM in remove()
> 
> This commit skips clearing BAM_IRQ_SRCS_MSK_EE during bam_dma_remove()
> when the BAM is remotely controlled or powered.
> 
> > diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> > index a500e518e1497..3056fa20d29db 100644
> > --- a/drivers/dma/qcom/bam_dma.c
> > +++ b/drivers/dma/qcom/bam_dma.c
> > @@ -1407,8 +1407,15 @@ static void bam_dma_remove(struct platform_device *pdev)
> >  	dma_async_device_unregister(&bdev->common);
> >  
> >  	pm_runtime_get_sync(&pdev->dev);
> > -	/* mask all interrupts for this execution environment */
> > -	writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
> > +
> > +	/*
> > +	 * Mask all interrupts for this execution environment. A remotely
> > +	 * controlled or powered BAM is left alone: it may be unclocked, and
> > +	 * the only bits this driver sets in its mask are the per channel
> > +	 * ones that bam_free_chan() cleared.
> > +	 */
> > +	if (!bdev->controlled_remotely && !bdev->powered_remotely)
> > +		writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
> 
> [Severity: Medium]
> Can bam_dma_remove() still write BAM_IRQ_SRCS_MSK_EE with bdev->bamclk
> disabled if pm_runtime_get_sync() fails?
> 
> When the device is runtime-suspended, bam_dma_runtime_suspend() calls
> clk_disable(bdev->bamclk).  If clk_enable() fails in
> bam_dma_runtime_resume(), pm_runtime_get_sync() returns an error with
> bdev->bamclk still disabled.
> 
> On a locally managed BAM, this still writes BAM_IRQ_SRCS_MSK_EE while
> unclocked, risking a bus stall or board reset.  Later in
> bam_dma_remove(), clk_disable_unprepare(bdev->bamclk) also underflows
> the clock enable count and triggers a warning.
> 
> Checking the return value of pm_runtime_get_sync() to gate the register
> write and calling clk_unprepare(bdev->bamclk) instead of
> clk_disable_unprepare() on failure would avoid both issues.

This is the same point on patch#1.

Thanks,
Mostafa

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261209125839.203681-1-smostafa@google.com?part=2
