Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743325;
	b=RO1pXnB5SCBmczGL9o68aW1/7GNRsQ1I0E15wpNBo+50Mpci/roo5SbC1SX4UzVQwVY7
	 lBqG7uo5kTEau2CihK1jzeyXMRhkjBlAChsSM1Z2n02aKxsszLXNAqCs/wihDItm4Xfkh
	 ilVA/EIP1beyec538PQvtvRQtLVkDvNp2JcRxtaYHRTiHTlNASvepZDmT7lH7rlofz4JL
	 GM7y2BBiWHLGYtJ+Wkj3p/0rNuxXXHsVZHk6Q+0Y1t1jjwPsX6mqk3/2dt9aGzL9ycQ0H
	 XilPBtxZzOrWCSnEL2RU+T6N4sxVE+vKjGsTjeyGQ5pdUjnqtZvvngAB8aDjORubzjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n/NFvCcEOLTWenwXXPiABsc+Ef6FLqt4bP1umsnOyTw=;
	b=3p1p7llDIcE9znQCEYI3SSJhEy0Yy3ndiGScrA9vte67URrQS91/sHqIZxrXc/M5vaNc
	 3Bd7vvfAxBAqQ2GruAwmNma/zoztLFQOrmfuIo2iSWWHKy+hHRDu+R2w20KwmoRSaMWOo
	 9g3ZHOmk+B+9+be/LVfBU/MjKKShN654mPVmttak6f1Nxps7CSWl/7xs7cJEahPpKRPUc
	 dhzt4feOp/AN4QZMKNliYFqWNTC4MeoP/8xcg6sfBjWDLollPbVoHkrpSbiaMV/w6qMPH
	 K4Tk/FHk8eXvCWjZISBDmsZVqB3qkNf3WAhle2MRN6oSKd/JUOI1qapf0xjXR0ZByVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLsOPSWD;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ABEE606A336
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ABEE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLsOPSWD
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so2878290a91.1
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743324; x=1797348124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n/NFvCcEOLTWenwXXPiABsc+Ef6FLqt4bP1umsnOyTw=;
        b=jLsOPSWD2jj+BdPLowR//WsS4x644t+S984cB9I8xx3yFpUX+PFGW0lsHCN1tfH3eq
         CubrcIStU7ZLebxqZvhF6tQ8ntf/Y/O+fqyr1vcNC5t6OM9cuvcDZkpuTOXCXHh2++xz
         j3MhE/kYuNRyWftU6AvHyZd0z3ASlYUOIVwzrxOA8/xoYfHpHQaVQedlCzJ8fQjG0jtO
         aD3zJrlyIi92UKyaTHH+OT/T+7/GE5XZH3bWvp/+clrHzBQ+CpIpVUAm5MQ+B8UqvYvE
         xbJEruWOP2mahBdcEcX1Kmaa6+P3XjDNq/ohtw7b7KrENONjZHjUPH4Sl0Aj09+BMimv
         T3SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743324; x=1797348124;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n/NFvCcEOLTWenwXXPiABsc+Ef6FLqt4bP1umsnOyTw=;
        b=c9w6ltdm7rVpxcqv1nV14FJOueNYPqcOZKeksHNmtu7yDTMRfFYn49RF8t63FXJior
         dku/2J3NUKgveFT0aRtm/UpZfNmqsiRfjlQkpA6DiKdu90poDonK9UVaMD6ViiN1ZcPc
         VtEGntSseqzcNyJIYIie4bUo52C3lhoGFDCveRcKjj6ygaliQvmXGLbtSM50Vwf/+Isw
         8Goq+lDwuh+x2AEa+28OC4Z2L5K4ovEo6lVcvW9xEdGjjzzgl0ws3+KN/uZ93PUvuJqK
         7gpTUWxsguSzUeqQ3Ndk99a1OQPSCe+w8HUn1dIFG/bTTzRLrreoyx1f14eGeSuocYpu
         437Q==
X-Forwarded-Encrypted: i=1; AL+hErGz/bnir7UMh3q6SVMLVqGfEUoK0F7z2NAw8hXt602s2quMFQ+wiVZg2tsKCG4AH9Nly8rJx1pMFRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzuYobquKpmhIvf77iF9LS+8vA0YCM7wIiSvatobYln81pDFnJ
	pPYG4GSElrVoNnF/g/dC3E0ousZ1vzI1Wg6r8/oG+8LA7qweznV6JNd1
