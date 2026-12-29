Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556754;
	b=RO/JIlmmmin4KOx9Wm5qRrKxTguUR55Tsp4345Lbr8SNSI4IHLUqcjMhJubD05Vf0qVS
	 8d7nqDu5upO+gAP+xzYIe9JXkOz0KKybLzk99zZ6xe+fglPOWSf5stPIF0aezgnGmeZke
	 DOi3DZwbQP5dl0kNV0Ec/9YxONWozuTXv7/i41gjbT6jOMlFoq3K7fYPS4zmDnsYD0WDo
	 7TsYTX0Ftm4VSLfJ48TjjqiBkNlV8+EvGqiQ7fjiTmiAaKEGuH+ltNgsLFX0/RniMzrRE
	 zWnPXZEpvATfPTe+LTDRVG2tuPmhM3vsJ3cPx/WvIG9egSsx3nd2W+wYFraRVM/YUiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m8YDmmOuRCcdlj0K1OOLw+H8hEqdIND13W4zqVe8y10=;
	b=U93EAoMoLc3eLq8C7MRCLFeO9zRcG8gg9Hjj3jsw+YVH5I5/opHh++2l/WEKSJDCml7M
	 34X2wNXIDiYNqgXecxBpYqjJoOCtafLPJw485atb39nN8YzpIrhkTU01B0aVwEH5QFLbT
	 6h8YGOVzQ82Dp+GwZ3EMDzkLTFMtO20n4S7inReVewCAdfidthtjGyEuI/dKgSzxOs/4U
	 HFfBiXPPy5s/Kt4BvT1PK7KK6gAmcOmeycvjspJqZayvOQFyNLmAVQeNO7oG0kvLD8twf
	 ms9RvS/yYMSRxG+da+I2pXIZAzfOO8DwNEVAMOHwyFKulptL6uVbi6eos6yi/tIUnhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SVURmt7/";
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AE2606A685
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0AE2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVURmt7/
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso3996797a91.2
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:05:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556753; x=1799161553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m8YDmmOuRCcdlj0K1OOLw+H8hEqdIND13W4zqVe8y10=;
        b=SVURmt7/vCpYO8Xz4L2G8ppKWe2nUwCarWq+XTdmhiSy/40dSj76lMgjXZDpy+UnHe
         z9qjwqrSkmoPPnu7x0lnBRQb3QZCvzsBSp/FOLtKkfy2l6XzmP3vbe58vJuVVKw9Ehkk
         GKJhNcUUICpu2N1cw8DONDrir30gJSq7FRmHXCjqYESPYhPspdyi/G35FQ3OqWeH9GdH
         Ug/pqOim4TcXL6zciz1+SNhymxHNFFKzA4TvukpB1VW5VtthkEcklvcN+yUWoRL+90dR
         2HNYzrljaQCj7FQ4cUfDi7tkANts70EX6kURux0dPY+DeFPxkXdCJmuMYdbYLDBmMzDp
         tPTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556753; x=1799161553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m8YDmmOuRCcdlj0K1OOLw+H8hEqdIND13W4zqVe8y10=;
        b=iucTnMwtt5xvecldDKNHP8LdIuoJ7Xb7JQsKzP5FhiqTLG6qA43qY/+++YEa7oR0ho
         dY8JpcrH0vFMPtN+DqzKly3TiQXra8JJwu8ZfSAAqQ8C/2YeSNvMYBGea+SNk0YPPHY2
         XVpCJDg3c10hZyfz4Ah6vuk7DadPHrYmp4mgIkKOx/uFfATmNLJx2dqPxkWkTXYSDw57
         MA6V+ws8OpWnBmMgHGRZMM683egpk2txQu7EQkp5n22EVf6p7USD+dHyRPht4xAR6Bdv
         vM0UbNeG3L9zdNC3en3NCb/hU03A2ayLLb7coZDTJEDMah3COS4WmPZp3fODcfLKGsef
         tDxg==
X-Forwarded-Encrypted: i=1; AL+hErGkA5Etfo8tHm/2CxninO2jSnfYOblaPorEJj57pz9Q+qsn9LPCLxysw9FTL/2nyxKGxT7PI3JDqmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEVI3osOKel3YuQVaUt6+ia4pcYAQzWEonDr+iAbAyoW72QQP0
	Ims3yvRPYu9tKhp2yPmdTCjM4SzzdRabZ1ZRy70rhmcZUeLsxXv++2s5
