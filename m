Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398757;
	b=k9zS/DOe9bY/AbAYEWYqvAfZqzgPtw1gESlI2E8qUv+VBfR64xR2EeQNgStve2nFxbFe
	 bwJDt/5lmxFTHZXbvxiTeM7Gq45ns2Vz1F3lcOKDTgQ335Dd+WvGPxTTB7N0v7M9yoQ11
	 2SPL1J6NIeoyzPeNTfTCjYGx1D7uUcDF6wqWppmdD9jV+0sEuOeO/SbvBzHFeboMQD2fn
	 1bO1JE3rovM1XhPZ63zQEOkt3jgZ3/kBdFRhdX/oC09ySCZh6uLtXvJssFWhXm+zhaefV
	 wa0K7KUhrg2cA2MVBkUoWC4K3bt0J+XxMu7M3mEiMv4BT9hcgqEo491CWSqs1WBMBMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5zrIfgc+ZDHkz57joqevAzZZ0Wiio2p2LucuUovn1qo=;
	b=Q/2kNiA8Oynp4q0/TlR6y9yvVFr/mW4WBqjwqgHLSJAOASe1KSFU8vf2IYjzdFk7HL40
	 8UPT2MI5cHxas6TnRckhTGsLbeJA0/WL1KYUkirpjNl0m/Ohek49mwwHVd7OZYHZmK5ll
	 TEd8lxKRCGMHcDogMOaMMsDG6rKRWTO9zK98+qMS5Dl9bVgsn6lda8HU3OvCAtZxnXIXc
	 UIa1VRMimNQiofwAr/XlLvP+V3Xy70wgoZ8rhiyeqfseOH+oAdBsRmsRZ21vYvH3YO81c
	 SNOMocJIJSFQSn4dHsF7xn7/yQ76ozoDL31f+E+rUWPPce3FB6PLTaN/+RC7b59Bsnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xRjQFxYp;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6110D606A33E
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 05:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6110D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xRjQFxYp
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8451a619da7so875224a34.1
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 21:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398756; x=1798003556; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5zrIfgc+ZDHkz57joqevAzZZ0Wiio2p2LucuUovn1qo=;
        b=xRjQFxYp5FzmzF68qCHZnbKv+AR+u9pYbS7/jG3WsdLJOTFM9OlmCmn+YUJmci0nzA
         3K5KaSG7nP1+v0X2b7sK4srkkRthn17Ohccadoxd9adcEFz88rToDGbDhJISMTMUeWz/
         xi7JcwDvtogSouOqA5d/lmFHxo1s8wja6RvBPtRCFRzv/63HL28kgiqmbSWT7VpnfQgK
         HxOcT4yjfi09wjE2SdHQ3ZEuVl0v0TEg1sDYgaN9lDSxVsHGgCysTHaMjl4107okJZPY
         u5wT1ifhZchcqmbLMcFIRdhr+Kcj729t4AKKuanLLoEbsSocgEcsrE4iUhhEJhoiicHt
         Vj2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398756; x=1798003556;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5zrIfgc+ZDHkz57joqevAzZZ0Wiio2p2LucuUovn1qo=;
        b=GRN/Dhi3uUONWT3hqet9nNXf/ez6K8G04YcYQKcikPN16z9l3BsRnPSd6lDQZd4Vkw
         7/JMQzkvjrmfmIlFJ8CguJPtehsNM/lgFDdN31q9shvH9q5EZZQo5TDOIbVC+XvoVb3P
         MLD1HNLBWQi3Vt1AFvWy8zzXFWsfFbVKc/dbgqN6W7wht+gQnn4m1RqQE26Lu0farY2L
         yUNeDdOPFxa3sSAl7kua/KQDJeHk2vjgody2pO7XaWSKglowRlD3g3OKhplDEyydYoM3
         kiKADJaOIbYxmyD3laZvZgilhUOPUWlopkvPMnqEZt75WkFxmvXQeTWPATE+sHposK/H
         syCg==
X-Forwarded-Encrypted: i=1; AL+hErFmvurK9WB+jKRLJPddsqc6KjAGet2cWiVZbtuWoDH3QJNXNxmk8LkaNFAK439ed1Z7wjGhCPnmauk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDG3A+ps3gwaxzGrJqTslgn4po1+k1p9cijkPKNw8tiN0EpbZ9
	mdg2UQDmmlybxZ2WUYYk9SgEfCxMU5+3Xp3KwKd+JDh4jnmQ08CKYGIA90skbZl3EOQ=
