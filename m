Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642510;
	b=eyBIoH48tSw/4asHq2xRwWyFo/0E4Ij/3qbVceA+LJTLwgCNABch4T/W1+8R3msUPrd1
	 DHifTo+ioaEjC/65VV6p1KlJnhEu5JDs7nRT4VLu1RvGYgbFi/wiADghSBoUBevo3xCXm
	 3dgV47OQfwnMvNmfJLKD8FN1msjj8dowq4YJd+If5bOUJMEUN1Q1ZOiv7RbpoSJNO5Nff
	 92eVem2xIsaOZehAPunM5Or29Bxa9Vn7uFPJ88lvJSWrVBCXAlw9vflEjP3u7B8Db3QxF
	 O+qPGqMa0dAx72K8R4ZOw43a+UMince7nWrfuI4Fz2DoSdJYGPvoMQpoWMjT7wvRugA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ONGHZrNYbY+KOGVKWdNSHJ3JtjOpGo+/BnM9PftKWCM=;
	b=NPOCkYgkk5nxRmL9CFfPRC/olOMfs9F7HstsI8tnAiOjbg2cUT8cJ8CjkzRqu1szWs7V
	 +Ua3+lx1fkRIgqwYyXm0ZG5cRkwjLX7+Vg6BNIWghR88uNzKETNOsZ3GL4bF3GldCF9RV
	 CL3FiR+Arp2JwK4e/qF4voVcTEwYQ9N6Ax32NIRY0lb9eRYdjQCoevPBRZroter1E1OW5
	 AY36h5oySW2yDwEGkMLQ1nPFiFU9yb6WYevudPinTzSalzheB+ZXkrkjez4ynr5+hdbyb
	 U44L2cYNkTawGppZEsVqCvV5dxGFcQ5uH4PbZ8KQeP2AXjrz/vcK7cInuDIix7Uzplg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKmhZLGV;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31BA606A31F
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 11:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D31BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKmhZLGV
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1419691b3a.3
        for <dmaengine@vger.kernel.org>; Mon, 07 Dec 2026 03:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796642509; x=1797247309; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ONGHZrNYbY+KOGVKWdNSHJ3JtjOpGo+/BnM9PftKWCM=;
        b=gKmhZLGVbvLiMXkPG70kEyDbh6t1wutp41roxINFR+xiCeCQZgrJRCLWFCeqWyd1SL
         jX6vpeOEJsS7dPIHfbFbvC72Htq5kqwlVBOfzoTUEeXv4Y4eP3r4PvTH1jcvvZt3iobi
         pyFamWdsjiGpeUKBWvelyTW+ci0ACpRgbFmFMOK81fKkcd+xyF+NELPjNKguPEusBMdJ
         ODiuZ1rCrZQyfgbmrvX2McixJfRCI1jeqoHL9F7bIW9Veqsz46sN3cFn25zV/AVqQmr0
         y608XWQ35Ydg4c4qmEt9UIuRbo/dWip6SGXxAbXH/+3ew7RZpe+sYqyQXu9E7lFtmm0Y
         +uDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796642509; x=1797247309;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ONGHZrNYbY+KOGVKWdNSHJ3JtjOpGo+/BnM9PftKWCM=;
        b=ypogyJJpxo7baKODfy5MX1khbJN9lYx07W/vhDGubFLBymJi3wIgC4NK/QTswIq+iC
         P2brWqi0+VQv3DHWxvUTYWyA6Gb/fgEN8KLifHa3s6uEpLdFcXrXCiRxanFutDR3yXR2
         0mCgPNYPgwRKyaoWUZd3XPC6KDyLyO2AWFD8PyPkmjiY50QvkMUPYqmx7ODktzGS1RaJ
         51kFz4cXkZUVT7xQXI3ZKytzTcFAnt5kAjD9zJahKxCHTKbUGsyQp9RNLZM8HxDmBrxZ
         10Mni/J2S59yFHdWJY0qQwUvdols2sSBocEkuv9B+YshECDjJnbFOIrxiSix4tIjzPbK
         iIIA==
X-Forwarded-Encrypted: i=1; AL+hErG6KZJNsS1aVeDWT+ZCCOMFK6lF1xY/C380g9Z5+OyCQmXYTMNtvQ0P7K/gb3STv1NWV9kVsfv7dAo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7u2UMwYraqAB5hKiizDW3ottnetVo0v6Zu8/fkcEk08nSnx57
	mpgjwcHLzI9G7ekh2JtS+UeNQoTA1+2iC53RcFIjWjKzn+3tDy+XP5fP33hLJA==
