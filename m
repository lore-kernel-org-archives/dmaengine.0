Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598894;
	b=VBOD3zKJfnnza8ECBkEMbA9PTsJaByM70Ewy1pinF1GRCmXJLLEmItdp7PIJnbkuZKqr
	 Mqpy1nJDtyvK+fg32GaqeDX8lcdrc0gScPiPop046mD7wJJb2AVxY1mlAGb+wa8v9qLM7
	 57rO8GDRelcg3FbpVZd0aPGVx1xvZfEtmHX0nAiiUr65cFVPrfQxrxE0LwzWN0zpZhXna
	 zWdrgP5nWr8PN24QT2zOI9e+2lMlh2jP7lolD7DTlos9XXKuEtFk0IklXu8PU4nl57rpv
	 sgkmU/Vy6GJCwWz/6sWpG+WwDNjUF1UValig7FiIXReKYjzz1TcXSti4p/tPx/ENYdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=pWIJ8jbxUg5dP5NIv6X7iIHDdUwUVBGx1b3SLZ3bJFk=;
	b=IltVjv/KhXR1rinH0yvE7hUDQEd2AHPjBIpeUfGn0wIUdDoz/h4iFMTgsvm4a6NVDOg/
	 oPo/HjSYp68hN7asp2pZP4xebwYP1SJtUYoesuYDOAZdhLzIzkO7Ta+EMAYEyLhAt+j/q
	 wp78tinjXnpo6Wu2EBkXp85U6Y5OLozzd+cPeOub3yBfiFl+CjJWveqAvFIaEow20RWuL
	 90VxpqW/MiaJXq9OmY+ldpAUniq5h15POc/APqyjo6VLcRA82mkD2ZUtkuqjQNqwN0msK
	 vDLd0INYZXNhR7c0Rs1TpsO9oUG1DEFCCE7Pe/K/D/vXsA2O+ugydV8C0fUqLwRI98w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L15gxMnM;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB93606A6A2
	for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 13:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EB93606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L15gxMnM
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38431138772so2278103eec.1
        for <dmaengine@vger.kernel.org>; Fri, 18 Dec 2026 05:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797598891; x=1798203691; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pWIJ8jbxUg5dP5NIv6X7iIHDdUwUVBGx1b3SLZ3bJFk=;
        b=L15gxMnMDLKS0vRz4A3aOnarpHxpyf/AjOKIl6Na0FVOGcVv2Fep0iExOlRKRGhzie
         YWCY3W36OagVs2k4D6vzR640IoB852CUTdcp1htX6gY5r6dkQ54C6C3jc7IcpmYF43EJ
         mtVtmWpfyrYGXUqe2khZAGke+mQ3vS16Gjr57Mjz0hinqS7tsYSTlKRsQT867FiVnkzf
         5j4r7V8jQaTDd6u7GjylDwFyHkmmPSkgLYgsfGe4x9hbkvZTgEScJs7DinP/a/ckDmOc
         oBRTlY+QrWVMPRtl5/WRefL0NqoZzurS2BXvjv6ZdO/uPWZOMEQVVtn3SzTb5oGoeJr4
         +mdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598891; x=1798203691;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pWIJ8jbxUg5dP5NIv6X7iIHDdUwUVBGx1b3SLZ3bJFk=;
        b=bHWlQ46monbdsnTMbQDpamCQZC5lADib1Qb7oaclgAnnUNZo3MbzgQPoB9p2tg8s7y
         GRUW4zhK2WJCmB3urPC84ZYrUPK9ePObT4clABxpmOvYNxX+v/cs2kALufQSaSNcbSGf
         3ndW2jwURasooqiQRorHeMNvshjptGFf6G/pOjaTKXMs6EPGJyaOMbzAkdVb31dKT7dN
         IOGRsbnBey9SPBSL1eigDS6xbPIAUWIg/Jm73BCydoEsiOIO2K89MS5uJq0aRYD+xOGN
         Co9AEY/zVBmcj2UVa3A5hBNRr8mYpRhgWZzSE6Z9uuIYVGrgb+4ZQ8BqwcIVLjkbgHbr
         3Q+w==
X-Gm-Message-State: AB4q+uGo6MaPdsPaLsxf+ZljXqB9J41omgfg/CR/b7RHAvPRtx9m4IA4
	XArAFjfioH5B81/nKHi95E2xrSilEVfnLEJ89GMzDR1z/zuD/BmRLW/9jcugWyDUP6g=
