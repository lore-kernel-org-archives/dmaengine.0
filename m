Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730027;
	b=LLNcQNS4AbbYNnYRLVB8tR3t8/x3CygLob5vm3HrtiMaDwY+/PmLKzsEJZBVl8b4xmA9
	 4rw+9xKSgp3kUeft8Frh98aGTEIojiTzj+8UJ1O+f6rWOJzCBevoeW96XViBH/sBAp8+M
	 /i4kSrurprmHPQWaceXF+LyOdzkjrucfVkSloVYA2JQvAx9j3IS+KKMVmstZFfAG/pu5i
	 uafcPSvmAqqHhEKiUSHc5ofibvyRXPqnPKzeYigUGgjGg4NY8j3ydzfquCoOkAIajEUEo
	 XarGO9KZhiRTL2nJ4vyXWo09Qhs6Ct2fXFf5ylBCkR6tgilVd27pj5nvnhaztOoaPRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=QanKagcJaAIRnORo85Yy97ShR3RUBGv1mteZ4gsHqes=;
	b=Yu49PtV7TZ0Xpx+/ApzAF4lgDMEed7JXQVUdTzj4lh4F25F3J8WbdFGDKcRngV92dJSg
	 ZGKk1QqTuRFbndVTOMnzlPZ8Aa2BXu89fyF9YDhaSi2Bf0AQLGTKeMKHGVsR7hHiZQF/V
	 1fBzCQISM6vIHaOjidb0MrTeYDwa8cxHPhH3uEzk79F2pKixDPPXEIQ3W01zxXoXjqWok
	 3SqfKVfxEB9zpCMwyoMdn+POhfbykJWgrUNUGOhMVRgnaJK40oHTiHdvhSCDlZP41tRjj
	 H6B2NhCDEVgQu82ozlnESSMwG0JjxEOs6QbI1V4ckjt867JmJVlaSFwBRPiLCi0EW5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9zs1AN0;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA985606A6A1
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 01:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA985606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9zs1AN0
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-48e9476e26aso1294244fac.3
        for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 17:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730026; x=1798334826; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QanKagcJaAIRnORo85Yy97ShR3RUBGv1mteZ4gsHqes=;
        b=O9zs1AN0w9VA/wJl9X70CyWgWlEK0I8pQLr9FqmPbq5knAiSXpV70BvcrGZMVRa6qV
         arR46U0orqAR+hziFFWjKc0dT0vlocLhB8CfGIMg28kS6oUZc9gr1z1hAGyoOIqOZEcZ
         JqQ6VJl9lWcZ7XmIrQYeXsXUpehmC+nufj1ZmsdM78u1r4DR8pPqHUAyRs+yjSM8uHRF
         hILFx9Mlea/6gVbxuQpLBc+h9GDxgBD5IzXkPN8VeVDtqEgC1SNlGoEw2mWjLvVmZ7IY
         2ezewTKwSgCmPiG9Gm3zVxmXPGLOPVxqx2hbcxQ28mYy8EBTtzw/ZI4KnJgCK8DmOqVZ
         grvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730026; x=1798334826;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QanKagcJaAIRnORo85Yy97ShR3RUBGv1mteZ4gsHqes=;
        b=zK/24YY2Egm764PEtgBtQy6MRW5xw8CfAq1XPIyCIFS8aP4Fl9hNgCbQL97894AXFm
         BxOGEczt1JOhppgTIq0LalzIREkK/xK8lcvM6iozf0D7zVweKMMxnF6n/a1T3PLyGR41
         HNSNVO1jXGtb2XA2jX0ZbukXpeo+F5cRPeopzWFLeuL2ekXzdl4ufrWlyx/9nKZAlJtC
         b+F3pHM82z5bQM3g6PXNYoQMMpa/dQEtb1FuioONtRfS+/BIiBMWpHI0U9Seob0BiH+1
         dfAhYm9d3lt3bikHbvpdXpLWQtgbObany7rv/Q/zNXeyB3KexxmsvKpQ90SEe4sgpT6B
         M8jw==
