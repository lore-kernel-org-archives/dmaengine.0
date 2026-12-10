Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885851;
	b=IOXaXOCC8nsKC/8upfXrI8JzsWcavxNVVHBNKXfHHL/qvX+nIvlzZtg1Y3f2MwXUZiB7
	 Ka30PnrsUn2qXxN4+6tEQrHng2XI9ZB7jjhJkTYJC1i7We5prBA9d0MyhU/+sy193GLA6
	 iExrbW+Z+A6wkGIVVDhu8H3r9o94Dl6n+ZurpCMJKekWvFfv+/B/DschCPoZX+lEBGgn7
	 kbJMWqrXjBjx4V/BZPvKRdfXWD7FULoVrNL2I7o/F5EnP+olJ1u6VP8v8hFkEHRMRVBy7
	 mBwibpeLhPLdsQAqr3pJnssbd/pPR7kWpq+m9fyVLjaewtuqZu+/vhIzbtDb98ieU+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z4FJPnI3JseXnnd70ElJ9kRm07HKfwLi3MgQZm3h1g8=;
	b=axL+ICID+vEMU7SxoAh6dfy5hnJBKtLehA+Rh3/Ehy0lP1KSSWn+Z5wVU4XwdnCdlW4y
	 D0B5WtUPOLPbctUZhclRFs02BDrlj32Mtg/M+bdNk9XvIcc3DLuhIQDf5V3oy7BIJ+RWE
	 m0A2UwI1sGfw/Gedw6WeuAH6pDqVwQtXiI/LbbdLu56wth2pcK+CxfaBfdN0ZREef5af6
	 7m6T7F01XlMYLDQ2jzd34JxlKQ76otrGw69jEWH0074d9pNYsLrqmd+3o+9H3GP3RnnXJ
	 tWmLuL09v9t3aP/P23CGD4Mwl1I4yiFojG7Ed5Mke8XGk3+M2LFEMJ6mIWDp4zJ8Cbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6aQhRW3;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5AA606A325
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 06:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F5AA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6aQhRW3
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so975773a91.0
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 22:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796885851; x=1797490651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z4FJPnI3JseXnnd70ElJ9kRm07HKfwLi3MgQZm3h1g8=;
        b=X6aQhRW3dd45gOvzM+CnAbJ3VB1uX7IFZyIVIhy3VTc9LyX8Z7RgJAICc771ibCye+
         +uzN0CnEGL/OtZR2Noi8gx4dJLujNfzr+WyIjAvEFatHS12jsN4oiv4pHI2qRfX3MdvX
         Mix3kBdQQDylDCOtqoeg2sX/rTGlbIHLhr+dSpcR6/3NoxFhe/lY0zvp6+e0JYS3+Ope
         wEePQbXVp7EO4V3owwo2QVso28bUdW4RQ7RfxLl2/zaA1maZ1KvmJcjYx81Po6/K+qY6
         MvD2U9q3gs0QNkoBMFr+kMYLm6icZcj374a3trJaPEpYV3JaE8/WMxge4MVyZoBbi5+a
         FZtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885851; x=1797490651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z4FJPnI3JseXnnd70ElJ9kRm07HKfwLi3MgQZm3h1g8=;
        b=R5R/zf/tg7ZlWVhx+FZ5czZ7MnUfhCbCKDhU20Cw1epTc+TBP8imTwo9HVPwIIIU0/
         kxTM69C/ESmm7AgxBnV+SDSq9EU4QnyEEEm4ee95c44vFejr7aqj2oqy8PIed3D2qd0D
         qKJ/0uA7lcwL9BELj/BoXwfH5l4Wm8x6kIH0wWuDrNq+O1ZBor5rj/kWJZIjo0lrJsNc
         peKbwhsL6oQbej2NYBz45+hzIC3B0mjNHUXpiB5TnGxLJqENvqnhHGnxBDLJzTBL196a
         m0NcLCR9ZIPbVTwz1CO5vCUmeAPkE9D2e9n6K41VQ6HRN2KLNzAuiVVQ+xe8oNnOQCJJ
         fSrA==
X-Forwarded-Encrypted: i=1; AL+hErFae9cwZz0obQBa1Q0e5KrkshT0BMEH76lhwsONP+VJM7m2xc+4kSoE7om3vEhAyrlVinQ5DSlD1Jo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFc3UNpr25OZIreAuBxRwjYexLyJf6myNyoDBx51vx/W4jy4TU4
	eBbeAjlRTJqpNsloeco0vMWeTsUBAhWeNNp7CNfOMXbX8FSz2CPGrjdv
