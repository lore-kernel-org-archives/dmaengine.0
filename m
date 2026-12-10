Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869921;
	b=PI5A+r2/NkhAXgxeoiOY9sf7+vOn3mvnpkXzVUg23MFMP4TvEbjm8vyKy+OmbLH23sQi
	 vFp+tV42x2B9cKkdzM7qJ+AK7Wx7K7wzciJSBKJk3y/9que6fVeV3poxxgIut7HRN7TS5
	 zI2fW46IRlvdvR03oMsCTy6FA6yFPe66edGNfkx+z/IW7mxNtrLGXqj6TMAcWdUnoLLC1
	 wbQIfCiesKd8UozzEkpUMz1fXOzW05nwi5T/1o22qOwYe6gwuJdWFyEpvkeXEfua1JKTH
	 NcYt/4vT+A7uiSrJi1H0QNaJBKQenxEwwuCJ0l8Ml3tU3rSXyzjyLgPkYfqMosTVZPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ui9k863Z/f9+KTkNFfLUebNMyxJ9jLbI7l44zlxwOv0=;
	b=N/Cp/+/SBvsjts2S9GWUZMGvOnk6Ddf9ENv8Bi5EOrqwVlJTKlmRAOIryTz2B4xgv8fY
	 G3E8pyRZxxCRlpAcXKcrIuI9CKa4im/Ekd4AZBog2/OBgWFzFfVTq69Ah5mBdguC4q73o
	 bBP15sxRwO31CDuPDThSs649fzMyUwu2DhuJOrRVRGOAqLH0ASG3Xmwqvpg3FWGg0om1U
	 ZDYOXm8TuhgmJtCNuHHbEJz6BdwP3f+KNFBDCnkzhFJGLBR0bOoDF5IAVvNEpR9dRFKrR
	 bXNUyIPF+dz74ikBaA5ER7MIhl+RtAzr7jtYm17XQarUXAnVY0+qh1hsX0wWHCebcfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZsmjDRjK;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA930606A31A
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 02:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA930606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZsmjDRjK
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b439e37813so958776a91.3
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 18:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869920; x=1797474720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ui9k863Z/f9+KTkNFfLUebNMyxJ9jLbI7l44zlxwOv0=;
        b=ZsmjDRjKQ/MigSyAZWF6cLQra4oP+EW6H9JDW1tM1p9id/aQHEYJnNnL++KpVMt6Re
         W8bweEGit+A9H9tgLYKSSpukk8DRJtiv3FMIsu7iYEu1gmZoN8bhCoTDN5jXdLwkqfB+
         W+5VtVIAabFf2YP0B0tIzd5aOmnKFdSF67BY8+9SjsUSDe9UZkENFtDAOfVzVbgmu6oi
         JqEzLeDPz7gF1DSqLnwPSG58Ppaal2Wo511yqqxeI3FZbKOCy8so3y2Wy5HG6xaRt2Rd
         YyPWQ5aY9LqQ87KQ+70mgms55FAE+wDYZgMV5KOLj9MHKYELat1M5RfR77wh5SZYnMEA
         W7Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869920; x=1797474720;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ui9k863Z/f9+KTkNFfLUebNMyxJ9jLbI7l44zlxwOv0=;
        b=AmQQLzrNz7y/LbSzHpYtfYpLY6ttZIiuUNFNBAYeUoVT+700AzCOJLlxy5aGZwDSfE
         6ZnIomkfiWmDy2o/KlzqcObauRGgkM2LEVqnmF2H0A3jFI6nnreuVvIccL9wIAS5Qstt
         NQBr2FpBWPeRl7Z2T62k2U1rogrC0sD4gX4yyvToEvLehgPugfzOa4HjsgSFTPfmejYH
         KrEr1BfvGH1YG7Mi0IP466y+fTFhkaZss9v2tWibovQ96+N96KjJX34MVidOaKdcayaZ
         OqMtzTnZeQ/NGwEo5BTCpOsVOCn+0HIzG08gJwkMWegcOMecqUejVJFVP6iR0QMN+Hgb
         I5LQ==
