Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762125;
	b=G7cWOL5N+CWTxrXTKSJFNhiVUI0Zx/VVXmhGLplpHAgszaND8j7iD89ctj731GJBUJz4
	 rq4thBD9wxkdv7qdLOjnO+wrkDzqtdo4PYYx543Vapp3zLowez3V3LHNViVJ22Jzbl51p
	 xJAZoQdtR+go72XTGRWJig6u+7RqX21/NmvrxIP1HuWsl4uMAHu9iXr/7rp0udHicb70G
	 6Km9uaAmvj74ECUMBuXyXTgYzdJRAIm4SYG/Mn7krXl5iTlSlrNWSkr+x1XunyvckfrWg
	 7ONNy57oChAiGnysICwkHaW/ls1CBWI3fQDz34v9ulXNVsUq7StEn/aadHXhLQPeNtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762125;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=5ySMYCmdYRZBC8A001ZkoIAqdfIh1RZZEX0yH1EEdwg=;
	b=b8AHDyjRxkMB76zw4G0uqTNVtbs3CqRr1Zp5xlFea+gYK3dPFMswgxQ5/1ZOL7Y4shEJ
	 15usuW1pUaptEU1YWs/NV48y0IZtHYH8D7yKM6NC//f6kHU6yIKGkXhis4QJaLPKiYhGk
	 kccNkYGKGsYiw8WJPU1xwGA3FM9D/0d+cV6aHBE28BwTitdF0PTFScYBBRs6RJP/gdNm7
	 j7K5kamr8jSQ/rOD/sIjpK+pqTwHe/tyTRyD/M6L1qMc0VMhOZXnICsIFbhJb+1ppilMp
	 1sl94s6R0L7JpveUu3JlcfeLb7ur/avLJKDh8/ZYR1DAgvh60+E7znM6nZY5CeKh1XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=VMF6KLNi;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDDB606A68F;
	Tue,  8 Dec 2026 20:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EDDB606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=VMF6KLNi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796762114;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5ySMYCmdYRZBC8A001ZkoIAqdfIh1RZZEX0yH1EEdwg=;
	b=VMF6KLNi/7M4LqXD9FIpQe29NwbeTZbFBZNoLaF+r9VppPcR9tQt3I375PLjhUaTTEADxz
	jCEyuQbUNYjhKwRfWwZ9UeM9FKYf+fYGV6+vQqWImA4Fi4Cl6qhPhkcCnvp8Oke4srIn1f
	/2xUEELulKgKiknfAfWptOindFm8k+o=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 1946ef10 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 20:35:14 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 08 Dec 2026 21:35:08 +0100
Subject: [PATCH v2 04/11] m68k: mcf54415: add DMA global pool
 initialization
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
Message-Id: <20261208-wip-ks-stmark2-dma-fix-v2-4-0256b3500e53@kernel-space.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@kernel-space.org>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev
X-Mailer: b4 0.15.2

Add DMA global pool initialization at boot stage for mcf54415, when
configured as MMU enabled.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 arch/m68k/coldfire/head.S   | 5 +++++
 arch/m68k/coldfire/m5441x.c | 7 +++++++
 arch/m68k/mm/kmap.c         | 5 +++++
 3 files changed, 17 insertions(+)

diff --git a/arch/m68k/coldfire/head.S b/arch/m68k/coldfire/head.S
index c6d7fd28c602..415b50ea7b64 100644
--- a/arch/m68k/coldfire/head.S
+++ b/arch/m68k/coldfire/head.S
@@ -197,12 +197,17 @@ _start:
 	movec	%d0,%ACR0
 	movel	#ACR1_MODE,%d0			/* anything else to cache? */
 	movec	%d0,%ACR1
+#ifdef ACR4_MODE
+	movel	#ACR4_MODE,%d0
+	movec	%d0,#0x00c			/* ACR4 */
+#endif
 #ifdef ACR2_MODE
 	movel	#ACR2_MODE,%d0
 	movec	%d0,%ACR2
 	movel	#ACR3_MODE,%d0
 	movec	%d0,%ACR3
 #endif
+
 	movel	#CACHE_MODE,%d0			/* enable cache */
 	movec	%d0,%CACR
 	nop
diff --git a/arch/m68k/coldfire/m5441x.c b/arch/m68k/coldfire/m5441x.c
index dd39ecbf8422..214c634cf057 100644
--- a/arch/m68k/coldfire/m5441x.c
+++ b/arch/m68k/coldfire/m5441x.c
@@ -7,6 +7,7 @@
 
 #include <linux/clkdev.h>
 #include <linux/kernel.h>
+#include <linux/memblock.h>
 #include <linux/param.h>
 #include <linux/init.h>
 #include <linux/io.h>
@@ -269,6 +270,12 @@ arch_initcall(m5441x_rcm_init);
 
 void __init config_BSP(char *commandp, int size)
 {
+#if defined(CONFIG_DMA_GLOBAL_POOL)
+	memblock_reserve(CONFIG_RAMBASE + CONFIG_RAMSIZE -
+			 CONFIG_DMA_GLOBAL_POOL_SIZE,
+			 CONFIG_DMA_GLOBAL_POOL_SIZE);
+#endif
+
 	m5441x_clk_init();
 	mach_sched_init = hw_timer_init;
 	m5441x_uarts_init();
diff --git a/arch/m68k/mm/kmap.c b/arch/m68k/mm/kmap.c
index 6167999402b1..b11c25e3d31b 100644
--- a/arch/m68k/mm/kmap.c
+++ b/arch/m68k/mm/kmap.c
@@ -188,6 +188,11 @@ void __iomem *__ioremap(unsigned long physaddr, unsigned long size, int cachefla
 #ifdef CONFIG_COLDFIRE
 	if (__cf_internalio(physaddr))
 		return (void __iomem *) physaddr;
+#ifdef CONFIG_DMA_GLOBAL_POOL
+	if (physaddr >= (CONFIG_RAMBASE + CONFIG_RAMSIZE - CONFIG_DMA_GLOBAL_POOL_SIZE) &&
+	    physaddr < (CONFIG_RAMBASE + CONFIG_RAMSIZE))
+		return (void __iomem *) physaddr;
+#endif
 #endif
 
 #ifdef DEBUG

-- 
2.56.1

