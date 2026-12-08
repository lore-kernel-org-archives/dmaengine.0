Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762125;
	b=jLhHojqtNk4P4xG9SRNU9gh7PyX26CCNEjV5gpTSLNzfhSV0EphOQxjrIf4LZSJ9Ttcb
	 vMY5lnXZXkH6KfP1nhqaqjZvXqRH4+sWJkasSsoClrTlzhw68Pz4spFXz0FTlTDiNQSRO
	 q+FTpq0BsDCe38nOAPpdApBHWqCvl6LcagoS+nT2ZnDuavwhfAzouP6IhXby7c9vv/oCt
	 ZBXPLuMBKTy+9QgFrDeBK81dZ4kiJZfXMZIQsqCGkngDoDEO++7182sirEd8DA+Wul9Za
	 UtveM9MaCxQfdIsgRVA7y11KuD/1/+p7B3yO9sckuGP9MUvgNM33D39tCVfsKQIYmxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762125;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=Y5TenGKCnTw9m/5iZ8mQQYSZlsFyapjKir/rkcQAOCI=;
	b=vgdh+He5YRj9zqko2FNhlrWSsW8LPyrjHfySQdOMA2bi0qifAMTU2fEyX02rvVlf5TAj
	 YP5T9W5f2Z6M8iAbRMG/Ge8RX0Shgv9HRRo9Mpxkgvg7/nt6xyHl3zSvytQwDYsU0amIa
	 px7/ffyvVkGlGu/Gq+c+3Rb+7NfsR4xiusWa83koAZ8QIcDcABdKo6wgXASR7Qvj1Yw4x
	 eUycq3UrfFh35OU1u9IU1mwD9aU6JrOfqKe8pfILe9uRYfbdVgPvuDG93sby+7p843sUV
	 xnaWFf5FFaSyhca705O1VCplyuN8DYLi1lu6kJ0kMT3F5s6SrFvZuy54l+hGwFD78Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=QebVSlDv;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED802606A33A;
	Tue,  8 Dec 2026 20:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED802606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=QebVSlDv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796762114;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Y5TenGKCnTw9m/5iZ8mQQYSZlsFyapjKir/rkcQAOCI=;
	b=QebVSlDvKigMSLg7YzqjHFh9xMBr+v2u3F3g7sJ8qu+OQvrUYQeuukLijmCcbEE5AqqK7i
	MPaRvBTKPcftm/UknKMsxiUdACQYUrmAS4TCVgMAnuiRqd0UYUW+o+dVMfqpfpr6Vfk/8l
	1xgGw3xy2IfHQZmwRHFPBa8rvy6WqYM=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id f13ab8d3 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 20:35:14 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 08 Dec 2026 21:35:07 +0100
Subject: [PATCH v2 03/11] m68k: mcf54415: add defines for DMA global pool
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
Message-Id: <20261208-wip-ks-stmark2-dma-fix-v2-3-0256b3500e53@kernel-space.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@kernel-space.org>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev
X-Mailer: b4 0.15.2

Add ACR4 register configuration to enable a non cacheable area in SDRAM,
to enable DMA global pool on that area.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 arch/m68k/include/asm/m54xxacr.h | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/arch/m68k/include/asm/m54xxacr.h b/arch/m68k/include/asm/m54xxacr.h
index 466df7b03c6b..e5e6981d9e2b 100644
--- a/arch/m68k/include/asm/m54xxacr.h
+++ b/arch/m68k/include/asm/m54xxacr.h
@@ -90,6 +90,13 @@
 #define CACHE_INIT (CACR_DCINVA+CACR_BCINVA+CACR_ICINVA)
 
 #if defined(CONFIG_MMU)
+
+#if defined(CONFIG_CACHE_COPYBACK)
+#define ACR_CACHE_MODE	ACR_CM_CP
+#else
+#define ACR_CACHE_MODE	ACR_CM_WT
+#endif
+
 /*
  *	If running with the MMU enabled then we need to map the internal
  *	register region as non-cacheable. And then we map all our RAM as
@@ -97,13 +104,19 @@
  */
 #define ACR0_MODE	(ACR_BA(IOMEMBASE)+ACR_ADMSK(IOMEMSIZE)+ \
 			 ACR_ENABLE+ACR_SUPER+ACR_CM_OFF_PRE+ACR_SP)
-#if defined(CONFIG_CACHE_COPYBACK)
-#define ACR1_MODE	(ACR_BA(CONFIG_RAMBASE)+ACR_ADMSK(CONFIG_RAMSIZE)+ \
-			 ACR_ENABLE+ACR_SUPER+ACR_SP+ACR_CM_CP)
+#if defined(CONFIG_DMA_GLOBAL_POOL)
+#define RAM_CACHEABLE	(CONFIG_RAMSIZE-CONFIG_DMA_GLOBAL_POOL_SIZE)
+#define ACR1_MODE	(ACR_BA(CONFIG_RAMBASE+RAM_CACHEABLE)+ \
+			 ACR_ADMSK(CONFIG_DMA_GLOBAL_POOL_SIZE)+ \
+			 ACR_ENABLE+ACR_SUPER+ACR_CM_OFF_PRE+ACR_SP)
+			/* ACR4 (lower priority): full RAM cacheable */
+#define ACR4_MODE	(ACR_BA(CONFIG_RAMBASE)+ACR_ADMSK(CONFIG_RAMSIZE)+ \
+			 ACR_ENABLE+ACR_SUPER+ACR_SP+ACR_CACHE_MODE)
 #else
 #define ACR1_MODE	(ACR_BA(CONFIG_RAMBASE)+ACR_ADMSK(CONFIG_RAMSIZE)+ \
-			 ACR_ENABLE+ACR_SUPER+ACR_SP+ACR_CM_WT)
+			 ACR_ENABLE+ACR_SUPER+ACR_SP+ACR_CACHE_MODE)
 #endif
+
 #define ACR2_MODE	0
 #define ACR3_MODE	(ACR_BA(CONFIG_RAMBASE)+ACR_ADMSK(CONFIG_RAMSIZE)+ \
 			 ACR_ENABLE+ACR_SUPER+ACR_SP)

-- 
2.56.1