X-Gm-Gg: AZFdTZfzLmBGuDCd1LQAh6ZT4RchhCNWXRS91HUB6R6msc6XMbgU7OF17/vZSzt87Ce
	hoeyRHiMA/FbHDNtKP1MsNbHu4Ht+mSDKp8oci8wvsQEpsjfs5MGnYtNaGh4h7ehoi3aIJdN6p9
	iHVH7L8jZnOY6Qzy6w7Bwjd5u4FfVnl+EfDFtS+b59WOd+ZblI1jZ2me1OUWQHrxeJEd8ljLe3f
	KDxMMkj+oaDyOgxZigCyju34Ly2xTMYq26ixyw9Y1vtcyZVoYSQnxPhNONDsv080SM/VtrP4YLr
	kh49lf7zxvNxS6lkN0rurAwqRdB5wFRtd6LMjc6UlxUfdc4Co/JhlbGgcvUmZm5nWgZb9emc3+W
	nACeQ8VPLmFciFTKuG5ZwBl5VRxLojlzjT+qZK2D6IqzSt0D0U8OpmFBuV8qZYaf84gF3t5hCzl
	mGsm/VRrbrlXsxV9Kv6PY7Pd95bIW1mwNrW1uO1rJ1RRlcHllS4VxgOdUHZcrq5Uuylt57j5YiV
	uVX3YWq63dI0xs7IyLp6gH7LPUpj2hCBIBM5zxukKuEWmlms89lR74ApCqfJMDybPIZaoSeFnQ3
	sTlXpaNXN8tvO+XaBEasq9QHsaQLx0OEarUD2nljFnmc00iyhzGlhbFMxvaCANdi6Lo4K69fy0A
	=
X-Received: by 2002:a05:6a00:3e1a:b0:874:705d:f64e with SMTP id d2e1a72fcca58-8de2d4266fdmr9068612b3a.28.1796642509110;
        Mon, 07 Dec 2026 03:21:49 -0800 (PST)
Received: from loongson1_single_v3_final.eml ([177.2.22.192])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13882c8asm5643635b3a.52.2026.12.07.03.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:21:48 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: Keguang Zhang <keguang.zhang@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, linux-mips@vger.kernel.org, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] dmaengine: loongson1: reject zero-length sg requests in prep_slave_sg
Date: Mon, 07 Dec 2026 19:21:41 +0800
Message-ID: <179664250136.7144.6299811304789215638@gmail.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

dmaengine_prep_slave_sg() forwards an sg_len of 0 to the driver
unmodified. ls1x_dma_prep_slave_sg() does not reject it, and
ls1x_dma_prep_lli() then builds no LLIs (the for_each_sg() loop body
never executes) yet still returns success, producing a descriptor with
an empty lli_list that is queued as a valid transfer.

Reject sg_len == 0 requests early. A zero-length transfer is meaningless
anyway.

This issue was found by static analysis.

Fixes: e06c432312148 ("dmaengine: Loongson1: Add Loongson-1 APB DMA driver")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
---
v1: https://lore.kernel.org/r/20261026115113.3359939-1-lixicaicai@gmail.com

Changes in v2:
- Split the two independent fixes into separate patches, as Frank Li
  requested. No code change.

Changes in v3:
- Drop patch 2/2, the issue_pending() guard. Sashiko's review noted that
  rejecting zero-length requests here already makes the empty lli_list
  unreachable, and that the guard's early return would wedge the channel
  by skipping ls1x_dma_start() without completing the descriptor.

 drivers/dma/loongson/loongson1-apb-dma.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/dma/loongson/loongson1-apb-dma.c b/drivers/dma/loongson/loongson1-apb-dma.c
index 10a1920ff6c2..d24331292d49 100644
--- a/drivers/dma/loongson/loongson1-apb-dma.c
+++ b/drivers/dma/loongson/loongson1-apb-dma.c
@@ -297,6 +297,9 @@ ls1x_dma_prep_slave_sg(struct dma_chan *dchan, struct scatterlist *sgl,
 	dev_dbg(dmaengine_chan_dev(dchan), "sg_len=%u flags=0x%lx dir=%s\n",
 		sg_len, flags, dmaengine_get_direction_text(dir));
 
+	if (!sg_len)
+		return NULL;
+
 	desc = ls1x_dma_alloc_desc();
 	if (!desc)
 		return NULL;
