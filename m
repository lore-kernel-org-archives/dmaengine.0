Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980899;
	b=ytQCXZg9mn6D6clZ8qRVdKI80vgkuyFVgJ9T0spbRGnwLf5zDfDeEfV3h7VHCdIcqiMm
	 WBvlIESQ7b0MkcSvbdlzAUI/UO+oagv1jXJ/VZrSGqNjUchqan8C/KsqAulnkzNlCNqkp
	 L6MHdHKyDPXM6R1d2vR2qBvlVxtPhz1/3yyAx/ECHnq60099J7IsoolMXSzsxun+imyx/
	 qpeb+zHt7F8cGxxFGsxki2NCe8Yr62SXNVJQTeqkpf4mYK7yuCVIw8Ef7ggJRSDY9YF7I
	 nrcQdLk/xGo/rXLAGzY0HEpHL3RcR7e56pJRm+OMAuY4VpUfTAeh6meqlmvUn1qYjaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dlOBD1Vk8GB8mUt6DcsZ/xzomyatotmjwx7B0OojHN8=;
	b=QxIAmp73z0gxCkkAR+jHyMwNMgQjXhECiRn22TEKlDZFmgdMsmK9fA1cQxgHBVhBMoQM
	 nilYD8DVmfIomv1g51StibNtT+wDH81JLk25OrvBiIjmAVEtrGAnrb9qCR+bhlO1xVHAf
	 ooGat5+CplnVgm3R2RfeqitwDbXv23wRJcT8qaau7cmVMg7u/Q0q32tX44lTRMxH9SdgD
	 gcmHAm8t1NVLdr6Gfjl1TWaVCNpseAeyV0oMYySkWMGt7YymauPHqCESE0e4q4KrEkKZb
	 SDuLJ4fFCTm3bHHoOad1YLMGoDCmapPbqOFcmsj0tRH2dJdWSi6yojeilCgJfc1gwpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yqS01P9h;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F9F606A323
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 19:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35F9F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yqS01P9h
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c14a204305so6493612e87.3
        for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 11:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980897; x=1796585697; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dlOBD1Vk8GB8mUt6DcsZ/xzomyatotmjwx7B0OojHN8=;
        b=yqS01P9hW2zf5QvZ2UzmL1e8Nj8pGfwyiC8q87nEiF59TTDc3BhZ3GMoXPJ0Z+Eb+d
         smi9/g8ku3cOS/fe56LIit9swG2SBrkJe9CY/04xbtEWCUOgXDUacutoK8bTRYlFnss9
         mivEzOLMjb9rCD13UdG+w/A9orFmmxD0ngldd8K95ywoIcsQn+6zyaLBQGuowpnSaPm8
         xDuZCmnjToVlrEKacC1fmVzG8jEjCv4eHcxKRqsdk25I+gIX0W1ysQkoa/n7kv6Hrutb
         akrJKdl6zdqsP5svlsEqz5kHBa4skygBLL+C+TODhh98g01OQhOzBADzITgJV2KV5v8z
         mBVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980897; x=1796585697;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dlOBD1Vk8GB8mUt6DcsZ/xzomyatotmjwx7B0OojHN8=;
        b=jawe1Scbc/VcU5boub1pIkqJgkvK0Edp9hTlZIQ8aHsSyMuN47rsFmgDthb9VNCKU1
         jIsp6bPSUNu+SvynUqI0fszqSQx330MLgN4LM/OilSY8ThNm2GEMF+3ckDrwWwRgMrVU
         n0LSVNie0Q/1YLyb5edZH2nEd5U7CYBsmCbsQm7uW39424cRjwdT2sE4clUOljHlQZ5A
         Ma9KAg2TKV3h4w10l4jI9QltXlAWb3n12yhbKKzHIxmzNtaYFzBa5rjw6hYVGhQ79k+G
         YTdZW8eqbrDGpwrwfQ6xddK1scwTo+tWED/5PTcsI9Q5eZMcQZLMNlfSqFk5bBzP7vos
         KTSg==
X-Forwarded-Encrypted: i=1; AL+hErGhvjITweqMmgybzerVhiMwAiyJl2pMswBLsX59t0dzGFthWkk4fI8Iv4ddz5kt9uH7CxJRAEaebjY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eRSKzTbFD7fzH/aVCTsBZoKXocSzGR/hmLp2EIKuSVGnNh12H
	SUlLXEtFM06sx6mLCroiFEWQsXetdIT83jSljZkhS/rSdLmLD0BeWgzr
