Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743296;
	b=qU1Sy5xZNPQTuAa6SVK2DqofDbk1VqxtNgn5nM1MaUTdCx6/CORIzfDEi4wbrbxtacg5
	 x/BVKMcQC5qeUu7NmUDHvmraFEojpVShDK/cd0k7VXxtYblBte6SjS/ReodWpxx4P6Ats
	 w0noXMzl1NifDEW8uETGiAfAXffkCDTKCpLe95y4OwHdJP3DOVEgl13ce4AysTLnG7AKw
	 CCUYQvISk27R7+O0MaFN/ZEGfJWrWYMTZF9aKg6sRPQJ1flTfwy+dJSPtYOi8W/PFxmaw
	 LjuLDlTFs/cUBnx44pzZeJDR+Q0me+jHMFjWu1kghWx4B0N2u91kAWLa+SZGkB2eUnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
	b=4jm7YHuFse5WpgDLZZ9cNXmlRcH2HdAzMmqxl/enIQHVYISiSPRQr//pCFnLBZ3cP38p
	 VxWtZx0PY6i1r5pIMSIR/0K3ZbKmUvgwprkfSfldnRokTNQznDnHRqBL99nCKq4C1G2N6
	 U4u/rkwi3PDznZw90+jOOKo+NCTmaDnUitPSZvYVJqNzsKowvrySDMsNr7RlVi5ROjJlA
	 UzR9aFnLXuz+QYjKA+OigdxFzk7+zY0/3/+wzqZnEiJwn0EHDOzCyKAiGBm0UNe5rBb4V
	 AgzlwZ2TMSj5v8IFJpQzrk1U63QYDlFQtlTtU0OZRUS8QKg8vzHbEl/WV1Rigt9SYkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivjIno1C;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120C2606A31D
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 120C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivjIno1C
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so1044764b3a.1
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743295; x=1797348095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
        b=ivjIno1Cj4aCnk323ZrrgqOyeCHK9FExbQMnoJj7Q60v31eksIp4zCniPT0gig1VJG
         fu+ldodJB6Kpg9Ig79S0tUlChcHBzFlpxMPazkyySOp/OVImJAHj6ZLENX9hFPxXEE9B
         9WjuOzrcg98ME+rrEiWtxMWvOi/tw0dZEv+jMKlN2QO+s7L3NZ6iQGH2nymQzuOqK1QZ
         VOBPyPn83iug5ym6rXl6CxNgD1Lh/93TV/hWZx2RCX8tzjPH1i/YQz5MwtXpUip2aj0E
         iPEAB+o1MZ8B9R56CUGcVOMr8al8yCo26B1nXx7Y6k4NaDekzN5VAHdo6QL0pZZNNlVV
         RrXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743295; x=1797348095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xamryZYYZIONDAnlVwXTuoTzjzxiMiNpHHWMuQdLtPI=;
        b=z5fLHSNzYOn6UUwEiNskWtFgheMrphi6rBTEmNs+TsO6EhDFlR6d7sW2/VeSGC9TZL
         HRmrQI4uA1L5qPvBgFai+qWYA6TSQeRCIqJjV+QAl8EE5+ien+txgccTf1TEP4mMxYNr
         PUcbKzpJoTJidXBgeJtPI3LrTgylMsvfBtiq1HDRPfL3wQN9XSVDCsiDVaD2QR9Fml+V
         0XHQsl8hfLUfBaBrCz8z4hBCCEQeJ+CfnrFiRJzll3SxRwAe1E+pGcc5rND5/Zemj1ql
         KlmYenF//fWPOdABcZ79cp9UvSSmqrM5royy1fdIgLTUUiGm+BgpyGEMxQ/YOsVJbwT7
         yqiw==
X-Forwarded-Encrypted: i=1; AL+hErH4cpN8HE5l+0vha2OOStnHg38jkjikY5L4Wk+4tWzaM3Q1xUhCCH207/FDjg1Jf1WmWxiiUL58eqY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtxrgK/pWANgJwPKGUnpcJR2IlZSmGEN+d+e26lX3qg5G9I1lh
	PhPcy5dhxlAqrjnE2yFSJ9ztUECCMhJJgYDBcwMOalgpcT5n1+e+WLLC
