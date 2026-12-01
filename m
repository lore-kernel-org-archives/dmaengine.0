Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153469;
	b=S9blA6eXj2pPK4Pv9NNGpQ6YBEcA0qN1c5lZPVzw+flKkbccDHXto1r2bIO8z9SMXOj3
	 mCLuFPWUskZUNySArG5pGk2n5uNHqSS17VYVNW3vDrKY644uyFC60+u0T9LhvTVbiCK5R
	 EN/TWi0zAY5e1cBpILyu+BBRyKU8SywEfNBfwqO6W2tPazvALPHZmiQSYMy/EAzUaJove
	 R1TR4gshbTJwALNDjLnJoVw4iZsrVWBU3PCB89Dvy/M2eWjTdl9O9TR8kVr6KJVYZV/Ld
	 CgyhqFXrirIoTset2BZj8vps1r4GLp7ieO5u2YfiIlmPva7Ep1lHSoNkcBE2fOQm+7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9kDfYdhP/UKgu3OIeCvJ+eMgLQRDgAQkkPY3+ve/Umw=;
	b=EnQEAOnALJdEGv7g9mv41OONJ9CZxmulcg9KF/H1EGuT5HXIWeV00VEh+4/X5yIZA4ZS
	 eKG/ycXPm9k+gvZsifzkIe/y+2h3Z1evRlDOWWiRe7lXcXwb8bX/pAdE3HlIjUjcF+Gs2
	 99gzrIG/tQPoQyBldmg6pNVNAH8B+ZVcjbrWmvpFQxEeTXUa9O0cIT+XI0KGRPQDmD/ps
	 u1bBY4/0JO4s1OpFCAUgmcfzgy3UkUnGie05H7SgtyYxK95ReXjVdLC4KBFvjWMW+6/VG
	 5IqyeThgOT/CFyZ3Bx6HfOklBCPL0VDBjPbz2zjRhgsG/1ZpuTTQOEKboPXn5wAmLWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=liS9D3Uk;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35275606A320
	for <dmaengine@vger.kernel.org>; Tue,  1 Dec 2026 19:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35275606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=liS9D3Uk
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso108384895e9.3
        for <dmaengine@vger.kernel.org>; Tue, 01 Dec 2026 11:31:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796153468; x=1796758268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9kDfYdhP/UKgu3OIeCvJ+eMgLQRDgAQkkPY3+ve/Umw=;
        b=liS9D3Ukj50cjsXT0/VayBBGBdj2ZS3SOxHGCvqzqHXSoA7HH7YRZP/QqZngdZ/CdL
         LN5w9Eb0mHEaR8kHNh0ESovup5erXNsHNv5IRd5Ytd12MzQoWrpfqVzV8/IU6pOSnqiY
         mqWyJ63CsPVp00Y4V23pK9b8v0etnQaKtNGTWcGqebBxMofUj7BK1D+mnwATIEfLwrUW
         xrh/u57Njxout4kJPwRYWHT4awdbK4zFvFDjJhbgP/tcD1dgRBZx2Gslo/xrS8GzRGmr
         Bsa8V48AbZxA3h9x8Rkrkdzg+3EYi/4uegp4jAkzv14/1chKH8S5xB4/1nHOXo+RNIuQ
         dJmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153468; x=1796758268;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9kDfYdhP/UKgu3OIeCvJ+eMgLQRDgAQkkPY3+ve/Umw=;
        b=M14Tb1QtqZ23nsu3yRTPweVnKua4+b6syFvD7MwTNQXWz7Z66NdAXRdceG+JiqFi2m
         zItgTjBjj5TKHHN1nmRvvnx6CPtWi0SV9kg8ag75YHLvdai9DpRC9fkQbF+btit7OPtH
         cW2WNTV+b+GotOaw0XFlnYALxVYzR4I74XLU0365RyqlpzvbcbvRzVLI1aephRWhdPXM
         dtfXar658JCMxhi9rmCT2ZaPMrKV37T9cw22NwGAsYqR83BxugI7OcCbXHLz7ILB24zg
         l4J1SJs9dqZt+GKeXy1QnYdkNgikoMEf2imWrxnSvj7/cUku/ITHNkIMD+CstD44rik+
         +WAw==
