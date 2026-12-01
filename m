Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164829;
	b=X5iMv+t0UlqwumROfbd2qBD7MMIrDIDs/wMXvOu1NiofgbMPylnyxxSHt/QtSFPxEXQz
	 0HksOMx9qfLy38owwCRcYYaZb10uyjrKGbT+3PXGJOsejEOIR+S40Db2uxzZEQPsm1rLX
	 yV0WF1fUH9HYdydUnpsyM91BpdA8M8MdWOMhRsYdzuBdXbAbDkE3hwe6kdhwY2Mjaps6A
	 v9idEXLcUxQ8YrsVa+60VJJ9BLhtiL9GGPX1kcTCnhOgR6mxKAct57b56sN2mR9OsaBtP
	 e/TjnnTcR/+ApVxKsLCCDjp2C/xu+M5KGCYC8fyZUZ//vnvGazOdJABP/pdfHwnj5Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164829;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=O5A3a2VWkduyaoXh+D/Y+TXaAZt8jkZyfNxftSER7xQ=;
	b=vnzldRV184oK9gDgv3eXcYUxIZFIGrrl/6at6RAlFJEjidj9J+yzu7beu7KfYTvr4mp0
	 0HiXdthAL1+AfbQQadJNe9ja2Gw8ZNvLCmEavhotp9rjHOGHb5lDdcHHCwHBE50r7JcXN
	 EyTpHq4bTDGTxYtbaaclS0z4IVpTxiPoxVnhKvvf5CO9fnzKPX++QAK6m1WEO3yF2XbWx
	 f/TX7jyfTNde6VGAVYwTo6jMt3npJAY0gel02iGxPudGSX7RClSAAKoWatpqjuP5vdKck
	 +ld/+Rvi7Xa26wH/ekKswWuY5bIJfmtWUjfQf3t0aYVWEgnHE/XWEaMsZ5LBOxkecsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=b54sHV2W;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D820D606A687;
	Tue,  1 Dec 2026 22:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D820D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=b54sHV2W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796164817;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=O5A3a2VWkduyaoXh+D/Y+TXaAZt8jkZyfNxftSER7xQ=;
	b=b54sHV2WwRgBbSDe7XCU1KfysoL4aIgj2iimXKrkjD+sj0UkgkeEGyQMSJ9HSV2x5alTQF
	0WUstRzaAqn85ym7SH9kZNuakWkOINioASH0XaaJWBZuiBxAZajnEC0Vvdd8cU5tNyC9C+
	VPdGu3DKEJfVNgVUtHT3EsHpKc5XVfA=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 28949482 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 22:40:17 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 01 Dec 2026 23:40:16 +0100
Subject: [PATCH 05/10] m68K: mcf54415: rename mcf edma clock name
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
Message-Id: <20261201-wip-ks-stmark2-dma-fix-v1-5-99748ff19937@kernel-space.org>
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

Rename edma clock name to be consistent with other clock names.

This fix is done together with re-aligning clok<->device name that
follows in the next patch.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 arch/m68k/coldfire/m5441x.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/m68k/coldfire/m5441x.c b/arch/m68k/coldfire/m5441x.c
index 214c634cf057..1d4296cbb162 100644
--- a/arch/m68k/coldfire/m5441x.c
+++ b/arch/m68k/coldfire/m5441x.c
@@ -25,7 +25,7 @@ DEFINE_CLK(0, "flexcan.0", 8, MCF_CLK);
 DEFINE_CLK(0, "flexcan.1", 9, MCF_CLK);
 DEFINE_CLK(0, "imx1-i2c.1", 14, MCF_CLK);
 DEFINE_CLK(0, "mcfdspi.1", 15, MCF_CLK);
-DEFINE_CLK(0, "edma", 17, MCF_CLK);
+DEFINE_CLK(0, "mcfedma.0", 17, MCF_CLK);
 DEFINE_CLK(0, "intc.0", 18, MCF_CLK);
 DEFINE_CLK(0, "intc.1", 19, MCF_CLK);
 DEFINE_CLK(0, "intc.2", 20, MCF_CLK);
@@ -88,7 +88,7 @@ static struct clk_lookup m5411x_clk_lookup[] = {
 	CLKDEV_INIT("mcfcan.1", NULL, &__clk_0_9),
 	CLKDEV_INIT("imx1-i2c.1", NULL, &__clk_0_14),
 	CLKDEV_INIT("mcfdspi.1", NULL, &__clk_0_15),
-	CLKDEV_INIT("edma", NULL, &__clk_0_17),
+	CLKDEV_INIT("mcfedma.0", NULL, &__clk_0_17),
 	CLKDEV_INIT("intc.0", NULL, &__clk_0_18),
 	CLKDEV_INIT("intc.1", NULL, &__clk_0_19),
 	CLKDEV_INIT("intc.2", NULL, &__clk_0_20),

-- 
2.56.1

