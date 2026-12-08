Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743369;
	b=HgNBes+zlpfWJZU9xME+TcxGAA4jSV0NJnutBODNv5LCvUuoIG75vxXkZQbEmq/TQ9mz
	 BD193ffV36hk84Fs2r8nK0OS41DmvsoMY4xuttyT1gyO1siJOsOys+vWfb2SwOw2a6sK+
	 prYFmKhNVruW/bfO111FlaVfH1O4Ycu9Pl39uEgnTxnHRNEhW/OlCADMw+ELyJ2XghJ2l
	 KWA9gkofXOaMjHnUsDWWRF/MI/FMqFPor7G9Hy9pMKff9EGkmL+fDZe9GvtfFS//trrUk
	 4tyPTmIvAqvaED62FcdfytqPOadwA82+rmbLSTa3ZNexg4sXQI2WBXmad4K1/+29FEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vxxCG52ZvLoQ3HIfoyHOWfrR9l1FAbQ5NDsOInNcvGQ=;
	b=g7PhVeeKmfu1ceoWCt1hmchKIRBYPRJCw6c4AvVgmzlSEEDUdO5lZF/P6cTwrfuPhqr7
	 yjEFBVOUyqOgHr2hhSb/Cz8yNsAICwtez9taFGObY68Gj50cvMon9eBjH2E4EFCBhJobt
	 ibHBhkQnlsgY3zXmumVhGm3JSjo5vg3iZr3xi1N6IdKlKFph1/0XhKlGMdx7AFX3ezQQo
	 6xMeuBOc194nMlRCFSCxVUJe/0QKzQsjEuFulbGqe1LouiJaOp13iqzUEn5Sg8r6FATNT
	 Bp6zx8x3Hglr8d+r2lZqrMsLOAeCjwTsG2nnN2mgAXDZdo73S5bwlNylIIxKfCCkoBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pdi5Ot7U;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DB060A2635
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6DB060A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pdi5Ot7U
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cded697ba49so397674a12.1
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743368; x=1797348168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vxxCG52ZvLoQ3HIfoyHOWfrR9l1FAbQ5NDsOInNcvGQ=;
        b=Pdi5Ot7Uxzl29JAuP/KWQvNkdOylV9SDRGtv27cLYxuhB/P5HFSpLNOdtPWbR6zuOv
         5xfaIKLCNkz1y9MONiKgZdqMBZvkYX7QjG7J6bPu+645u+cKcpRIWrBK6KKFibBrHAaV
         R1svuds8M3MRIQaL2IOdfOmJH9a4DnwOSiOWhCZlJGeD5FtBWh6tqdHNfmle7mJR7XBG
         b5Y/T7bQDAqmbg/xqp4l28s/yZqcQXFHKPjBD73f2iL29YwcFRJZerH6fb3pzNdoYSdt
         I8mKj9/5N5pEe8+KOo/3+/wXTWrGFN16vNJwj2AhbJgp7/MofnCDjhmY7xUpF6XByURs
         HgPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743368; x=1797348168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vxxCG52ZvLoQ3HIfoyHOWfrR9l1FAbQ5NDsOInNcvGQ=;
        b=HT+a8cEreeJ+R5ZEBTHMaig0TMOXOlg+wehsEBaDI0KXXYFKZwXAed0HwZNCtBjwVL
         1uTgnX/7wfyhfPG1zKDISKRe+XAdCn4f+Jj0gUc/i5Z5lEN/BKgnyPVFefZcHWeRVKgg
         rs3VhVg+Oea9doWG8RDYniRIs1JbDpO0zJ6jXG0Z8kVJX9T7AS18M2noiZzSvhzUQyBn
         JD2BcSxQCKboMjkw3MYPzoXSctfZhWqpxrifNWrJKkGcw8/1iaDflwHBw3hVg1jFCq1m
         nF+kVYtlQLaI7fo9SMDal0DFdXAizsxXT3T6HMvEuFEAOaXPTuHVhhRHBr00IvLj6sUz
         6Bmw==
X-Forwarded-Encrypted: i=1; AL+hErEng6DJEelkWt3hwyjHI6Jp6JfOlwHOJ9EL5/hEGE+jwclCwhPQxUl7nm2MAu/OXBSyQvbL+zFl6gw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyzVB/KFiEgzIyVDOeCQlWZenyISEG21zjTjDlIY5qgqp12qc4
	yU/rY5W/5N/uBla+1G6PDngw3LQXtlk6VanDEODQcIFQRD57y79A+5Nd
X-Gm-Gg: AZFdTZfAyOymKwDQlyiH7bAgQzMdvi2KHblxW7hR1YKhnSNtcVokXoSUxeyqU553ULs
	P30QC7zKO4evblvWORoSTaFPPMYwCOWevlkTjJQSEEIdDBpnjESuupXZpGpOOnEyd0o0vfN3q5t
	FznHKeWyvjNSa+ywnVqq2Nvq/6s5sUfmxJo6r7dMr6LutWoLTtcPk3NDoJ7yPSuTCrqaFIPEojn
	XWsyTXSKwa9+FGraQuDNWLtiqw0z4GwLSPfvo6M1IildRa2sII6YE27oPqSSYLfHHSf/EJzZyO0
	H7iwQQfWXYI9gW1JE/Gi+CNnrlHhNMhjcuXdzYKTHu/JF0SGjWUHavLVmiojzLwWmW4ue10mMXX
	1gNcjziSptfqwyl6MgqR6GicEBeXdUFUmZBah5qNi5NdeMy2UShLWzk4b3N7O6uiXkJXvUdFooo
	M6ArYivKkkfcOPB9aAY8KwdqEG7EHmIcIoYTARxFRjguTOqLo3CrLkstMv5FbUNtxR40jvp6UxM
	xGzpgjIM622PTzcB6sjgk/LZsJOiwsAySvihSTAFuXIHI8vzWQyL/JYO9XoWLknFHwOGy8Tmm9h
	wnzavV1XLPzPRNPNsEJ7q6VoGgfwExs=
X-Received: by 2002:a17:90b:3806:b0:3b5:7d1d:8829 with SMTP id 98e67ed59e1d1-3b5e06dd68dmr13397956a91.52.1796743367907;
        Tue, 08 Dec 2026 07:22:47 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:47 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 27/30] dmaengine: pl330: route callbacks via channel BH
Date: Tue,  8 Dec 2026 07:19:44 -0800
Message-ID: <7d972cfda969b7255c9b4cf7e9b1b6b5c3e84535.1796741956.git.allen.lkml@gmail.com>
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