X-Forwarded-Encrypted: i=1; AL+hErF9JRoOH+M0AiWj+4TwlEzk+NZzNSoNgUEBEex52qxVkDB4i91ZMy9A2NtORT2ZYB7y16XvHitowJg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHU/Ly6BQrWDAd/+w58gOciIYkG/DhOmoh8ODZnUqB5f8cFDo6t
	rhNKhcxI/wMbB+1LkYlLeIDSgBllTR2pP3gw0CKcX5NbF2HVK2hKBXdS
X-Gm-Gg: AZFdTZekRrjxkCt6+QysahXbqN8cryd7akFUIRURwlQ6CiWRmhAVURpUxKthSXhftUh
	wyODjyuBLc7CcdQ5bBupRskT3hY6oR/udbYQ9wpQrOzljvzEgGybFzyiPoT+jflT9gnoEy66Dqd
	o1qs072+pAEmcM7w5heFBETAh9SOlQUSKZFSflicA64ZiyDb4gLPwzymO3kJTLOueR0PNJaPLRW
	G+ONlA8AGz3+takye++2eoHbzeT2rOELw4shyBADgoMQhnBtXDbyrckJKtKjlf2qDJn+zTPE20w
	u8sdf6giyQTuOw+MF7d4ZnnB6ZAlT+tNJWplhYi+esQmEswjg+dDkk/QRejBAH9lL86oLoWcXPk
	8LBBvZz0T8XJ0u5YzG2d5v16F/Aa70M3cLTj828ogp7XsT574locIjRRyfDhm/uM8QKJbFZWnbV
	mvjViDq4+payWp8yprafQApyHs08qqzBtJQaFr9nuFzn7lIbSHiMYsJghp+hmIJh/GYIC+rKEy+
	q7dLZc+RQG2I2bSMLDWvVcsm0nr6BsL5Za5ZznuyKxjb6TJK959bFJGztfylEvj/DAzQcnG0z6c
	EfpbKc4+T9u6Xlljo9K8oc702H77WSKf+D+6xFxbb4e6MZSVWObGZ9/y5p4=
X-Received: by 2002:a17:90b:4c0a:b0:3ac:ffb8:1809 with SMTP id 98e67ed59e1d1-3b86f6dc5f5mr4570953a91.39.1796869920105;
        Wed, 09 Dec 2026 18:32:00 -0800 (PST)
Received: from drobotics-thinkpad-t14p-gen-1.. ([183.243.208.134])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05289f6sm993900a91.3.2026.12.09.18.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:31:59 -0800 (PST)
From: Baineng Shou <shoubaineng@gmail.com>
To: vkoul@kernel.org
Cc: Eugeniy.Paltsev@synopsys.com,
	Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baineng Shou <shoubaineng@gmail.com>
Subject: [PATCH v3] dmaengine: dw-axi-dmac: configure memcpy outstanding requests
Date: Thu, 10 Dec 2026 10:31:50 +0800
Message-Id: <20261210023150.2809716-1-shoubaineng@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Add a per-instance outstanding-request limit for memory-to-memory
transfers, programmed through the CHx_CFG SRC/DST_OSR_LMT fields
(count-1 encoding) for both read and write directions. Peripheral
transfers keep the reset limit of one.

The reset-equivalent limit of one outstanding request remains the
default for the generic SNPS platforms, with a slot for SoC teams to
raise it on their specific compatible.

X5 DSP DMA (405 MHz, 128-bit), 4,096,000-byte copies on channel 1:
  outstanding=1: 1175.693 MB/s
  outstanding=8: 2960.436 MB/s (+151.8%)