X-Gm-Gg: AZFdTZfu0crjgBOhhm3wA6NEovr+ZSMAwgzPcctS1wpWrekaRshpH9L9GO6bda7ACVn
	+Bd2gMhWBmEDjZvikYWZgiTi12+8PUGFaomiHGDsAu+pjjlHzu5rIHpo16WS0LuPe78csVCQCCz
	KNl4BK/OZJk5hcWwvk95yErTLVTAysAZaDBcUfIlweYUe4qFL1/JZGqRjNdJlcqWhW4+Y8TVG3A
	k6XBqRuggyTuQYomFMCrT2o1+blQnWJ7XM3UvDCyUcX/4mta9sNdW9Zk0o8K5OZXXJwwQBCcUaS
	nEleA+P4L9DuEiskU+EUVLCyAqH6JdajlbehCWmY7xGk5Pu0EMJQIsFy9MGvwFk2Q01jPYIR2Ba
	10EHpjdRp8FywXyJE29/3WvEBfgbRUU1gq4tERt3WEmBGalvat5G1kUBw2xQatYis5XuGzUS6bj
	SZVbQogqQzIu80VUxqVBue0PusPRcYVa1jIbqi9jjDmKs404//U/Y2Pyy2krf8gZJ33Ue9xs0Sl
	NSIYd4QGuoP6v9SIKkXSMfzm+CDcRDcZGaNd6vwDM3+tMA6pFjgEtLjznMeVHcsGnYYHBa8RVGW
	bNWj7TgyIrn5v4H7d6rHhob9+Kf1vivS/2TTWtio57O9nJl3lf1SuKbImzb+zX2ROG0=
X-Received: by 2002:a05:7300:4307:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a84daccf7mr2312169eec.23.1797598891383;
        Fri, 18 Dec 2026 05:01:31 -0800 (PST)
Received: from guoguo-lecoo.lan ([2a09:bac5:55f4:2723::3e6:68])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f9dcesm28311151eec.12.2026.12.18.05.01.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:01:31 -0800 (PST)
From: Chuanhong Guo <gch981213@gmail.com>
Date: Fri, 18 Dec 2026 21:01:15 +0800
Subject: [PATCH v2] dmaengine: dw-axi-dmac: drop messages about missing APB
 registers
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
Message-Id: <20261218-dw-axi-dmac-apb-regs-dbg-v2-1-a1fdfacc934f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NTQqDMBBA4auEWTvFpBrUlfcoLmJmjAP1h6RYi
 3j3Uk/Q7Vt874DEUThBow6IvEmSZYZGmUyBH90cGIWgUWByY7XRFumNbhekyXl0a4+RQ0LqAxZ
 DToVjS57ukClYIw+yX/SjyxSMkl5L/FynTf/qH+imUWNd6ZzrypRVadswOXne/DJBd57nF3q6N
 DXAAAAA
X-Change-ID: 20261216-dw-axi-dmac-apb-regs-dbg-4f0d4ae6dcd3
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Sia Jee Heng <jee.heng.sia@intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: dmaengine@vger.kernel.org, Chuanhong Guo <gch981213@gmail.com>
X-Mailer: b4 0.14.3

Only platforms with AXI_DMA_FLAG_HAS_APB_REGS have APB handshake
registers. On platforms without them, such as Sophgo CV1800B and
SG2002, dw_axi_dma_set_hw_channel() logs "apb_regs not initialized"
on every peripheral DMA transfer. With debug logging enabled,
dw_axi_dma_set_byte_halfword() also prints the same message.

Return silently in both helpers. The absence of these registers is
expected, and probe already fails if the driver cannot map them on
platforms that require them.

Signed-off-by: Chuanhong Guo <gch981213@gmail.com>
---
Changes in v2:
- Drop the message entirely, including the identical debug message in
  dw_axi_dma_set_byte_halfword() (Andy Shevchenko).
- Link to v1: https://lore.kernel.org/r/20261216-dw-axi-dmac-apb-regs-dbg-v1-1-9810e9825856@gmail.com
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 940b196b69d1..02d23abd3766 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -405,10 +405,8 @@ static void dw_axi_dma_set_byte_halfword(struct axi_dma_chan *chan, bool set)
 	u32 offset = DMAC_APB_BYTE_WR_CH_EN;
 	u32 reg_width, val;
 
-	if (!chan->chip->apb_regs) {
-		dev_dbg(chan->chip->dev, "apb_regs not initialized\n");
+	if (!chan->chip->apb_regs)
 		return;
-	}
 
 	reg_width = __ffs(chan->config.dst_addr_width);
 	if (reg_width == DWAXIDMAC_TRANS_WIDTH_16)
@@ -575,10 +573,8 @@ static void dw_axi_dma_set_hw_channel(struct axi_dma_chan *chan, bool set)
 	struct axi_dma_chip *chip = chan->chip;
 	unsigned long reg_value, val;
 
-	if (!chip->apb_regs) {
-		dev_err(chip->dev, "apb_regs not initialized\n");
+	if (!chip->apb_regs)
 		return;
-	}
 
 	/*
 	 * An unused DMA channel has a default value of 0x3F.

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-dw-axi-dmac-apb-regs-dbg-4f0d4ae6dcd3

Best regards,
-- 
Chuanhong Guo <gch981213@gmail.com>

