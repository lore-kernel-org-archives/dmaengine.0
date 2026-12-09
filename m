Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784357;
	b=G7fq8+200bMh3pl5zjyehtWLWcWYzR5JXvU80ZvpYNJiMxdcnyweZUtZllI83A+hAi0I
	 h7Z7YpNku7mWDwjL7a4D9u2jQGF1gNTi8W2V/HLHnsXMWmyBaFeDZ2M6STk2rD56ec3hp
	 OxtPfUE2neyoySgX2ljLN655LmrWtcqeoCjHuspi++JNl9pTx64DMNUqEOrgdf4nIOGQ2
	 9uJ4w4LfL9sYcE424Egzg2+BeiqcGMVMDOkxSq+nRRmLeEn5gZDefJT0ZLt0GhKCKHOT2
	 76mU8ontbb73+qb0XURr0W9D7R2euj7D3T+QeIKBQ9f/NlqejuJIXVzMtYx7mLJykJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OOq9JB+w+5WRzqB0eAK5CMkmPNKRaFIa9AR8m+38UVU=;
	b=DQamMpWq3q0RJX+4zE/UARKOXEIMmcNj4qpelfS3ir5pma9taYoOmhPJIPg9CACOpdEH
	 s2kdCAsL0tILKjq501DwEhPKooABzuw/USkEydHSWVgL10AUiZb2mRFOIrSknGFV6OAfc
	 Mq80kTVRrKh3WePafeGmC8uopLqlb01SeottTgEB64D4m5FB6GWCH5xyC1u5HHRC3Uz3G
	 mSVE19vexcQEXRwhmGRkCPD3+U2MFjVy5rhh9mnUs9XlRohz0tgMJLjj8zIE/HDFCeb8u
	 q/W1BWfNgV0eZ49bs52gdEJ7+SiaqHW/TI0zf9a7P5InI05k9N8Tq2KwsIu4ftmBVjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BqQqpu47;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC7E606A32D
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 02:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEC7E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BqQqpu47
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0414c1062so3163885ad.2
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 18:45:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796784356; x=1797389156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOq9JB+w+5WRzqB0eAK5CMkmPNKRaFIa9AR8m+38UVU=;
        b=BqQqpu47yamljwSD7GWEu5WUwMASY6nl3wlPbOKAC8JP7W89bejjUfPU6YTDVe1Bhx
         +WCdwMagf7EYLNemgrz37aFf+nqvgHpo4pg/+9YHITy+Rd1RYp2iw0jCg6UYrRNQ2anx
         7aVfrUe32czJZZSkMhSCzRobeOyBgJmq7zzr91eRgoRYgWgponFI9cKLwYhi+34KNz7F
         38VnpRdGtjj3jqbb12M3ooSBLlynTdFFrd5DxkCyHDd8Wp425mAJQhachJ897keVqVln
         tGJLogeZDf6la/ndeMkwAEiaFxk4epppG4uGw3UD5WwSSyw+/aresSAh91VMzx3A+LjJ
         d/UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796784356; x=1797389156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OOq9JB+w+5WRzqB0eAK5CMkmPNKRaFIa9AR8m+38UVU=;
        b=y2mdvTrvcqxbE1PGnvTUJIQcjwjGTg6cTTXrRjo+ZrdaAhTBubQ7XOocQqgOeNEG9v
         BIM/x9XKfrot2y4A302le18a+WkPxWMX95I6SlYtyxXk0xx09BzDD9mrobN52GuVVivO
         YwqFB7K3AcfXagko2d00e0ZMuy1gwkxq3Ns7c3Rn0c61WN7VleMjhksNj8wkzj5/9xBZ
         BE8hGoozzRyUdvNDbMetMJ7L1jmK/K+7bBkVetrRgdwD6ZYtwZ7nMGUdrJANS8S4ZbtF
         tCHH2vuxK2QfxkUS3o3OwDD0eXksm+VPc/6KE674ar+h2AEVKg0m8x9UouhfrxGZqMKi
         WXhA==
X-Forwarded-Encrypted: i=1; AL+hErGidy1LnAHaZzys2n7dZk0yf3gdUPqN3QJQF1fOtnDlKrXyubUk6zX2SV62eTWVIjZ0OUVH/if8UKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGv6LMx1QURxNEqFNokukR6ilD7mNqluMlCUfN1J5NTf9+N4gHh
	BQKTbcJ1yfTaRdy97R7JIg6JDM+WlFCLgwvHnziiNno9f9Bpvv1E68UG
