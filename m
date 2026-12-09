Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828041;
	b=5ie+Z3u/8xR0k4AaHi4wL+XieXOO9P0esECHqwMHrr7WH085qWsDCy5aAD1qylVVf7ug
	 tLGnsFJlHNksTKSRFKajUeROpyNheq8iXX6Ku5234qa62InW0RgC+UikORRKiETavqie4
	 gFTavYNcDkKVs4Upbv+mVyHfkqK+O5T569fPG8vS2IH7UjL/MTIW3xJrRhPNFbBJZf83x
	 jY/hPT1c4Xt4/gXn8xDyQn0aIBwXuSCg4u3o3S+hjqIcSgY/aaV3fwn4fc43OSvnvrMfB
	 GV48E9VmKUdUtOfKX0XPKRXPGZq+HCAZFsa0+Qug3lPTiWsDLmUkuPmrqKydBTlUHcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=OtQbCKhpTwNuylcPEEQ0cJQoE66VZruX/JxY/U4bsB4=;
	b=NedewiAVe5Q/6mLZrBDQxjXEG7QeP5NHYB9n5q3NzLLadkdPrjF8PPtdEi/22H3NZz4H
	 KoKVVeCA+kgyhEDEpl6cKPcBWr5qOZwq2pUZDPmCCSifwPYPsxyvWB0AnxiCl5Sfnwy9R
	 X2ECfjKCGyL2uus7knOygIuROFFHO8OJ2DcXHLdkU0PVtCTPJjj0GvXHhfZ7mp02h2dbU
	 wuGgFKIrk2lreNLDEHbkvB0y1eMi30WGH4CKUr6FD9gGUFAxbQ2vfEEC6zG22l4lB4dw+
	 Owy7XfG9Tp3+ft1KVafDOeAekMnu5yPf8AXaadnXro/opHswXQKVxU3kzbd8bJNZ4Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kfvOu9AE;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432A960A6F62
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 14:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 432A960A6F62
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kfvOu9AE
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb845433b8so51315e9.0
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 06:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796828039; x=1797432839; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OtQbCKhpTwNuylcPEEQ0cJQoE66VZruX/JxY/U4bsB4=;
        b=kfvOu9AELO3FHdA4AkLmRtMXp/UIUYW4eK3zleCPETiIW63J7ZatW6FhmwwBg/iqkX
         lmPmZThYDQGi5fV5cBYpH36aH8NftdNFBoxKlwBjKlzqN2z0NhGWKV0c160ykAj3BUYP
         d0c7IAYpYtEfI1HVs2FtNRkEJzJ43odWD5CfBKxi1Mw2zgJLzmK9HhQMSUjNdrATpA/p
         4PHovjw4kdtxk2DRSTARqKQ0K3mHGPZjH4FNHb2XB56QH1hvsgM2wQr9NiC79QfLdgZW
         6g+HcPAmcwoNrUZt7BS69DvoqnaUIMh/32Ds27+7FYNQfFlRaGST9XrRjNf0kJT4rar4
         0uMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828039; x=1797432839;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OtQbCKhpTwNuylcPEEQ0cJQoE66VZruX/JxY/U4bsB4=;
        b=cvMtLg3Rk3+zicEK7uMFK2JGNGSkG2jK0faiCsBHiSyrBHuhXsvn1rykJ2+QdQyYGt
         kTBKZkOSDQe5X4dyPmWhPh5HVEUz0TFve3nyp572oZ33p2Et/BvvKRxqj3JlIfThb+ex
         NU6P3jLoz8B8HDCYV/P64nySAFt4GgZ1DHMl6ZmT8zsIepUdmv4VfdETwopNsfiYMMQd
         Bm6eMIb7q7OK7LbAcyhQ8dOBq6e067z2zc/vVRmbNBFfBCdgl0tpMhRsM4o+6rr4RMjE
         YwVUXFxHathRrEQgFfQnm5NMbxkTODrYqdh78jWh8E/hZnwkwlzeueAZRsPcUGmNuioC
         dcog==
X-Gm-Message-State: APuU4Z9oqPNQu8CaED7TbjENfrJWG2kcPM0s53TLwPXAQR4v9G0IFTSk
	cBgKdDcy1/9mQSdJE2cNb/OZYCBJ5xESZxkGIixpc1aPW6YS41MyReIkBnXLlZJjxg==