X-Gm-Gg: AZFdTZeI32Ul3fJ58rofb1H8Fg6v9yEiXRBNV6zNYFxGCq1ufAByG82PQuf4OryBFcs
	g9WNRlOXkC9fUF3Kr+yneYpp1lL+msPHT4u4pk+LpEnVmsB+pHWPy85RCUfAnKYLAQNKYmvjzZB
	6byngHeMM+whjlrjsHcl0KHiSs8jVIH92gZAyhqnIZoGfM6nyQUM19kbNycjErqUxD9HVT6dq3k
	XAhJlbrB2aFv/6tdPgLtKQblqCVbuvFlHKor4/nEoqZeEwnNlxsjVdB6jZDiklCYp2BzPRG/crP
	o5U/IW7h916nZ05ju69nKHlG1Q29y2yuBEPka1T2fdCNcMHAneDj0ZY/muO+Cyp9Bug31Hjs5C+
	fWg/XP8cn+T3RU394NODXDBQPTuR7A7pV//jhwuHDi3kO1632A3PF6gMi21NpexnJimIVgUs+i7
	RCScDCOQcsEMQ4ieDdyl6K7TPir6rMRkN2VFavkjq2EPYFvVUexFzfSedWgLoC+NeD8+BslSWm1
	ZoEm4vMoEE8L54SHRxSGWbi6LQgnB+pFo8uEykAvODHqFE6nnY5H6l1UfM+8kwr+1B58znCl4wf
	BwsBhTzXtG5/2xxc6lpSamGo+NIK/EM07iQ8Y4KkAFmH/rS3wK0z
X-Received: by 2002:a17:90b:2507:b0:3b6:2023:69b7 with SMTP id 98e67ed59e1d1-3b6202370d2mr7609594a91.38.1796743323621;
        Tue, 08 Dec 2026 07:22:03 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:03 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 12/30] dmaengine: mmp_tdma: hook completions to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:29 -0800
Message-ID: <4bec5d5e90228b9cd7180d28a00ebc2ebe9cec32.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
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

Replace the per-channel tasklet with the shared dmaengine BH helper.
The handler continues to run in softirq context while dmaengine owns
the common scheduling and teardown mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/mmp_tdma.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/mmp_tdma.c b/drivers/dma/mmp_tdma.c
index ba03321eeff79..d20aaa7567a6d 100644
--- a/drivers/dma/mmp_tdma.c
+++ b/drivers/dma/mmp_tdma.c
@@ -102,7 +102,6 @@ struct mmp_tdma_chan {
 	struct device			*dev;
 	struct dma_chan			chan;
 	struct dma_async_tx_descriptor	desc;
-	struct tasklet_struct		tasklet;
 
 	struct mmp_tdma_desc		*desc_arr;
 	dma_addr_t			desc_arr_phys;
@@ -320,7 +319,7 @@ static irqreturn_t mmp_tdma_chan_handler(int irq, void *dev_id)
 	struct mmp_tdma_chan *tdmac = dev_id;
 
 	if (mmp_tdma_clear_chan_irq(tdmac) == 0) {
-		tasklet_schedule(&tdmac->tasklet);
+		dmaengine_schedule_bh(&tdmac->chan);
 		return IRQ_HANDLED;
 	} else
 		return IRQ_NONE;
@@ -346,9 +345,9 @@ static irqreturn_t mmp_tdma_int_handler(int irq, void *dev_id)
 		return IRQ_NONE;
 }
 
-static void dma_do_tasklet(struct tasklet_struct *t)
+static void dma_do_tasklet(struct dma_chan *c)
 {
-	struct mmp_tdma_chan *tdmac = from_tasklet(tdmac, t, tasklet);
+	struct mmp_tdma_chan *tdmac = container_of(c, struct mmp_tdma_chan, chan);
 
 	dmaengine_desc_get_callback_invoke(&tdmac->desc, NULL);
 }
@@ -583,7 +582,7 @@ static int mmp_tdma_chan_init(struct mmp_tdma_device *tdev,
 	tdmac->pool	   = pool;
 	tdmac->status = DMA_COMPLETE;
 	tdev->tdmac[tdmac->idx] = tdmac;
-	tasklet_setup(&tdmac->tasklet, dma_do_tasklet);
+	dmaengine_init_bh(&tdmac->chan, dma_do_tasklet);
 
 	/* add the channel to tdma_chan list */
 	list_add_tail(&tdmac->chan.device_node,
-- 
2.43.0

