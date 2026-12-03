Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279297;
	b=KL3Z6diR9yFcF79GBqVQTAMg5vqN1pHjB8agSFK5Jd5TYtrpi7FLcQLEEKT3JUYE2MUJ
	 XjhmW0/ZHpvkKhSYyX5fjEsPYVrC4rR8qadBs2GaRSK+psL6R7a3Odsew8NyS8QUzU1C/
	 sJwRYwOohRt022/1i9DMDONmhd7GwSh++h2aPKasaafQ9pRkW0CArztDLzw0DB59qWPSC
	 jZLmWydljFvaB0lj4vKjBSRL/B8WUlXaMr1lN/gubXJirMaaBKKahHEfP1ya3yRTWk9ZU
	 H9i2cn0tfnbjsmHjG5PAPtykjWh9pmIgxJqCr6bUTGUYfZ9Mn6jQMmR6YkNTCnaEIMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tC/7O47YNnrsyM7mBr8cBgr7x/NXaweyaoatJcpe8KE=;
	b=Cio+TVOBfUYkmbwftPWC9wtDJJhGLI2AaRsi191SIKeJHvDSxbS4PJbhVQ3CLC7929+/
	 MJJcggKQGhHEaZ+ZzagsoMH0yEh/TdRf5pbPer1PX5m+CA3YK9ycEQ8ftWIUogU9KK5MB
	 l/1VPxzF4c6dtTokvD1DU1eCVi1c4LFShLJJpP7LV540OCfbwepgGciHldQ+ZHcZECEI2
	 yU1NK6r+1GJn+10XbSV6S1h3SDueU2yiWav4pk+ir4qR2KwRUgrFWE7RgqIN/c/+jJq80
	 pf9KTVTW7IZILwzgW1pizNdpWMxcVIPfyR+yYTXpmrYTSksHrsZSHmy5jLYuriw16KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="r4LC/tQL";
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27515606A32C
	for <dmaengine@vger.kernel.org>; Thu,  3 Dec 2026 06:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27515606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4LC/tQL
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8a07078200fso7407438b3a.2
        for <dmaengine@vger.kernel.org>; Wed, 02 Dec 2026 22:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279295; x=1796884095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tC/7O47YNnrsyM7mBr8cBgr7x/NXaweyaoatJcpe8KE=;
        b=r4LC/tQLvtO9/P6hGmUaFypsVhryk294eOVShP3GtSH1xU3vCCckdGRlvup30RUWHl
         A5loqpHHsG8KFpT5VtDZCLd7Me/ju0CKXImhnUTomYJONhwKMYRh/nHSeKdItK3Ru5GI
         nDIBZr1TeCbEiJix7G6jfsO8x+HC5T5OKMRpnVf2zdEqIfhyaOJUOo5xN4Iqg8tDAbp4
         XGANY8u5vfll4+Phj8HFd8ZqUzJk1u1QuGYzfXlEbVmK6+n0dm7kbyCXK9ZopUfBPStE
         YUiT2kTy509ok/lvk4RiyBggN5UIn6h7P28v9d0rfLlqCHDHG4aKsQ0pL88EP19LKl8r
         GqZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279295; x=1796884095;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tC/7O47YNnrsyM7mBr8cBgr7x/NXaweyaoatJcpe8KE=;
        b=FWGQtvlEuGnuIwqLTataamxfavlViV6iRzWxLAU4dV+I9Bbre5r0+KAyYihv+s605m
         V/bPvWYldFPxezC9e0lSEFlMY7WcsJ5FatV6zfm+uuXp4yhBnSd7F/R2vFlmVJcotw0d
         VJdtDIu5UuKQfyW5KNydrcL3fWSLHvGapsjQWroySeeCQ1sV6C3DFOnynSGlquav6v4E
         nsyneoNC2qiOD4sww0PZ99iGzP42WH0oohV7IFWYZZ+HI61L5KwZpg/UJYki71uTP62V
         CitqdeBHR3wqg/Vsw9C00vR0g1rmZtJY1MYcDUMBUsGTiW75jaCOe1yRtJjlLKN6dUys
         FZDQ==
X-Forwarded-Encrypted: i=1; AL+hErHK8RLV2WupTFLr9C2tNsZrR1hD3lQzxfahJeCQ1ADS53kLbyRKoRtiYI5W9595WFpOq2BDlPRjxCM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9s6eEyBZUxh4uGD1OdfURkEWwx3lT2yLbDNZwt+Euv/W3NBZRf
	Z1hotTKZbV4gOu9hvlTZ8NthQWhTEW6r86W1Db+2qjcxyH3qSkojn84=
