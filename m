Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398759;
	b=W9X0gUKme//58RQX/WA0hWW/NIrM/JAS6J+jmwCwvS0Nv6PAHimRW75nRYxh8SAK1j1v
	 403bkm6f5MTwd/M0Q3FQMORWYcUEe6tTAce5vAfXJrhWkd/8iEg4w9908s+icU1e7gVS7
	 AdPXjRyCWAJ0LLnktk9M3aT+UHi9vZBYrPco9FHb0MEqw19T6rGkIK0ZMLpk1087/eP0n
	 K3VOtrm3BpLQX6eC5Mztr6TvjXjPk6kU0bzSyIqn3oqABHr6rx7soDpeQFOfmHxsaPoUI
	 0ZsquBPX2r6voJourmt931XINznk6hk1ZX7hjyLmRkXAG74BcWk1GF/1qzvSb4+lEXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mWomCJHX9XSHxjnL7++FwRl6Obsw6pQote4cVfqZ3FA=;
	b=SLHsrhWvXMk6oDSnp0O82oD36Ytqvf/sFnTWJ7jPUtBb3pF4bWIRNRDuoZy5mMaHFbjO
	 CPtUXdeEXeiiJxP2n4ZnXh9PWoxAaRuC2hZXR2cr095iPzyre1wvA6xUETJeNXX7iSNCz
	 V6sAjf3FTSGPHej/f81HteWO3VABZPGUJ9dyc3vk0OXREWg0XBfgji6l1OB74/KWFLTwI
	 ZVg1B8/2iy0F1p4vzeOX26U4bDsSrLcKf+Ku/Y9HWKXfW8oKjWfr88GJbNLSY6InAVkl4
	 Sev2HAjs9b1ZdYZO6gMIXeJRjAz/gC1DF2gKbkncWbeLf8gvalbMKcsxw0vx4onYX5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q02prgQ7;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B6F606A69E
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 05:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B6F606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q02prgQ7
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8651abf0325so935310a34.3
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 21:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398758; x=1798003558; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mWomCJHX9XSHxjnL7++FwRl6Obsw6pQote4cVfqZ3FA=;
        b=q02prgQ7vVp0IWzFOj/HfqkUynnIPj845QfjiixsUMKF9bcWeUXBb3kKH+50bYchzC
         n2Y/BiGeIU66Co9/tEx5wUyn92tfr+LBgJ5ybR+vjPxOi0gL8Kr0TBobKqPjn6to6nvR
         KWvex8HUt+ugUikUQCK8cmTedEQjmxPkMe2khEDTxRwjqdStn49jBsmGCn3N+TAQYXlz
         d6FfQOUA8elBEewDKtR0xUAr9qbimTOXr9C3ewKPIVuNSElAV4k35fty8xiU+1rU3rWF
         ahelt8WCTZbuPlCKzExtL/RpQXF16slUw8K3ltCym9DIo0PABUZ+wZJc3dZ8QF47kY9H
         16Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398758; x=1798003558;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mWomCJHX9XSHxjnL7++FwRl6Obsw6pQote4cVfqZ3FA=;
        b=HA6x5KGnh/mYRDbdfBjNijMOkvHrYP1CkMKzM0PSx5CpnNQ2uT8lnBqKeYxT4l3j0k
         BIu/S5gtCOTWRosUE/A/FLOjNDhD9ZHCY9JK4gIXYw0mAh0aTdX3+OV0FUp92VXoLy5A
         aKFIuPPDOrJ2JzCTAJs0FQU7RfWRH1RPPcyedyBo1i9p4p+gNNc5yWy2tDE+mpugGWGm
         +yR9EUbXFVj4pTHB+lXs6ks36hbAGCnLc/PqEiPpVU4f4mk4YhGtgTUFMprJQaKqqcTP
         pkpFooAVA8t8f3aIx/Jb0QSTu0D+7kjmrKqHnKygDJau8JbTrQ8g2T2P7fuMoWnTgiDg
         tpHw==
X-Forwarded-Encrypted: i=1; AL+hErGPJwVfdvd93ZYs1mm3SGVw9Efbv4uzsjx8eB8Cad6qUGxYYbCBr0Ifr/CfqAy8CBdVmlquM6UU5DQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsAuBxOFLh8jBhm1A/Q3NYbSemXpPhhpbKiFG15fMh9D5GPYN2
	m9sR9CBhImcv0F/6FiT4mhPsbdjydJPFqca+dqJ4d/ymPkhl2akmKMG6
