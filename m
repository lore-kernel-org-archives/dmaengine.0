Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762123;
	b=JbPc5yc+PWEZr+ulwQTe6K1AynEtNILe+cbhLWJiOhWiyEbTLtd3CIwscTpSEawSUgab
	 mczv/8AuOSpKHGRQlBA4QoCH72Dd6YV/71x6HXEfh7DiOjs43F14m4dc8GdQLIY2Kbvm+
	 JwtO44PezPSpygmY8k6MfjHHHuyKTEfThE/bzdukzi9CG6k8Cw5xq0x0gwsY5XkrMxJzJ
	 GSk7DuGzoUXJt7oInfSM8MC3M9RXWbbYzDN52pfX1QSrlst0/WFU1r2WiK1ZRs/c1iObJ
	 fB4EGde+l5WPRhANsnBMn52vL+OPlL2WiArrqRk8xd55arZnryPMV6EChbWXgPSRQng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762123;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=WU01uizcJJozLbYXYneDnER6YkydkgC7TH18sd7ATGE=;
	b=ArhbpXkAj39BQoTO8oemWKUt0Vtahrp774tK/Y2k9hD1WQetXn+pQks+jKhqBlFVbadX
	 MmTd3UCNWaJ6nhLBBoytPL682BqRy7j9tn6FmyiRhkE1T2U/wqC+ZJPWTgNiNZt4M00vl
	 VZM7MC33DGUEpFzszFvxHZEwSWXZw+PnUc5oe3txOf/nnJFriDyrXQEYV71B8szs2yWpr
	 /CsmkNAU+tCp465OOXLnK/vynKJ/UpiaeQYFU+Pfa5XNZu4uRs+Fho+xRsL5KxPtp9B9k
	 xhOdJWtb7lPhA+ZjqjTeAgUdxwR/7NZ28YpsMZnuy8yhVzSOMc7uQfnwZERiSpH4TWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=acH15AQm;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65867606A336;
	Tue,  8 Dec 2026 20:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65867606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=acH15AQm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796762113;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WU01uizcJJozLbYXYneDnER6YkydkgC7TH18sd7ATGE=;
	b=acH15AQmDg+BgTr5DC4FZ3Cd0dFZR1YqEs3pzmbalOSGa4fkN+Manca5EMXvU+0koQzu59
	T9M/NbuqheUqF+Gy1obl/BCktJdPXCDfaBegcAv0TrfY8iCfmQHbctb1G7e+vN0SwpXZ56
	7aZpibtKMkctgYYoN2Ead6RAh8sE2rg=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id b7b55858 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 20:35:13 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 08 Dec 2026 21:35:05 +0100
Subject: [PATCH v2 01/11] m68k: add DMA global pool config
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
Message-Id: <20261208-wip-ks-stmark2-dma-fix-v2-1-0256b3500e53@kernel-space.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@kernel-space.org>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev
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