X-Gm-Gg: AZFdTZf+SbfSvjtBPzRgfhA+tBpV2Ku7i4KL30S5X0yOlzLYZF5divKJkI6f3GnZDUg
	wsST/g/86b+z8RtJf68LP1yIIfria0wD836J1q4RCp4N23VrkKDocCAtfmGw9h9yxx2D6V0YL7c
	EDYoTLcY8ZEmWqBLcMjmFKt40Wo20s50w3BA+1ZhRFdm3tqJGTlv0Ldq0e34OumzV2EzM2ozD+K
	QEDsatqEMP0RCAi5joQm4VKxlyY83kOfjNVeGuIjLn1ztGjRuYfYA94xXYgvsVYBuxVQsWdanmi
	3W+nTQB6c04WqNoQ+7OX3SYxGodJZ26SvrhOXsd5RuOYOoPjXJoHwzV8xFdd+pK0kRAybdpUgEZ
	q3hqoI36iYXBL7dpvAOaWb7kQ3ks7YzEdi+7GSmkCefQCYg3+CdWytg9KPt8vjj6KY+LOzm5x8C
	QTXVM9npiRd6jnGdSzj69fUyPd340A3/qmOZ0Z2J7SaArTiPM4nDa+fOgp4EKGlk4D0jpmjsoFz
	7lYXIyVJYNPlaX7jf9jrloZfoS9JYnnHOYuWetIZEiKQz9C7AXH0wpbKQEEkgdIUbnMQrXasJ6w
	oZiMCfr4EWIcXBL8EL9TYCVfshxGGY1pz/ePK6BplcjiehCIKvkFGDaq5TXnE1mzpKQ5s+XFp/o
	/HnJlonG2pzOMs4k=
X-Received: by 2002:a05:600c:4ed3:b0:4bb:eafc:eb90 with SMTP id 5b1f17b1804b1-4bc0fa79740mr570715e9.31.1796828039247;
        Wed, 09 Dec 2026 06:53:59 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11ced1easm42138885e9.8.2026.12.09.06.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:58 -0800 (PST)
Date: Wed, 9 Dec 2026 14:53:54 +0000
From: Mostafa Saleh <smostafa@google.com>
To: sashiko-reviews@lists.linux.dev
Cc: dmaengine@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org
Subject: Re: [PATCH RESEND v3 1/2] dmaengine: qcom: bam_dma: Take a PM ref at
 remove()
Message-ID: <axlrgkjf44ml9r3v@google.com>
References: <20261209125839.203681-1-smostafa@google.com>
 <20261209125839.203681-2-smostafa@google.com>
 <sashiko-outbox-258785@kernel.org>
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
In-Reply-To: <sashiko-outbox-258785@kernel.org>

On Wed, Dec 09, 2026 at 01:15:20PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dmaengine: qcom: bam_dma: unchecked pm_runtime_get_sync() in
>   bam_dma_remove()
> --
> 
> commit 668f5aeec37bd56eca20c25c516d78f43941a9a5
> Author: Mostafa Saleh <smostafa@google.com>
> 
> dmaengine: qcom: bam_dma: Take a PM ref at remove()
> 
> This commit replaces pm_runtime_dont_use_autosuspend() and
> pm_runtime_force_suspend() in bam_dma_remove() with pm_runtime_get_sync()
> around interrupt masking and channel teardown, then disables runtime PM
> and releases the reference before calling clk_disable_unprepare().
> 
> > diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
> > index e62e411dc8f8b..a500e518e1497 100644
> > --- a/drivers/dma/qcom/bam_dma.c
> > +++ b/drivers/dma/qcom/bam_dma.c
> > @@ -1403,12 +1403,10 @@ static void bam_dma_remove(struct platform_device *pdev)
> >  	struct bam_device *bdev = platform_get_drvdata(pdev);
> >  	u32 i;
> >  
> > -	pm_runtime_dont_use_autosuspend(&pdev->dev);
> > -	pm_runtime_force_suspend(&pdev->dev);
> > -
> >  	of_dma_controller_free(pdev->dev.of_node);
> >  	dma_async_device_unregister(&bdev->common);
> >  
> > +	pm_runtime_get_sync(&pdev->dev);
> >  	/* mask all interrupts for this execution environment */
> >  	writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
> >  
> > @@ -1428,6 +1426,8 @@ static void bam_dma_remove(struct platform_device *pdev)
> >  
> >  	tasklet_kill(&bdev->task);
> >  
> > +	pm_runtime_disable(&pdev->dev);
> > +	pm_runtime_put_noidle(&pdev->dev);
> >  	clk_disable_unprepare(bdev->bamclk);
> >  }
> 
> [Severity: Medium]
> Should the return value of pm_runtime_get_sync() be checked here?
> 
> If the device is runtime-suspended and resume fails (for example,
> clk_enable() fails in bam_dma_runtime_resume()), bdev->bamclk stays
> disabled while bam_dma_remove() still writes BAM_IRQ_SRCS_MSK_EE and
> terminates the channels, which can hang the bus or reset the board.
> 
> In that case, the unconditional clk_disable_unprepare(bdev->bamclk) at the
> end also triggers an already-disabled warning in clk_core_disable().
> 
> Skipping the register writes when pm_runtime_get_sync() fails and calling
> clk_unprepare() instead of clk_disable_unprepare() if the device remained
> suspended would avoid both issues while still freeing the IRQ, tasklets,
> and DMA allocations.

This is not a regression, before this patch remove() always wrote the
register with the clock off, and a failed resume now behaves the same
way. Checking the result is more robust though.
I can add that and send v4.

Thanks,
Mostafa


> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261209125839.203681-1-smostafa@google.com?part=1
