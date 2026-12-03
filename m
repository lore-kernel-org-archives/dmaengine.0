Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319388;
	b=HICeor0D1iW2HNRzT5WfrbOD7g25Y2kixlrVCqIHrn9aMWWEAxbiGXlnYIyIHD+ZNBwZ
	 npYd0gI0RzgR5eGfcpPQAXUcj3aLlRFCaZP2ldIq8gaI+oScM7gCM9zcQ/8a+7MpiAgF0
	 YxKhiJPZKu7bUKbZCJEiRZynI46gZi8xmDlJZPmMkj7+B9B5y6iBGWy2png50Jguush8D
	 LAE962MUUlfu20UOMwozY7Lx7aBwLrRBypz6YAtWfZS2DcxIJrRqsEkFin6R5zWJz3yVb
	 YKis23Q3PxEejQsLP5jRa0Gf4t+oNzKP4OezhD6YPGrV5MArRIDFaRBGcu5lC8b/gCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tZUiVmoHdSFdLv2XjnSTrqfQXYGOLyV984B5SIguhPg=;
	b=ZKLWzHNbJ5FVatnFbk6u2OyhQXkyQDQs9WOMBxIqMG6IcXubZ6UWHjrVOg5VkJ9ak+Ev
	 Dt97pyddwBODdk5LuKKDLv2GtSLR/R/BOb4eo/kyAAUd1XYmmGMT/rCcSU4DxCqB0ohD9
	 kOuci2Hfu95tKE83Y2HrMgxcbD7NxfTWwJ2gPrL3636BdZpiWVAx09zc2I2TmLjsnrn4W
	 kB2Np6+8+02NFKKbQ0g9mdh8QA6C2ReP2xUdfAKOPdHnrxBKjNYA4c04ptb8jJXLmZZoO
	 GSMoBjMrxWxOyp1h1lsmLmyXhLJ1iUqf9/2Sl5siN9FxVyHKDw04KSLRZZ9fvMZgMCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C6rsVekL;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D54B8606A322
	for <dmaengine@vger.kernel.org>; Thu,  3 Dec 2026 17:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D54B8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C6rsVekL
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-49d05d51553so72765e9.2
        for <dmaengine@vger.kernel.org>; Thu, 03 Dec 2026 09:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319386; x=1796924186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tZUiVmoHdSFdLv2XjnSTrqfQXYGOLyV984B5SIguhPg=;
        b=C6rsVekLJblgneKuj2kfW7Lvow/ZgMAL0V1cYeFvt4/GuRhO/lnTqTKIqZ9ql9at7u
         lSrcC7czrN4PxPUikm+2WX7qah2Ie0eVYdndBLKHfmvA4jHYUkuu+Nr5pOkppNwxpOfy
         Lwi4obDhiQeP+fm+2YLmFNMXMRsJeCJnWJxitZh+ZNdRx+szR6ln5h337VfZ8wdVogp9
         yIUvG67SyBLEYxm3SmefalOk0mC/YxZhN1HPQAYcjQ+I8oQaBkm/kWNx4JFqcFSa9Ppq
         7FjPHkDQCd20J6Ofd444D4tFh2/lDKlkgrix+fdh7Nrpi5Rc/KSZGvcnR29Kiz1WK2d1
         OsLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319386; x=1796924186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZUiVmoHdSFdLv2XjnSTrqfQXYGOLyV984B5SIguhPg=;
        b=PkiEEEJpLxG0Me+hVodQIj7CS0q/nci+CcvUAA83iE+0HFH7tFuxAn0RAN9mQvKWyH
         4ci+kcY0jNdDdQJT7Mnx/+oZz+REf9IRX8BJ5LXk+P5dB3QFUHpCgHquxUjFlr0BLnu1
         7zWdbtyEC0naI85/V7mxjAWXBeL0/Ev/ikNQQPlUaFbdLPf748szRovJdhIPTzqqnp2g
         fTU9K7W4391WCeo8anHXaFHmbY9ehbaYX1Ifo1DR3H3jbJtvt9DjIYL6jFhvqEPFQCDJ
         UiBjFI37PN0UpCRybnJ9vG3sbjIdLUpUhdRXsXUDvBbVdVa1yejlj8lKbCyw/E3h+KGP
         3IkQ==