X-Gm-Gg: AZFdTZe77EaEJ7poPXjR1qV5+qZtXafJ3MKxTUHC2NYFfuhI7vHuz2WU4BeqSz4AccZ
	Ly9j6LsYTBz/ozbkfbcgmxZC9F7+re9NNWbGAb2dT8In+0K9HOucEYwyTLtiGn19gnXgY+5bllk
	0ZEMy1svivpI3IhEdaHEzLT/rSC7I6IOLNdZFXYXVEept75YDEg0t+/JNLQCsBRF/7NL0sFyqQg
	KQswzFSwaXyfXK7Mgdl85lUYN2IvlrkOtzamte5NgGHPBU+bqjlR8LrqoyO9jk8e2ZIyONaEsXc
	Az6bI9rORIxhmS+DNTbk7ePrsc7hMR838ioNaIs8JB1YT0BDenHd/5OleFo0gklEYXbcE4b98vp
	/p+GH9qvqj/ckoCvK2+7lMpxIzGaS8N1TtH2hVUJnw84Z+JuOAWu9ecD+leW1GXeGb3htER+6tE
	4lU69SiOMpFcA2R4/swtby6wexmejuaRQtfHENSoJrGKYBLlIZIVzHnw+QBArSIbO9EgI3pQT8n
	5lPyGeJnSrsaFyZ8jkATATDqTSHcDLhdrLxyo53znlq5T57NrRyF/T0Zyb7aIMC2V3Q9yqodf9/
	gntwmvPpm6rsVRgrjrfW5BD59I0lGu+bmS3XU0rkwwQEi3ufgwS/IrrdbPlFexTJQw5yBbC04ua
	HyYEW
X-Received: by 2002:a17:90b:4f:b0:3b4:e19:e127 with SMTP id 98e67ed59e1d1-3b86f508961mr6129448a91.63.1796885850797;
        Wed, 09 Dec 2026 22:57:30 -0800 (PST)
Received: from drobotics-thinkpad-t14p-gen-1.. ([183.243.208.134])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89fa419dasm1136213a91.1.2026.12.09.22.57.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:57:30 -0800 (PST)
From: Baineng Shou <shoubaineng@gmail.com>
To: vkoul@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: Eugeniy.Paltsev@synopsys.com,
	Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baineng Shou <shoubaineng@gmail.com>
Subject: [PATCH v4 2/2] dmaengine: dw-axi-dmac: configure memcpy outstanding requests
Date: Thu, 10 Dec 2026 14:55:13 +0800
Message-Id: <20261210065513.429109-3-shoubaineng@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210065513.429109-1-shoubaineng@gmail.com>
References: <20261210065513.429109-1-shoubaineng@gmail.com>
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

Add AXI_DMA_FLAG_HAS_OSR_LMT for the snps,axi-dma-2.03a compatible and,
when set, raise the memory-to-memory outstanding request limit from the
reset default of one to eight - the measured optimum on the X5 DSP DMA.
Older compatibles keep the reset value.

X5 DSP DMA (405 MHz, 128-bit), 4,096,000-byte copies on channel 1:
  outstanding=1: 1175.693 MB/s
  outstanding=8: 2960.436 MB/s (+151.8%)

Signed-off-by: Baineng Shou <shoubaineng@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 13 +++++++++++++
 drivers/dma/dw-axi-dmac/dw-axi-dmac.h          |  8 ++++++++
 2 files changed, 21 insertions(+)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 940b196b69d1..37e574cb2cd3 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -52,6 +52,7 @@
 #define AXI_DMA_FLAG_HAS_RESETS		BIT(1)
 #define AXI_DMA_FLAG_USE_CFG2		BIT(2)
 #define AXI_DMA_FLAG_ARG0_AS_CHAN	BIT(3)
+#define AXI_DMA_FLAG_HAS_OSR_LMT	BIT(4)
 
 static inline void
 axi_dma_iowrite32(struct axi_dma_chip *chip, u32 reg, u32 val)
@@ -122,6 +123,12 @@ static inline void axi_chan_config_write(struct axi_dma_chan *chan,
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
@@ -1518,6 +1525,9 @@ static int dw_probe(struct platform_device *pdev)
 
 	chip->dw->hdata->use_cfg2 = !!(flags & AXI_DMA_FLAG_USE_CFG2);
 
+	if (flags & AXI_DMA_FLAG_HAS_OSR_LMT)
+		chip->dw->hdata->axi_rw_osr_lmt = DW_AXI_DMAC_MEMCPY_OSR;
+
 	chip->clks[0].id = "core-clk";
 	chip->clks[1].id = "cfgr-clk";
 	ret = devm_clk_bulk_get(chip->dev, ARRAY_SIZE(chip->clks), chip->clks);
@@ -1670,6 +1680,9 @@ static const struct dev_pm_ops dw_axi_dma_pm_ops = {
 static const struct of_device_id dw_dma_of_id_table[] = {
 	{
 		.compatible = "snps,axi-dma-1.01a"
+	}, {
+		.compatible = "snps,axi-dma-2.03a",
+		.data = (void *)AXI_DMA_FLAG_HAS_OSR_LMT,
 	}, {
 		.compatible = "intel,kmb-axi-dma",
 		.data = (void *)AXI_DMA_FLAG_HAS_APB_REGS,
diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
index d8dd07efe60f..f23561b99af6 100644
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
@@ -287,6 +289,12 @@ enum {
 	DWAXIDMAC_HS_SEL_SW
 };
 
+/* CH_CFG SRC/DST_OSR_LMT fields: outstanding requests = field value + 1 */
+#define CH_CFG_H_SRC_OSR_LMT		GENMASK(26, 23)
+#define CH_CFG_H_DST_OSR_LMT		GENMASK(30, 27)
+/* Memcpy outstanding requests, encoded as count minus one */
+#define DW_AXI_DMAC_MEMCPY_OSR		7
+
 #define CH_CFG_H_TT_FC			GENMASK(2, 0)
 enum {
 	DWAXIDMAC_TT_FC_MEM_TO_MEM_DMAC	= 0,
-- 
2.34.1

