Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702070;
	b=5W0QQlr2A+S2WRVfznc8JKMcTfwFWUAC+yJkumaG4ljRg19Jfbx9ut4zs5orf1tUU+S2
	 okzoFQCAYkDtsVYZjxpOyqDfqD9xusNYPoaZObE/hPL8oLALOVtaG3rFljbre60dZNeJU
	 t0qHwvao40nzUH5X+YPU9gX0MuTgXmP/yAhoJ4YwBXbfZYHNyqcSuPONNSmQASv4Fl8DW
	 0nvds/AiKujh1+SZlXUmOJOCvLupmbP3eBIU6I7reboJLTtS3Sk/WDimQAnc5olotJ2Gh
	 QVlATVBqYqONdBLlnQ20qJo9pKwbcffokpGpxVF1AhrWKzZX/cdGBAZMiGbH3NPBIgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1IS8Ho9+gLHz5h2hn36VR9zG0atrvxhm4S366fqMTko=;
	b=xL2o3/oLbo8J6aHk05rN7edivY89uI0CeJkL7nGKTX6pm3UAmlv+Wf49RfmRKdd0bMq1
	 wPI0dNrK2u0YStDH8WTwvl4as8bJA8Q+VHgApD/gd8RtSRAXmY46C3OzDoiLvQJTz1J4/
	 gwHn/kUgrRi68ynR/thh5iKlIPDpEVftlshlF8Zv+n5zB9FuJGG2lunzggvfdlzffvJym
	 VB4R9QUCZxuE+3BoMYi52k+b5cb+B8Awqnkt4vc80B8uqPl8nDJoyCWPq6KFjizPnVYbl
	 cCuN4aRSfjdxYvyDNlzJQufBWKmBokLCubuGhnMwa+k+CzpGFfDoDByaQw56GybdK3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3RnnLUd;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16261606A333
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 03:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16261606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3RnnLUd
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so2435146b3a.3
        for <dmaengine@vger.kernel.org>; Mon, 07 Dec 2026 19:54:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796702069; x=1797306869; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1IS8Ho9+gLHz5h2hn36VR9zG0atrvxhm4S366fqMTko=;
        b=u3RnnLUdaQhdYbdhCgUT/OEEB8+Rn8QFdw+uIfjv98vlox69e2V268MH5KTz3O9Q2W
         icyX9+YHOJ5kH+/ZRRyFE8zOfNfRb5HqlO21v7kbAsrbz6jDTowVPYrU4uFRTDNKwPb+
         IRDfnVA7gCUkRkLUT7/PC3HIvUGAfFZjJuDYtVijagPoY1Lpd7yNxa9RSIcBjxIdhEXh
         mTKQYucclhZvuzmf8w15ZSHZyp/I42+7TpsBHSsz616yQ/EoBjB1Vr8juTfRFP/bDow2
         foOOK7qD6E585JHHMS8xI2fbk1lQQQKxeGcJSUk9tOQwhKlhc4Yp5ELqKyisRxLooQV4
         HJ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796702069; x=1797306869;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1IS8Ho9+gLHz5h2hn36VR9zG0atrvxhm4S366fqMTko=;
        b=by0bNdnwYX0LUXmnDjWljG5CmfcMWoBKnDfBORVjzbCYtiuTJ0HovVTev5BQwxAE47
         /eNN0HjqXA9phR+H/sdXzCxj01UKXFFCpx/5sOoFa7inMlm8EK54N/yoYIp2jRmR97GS
         lVKNIEr0ZqRdjZQEVJ6xdVN1O94Rfww5WzneLKPCKIsWrAhznwiSuvxa4iLdA1EtqtKK
         zmU1lEjaoVk0qvpRAw57rwBB1u+edVgs1RpkX2kJ/TnRNJNHma8I3jqnYLmgbzF39ejE
         lyCbVfzdX/2GJyJNiNO7yMPt+/G4jb3kO4wpBScutcQ6kJ4PQlsyXt3OgyiUWtD++ixK
         dYRA==
X-Forwarded-Encrypted: i=1; AL+hErEHMgukB07lgeajZq28yy/UemQaLAFBuhpZJj1qyLywWwf7qLRvF/vEoN3pOVYqZePfKus0UpgL7GA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGV6g2MGEyT+VRM5DMwZg8U8klOoO7xCVuCpwIlcM4EtqDdQKvO
	DUCTSmlLC5C+iOqTbkRzPrn6TxQiskOBHh7vftluNH5o3PEXP6+tMx3O