X-Gm-Gg: AZFdTZds0Mfp4n8iksGnVcO+1Bf2UbmQIF+gZDDDWABgkjobsESw5XoNrWK5Y8D6hRm
	9dljJA6qXBprl5A6GeKNvT7WHNLZ3+xw4E87LquaeMu97OdmcvwSEykhXP1hv/pCTTepjobHS79
	qTyTWgB4nHushMPhWv0MnRF1dK4Wm7PkK1JX95luELMRilrLGg2uEyMiFj3I+IwqBdbd4ila8y/
	XCltcdHMUzsi2LuwiK4pfhr+2Apq0EKA0kX+JKpLxiCfBBWNaOvCK67kZM4HkM4jnXQCiDEgqGV
	SQOwX5PG2v83CRkv22GBFAIlyWWeTEw1AmgYEOF9hTrrkGTfFMKqmQYrEnDHxh2mQbOvmSQapFz
	TyAjifzgM3PGITpNNkG7co3r7OUutXY6E1HX+LPY9/MN53BT7cVAic2EjmyxlhABjgEl0rRCOfD
	u0qxhhDoxsIi2cYCdbf+tLcz0s9UQtZz19x0P+dnQ4LlChwy3YfVryEWVSIhgw7kMOKbO7OIgjZ
	1ynbM9+QNuUXQLXJ3eE9MKkfw5LhdVt5nHG2bdqtNV8Qk1E/shNFWhr7RWZks9/FrMKcgVwgiIB
	Xiiu4Cp2mBRV+EUyUOxwlPsJSV2F/rhT+Sz8+RuO+to8rYzhetNYr0Dg1U+9MXeLSXy1zJqp/fE
	nFTjr2l/pNv+T6efbLPWrrxLCYdD+rE7vnaZhR2eDOqYhd6R2dbdaZCL9vTAPqUGvtljHq/inJ/
	p9cKwGCiN1leDTeBmIzlsih+Ddaq5osyH5wD1k/VLLZoRW7FvucxMIsMp+mp7AMZgHp9E8eA1Ys
	Uza
X-Received: by 2002:a05:6830:719c:b0:865:f391:4f3b with SMTP id 46e09a7af769-8661cdf02d3mr958802a34.5.1797398757847;
        Tue, 15 Dec 2026 21:25:57 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm4367738a34.12.2026.12.15.21.25.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:25:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:24:55 -0700
Subject: [PATCH v10 3/9] dmaengine: dw-axi-dmac: retain descriptors when
 termination times out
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
Message-Id: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-3-ee1f07a2d5fc@gmail.com>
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

dma_chan_terminate_all() warns when the channel enable bit does not clear,
but then frees the descriptors and returns success. Its synchronize
callback only drains virtual-channel callbacks, so terminate_sync() can
also report success while hardware still accesses the transfer.

Return the polling error before detaching descriptors or changing the
peripheral routing. This keeps the transfer resources available while
the channel remains enabled and lets the caller retry termination without
treating the timeout as a successful stop.

Hold the channel lock across disabling, polling and descriptor detachment
so an interrupt handler cannot restart the channel between the stop check
and cleanup.

Fixes: 1deb96c0fa58 ("dmaegine: dw-axi-dmac: Support device_prep_dma_cyclic()")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 37 ++++++++++++++------------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 44c188d6c437..19c19fb34927 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -9,6 +9,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/bitops.h>
+#include <linux/cleanup.h>
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/dmaengine.h>
@@ -1180,30 +1181,32 @@ static irqreturn_t dw_axi_dma_interrupt(int irq, void *dev_id)
 static int dma_chan_terminate_all(struct dma_chan *dchan)
 {
 	struct axi_dma_chan *chan = dchan_to_axi_dma_chan(dchan);
-	unsigned long flags;
-	bool enabled;
 	int ret;
 	LIST_HEAD(head);
 
-	axi_chan_disable(chan);
-
-	ret = read_poll_timeout_atomic(axi_chan_is_hw_enable, enabled, !enabled,
-				       1 * USEC_PER_MSEC, 50 * USEC_PER_MSEC,
-				       false, chan);
-	if (ret)
-		dev_warn(dmaengine_chan_dev(dchan),
-			 "%s failed to stop\n", axi_chan_name(chan));
+	scoped_guard(spinlock_irqsave, &chan->vc.lock) {
+		bool enabled;
 
-	if (chan->direction != DMA_MEM_TO_MEM)
-		dw_axi_dma_set_hw_channel(chan, false);
-	if (chan->direction == DMA_MEM_TO_DEV)
-		dw_axi_dma_set_byte_halfword(chan, false);
+		axi_chan_disable(chan);
+		ret = read_poll_timeout_atomic(axi_chan_is_hw_enable, enabled, !enabled,
+					       1 * USEC_PER_MSEC, 50 * USEC_PER_MSEC,
+					       false, chan);
+		if (ret)
+			break;
 
-	spin_lock_irqsave(&chan->vc.lock, flags);
+		if (chan->direction != DMA_MEM_TO_MEM)
+			dw_axi_dma_set_hw_channel(chan, false);
+		if (chan->direction == DMA_MEM_TO_DEV)
+			dw_axi_dma_set_byte_halfword(chan, false);
 
-	vchan_get_all_descriptors(&chan->vc, &head);
+		vchan_get_all_descriptors(&chan->vc, &head);
+	}
 
-	spin_unlock_irqrestore(&chan->vc.lock, flags);
+	if (ret) {
+		dev_warn(dmaengine_chan_dev(dchan),
+			 "%s failed to stop\n", axi_chan_name(chan));
+		return ret;
+	}
 
 	vchan_dma_desc_free_list(&chan->vc, &head);
 

-- 
2.53.0