Signed-off-by: Baineng Shou <shoubaineng@gmail.com>
---
 .../dma/dw-axi-dmac/dw-axi-dmac-platform.c    |  9 +++++++
 drivers/dma/dw-axi-dmac/dw-axi-dmac.h         | 24 +++++++++++++++++++
 2 files changed, 33 insertions(+)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 940b196b69d1..5cfaf7adbf08 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -122,6 +122,12 @@ static inline void axi_chan_config_write(struct axi_dma_chan *chan,
 			 FIELD_PREP(CH_CFG2_H_HS_SEL_DST, config->hs_sel_dst) |
 			 FIELD_PREP(CH_CFG2_H_PRIORITY, config->prior);
 	}
+	if (chan->direction == DMA_MEM_TO_MEM) {
+		u32 osr = chan->chip->dw->hdata->axi_rw_osr_lmt;
+
+		cfg_hi |= FIELD_PREP(CH_CFG_H_SRC_OSR_LMT, osr) |
+			  FIELD_PREP(CH_CFG_H_DST_OSR_LMT, osr);
+	}
 	axi_chan_iowrite32(chan, CH_CFG_L, cfg_lo);
 	axi_chan_iowrite32(chan, CH_CFG_H, cfg_hi);
 }
@@ -1518,6 +1524,9 @@ static int dw_probe(struct platform_device *pdev)
 
 	chip->dw->hdata->use_cfg2 = !!(flags & AXI_DMA_FLAG_USE_CFG2);
 
+	/* memcpy outstanding request limit, encoded as count minus one */
+	chip->dw->hdata->axi_rw_osr_lmt = DWAXIDMAC_OSR_LMT_1;
+
 	chip->clks[0].id = "core-clk";
 	chip->clks[1].id = "cfgr-clk";
 	ret = devm_clk_bulk_get(chip->dev, ARRAY_SIZE(chip->clks), chip->clks);
diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
index d8dd07efe60f..3907d0f5ef80 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
@@ -30,6 +30,8 @@ struct dw_axi_dma_hcfg {
 	u32	priority[DMAC_MAX_CHANNELS];
 	/* maximum supported axi burst length */
 	u32	axi_rw_burst_len;
+	/* memcpy outstanding request limit, encoded as count minus one */
+	u32	axi_rw_osr_lmt;
 	/* Register map for DMAX_NUM_CHANNELS <= 8 */
 	bool	reg_map_8_channels;
 	bool	restrict_axi_burst_len;
@@ -287,6 +289,28 @@ enum {
 	DWAXIDMAC_HS_SEL_SW
 };
 
+/* CH_CFG SRC/DST_OSR_LMT fields: outstanding requests = field value + 1 */
+#define CH_CFG_H_SRC_OSR_LMT		GENMASK(26, 23)
+#define CH_CFG_H_DST_OSR_LMT		GENMASK(30, 27)
+enum {
+	DWAXIDMAC_OSR_LMT_1		= 0,
+	DWAXIDMAC_OSR_LMT_2,
+	DWAXIDMAC_OSR_LMT_3,
+	DWAXIDMAC_OSR_LMT_4,
+	DWAXIDMAC_OSR_LMT_5,
+	DWAXIDMAC_OSR_LMT_6,
+	DWAXIDMAC_OSR_LMT_7,
+	DWAXIDMAC_OSR_LMT_8,
+	DWAXIDMAC_OSR_LMT_9,
+	DWAXIDMAC_OSR_LMT_10,
+	DWAXIDMAC_OSR_LMT_11,
+	DWAXIDMAC_OSR_LMT_12,
+	DWAXIDMAC_OSR_LMT_13,
+	DWAXIDMAC_OSR_LMT_14,
+	DWAXIDMAC_OSR_LMT_15,
+	DWAXIDMAC_OSR_LMT_16,
+};
+
 #define CH_CFG_H_TT_FC			GENMASK(2, 0)
 enum {
 	DWAXIDMAC_TT_FC_MEM_TO_MEM_DMAC	= 0,
-- 
2.34.1