X-Gm-Gg: AZFdTZf5+aKmWxpcbrszzhhmSTDbUSDQPSz52bgi79lmVkMfcXI4tHlvF/LVM3P8TQ+
	AqWDEhizzEMRdvlITk2m6fSEjG9r4OHSEqLIfhw1dm5faoK1Nkxw5S8wYtFu3Yix2jyBIDes5Nk
	ljgCEPykjzdPtDfLpiR7bmd4fKDFbb/B8NwuObLIdqXtn8yjUf4sw9+N9vGVyw8v0kGZAKdFIhU
	bXjocW/kyV5XcibW7n6DaBdG4lOpuDjpFAMMz2LF8u3io9BPnMfVJyu1MgAbVW3O4HcRU5mWc3u
	382KeW/Q7xrhNiDmyDiJOSCz7AxnXMUPRSkrM4H4qDsHyhUhMg5lbj5TDd2g1YCRtgZLKjgu+ub
	H7kM2T3VlnJdhf4zltPdsCY35ZM9mvAeODV7kb/mzrmiY0XMwC4qVbNrv8VNgZQgyxGousU28r9
	3Msd8PTyCM36RVwFVweT253LD7JyldAZnHD0uHQ4BqeqHs2Nd4M0qJdEBW4SanBryakkknPTQQs
	7aYY603BjYxLjnVGhLheGnZ13gxHHNmc4fKHOqIY+PhqZ0dgCHLCQRg1oKb+bzMH7ZOkBlq+c2f
	FgyP1eo/QdXgE7l00PyIu61JdssEc5/G9xm5ZoAty3SZEntHP1TZOCntKZI=
X-Received: by 2002:a17:90b:1dcd:b0:3b4:f457:9e5d with SMTP id 98e67ed59e1d1-3b5e053b573mr11521178a91.9.1796702069324;
        Mon, 07 Dec 2026 19:54:29 -0800 (PST)
Received: from drobotics-thinkpad-t14p-gen-1.. ([183.243.208.134])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd61220sm2001454a91.17.2026.12.07.19.54.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:54:28 -0800 (PST)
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
Subject: [PATCH] dmaengine: dw-axi-dmac: configure memcpy outstanding requests via DT
Date: Tue,  8 Dec 2026 11:54:16 +0800
Message-Id: <20261208035416.771349-1-shoubaineng@gmail.com>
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

Add snps,axi-max-outstanding-requests (1..16, default 1) to set both
read and write limits for memcpy. Leave peripheral transfers unchanged.

X5 DSP DMA (405 MHz, 128-bit), 4,096,000-byte copies on channel 1:
  Outstanding 1: 1175.693 MB/s
  Outstanding 8: 2960.436 MB/s (+151.8%, 2.52x)
These are X5 BSP measurements with equivalent OSR settings.

Signed-off-by: Baineng Shou <shoubaineng@gmail.com>
---
 .../bindings/dma/snps,dw-axi-dmac.yaml           | 11 +++++++++++
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c   | 16 ++++++++++++++++
 drivers/dma/dw-axi-dmac/dw-axi-dmac.h            |  5 +++++
 3 files changed, 32 insertions(+)

diff --git a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
index bfd6d67a98e6..2bfe7f3041d3 100644
--- a/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
+++ b/Documentation/devicetree/bindings/dma/snps,dw-axi-dmac.yaml
@@ -134,6 +134,16 @@ properties:
     minimum: 1
     maximum: 256
 
+  snps,axi-max-outstanding-requests:
+    description:
+      Maximum number of outstanding AXI read requests and write requests per
+      channel for memory-to-memory transfers. The same limit applies to both
+      directions and all channels. Peripheral transfers retain a limit of one.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    minimum: 1
+    maximum: 16
+    default: 1
+
 required:
   - compatible
   - reg
@@ -187,4 +197,5 @@ examples:
         snps,block-size = <4096 4096 4096 4096>;
         snps,priority = <0 1 2 3>;
         snps,axi-max-burst-len = <16>;
+        snps,axi-max-outstanding-requests = <8>;
     };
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

