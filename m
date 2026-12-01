Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164825;
	b=UjwH1sJB2xQoUYKNyWH4vulFWMqSiqYdxJ6GAbjpWFqq3O5gL2Bd5pxWCmN7CurrGbLo
	 8K+WbtOi9BHOWfSf5AOStS6vr/s6Q1YRfkjINRs2vEv1N6XE/Gtu1KWzpUtFznfTwtmo9
	 4xyBs0Kz8fYa5koBSENEOfaYIEaxcrosnpOZ/fyPqEZFwlHeimP58SXR5EHj0vfuCNc+f
	 5eB6SEk9ZA1YG6KiUXps/HNn4oQLzC2jP2Yt0tMUbGN7KvxvVdxu4Qmen9HLwIKjmOVNP
	 rymLQ2xR0Rz+5fPBNnSFlO/bGDusHHK/WTqRuVwwGDtWlA4XpktZ+MBiVTQDCjrkfew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164825;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=WU01uizcJJozLbYXYneDnER6YkydkgC7TH18sd7ATGE=;
	b=zhBGtRABOR8zH49IOTE6hZPmBTNPoYRaPmiV84ZFf32mwfa0hetlVgh2gfF8vQ8HbMr1
	 OBh8Cj/XV61GBuSl6CHZYNqOrVqcgfK3e2ahnwwM4siK7G/qraj2QWmlUx2L+kaJ13eTl
	 La1XfV/CQg9t8YLLZqWUrVa7fu9FMR9L/qNSNK2+wzfZGiM/VPBdjqeeuK/DJefXY9n3H
	 fFB4/hc8tnGlA6YUU6QNHd6ytmNgJ/28tPyMdhlaNBb4KcuVJJyyEioRIqrQxYc5oC8XP
	 KmeTd4x9FPmjtSdXog4I5yS3oryR8IJYCLSkuAzYL0t2s/P5Zlpe1PlVoY9xTvajzIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=r+j+kveh;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB32606A320;
	Tue,  1 Dec 2026 22:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB32606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=r+j+kveh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796164815;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WU01uizcJJozLbYXYneDnER6YkydkgC7TH18sd7ATGE=;
	b=r+j+kvehr6k1JyZp5Jk1MDjSnraIZVGC4WbKwGVuDYAMLgXADxyZcwPnIkvATqd+TvYkP1
	AY9+sI0H//fimduYE4f6Ww92zn2iQ9xVHm0roakQbK6+rFj2F96drQQGqqwOKq5RYbLmYP
	kq/zh9wYmkR8/9T5xDpqFmQaV4ICV7A=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 92e9b8b2 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 22:40:15 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 01 Dec 2026 23:40:12 +0100
Subject: [PATCH 01/10] m68k: add DMA global pool config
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
Message-Id: <20261201-wip-ks-stmark2-dma-fix-v1-1-99748ff19937@kernel-space.org>
References: <20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org>
In-Reply-To: <20261201-wip-ks-stmark2-dma-fix-v1-0-99748ff19937@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@sysam.it>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev, 
 Angelo Dureghello <angelo@kernel-space.org>
X-Mailer: b4 0.15.2

Add DMA global pool config options.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 arch/m68k/Kconfig.cpu | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/m68k/Kconfig.cpu b/arch/m68k/Kconfig.cpu
index 5a58cc13229e..ac09375cadc2 100644
--- a/arch/m68k/Kconfig.cpu
+++ b/arch/m68k/Kconfig.cpu
@@ -33,6 +33,7 @@ config COLDFIRE
 	select GPIOLIB_LEGACY if SPI_COLDFIRE_QSPI
 	select HAVE_LEGACY_CLK
 	select HAVE_PAGE_SIZE_8KB if !MMU
+	select DMA_GLOBAL_POOL if MMU
 
 config SUN3
 	bool "Sun3 machine support"
@@ -304,6 +305,7 @@ config M5441x
 	select COLDFIRE_PIT_TIMER
 	select MMU_COLDFIRE if MMU
 	select HAVE_CACHE_CB
+	select DMA_COHERENT if MMU
 	help
 	  Freescale Coldfire 54410/54415/54416/54417/54418 processor support.
 
@@ -330,6 +332,18 @@ config COLDFIRE_SLTIMERS
 	bool
 	select LEGACY_TIMER_TICK
 
+config DMA_COHERENT
+        bool
+
+config DMA_GLOBAL_POOL_SIZE
+	hex "Global coherent DMA pool size"
+	depends on DMA_GLOBAL_POOL && COLDFIRE
+	default 0x1000000
+	help
+	  Size of the non-cacheable coherent DMA pool carved out from the
+	  top of SDRAM (must be a multiple of 16 MB to match ColdFire ACR
+	  granularity).
+
 endif # COLDFIRE
 
 comment "Processor Specific Options"

-- 
2.56.1