X-Gm-Gg: AZFdTZf3LCBXlb/6oTxaIpXBiGJI7h2kCSp/BgG/s9rMwdVditmMEczGYtE7NEn3NtT
	A8mE9PiAG2R0u1HO+2zXQvhxkSCp3XngY8jzmG11lJ1Mj+9esvKotfatAcawerD/C6cfz1wPuwq
	o/Y15v/86FxsvrZpiHAdSxQ8SEHZ/couOCJ7ci4uD6UXOe/ztbQqneLjfY34+dUY42ca4MUoaSh
	6FE26ozbXmN4bdw/9WHEHXV24cDc5aWdjksyGGRw0pYDqn49Cf1jbGFVRqRzbZ6B+utcOCDrfd+
	PajSeqYZ5tEWEfnNO6urZin5i+1wIzxAp5Q6F68opvQw0UWpxBJFhe3PUJZ1heTElM/7MLzkczY
	KJmd9+nLEQbPSzQ5XlOcUa4nq58zIfCritvyf22mQ4cUaGIGK6oWa5X/C0AAPq/z26By8wLrJnP
	6MhHTH8Bk9AH3HXhqHYsGStTcUPg+NBtORAxRW7Wd87FJu2/g+aRH/8sLPcOOEwbLCWf1c09MK2
	Z1ylUsyMsV1OgQ99TBGXCr8WXSrQU1BjJvanOSgawFExVZBDr5vhZPeaFiLlmc0zJWlHO09Y8r6
	diVDQCBftN+Mgvmu847/sS5QlEq7Viwhghjd0mjqbwkzGYre6IADyWzdjfl/rY0hZZxO
X-Received: by 2002:a05:6372:a708:b0:400:9acd:e3eb with SMTP id adf61e73a8af0-4014d45ee7emr37329152637.37.1796279295160;
        Wed, 02 Dec 2026 22:28:15 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfe9bb9sm22311636a12.12.2026.12.02.22.28.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 22:28:14 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Orson Zhai <orsonzhai@gmail.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: sprd: Fix channel unregistration on remove
Date: Thu,  3 Dec 2026 14:28:09 +0800
Message-ID: <20261203032058.081e844d03ce.sprd-dma@gmail.com>
X-Mailer: git-send-email 2.50.1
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

sprd_dma_remove() deletes every channel from sdev->dma_dev.channels
before calling dma_async_device_unregister(). The latter walks that
same list to unregister the channel devices, so it finds none. The
dma<N>chan<M> devices remain registered and their chan_dev->chan
pointers are not cleared.

Devres then frees sdev, which embeds each dma_chan. Reading the
remaining channel devices' sysfs attributes can dereference freed
memory. The channel devices and their per-CPU counters also leak.

Keep the channels on the list and only kill their tasklets in remove.
The interrupt has already been freed, so it cannot schedule more
tasklets. dma_async_device_unregister() can then clear chan_dev->chan
and unregister the channel devices before sdev is freed.

Fixes: 9b3b8171f7f4 ("dmaengine: sprd: Add Spreadtrum DMA driver")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20260727210723.200551F000E9@smtp.kernel.org/
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Based on dmaengine next as merged in next-20261201.
Compile-tested on next-20261104: arm64, GCC 14.2.0, W=1,
CONFIG_SPRD_DMA=y and CONFIG_COMPILE_TEST=y.
Baseline and patched objects built without warnings.
The code changes are the same as in that build.
No hardware or runtime test was performed.

 drivers/dma/sprd-dma.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/sprd-dma.c b/drivers/dma/sprd-dma.c
index 60b3067a009945953b9f971fed34a3e2e628c250..9e485ef0b998ced3a80429ac33100b546423bd1d 100644
--- a/drivers/dma/sprd-dma.c
+++ b/drivers/dma/sprd-dma.c
@@ -1222,7 +1222,7 @@ err_register:
 static void sprd_dma_remove(struct platform_device *pdev)
 {
 	struct sprd_dma_dev *sdev = platform_get_drvdata(pdev);
-	struct sprd_dma_chn *c, *cn;
+	struct sprd_dma_chn *c;
 
 	pm_runtime_get_sync(&pdev->dev);
 
@@ -1230,11 +1230,8 @@ static void sprd_dma_remove(struct platform_device *pdev)
 	if (sdev->irq > 0)
 		devm_free_irq(&pdev->dev, sdev->irq, sdev);
 
-	list_for_each_entry_safe(c, cn, &sdev->dma_dev.channels,
-				 vc.chan.device_node) {
-		list_del(&c->vc.chan.device_node);
+	list_for_each_entry(c, &sdev->dma_dev.channels, vc.chan.device_node)
 		tasklet_kill(&c->vc.task);
-	}
 
 	of_dma_controller_free(pdev->dev.of_node);
 	dma_async_device_unregister(&sdev->dma_dev);

base-commit: 2e02fb103be058cf8b2fb24112a74a2715e090f0