X-Gm-Gg: AZFdTZdlLHR94Pl4iCqWKzIqYCs4wIEGd0fbYSr13hrkyemHkViRzO9rnZ7ieMXXXez
	VqeB6d89NhgLfuPfLOrqUl0b9G6kgnB4CAVJw8hhVkGsjg65UTogYSESpKEm6q4i6CoEA5kODuN
	34NXfo5AAxTp3dFVAkIqYZxnNoDeQVHuQvbPbG0RbUTdR5m9WswsB//LRDEbba9PNUhm9Bxlm2l
	NMNqJMShpVR2Jg9AJkq5oWl1a1K7xqvIezojbiZdetcuilA8WgdeCdwfNYlGr9daAChYPVlzdOp
	Wmyh0Witoz4yTOQH+2FAa9wUM4hsQ3FK/ov+sYenhCzInoQHBMoIVUfC/vsey6JmgEDo5GBMFLQ
	/j3kFP5yj2rmVPVTxpNfckAAOShwYTSs3f0omWdY6pLND1Zhndu0EI7mOzmroTYdIVuvHMNntYZ
	R9fM4hYn6G9VwbkrGIq/YflXTryaSo3a5KBPIpae4/bFuKwgUQU0X53Skx+5p30fA06xesQnxLD
	cNoL5Uisunac29dpkOOjaNOQL5/HP3iO1yGW1QRfplpor58Cij5KxhfDbQVS5xXOY+a/0iyuCR/
	kd5H7IWOinFDlCvxaqkaMNAo2xIWG18=
X-Received: by 2002:a17:90b:2ec8:b0:3a4:9dd7:296f with SMTP id 98e67ed59e1d1-3b5e063977fmr10859053a91.40.1796743295246;
        Tue, 08 Dec 2026 07:21:35 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:34 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Frank Li <Frank.Li@kernel.org>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v5 04/30] dmaengine: apple-admac: use dmaengine BH callback
Date: Tue,  8 Dec 2026 07:19:21 -0800
Message-ID: <757440f127678a0434fcacc3fa35c590a34b3186.1796741956.git.allen.lkml@gmail.com>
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
 drivers/dma/apple-admac.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/apple-admac.c b/drivers/dma/apple-admac.c
index 9a1c79c12268c..4a4ba4a3e7fee 100644
--- a/drivers/dma/apple-admac.c
+++ b/drivers/dma/apple-admac.c
@@ -97,7 +97,6 @@ struct admac_chan {
 	unsigned int no;
 	struct admac_data *host;
 	struct dma_chan chan;
-	struct tasklet_struct tasklet;
 
 	u32 carveout;
 
@@ -530,10 +529,7 @@ static int admac_terminate_all(struct dma_chan *chan)
 		list_add_tail(&adchan->current_tx->node, &adchan->to_free);
 		adchan->current_tx = NULL;
 	}
-	/*
-	 * Descriptors can only be freed after the tasklet
-	 * has been killed (in admac_synchronize).
-	 */
+	/* Descriptors are released once the BH is flushed in admac_synchronize */
 	list_splice_tail_init(&adchan->submitted, &adchan->to_free);
 	list_splice_tail_init(&adchan->issued, &adchan->to_free);
 	spin_unlock_irqrestore(&adchan->lock, flags);
@@ -552,7 +548,7 @@ static void admac_synchronize(struct dma_chan *chan)
 	list_splice_tail_init(&adchan->to_free, &head);
 	spin_unlock_irqrestore(&adchan->lock, flags);
 
-	tasklet_kill(&adchan->tasklet);
+	dmaengine_kill_bh(&adchan->chan);
 
 	list_for_each_entry_safe(adtx, _adtx, &head, node) {
 		list_del(&adtx->node);
@@ -671,7 +667,7 @@ static void admac_handle_status_desc_done(struct admac_data *ad, int channo)
 		tx->reclaimed_pos %= 2 * tx->buf_len;
 
 		admac_cyclic_write_desc(ad, channo, tx);
-		tasklet_schedule(&adchan->tasklet);
+		dmaengine_schedule_bh(&adchan->chan);
 	}
 	spin_unlock_irqrestore(&adchan->lock, flags);
 }
@@ -721,9 +717,9 @@ static irqreturn_t admac_interrupt(int irq, void *devid)
 	return IRQ_HANDLED;
 }
 
-static void admac_chan_tasklet(struct tasklet_struct *t)
+static void admac_chan_bh(struct dma_chan *chan)
 {
-	struct admac_chan *adchan = from_tasklet(adchan, t, tasklet);
+	struct admac_chan *adchan = to_admac_chan(chan);
 	struct admac_tx *adtx;
 	struct dmaengine_desc_callback cb;
 	struct dmaengine_result tx_result;
@@ -909,7 +905,7 @@ static int admac_probe(struct platform_device *pdev)
 		INIT_LIST_HEAD(&adchan->issued);
 		INIT_LIST_HEAD(&adchan->to_free);
 		list_add_tail(&adchan->chan.device_node, &dma->channels);
-		tasklet_setup(&adchan->tasklet, admac_chan_tasklet);
+		dmaengine_init_bh(&adchan->chan, admac_chan_bh);
 	}
 
 	err = reset_control_reset(ad->rstc);
-- 
2.43.0