X-Gm-Gg: AZFdTZe1fE54R911OQ8HaaRFy5O8Fwg5PpN3rpcHSuOOjlHm0uUkqS1D0eba7Ew+W1x
	LWfDB3IUErJ4Jy9HMkCa30WZ9ncx/z9Wn/gGbqAMlILtJRHSqhLRSjEnGwMT9R5kGtUYNeg2DTx
	b3Zgrdm9YmBXdynUFEKB6EhQEXqjC+N4PvoUCdpXuYh231AgV3bPqsxE72PFxX5XU4BJauWqQXb
	4pfL0ctp+FSms3WLOPUODDsR/Uh+02h5d9+fJEws4H6AAhCnKIBq9Hq+wDIKRL5rJl0uiX5MecV
	VXVPTtyGR1HUuYzPRGTJHnNIK5vx3EaTN2YJdo3m5oZzd7yxOLtB3aj1c2ennKEDghyfnhNUPS0
	iwibn5j4H4UtsQrwsPf3F09Vhzpr8MOY7o9maaeMTZUiPd3e1ZvPeIxi0e0mpFEFDo143ID4lLF
	okrtn5gppv02wZzUPBtorM5fhY/3i54qPPZrelbESNBVzCYBC1xBPLqzw4ODy16lpdb3dZGnIpl
	g+sB7g9dkAuAfZC+8JpfiWyVx4xcrs+IRXLmOj45w78VDHthzwS2F9pesOs5k91KNloU0pExROf
	YijDrmabvDFyDrkV/Xw35326Z1WFhlX1T/XxmTaGHCdhfbdLVKlRyjqyPGgmZigRp3Yb+/rFAlY
	bh9ENgNIcKCOL32wHMwBrpJKZmPqYjTSqLfE2NYJOSupABWqBAcuWNENUyvuAudXFh2XzK3gVDj
	YCNvq3NlVv4u4oNwPoB6M3VZfJgFpHrGCb2MFTeTwyhJ3gBXz8KplfKGINuEqFYkCNVtNkwrjbi
	vqj
X-Received: by 2002:a05:6830:91b:b0:862:a48e:24c7 with SMTP id 46e09a7af769-8661ce09cacmr929133a34.30.1797398756357;
        Tue, 15 Dec 2026 21:25:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm4367738a34.12.2026.12.15.21.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:25:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:24:54 -0700
Subject: [PATCH v10 2/9] dmaengine: dw-axi-dmac: poll the correct enable
 bit during termination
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
Message-Id: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-2-ee1f07a2d5fc@gmail.com>
References: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
In-Reply-To: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Sergey Khimich <serghox@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Baruch Siach <baruch@tkos.co.il>
Cc: Mitch Barnett <mitch@accuratesound.ca>, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

For channels 16 through 31, the channel enable bits occupy bits 32 through
47 of the extended DMAC_CHEN register. dma_chan_terminate_all() only reads
the low word and tests BIT(chan->id), so it can conclude that an upper-bank
channel has stopped while its actual enable bit remains set. Descriptors
can then be freed while hardware still owns them.

Poll axi_chan_is_hw_enable(), which already handles both register banks
and the smaller channel layouts, instead of constructing another mask.

Fixes: 495e18b16e3d ("dmaengine: dw-axi-dmac: Add support DMAX_NUM_CHANNELS > 16")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index ccb3c96c935d..44c188d6c437 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -28,6 +28,7 @@
 #include <linux/property.h>
 #include <linux/reset.h>
 #include <linux/slab.h>
+#include <linux/time64.h>
 #include <linux/types.h>
 
 #include "dw-axi-dmac.h"
@@ -1179,17 +1180,17 @@ static irqreturn_t dw_axi_dma_interrupt(int irq, void *dev_id)
 static int dma_chan_terminate_all(struct dma_chan *dchan)
 {
 	struct axi_dma_chan *chan = dchan_to_axi_dma_chan(dchan);
-	u32 chan_active = BIT(chan->id) << DMAC_CHAN_EN_SHIFT;
 	unsigned long flags;
-	u32 val;
+	bool enabled;
 	int ret;
 	LIST_HEAD(head);
 
 	axi_chan_disable(chan);
 
-	ret = readl_poll_timeout_atomic(chan->chip->regs + DMAC_CHEN, val,
-					!(val & chan_active), 1000, 50000);
-	if (ret == -ETIMEDOUT)
+	ret = read_poll_timeout_atomic(axi_chan_is_hw_enable, enabled, !enabled,
+				       1 * USEC_PER_MSEC, 50 * USEC_PER_MSEC,
+				       false, chan);
+	if (ret)
 		dev_warn(dmaengine_chan_dev(dchan),
 			 "%s failed to stop\n", axi_chan_name(chan));
 

-- 
2.53.0

