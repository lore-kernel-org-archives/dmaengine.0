Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556800;
	b=gY0cY/LX0U6cKgfAJ+xkIYfvLnNFbVth4zgygoKxO3izK0Nv9W/M3NUMYSc1aZjVyPnS
	 FWOabejwuCDgMGJQc6BkSe7e2XBkZ8xkKwATBAL2tGKRfTYBMpaBxkfhqxgYzYHnjOcrx
	 oQ1Dy4Xga+DZgmGH4j1zQvFJgp7RTB3Y9I+xZA+DIrmMRUl4qC6mBaRbCLuz4LbhKX3iD
	 mpHu9UxS7X9lJWjuNVtQ/5klEF16o4wOgLqRtjUmgRZQXGJk0F0RNXUy1F0wshTMbR+MX
	 HVvQbrGdmApcaOUG5A6Fko5HU1eZm0mCP0qzfGDuXRbNhHiTGpY+Sh1rVbqBkDKIESA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vxxCG52ZvLoQ3HIfoyHOWfrR9l1FAbQ5NDsOInNcvGQ=;
	b=fCLo0uvlW47CjfVO9dgIuVf1uLLmyJY8Pqn9JT5ZPy5o3oTH4MGZIqZCw3M06inAi87M
	 ZHSlH2wiWpijMt7iWV4VBsaW1fIaUdt02l+fP5jzool5ROgDH7Or39CQyTA49829cFCUR
	 thIjOwZ5QhnyrUNIXSiEthweOBxHCHm1onbQhaQPYYwT0NguLbet7hTQM0iQ3VGhUUCyo
	 hN1pvw1K/MbJqOY+WbHEMXoTlqtQgEmhnIFW9x5HCezb2VOfcL0z7E65YfVTCfLgrrMqi
	 GWeMYvb4HoPfYk0Ly42mh3gnIFDV6WoyuqVWsGikSUD1PYP5e23558SWqhwdFNmCLUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZbLb10bS;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E5B606A691
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E5B606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZbLb10bS
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so5589898a12.0
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556799; x=1799161599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vxxCG52ZvLoQ3HIfoyHOWfrR9l1FAbQ5NDsOInNcvGQ=;
        b=ZbLb10bSblnum2+hLht+PrI9bLiLBAH+19zrSMticGNwrpd8Yk9g8AJs7NNeipe5TU
         D5RVMXsgf7krPJPdNdXqsNaZ1znNi1Bdvnx3jeyb50PtyR5NB2hbgqLuj5Ia2Rrc1mJ0
         aeUPRDOloV3Ab0/61ApMeek7l4Y8UJAqo4MddXyQLSY82oLimrAUE68QoJwJFNW7TEvj
         DltaYYlFn4BfPwpoZNV1xCkUTKobtr+pKu/HX50DjWzkNzR1WzGlTwqpFfozWQaIGZFa
         clA8hnJKSp0NpngWpUW/+kR40dQQPzqEUIzzQcA4yRTNQzP7NhnK0Gc5iVpkjyEHkd16
         NaEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556799; x=1799161599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vxxCG52ZvLoQ3HIfoyHOWfrR9l1FAbQ5NDsOInNcvGQ=;
        b=cnjNnPb/yVdrK+ztzZp0xLPOIueFoTBL+z/ppN2kmeeAKuUpmNrnXH3RNoLNOmMaDx
         EHNVPIgrcm6540SOGyr3hpU51UpcK7DeJkd39M1zL0gllwOjNTdsq39v1PPio2jMM712
         nOxl+Unsoe1XTW1UfWDoPtVEyNz5kX0mql/MWsjyMQjZdMjXMrK1z/clgGDSe9gvDOZc
         Mr1AqKBiSDYS+XQMpB7SsGYCMHOTZosEMQxTeDleHDgRrd9U8fZ5xNxYhviaMPJz51iR
         6VsOFXdEfgMOa30UfNIbauVv1RAtcmnQ90/t1XCt7RIvoidWoFvVQp+CYBCMh7GSA+zX
         FxWA==
X-Forwarded-Encrypted: i=1; AL+hErEFToWEDR4cARNmJ38INfU10mf2B7J4Ri0rvCS3sidY2FNaVX54pUphMDPYVhHBXRnyd9cAKaBEsAc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoC8JuQDwm4HHXxEtv/RTUCKoaMqrR13jA7/uMHQaVQ1JouxoY
	iyj/9aZJPACEtEqIn9U+s0Xp6OXA6cgxTKE4KOoJ9P0kgXE713yQcpw+