X-Gm-Message-State: APuU4Z8wKp1uB5A08wiAhspHMv6A9AsNjPAQus2ron7N9CB0LygqUUec
	M+dLCniiDnOh+lAU96qbP0l+XDDyIRRLzAKoqsAeeto9vgGAFHiLbxqp4POxKwTv
X-Gm-Gg: AZFdTZefVoT19QdgAgMmSeLaGK2icQV1JBGx5iHqozhJ9jWA4cni5udvkEvKF5UTsav
	mkCdPgqzEukh1gDmk33UeaQ6iw9Ut1Ha8cW6KhatFgwMc1r+cfbz2YK+Jfd9zmJzpR/vIXYOOFt
	Al/kNxDcZ6QJJplFzca6sOqYCUQYom9V0cdawVCkPuLsWgfx1/8/krOYs6PfKyH7FXvAH91nKPS
	zcSaBpXoFflIo+gOmH9XIdlPp+sxrIReKwIFqQ6gmUG1Kxadcw4dE6OkjLVS1iq0NIz25JbcEGr
	vk1Ac+8dpkZyO7KhQZtvhq1JPtH9MxmU+gHz6PQtYSVFGaO4OP9dgSubvf+oiC/wn8bMP2AkaWS
	4iX9Z9EIqjWMOMenzyRZaY51VpiZRTT15Kj8f22zjkuKP95AFA2qOJrYIHJepUPFoZOxMIe1G3h
	yHOfwW8/GE365KrNfIs/PlffCw488MT1GGVPQs6Xoa2Z/6tKSfmzRLDJMYA2D38L9BTAIJNOgSB
	iG1+sFI4GGFGUXbj+uMTboL0HErxaTe0CwaHSSGG/9bSdhU61ASxBTdM62LXJAQx4syJsYPt6Q2
	ip9+yQfhKN1hTPhkEebFFAtqIFNiwi0RCdA+uLKq8kPd8INu8BzPGA==
X-Received: by 2002:a05:600c:a085:b0:4a2:a9:ed87 with SMTP id 5b1f17b1804b1-4bb88811c75mr785808095e9.19.1796153467347;
        Tue, 01 Dec 2026 11:31:07 -0800 (PST)
Received: from localhost.localdomain ([2a02:1210:8642:2b00:82ee:73ff:feb8:99e3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906d6a13sm631689975e9.3.2026.12.01.11.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:31:05 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: dmaengine@vger.kernel.org
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Nikita Shubin <nikita.shubin@maquefel.me>,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>
Subject: [PATCH] dmaengine: ep93xx: Prevent unbinding the driver
Date: Tue,  1 Dec 2026 20:30:34 +0100
Message-ID: <20261201193041.1000995-1-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The driver has no remove callback and relies on devres, which frees the
devm allocated ep93xx_dma_engine, including the dma_device and all
channels, on unbind, while consumers keep their channels after the unbind.

The channel interrupts requested in ep93xx_dma_alloc_chan_resources() stay
installed and the hardware may still be running a cyclic transfer, so the
engine is used after free.

Before the DT conversion, the driver was probed with
platform_driver_probe(), which suppresses the bind/unbind attributes.

EP93XX_DMA is bool, so sysfs is the only way to unbind it. Suppress the
attributes again.

Fixes: 2e7f55ce4302 ("dmaengine: cirrus: Convert to DT for Cirrus EP93xx")
Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 drivers/dma/ep93xx_dma.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/ep93xx_dma.c b/drivers/dma/ep93xx_dma.c
index dc11cf740edf..c5100770b154 100644
--- a/drivers/dma/ep93xx_dma.c
+++ b/drivers/dma/ep93xx_dma.c
@@ -1575,6 +1575,7 @@ static struct platform_driver ep93xx_dma_driver = {
 	.driver		= {
 		.name	= "ep93xx-dma",
 		.of_match_table = ep93xx_dma_of_ids,
+		.suppress_bind_attrs = true,
 	},
 	.probe		= ep93xx_dma_probe,
 };
-- 
2.56.0