X-Forwarded-Encrypted: i=1; AL+hErFGDebn6/okgSQHkfgVjhvI6DVkp8GeuCVjkBSNAsGpIK0LLDgbfIpCzoAvw4qLl08FlnrAK7rt6D4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nR+Z4EfVHqXYHDoIfgcM/Um+0/CW8XEaOl0decaUWM7dU5IET
	9CgSZtmTP7NT2c3n2RI9DHr7j492tnpeiNWyqWghFcvvqWddnCOf7WOQ
X-Gm-Gg: AZFdTZdicKycSUElnpG9Dx4Uw6Y7P6DRDLfZMYCKESz5F5N+vUEpBryNIj0GDOYqUm7
	yOSMZQeGj4r331+qiaIWKT1HDqEyfPMH9yn7TB9GG/sdLPnzVqGZBzIroXSFz1hhEhb5u5k+/f7
	JXKD8hFRyfsz0Ed+xMkuCqSHWL8m2HIUTyT4IOquaeCbpZQfUebfU+NPxEw8ZH2KcZqFiNf0B/U
	tO6vhAM9Lc9vGXNB+bpLeNMShOc656zUZbpjK7Y8KLSgjtz7/5/Ne91baKGw+DFQRvaPg+ckqd+
	0v+2iSgdI64PJF/uH6TqS7l3iA5DWxRWWtIz6E8Gfka4I6X/7rRVm3PzCYeHjYvze1IEKnch63W
	D8V29l7uy/3vwUrjYoWMqiV1HINyTlBeQOlRGTwTLR28XBZKZQxnpopemYotcHUqfBT8P5iYEQ9
	NIAR6TQMuGwDFI6l24T9uiJP3w6/hvSenFx3SnPhoiSB2mv8UOp0D3HHprk5JUdVEaDvATgJ414
	r7eAPxc1QkylYH7+AKwYWckgbY3pReBnewotZzlHv5hJenSJUG4Vt+m3AoJ0+zJrQDoeas0ZR8O
	aglvy/8yqo3p2NCReoyJmpNh/Lpz+FU0LEggcK225u09hqDFUIu2TY9oP0ZNkjS3e+CS/zXgUxD
	RVocaYExmAXzgfty4bg==
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr948306385e9.24.1796319386175;
        Thu, 03 Dec 2026 09:36:26 -0800 (PST)
Received: from nixos-office (195-23-151-163.net.novis.pt. [195.23.151.163])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00664e8sm89940585e9.12.2026.12.03.09.36.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:36:25 -0800 (PST)
Sender: Julian Braha <julian.braha@gmail.com>
From: Julian Braha <julianbraha@gmail.com>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	dave.jiang@intel.com,
	peng.fan@nxp.com,
	rosenp@gmail.com,
	dmaengine@vger.kernel.org,
	Julian Braha <julianbraha@gmail.com>
Subject: [PATCH v4] dmaengine: ppc4xx: remove dead 440SP code
Date: Thu,  3 Dec 2026 17:36:23 +0000
Message-ID: <20261203173623.2525466-1-julianbraha@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The 440SP config option can never be enabled, making all references to it
dead code.