X-Forwarded-Encrypted: i=1; AL+hErHh0HlxOwWrg7wSRexyDzcwcURiKKszEu2PCD840Al4P0ixfUMtjfrBQcgGzlW83G+9uirJEK79i/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvtgbNi8g1BitK2RHNHp8S2DtyyZH7+Ga7EQR7p/3cORdjcM+P
	l2XvtaK99QsKohsOLS6sUaL347tVsJh1cw9A/FOvqtnbJwAqHwBRn/28
X-Gm-Gg: AZFdTZfSI/HPm/ZfMXK2S5fqhEet5LVuXD9AE7NUMZxTygMqpCTeUt8R1dURiI1+MUU
	94OWWRg4HZq72tmPl/l2ZvD6o83kRiWRfKdK1EeF1oCnlbgL6eT84U7dlaaldtvGkDdV+iGPOg2
	Nr4h9pxgNZmPQVqu7AtX0Rc7lpZEIH/qXgDgWrWsikkUscYo9AGp3xW43PD/RT3P3yng2EO0I3P
	/+IPeP6ZLgXyr7Nj3kkHYiyaZnIpcAGTjgGlp8Tr+MQaW7JouaVb33mKGZ2JcoYHGQWDSyvXBWK
	hk/zXTCUf66oeZI6YRiLmiqWNPrAgzIFzLYsa+QWk0L5dnZEtSeD8S4k1uwfmWYuv6++hTn2Fx6
	5bz+Z7XZ9AFqGD1tE5kVkgQ4/T3UwttrpokiDE/AYSBO+aMC2sSJtJqfJMsCr7QiAF7m7Nl23dD
	IV7KPJTXOFNbfgCWGf56x6qEO6l6Hi287EUqZUZeT/KDjYuN7AIiYbnzskH3Mg0XS/ahs80QC0P
	MW+WvcXDao7P0ZOskudq/9fVkAaQZDutL6QI4qftHWDmVaapAFCALf8XiL8h6KjJPDs8DKKBOrI
	V37JMuyktJt0vEuf89+f47DOsSmA6OLeJbOUKEZDAgyf+jlJMOVQ1Vutu0ox2Th3Go8Sx72fc0b
	Fjq/v+o5Zxf5IvNEX18r8tZllYRZ7WduA1lTclcEyZbZRnAutfGMC7FKaA7Neoor/ogvi1K247T
	2aQVCWSRipCDC2alKhbvgOpja3rrsMIzOEZKwEYl08vhnpMpJdwcdnHLpwgg2OmNkmy5D+sfAhN
	a/c
X-Received: by 2002:a05:6820:1353:b0:71b:cfa4:c1c4 with SMTP id 006d021491bc7-72ee09f88famr1717651eaf.48.1797730025696;
        Sat, 19 Dec 2026 17:27:05 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:27:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:19 -0700
Subject: [PATCH v6 10/16] dmaengine: sun6i: use the channel pause enable
 bit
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
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-10-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

The channel pause register uses bit 0 to suspend DMA requests. Bit 1 is
reserved, but sun6i_dma_pause() writes only that bit and returns success.
An active peripheral transfer can therefore continue while its client
expects it to be paused, for example while the 8250 driver reads RX
residue and copies a partially filled receive buffer.

Use bit 0, as specified by the H616 DMA channel pause register.
This fixes the pause request itself; it does not add paused-state
reporting or change the handling of transactions already on the bus.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index dea496bed807..039b583c5c8e 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -71,7 +71,7 @@
 #define DMA_CHAN_ENABLE_STOP		0
 
 #define DMA_CHAN_PAUSE		0x04
-#define DMA_CHAN_PAUSE_PAUSE		BIT(1)
+#define DMA_CHAN_PAUSE_PAUSE		BIT(0)
 #define DMA_CHAN_PAUSE_RESUME		0
 
 #define DMA_CHAN_LLI_ADDR	0x08

-- 
2.53.0

