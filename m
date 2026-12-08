Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762127;
	b=ACc4mKGRo5eENK5YEqTJ/r00QmtTgwFClRqkFCUVakc85AbkS4UOxBdjDYfESbBCnTMe
	 yviMUDnf2k1f2ZyPvalBGfeqa/aSho7Ar33H3WE6i6alJR2HW31jIc5+U2g0ELgB88J9m
	 K7wFSMq0wVRoV1KHEjPXwKLJOg+YFY0n64hcbKBj9vuW3r74FdlQKyfl/LOfXTpvb8xxH
	 BHD0ZRyUiUmBImZeuR36xBXmSE3+WltqRncgBOAE9g5SxQMH/Nugc3U1FaSJ/9XM7Berd
	 w/yc33OTM1q4AbEKWa4dKju04NFOYYNX30EevDrCDb7Hso8Z/v3MAQn+bR53eN4qlnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762127;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=8wVa+NbaABhOEQt2e8Jh63o8KRd1A0MchYdnc6v6wHo=;
	b=LiqXoMhEFyIsmoD/yVM5jLbS8gX3wX98rt4mwz28wWlyfKjhjdI3RuTJ0KZVpk/Ik+co
	 VVzsfqffEavTsb0qLCxVix1Dp4rw4L44eh3GaJusFhYh8Yf9XXx08yVg7aAepizqSmGZU
	 UXk2tf4pMo3Dhxz/qKZV+YrbrHQktSyYHqm7/6aMur27OWC5kmoXtOXQkP0qdiHH9yuAn
	 zFiU9/dcPpc9Y56x6cXT6BJufVctk8kwJl1OFqTlphddagDQReZ+njee/bThRfFo9tsoc
	 iz/rvPN2bx+Nxzoe+jZ8UBIJW09KiOTa1jitC9BfSXpF1/3cl21TBlP/crFaHjGC0Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=cSYszwpy;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F88E606A690;
	Tue,  8 Dec 2026 20:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F88E606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=cSYszwpy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796762115;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8wVa+NbaABhOEQt2e8Jh63o8KRd1A0MchYdnc6v6wHo=;
	b=cSYszwpyvVs8jexQ/ATe741sXHz5PtBISqwnxXQc+jQjaperlN4TsEhxOGZiF4lDV6jnJf
	eL2uuuzclJVfIqLR/pAxOhbpDc7FGVXV/smtfgtWxrXprbnLsIfkEr1uKSAF3nXnYBIzFK
	6im1w2pCUDoApME1wifZj+xBAv539N8=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id 6ed2970c (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 20:35:15 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 08 Dec 2026 21:35:10 +0100
Subject: [PATCH v2 06/11] m68k: mcf54415: align device name with clock name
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
Message-Id: <20261208-wip-ks-stmark2-dma-fix-v2-6-0256b3500e53@kernel-space.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@kernel-space.org>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev
X-Mailer: b4 0.15.2

Align device name with clock name.

To get the clk from the driver probe, device and clock name shall be
aligned.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 arch/m68k/coldfire/device.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/m68k/coldfire/device.c b/arch/m68k/coldfire/device.c
index f0963d53976c..80ecb5de62dd 100644
--- a/arch/m68k/coldfire/device.c
+++ b/arch/m68k/coldfire/device.c
@@ -542,7 +542,7 @@ static struct resource mcf_edma_resources[] = {
 static u64 mcf_edma_dmamask = DMA_BIT_MASK(32);
 
 static struct platform_device mcf_edma = {
-	.name			= "mcf-edma",
+	.name			= "mcfedma",
 	.id			= 0,
 	.num_resources		= ARRAY_SIZE(mcf_edma_resources),
 	.resource		= mcf_edma_resources,

-- 
2.56.1