X-Gm-Gg: AZFdTZdZfO0sz+Otit2YQksbhfnTSq3zd+vfQFSkuqzqf8bJVeZHmi4cDkPH3/syRTH
	3/bWDf7v79+nEnjEPhaedPFOkQF5QUj/6sOZlzsJ8Qp9RKeysAZ+j2cTSJd9jifLhYTDYkGuRrJ
	8E8ackbRbECjK59ROrDzxEKT67oy+/lHIs8gU02BlHHp2wuKVhfWewwyVHkhCWNvwTeBG3QAgmz
	6xlsswvM6Afb4Dvp5V1wOhgDKShn0w5BDjVOTGU1ZZkGye48ZPWgQWglpfniXvpLRBFM3M8K65v
	aqZvdd0ThrNVCzk/IakzlYNoLQmU+WD25z5aMX+3LhB2mAnj0nXB4uGidXKTVeIhsAG3S4yeLeh
	YbjMDfANfk/m9lgppCXbxWqMDiIHNgt1oRu2rqggnve/gbtx9jDaSzjMdP5amgr1vDFWzYiywDI
	xpbZ066MpjS5Ga758jpIaox9xM1gfH3Tpz4OVppZhqa0Ufe309wAMa5cFNdkLqgEmLhSMNAUGnS
	8AV58S1T2R7aPRqtxWzICtbclTSvWIz61K8CLVSDD4Ti+Mis0DfMO2lQhbTy22TL5PLgzDIN1NF
	3qrzjOl5LUt4sIY+W8V+IBYuGmNWzA49jDclXW4QWqIsXpGHGnMrV4GRy9E=
X-Received: by 2002:a17:903:324d:b0:2e8:3d48:4d80 with SMTP id d9443c01a7336-2f42c436158mr12878105ad.45.1796784356056;
        Tue, 08 Dec 2026 18:45:56 -0800 (PST)
Received: from drobotics-thinkpad-t14p-gen-1.. ([183.243.208.134])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5c64sm5508345ad.29.2026.12.08.18.45.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:45:55 -0800 (PST)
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
Subject: [PATCH v2 2/2] dmaengine: dw-axi-dmac: configure memcpy outstanding requests via DT
Date: Wed,  9 Dec 2026 10:45:35 +0800
Message-Id: <20261209024535.1817372-3-shoubaineng@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209024535.1817372-1-shoubaineng@gmail.com>
References: <20261209024535.1817372-1-shoubaineng@gmail.com>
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

Read the snps,axi-max-outstanding-requests property and program the
CHx_CFG SRC/DST_OSR_LMT fields for memory-to-memory transfers.
Peripheral transfers keep the reset limit of one.

X5 DSP DMA (405 MHz, 128-bit), 4,096,000-byte copies on channel 1:
  outstanding=1: 1175.693 MB/s
  outstanding=8: 2960.436 MB/s (+151.8%)

Signed-off-by: Baineng Shou <shoubaineng@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 16 ++++++++++++++++
 drivers/dma/dw-axi-dmac/dw-axi-dmac.h          |  5 +++++
 2 files changed, 21 insertions(+)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 940b196b69d1..04d50ebf2203 100644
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
@@ -1446,6 +1452,16 @@ static int parse_device_properties(struct axi_dma_chip *chip)
 		chip->dw->hdata->axi_rw_burst_len = tmp;
 	}
 
+	if (device_property_present(dev, "snps,axi-max-outstanding-requests")) {
+		ret = device_property_read_u32(dev, "snps,axi-max-outstanding-requests", &tmp);
+		if (ret)
+			return ret;
+		if (!tmp || tmp > FIELD_MAX(CH_CFG_H_SRC_OSR_LMT) + 1)
+			return -EINVAL;
+
+		chip->dw->hdata->axi_rw_osr_lmt = tmp - 1;
+	}
+
 	return 0;
 }
 
diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
index d8dd07efe60f..518016f96e86 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
@@ -30,6 +30,8 @@ struct dw_axi_dma_hcfg {
 	u32	priority[DMAC_MAX_CHANNELS];
 	/* maximum supported axi burst length */
 	u32	axi_rw_burst_len;
+	/* Memcpy outstanding request limit, encoded as count minus one. */
+	u32	axi_rw_osr_lmt;
 	/* Register map for DMAX_NUM_CHANNELS <= 8 */
 	bool	reg_map_8_channels;
 	bool	restrict_axi_burst_len;
@@ -287,6 +289,9 @@ enum {
 	DWAXIDMAC_HS_SEL_SW
 };
 
+/* Outstanding limit fields are shared by CH_CFG and CH_CFG2. */
+#define CH_CFG_H_SRC_OSR_LMT		GENMASK(26, 23)
+#define CH_CFG_H_DST_OSR_LMT		GENMASK(30, 27)
 #define CH_CFG_H_TT_FC			GENMASK(2, 0)
 enum {
 	DWAXIDMAC_TT_FC_MEM_TO_MEM_DMAC	= 0,
-- 
2.34.1