The only board using CONFIG_440SP was IBM LUAN, which was commented out by
commit f65573314e4e ("[POWERPC] Re-organize Kconfig code for 4xx in
arch/powerpc") then removed by commit ff5f483f3091 ("powerpc: 4xx: remove
commented out Kconfig entries").

Let's remove support for 440SP from the PPC4xx ADMA driver. Remove the
440SP cases for the RAID-6 polynomial and the DMA descriptor fields.

This dead code was found by kconfirm, a static analysis tool for Kconfig.

Signed-off-by: Julian Braha <julianbraha@gmail.com>
---
Changes since v3:
- limit changes to dmaengine-only (Vinod)

Link to v3:
https://lore.kernel.org/all/20260901152341.1219343-1-julianbraha@gmail.com/

Changes since v2:
- cleaned up preprocessor condition

Link to v2:
https://lore.kernel.org/all/20260901150645.1199097-1-julianbraha@gmail.com/

Changes since v1:
- added historic details to description 

Link to v1:
https://lore.kernel.org/all/20260816125615.985387-1-julianbraha@gmail.com/
---
 drivers/dma/Kconfig       | 2 +-
 drivers/dma/ppc4xx/adma.c | 9 ---------
 drivers/dma/ppc4xx/adma.h | 2 +-
 drivers/dma/ppc4xx/dma.h  | 9 ---------
 4 files changed, 2 insertions(+), 20 deletions(-)

diff --git a/drivers/dma/Kconfig b/drivers/dma/Kconfig
index 01f96a8257e5..01171b8106fc 100644
--- a/drivers/dma/Kconfig
+++ b/drivers/dma/Kconfig
@@ -77,7 +77,7 @@ config AMBA_PL08X
 
 config AMCC_PPC440SPE_ADMA
 	tristate "AMCC PPC440SPe ADMA support"
-	depends on 440SPe || 440SP
+	depends on 440SPe
 	select DMA_ENGINE
 	select DMA_ENGINE_RAID
 	select ARCH_HAS_ASYNC_TX_FIND_CHANNEL
diff --git a/drivers/dma/ppc4xx/adma.c b/drivers/dma/ppc4xx/adma.c
index 9e8b3e2956b4..3e43d6b0f7d1 100644
--- a/drivers/dma/ppc4xx/adma.c
+++ b/drivers/dma/ppc4xx/adma.c
@@ -4338,14 +4338,9 @@ static ssize_t poly_show(struct device_driver *dev, char *buf)
 	ssize_t size = 0;
 	u32 reg;
 
-#ifdef CONFIG_440SP
-	/* 440SP has fixed polynomial */
-	reg = 0x4d;
-#else
 	reg = dcr_read(ppc440spe_mq_dcr_host, DCRN_MQ0_CFBHL);
 	reg >>= MQ0_CFBHL_POLY;
 	reg &= 0xFF;
-#endif
 
 	size = sysfs_emit(buf, "PPC440SP(e) RAID-6 driver "
 			"uses 0x1%02x polynomial.\n", reg);
@@ -4357,10 +4352,6 @@ static ssize_t poly_store(struct device_driver *dev, const char *buf,
 {
 	unsigned long reg, val;
 	int err;
-#ifdef CONFIG_440SP
-	/* 440SP uses default 0x14D polynomial only */
-	return -EINVAL;
-#endif
 
 	if (!count || count > 6)
 		return -EINVAL;
diff --git a/drivers/dma/ppc4xx/adma.h b/drivers/dma/ppc4xx/adma.h
index f8a5d7c1fb40..0ec35382d274 100644
--- a/drivers/dma/ppc4xx/adma.h
+++ b/drivers/dma/ppc4xx/adma.h
@@ -19,7 +19,7 @@
 #define tx_to_ppc440spe_adma_slot(tx) \
 		container_of(tx, struct ppc440spe_adma_desc_slot, async_tx)
 
-/* Default polynomial (for 440SP is only available) */
+/* Default polynomial */
 #define PPC440SPE_DEFAULT_POLY	0x4d
 
 #define PPC440SPE_ADMA_ENGINES_NUM	(XOR_ENGINES_NUM + DMA_ENGINES_NUM)
diff --git a/drivers/dma/ppc4xx/dma.h b/drivers/dma/ppc4xx/dma.h
index b5725481bfa6..17cbb2d1ee1c 100644
--- a/drivers/dma/ppc4xx/dma.h
+++ b/drivers/dma/ppc4xx/dma.h
@@ -70,20 +70,11 @@
 
 #define DMA_CUED_XOR_BASE	(0x10000000)
 #define DMA_CUED_XOR_HB		(0x00000008)
-
-#ifdef CONFIG_440SP
-#define DMA_CUED_MULT1_OFF	0
-#define DMA_CUED_MULT2_OFF	8
-#define DMA_CUED_MULT3_OFF	16
-#define DMA_CUED_REGION_OFF	24
-#define DMA_CUED_XOR_WIN_MSK	(0xFC000000)
-#else
 #define DMA_CUED_MULT1_OFF	2
 #define DMA_CUED_MULT2_OFF	10
 #define DMA_CUED_MULT3_OFF	18
 #define DMA_CUED_REGION_OFF	26
 #define DMA_CUED_XOR_WIN_MSK	(0xF0000000)
-#endif
 
 #define DMA_CUED_REGION_MSK	0x3
 #define DMA_RXOR123		0x0
-- 
2.56.1