X-Gm-Gg: AZFdTZd5MlgSl5HDidJbNmq3CNg7n9Ddce0t0wDbhdy7UZpC3Igicgxb1rFlLM8UkrB
	PRHH7nTCJjyKZy8mzI+MHWnigr57uUx7t1Mlw/xWvO+FPPcTgJpquzT6ObPX0g83XQpIsvytO3x
	FQBywVBRFPXkDC1iafRmJ5/PvzbzhCZ0F7K1PCKnxuBD0wUIE4AXFrbxHtj8benf1QORz0FzSz5
	MTMHsY2w6IIT9WRf5WYcjA1rQaFOcML7aZGYZrMgMy401FYrwJqNn5RnwbH8pmzh+PeaUeZXoLX
	seAJBxM53Zjuuz9ZoUCMF8pj691ffa7N8GAN7QZ+VIPDZ+Ev5fYOExA4571Qs5KBy/Er1D2LwsD
	uPzBt1Kf+uhCHI71KgreaLVE+/ImC5uQZF7JCcqPGe10T/XUWfLAPSDqeH9TOCb8RcEOwKre/Gj
	D6PnJcsSRck22IOwjiVzvBNNZqZ/dr+JNUAas+tHD1rLcoPecg4CK3ZK+lHXOOXSCPKuefPXzAn
	tcP1YjX+ax0F6fcavkRp4/eTzLgq6P2vXHoVey2SB/2KXTRy+EfqxcJTLoqFd0K1kjzguNkrJp0
	cFFfY0P1pUsBxAl5+1rgyjF9BtslEQ==
X-Received: by 2002:a05:6512:31cd:b0:5c1:4d49:cd70 with SMTP id 2adb3069b0e04-5c1bc7c9f8bmr9278924e87.26.1795980896814;
        Sun, 29 Nov 2026 11:34:56 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.34.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:34:56 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
 Andreas =?utf-8?q?F=C3=A4rber?= <afaerber@suse.de>,
 Manivannan Sadhasivam <mani@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-actions@lists.infradead.org
Subject: [PATCH] dmaengine: owl-dma: Handle clock enable failure in probe
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034012.2.15395740333230434940.pattern-ext-109.16@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On S900, with firmware device links disabled, the CMU driver can unbind
after owl_dma_probe() gets the DMA clock and before it prepares it. The
clock framework can then return -ENXIO when preparing the retained clock.

Ignoring that error can expose DMA channels without the required clock.
A later registration failure or device removal can also attempt an
unmatched clock disable and unprepare, which can trigger clock warnings.

Check clk_prepare_enable() and return its error after freeing the
descriptor pool. Keep clock teardown on the registration error paths,
where clock setup has succeeded.

Verification covered
the probe and remove paths by source inspection, git diff --check,
checkpatch, and an arm64 defconfig build of drivers/dma/owl-dma.o with
CONFIG_OWL_DMA=y. Runtime and hardware reproduction were not performed.

Fixes: 47e20577c24d ("dmaengine: Add Actions Semi Owl family S900 DMA driver")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/dma/owl-dma.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/owl-dma.c b/drivers/dma/owl-dma.c
index 31a6c6e01a750..c4032643c49ad 100644
--- a/drivers/dma/owl-dma.c
+++ b/drivers/dma/owl-dma.c
@@ -1199,12 +1199,14 @@ static int owl_dma_probe(struct platform_device *pdev)
 		return -ENOMEM;
 	}
 
-	clk_prepare_enable(od->clk);
+	ret = clk_prepare_enable(od->clk);
+	if (ret)
+		goto err_pool_free;
 
 	ret = dma_async_device_register(&od->dma);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to register DMA engine device\n");
-		goto err_pool_free;
+		goto err_clk_disable;
 	}
 
 	/* Device-tree DMA controller registration */
@@ -1219,8 +1221,9 @@ static int owl_dma_probe(struct platform_device *pdev)
 
 err_dma_unregister:
 	dma_async_device_unregister(&od->dma);
-err_pool_free:
+err_clk_disable:
 	clk_disable_unprepare(od->clk);
+err_pool_free:
 	dma_pool_destroy(od->lli_pool);
 
 	return ret;
-- 
2.34.1