X-Gm-Gg: AZFdTZcf5y5LtcNSDPM/Oe36UDZYr9ZwfCbGKofBT34Sfh1K3StwsjmRId5qGmkkMsG
	3S8EdYNydCnb/2zUi+ktnK02DYw83uFTF0mD8mJupXn8xFygnTl428HzSvswZQtfzHESqfE1Hyv
	ZuWfb6vr1kde+VuWrx71pozVTvR88Szwo5bo51i/0Il7lOLgPftEnc5uvuCRdXWTisJxiEQixA3
	a69NYbhiVh/qG6EZUxWf5esLgHhLWZbuuGZThHJNthEj1OdVojaAhHImb3wPXHhIKSnL4+NQcwb
	sBvKFoseum/v40YVipRg9nKtFGWvlV7i0Ziz6zdAa7dJUUbFt+rtaIW8LGkl07No89APagl1Dws
	qIHlgQXVopV2vFvrq9BYbGP50md9r+sMl3hrTE0hHhimz57NkKSiki6WdpOaduVx7kh4VZyI8X+
	XQ0vmBFMJqKpYFn+QklApX0Q44PL0mgB7Zj6cXmL5aKxGZnq+uvEEyi4UwvdKgwhtsr9WCik6cr
	gZooxqfJaipWlQ+HO5byJqVAi35wmutl/54SoLPo6LiLIKjBOuGVy5gVJuFB4QyFtPmNcdEiOO/
	+/ny7mgo3hV5ButNzICAeXN0d56lpT9yYJGVYal4HV0py0qpTBw=
X-Received: by 2002:a17:90b:52cc:b0:3bb:74d4:63fe with SMTP id 98e67ed59e1d1-3bbbbad09b3mr19035649a91.62.1798556798890;
        Tue, 29 Dec 2026 07:06:38 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:38 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 27/29] dmaengine: pl330: route callbacks via channel BH
Date: Tue, 29 Dec 2026 07:03:59 -0800
Message-ID: <b417953298a9e3a3da429a9fc1cc6d7e7866cebf.1798555165.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798555165.git.allen.lkml@gmail.com>
References: <cover.1798555165.git.allen.lkml@gmail.com>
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

Convert the per-channel tasklet to dmaengine_*_bh while keeping the
controller tasklet for non-callback events.

Initialize the channel BH once at probe time, alongside the other
per-channel state, rather than in pl330_alloc_chan_resources(). Unlike
tasklet_setup(), dmaengine_init_bh() must not be called again on an
already initialized channel, and a channel can be released and
re-requested many times. pl330_free_chan_resources() still drains the BH
when the channel is released.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
---
 drivers/dma/pl330.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/dma/pl330.c b/drivers/dma/pl330.c
index c2d0b473b8f48..65aadb5428ecc 100644
--- a/drivers/dma/pl330.c
+++ b/drivers/dma/pl330.c
@@ -417,9 +417,6 @@ enum desc_status {
 };
 
 struct dma_pl330_chan {
-	/* Schedule desc completion */
-	struct tasklet_struct task;
-
 	/* DMA-Engine Channel */
 	struct dma_chan chan;
 
@@ -1575,7 +1572,7 @@ static void dma_pl330_rqcb(struct dma_pl330_desc *desc, enum pl330_op_err err)
 
 	spin_unlock_irqrestore(&pch->lock, flags);
 
-	tasklet_schedule(&pch->task);
+	dmaengine_schedule_bh(&pch->chan);
 }
 
 static void pl330_dotask(struct tasklet_struct *t)
@@ -2061,14 +2058,15 @@ static inline void fill_queue(struct dma_pl330_chan *pch)
 			desc->status = DONE;
 			dev_err(pch->dmac->ddma.dev, "%s:%d Bad Desc(%d)\n",
 					__func__, __LINE__, desc->txd.cookie);
-			tasklet_schedule(&pch->task);
+			dmaengine_schedule_bh(&pch->chan);
 		}
 	}
 }
 
-static void pl330_tasklet(struct tasklet_struct *t)
+static void pl330_tasklet(struct dma_chan *chan)
 {
-	struct dma_pl330_chan *pch = from_tasklet(pch, t, task);
+	struct dma_pl330_chan *pch = container_of(chan, struct dma_pl330_chan,
+						  chan);
 	struct dma_pl330_desc *desc, *_dt;
 	unsigned long flags;
 	bool power_down = false;
@@ -2174,8 +2172,6 @@ static int pl330_alloc_chan_resources(struct dma_chan *chan)
 		return -ENOMEM;
 	}
 
-	tasklet_setup(&pch->task, pl330_tasklet);
-
 	spin_unlock_irqrestore(&pl330->lock, flags);
 
 	return 1;
@@ -2355,7 +2351,7 @@ static void pl330_free_chan_resources(struct dma_chan *chan)
 	struct pl330_dmac *pl330 = pch->dmac;
 	unsigned long flags;
 
-	tasklet_kill(&pch->task);
+	dmaengine_kill_bh(&pch->chan);
 
 	pm_runtime_get_sync(pch->dmac->ddma.dev);
 	spin_lock_irqsave(&pl330->lock, flags);
@@ -2491,7 +2487,7 @@ static void pl330_issue_pending(struct dma_chan *chan)
 	list_splice_tail_init(&pch->submitted_list, &pch->work_list);
 	spin_unlock_irqrestore(&pch->lock, flags);
 
-	pl330_tasklet(&pch->task);
+	pl330_tasklet(&pch->chan);
 }
 
 /*
@@ -3121,6 +3117,7 @@ pl330_probe(struct amba_device *adev, const struct amba_id *id)
 		pch->chan.device = pd;
 		pch->dmac = pl330;
 		pch->dir = DMA_NONE;
+		dmaengine_init_bh(&pch->chan, pl330_tasklet);
 
 		/* Add the channel to the DMAC list */
 		list_add_tail(&pch->chan.device_node, &pd->channels);
-- 
2.43.0