X-Gm-Gg: AZFdTZfgIJUuH5YX0TAMkj0Tt9MHZLy5yiO6vp7KVHFiooXyxLk7uqjvBrQQtxFvVbq
	g9rxOizwq9u2FLAPbcil9KKcn4dQlJzwqoilGrBvlQoBESdgOxJnRRevG6PTQgvlIhWmQ3J5Lv+
	yOWP2404J/dv84F4vzVVE0xLdh2lSV+TS9lV8Ti24lt2UdKaPgDGrjR2nT2iLtX/teHRnR5Ru9h
	U25jRlFlFtJMVjHU3dKnJh1fae4cQzjDxFapGSSSH/eQee43216kX9kXu45iES9OZW7oyXi5Zf8
	+f1k0IdcBe5QYRHPFi+ZSHGOx6THSxyvjM1UKQCUETCyDRUBKsx530yP8HhB0eSIB9JQg/8SQMM
	nZ514Ik241I1Pal4vp0rFqSXvPQfqIm5g+0VJMT2FuxXiG5MSmJNmMcnIAL7WAjtVF20eEgutmG
	/xAOvbJb8M5IQWPAjxi6LgolJy5URLGnvr38bXDFXISRZwgwAz/aEqgOmlc9WFs4UcxTpQ1EqGK
	iuWMoW0JYE/9/QbM+mRfAN+TIue/BwtB/wvJ+lIWqiSK+TU2AiUIJMualVPyvz366uwNOPdV+wX
	8D7/087qjH7AITZOwAxelAuv9dYbjYrZ2u+ZJNB3r97+xRnNuLM=
X-Received: by 2002:a17:90b:4d0b:b0:3b8:adaf:db13 with SMTP id 98e67ed59e1d1-3bbbb6b5841mr18468233a91.30.1798556753096;
        Tue, 29 Dec 2026 07:05:53 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:52 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 11/29] dmaengine: mmp_pdma: replace per-chan tasklet with dmaengine BH
Date: Tue, 29 Dec 2026 07:03:43 -0800
Message-ID: <dc45d7bcfedb66c827c0cea3515379b603c831e2.1798555165.git.allen.lkml@gmail.com>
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

Replace the per-channel tasklet with the shared dmaengine BH helper.
The handler continues to run in softirq context while dmaengine owns
the common scheduling and teardown mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/mmp_pdma.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/mmp_pdma.c b/drivers/dma/mmp_pdma.c
index 8abd24e2ffc74..1ffe9d2ea8979 100644
--- a/drivers/dma/mmp_pdma.c
+++ b/drivers/dma/mmp_pdma.c
@@ -115,7 +115,6 @@ struct mmp_pdma_chan {
 						 * is in cyclic mode */
 
 	/* channel's basic info */
-	struct tasklet_struct tasklet;
 	u32 dcmd;
 	u32 drcmr;
 	u32 dev_addr;
@@ -373,7 +372,7 @@ static irqreturn_t mmp_pdma_chan_handler(int irq, void *dev_id)
 	if (clear_chan_irq(phy) != 0)
 		return IRQ_NONE;
 
-	tasklet_schedule(&phy->vchan->tasklet);
+	dmaengine_schedule_bh(&phy->vchan->chan);
 	return IRQ_HANDLED;
 }
 
@@ -1045,13 +1044,11 @@ static void mmp_pdma_issue_pending(struct dma_chan *dchan)
 }
 
 /*
- * dma_do_tasklet
- * Do call back
- * Start pending list
+ * dma_do_tasklet - BH worker to process completions and kick pending work
  */
-static void dma_do_tasklet(struct tasklet_struct *t)
+static void dma_do_tasklet(struct dma_chan *c)
 {
-	struct mmp_pdma_chan *chan = from_tasklet(chan, t, tasklet);
+	struct mmp_pdma_chan *chan = to_mmp_pdma_chan(c);
 	struct mmp_pdma_desc_sw *desc, *_desc;
 	LIST_HEAD(chain_cleanup);
 	unsigned long flags;
@@ -1168,7 +1165,7 @@ static int mmp_pdma_chan_init(struct mmp_pdma_device *pdev, int idx, int irq)
 	spin_lock_init(&chan->desc_lock);
 	chan->dev = pdev->dev;
 	chan->chan.device = &pdev->device;
-	tasklet_setup(&chan->tasklet, dma_do_tasklet);
+	dmaengine_init_bh(&chan->chan, dma_do_tasklet);
 	INIT_LIST_HEAD(&chan->chain_pending);
 	INIT_LIST_HEAD(&chan->chain_running);
 
-- 
2.43.0

