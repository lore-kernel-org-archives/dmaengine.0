Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556775;
	b=zPwytU7WbsIKpUdLx4QqKe+6rj7i4v9vk3Pv9mfZDFNaTDJH8gcwop1Uk9FJfwgI8DeS
	 h1SMFckY1YCCrAezpDmEQ9l0Bls3/UmbWBsb6abVw37OPESdspQfvGzXUwHNJKzwWKjZC
	 wbAqZe4nZfcI7lwimfupr/NwaSt6uWdPCAC3MbGfS4SEkFMt2MP17ku6NFvdP1s5OkJkD
	 WNmYuQ5taMNonDgEjQpgLsCoxmGvUnMAJdpgdRMjAq7tGY50xd7d1awQwpaZNE38ZnxIl
	 CmCzcJEK9iEhsI0iQhj3kUgMr9WvQQocVYH0v9wejU5EfJgv/t/5k+eyaF+zN1pVh/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A39fOGXZ+cdLlEFHrAKDjhiZwyrJwURCxJ/+bX+wYb8=;
	b=BF0llqQfL4aGv+PRQQ4jl3TyW6W9m9pYR1NQkorY30IVpQpqT1BBjTsFmAtliwpMtOXI
	 QR4JoMT07T+7gSpZbHfsWAV9Xe4A6eSJk2mySxNQyf/ml+UipZmx+DZBZlsZ5RPP4AKwj
	 RxPwLjtHxYe+S5e8EiFwi5xtb3ym+cp290pPHbsf3r3xDILg1n1uVRRwgukYR0uUj8kPV
	 rO7u52yU+8JPlYdD3go4PRDN61IEt+y8mKyjmKFmYYzuGCfuJpKAzvGFfaLzaP5bHCy98
	 yvE2FWO7Lo8QOVHQuVWydAuINRXTSazCHTmen6WtrdOPqoCR6/uiJTSffoLwdqqFjsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nngUnkVa;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A18606A684
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34A18606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nngUnkVa
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f843a0e381so5255275ad.3
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:06:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556775; x=1799161575; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A39fOGXZ+cdLlEFHrAKDjhiZwyrJwURCxJ/+bX+wYb8=;
        b=nngUnkVaUmQv1rSqbYPWcYkYFcWl3hfvPIXCqXaLwL5EdWsGL+L99pmsq+Bewm+YZx
         K+40sz9ye5UPwDMsBLNAoOLCL7GhCPy03hJqmV8jfOfPydp/pu+0awwgyz/PzKIZBYcb
         fXDUaLqczBT3TCKmlx5S6sco7jyY07hg8hHCc9EIJmBdn/UyV6o4jB6caWHCCm09nP9i
         gG2yZQlbtsSx8aD5S9gsS2tnPhVDDEBletHFYKA1dAL7TV7ux6qsWwoQwEsirupG6qHz
         Xq0w06sff++a7T8qAbIdpJBcwTw/E6WNy3cIDet7TRLETI7hTNNWIE+0SZhLqwux0nbD
         ilXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556775; x=1799161575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A39fOGXZ+cdLlEFHrAKDjhiZwyrJwURCxJ/+bX+wYb8=;
        b=Ru2fP8nm5MP0XmMJ8VtOFaFsdAInSkGz2BZkmmbj3Z/xEXwvuR6JtYk3yD/wPe5ik4
         O6uzUaEqxUUGiuDDIV0XY26DPXb0h8gr0oO47G6G/HbUz89mP83ucolBtlHZbO7346DK
         ZNCj1VrYYFIrafL7Vxh9rFe47v/C7x+enNf+TrMa2jR8l9WJeDDMalZcvwOPRVz2O71c
         /DuJEST3/qXv13ZhuQAPuH/hD7/04dKPx6XuBf/P4j4JHG9FLFgnCUZhZjQ72PaU7elS
         kA/Pxa9OOtbcZkBz9S5QWtn1z2BTVIsU79Ylf9w0wgUP/TghYyt+EKERXuBwL0UFDVJZ
         ZhHg==
X-Forwarded-Encrypted: i=1; AL+hErF4KKwehXvRskx0DCvzi8fpzG5SFfDXCt6A/+eK/JPeEfrYjA99qN/M9z5iuan9JnlJ/F8kDiFkb2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGljtjbjwmDkCxIuP+Xnv9FdAUiKEuPMtdoJbyLAdVvmRwYK9Tr
	IRXiXCPd9b8jktgby3lxaNMEkWkrORbetz1TjTN/qZHC8OgYEwNIIYrK
X-Gm-Gg: AZFdTZfVFYKLat742YAGiARslMcpELEZTu34JrLUqXSYFCR0IGsMRTu8bcS9gmyXmgB
	WsEP8nNkAw08xmpkMx/FWhahTOv0UDMIogj/LZLZe7I4fJpAIUmjFmzZpPRL2lOGh6UsVpawKwD
	sASYwcdAeLrcZPwxyPURwBVQz68IO2J3brH1mmotTG+kMKvlayt9HYa96gebBR+Fp5QAsAV0Oan
	uIoWSXN9zsdRW4xPTlzC2C4aH+K8oWBXYZt2l9iEfAwiop8W0atbNEGte5DiWm6Y5PfVbja4KEw
	dfCVtWlEF/9mHWFV7eTEn2AWjKpT42AoQlI/w9ICVy/nSPrCEw8uueuDOUVYiA7cvSuADY1Pug5
	lqJBJ4mflLx1zZqMd5ihOA9N5LadxuAEuDJ1CgAZDS/DDkW0d2247lpz8lheVzfUkWkgrL78fvo
	l2DJ6TdD44o8EIRUTm+U5f9h4ReqEpQYR33Ur7Xq2fPGkzWh436FKjTbZ3v8TcB1tZH8CAZuogs
	Hw7EMzfayrWwNb8u491d80GWrMZP0xX8Bu/N4d1r+FR1aic9PF8bu1o2Qs2BmMXmFkTGgARQqCX
	DA7fYUS3Fy8DgsVgFgSl+XP9VgDxS9I4fkM2vlwaCv0q6uqzXs8=
X-Received: by 2002:a17:90b:2547:b0:3bb:8582:d37 with SMTP id 98e67ed59e1d1-3bbbb44de22mr17295792a91.19.1798556774534;
        Tue, 29 Dec 2026 07:06:14 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:14 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v6 18/29] dmaengine: ste_dma40: convert per-channel tasklet to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:50 -0800
Message-ID: <f68dbe6bf5ef77511414b43dd9edd9cf3efe3464.1798555165.git.allen.lkml@gmail.com>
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
Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/ste_dma40.c | 29 +++++++++++++----------------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/drivers/dma/ste_dma40.c b/drivers/dma/ste_dma40.c
index 20803432eb0f1..c36d5d072c7d2 100644
--- a/drivers/dma/ste_dma40.c
+++ b/drivers/dma/ste_dma40.c
@@ -462,13 +462,11 @@ struct d40_base;
  * @lock: A spinlock to protect this struct.
  * @log_num: The logical number, if any of this channel.
  * @pending_tx: The number of pending transfers. Used between interrupt handler
- * and tasklet.
+ * and bottom half.
  * @busy: Set to true when transfer is ongoing on this channel.
  * @phy_chan: Pointer to physical channel which this instance runs on. If this
  * point is NULL, then the channel is not allocated.
  * @chan: DMA engine handle.
- * @tasklet: Tasklet that gets scheduled from interrupt context to complete a
- * transfer and call client callback.
  * @client: Cliented owned descriptor list.
  * @pending_queue: Submitted jobs, to be issued by issue_pending()
  * @active: Active descriptor.
@@ -495,7 +493,6 @@ struct d40_chan {
 	bool				 busy;
 	struct d40_phy_res		*phy_chan;
 	struct dma_chan			 chan;
-	struct tasklet_struct		 tasklet;
 	struct list_head		 client;
 	struct list_head		 pending_queue;
 	struct list_head		 active;
@@ -1659,7 +1656,7 @@ static struct d40_desc *d40_queue_start(struct d40_chan *d40c)
 					d40c->pending_tx++;
 					d40d = d40_first_queued(d40c);
 				} while (d40d);
-				tasklet_schedule(&d40c->tasklet);
+				dmaengine_schedule_bh(&d40c->chan);
 				return ERR_PTR(err);
 			}
 			d40c->busy = true;
@@ -1683,7 +1680,7 @@ static struct d40_desc *d40_queue_start(struct d40_chan *d40c)
 			d40c->pending_tx++;
 			d40c->busy = false;
 			d40_transfer_runtime_put(d40c->base);
-			tasklet_schedule(&d40c->tasklet);
+			dmaengine_schedule_bh(&d40c->chan);
 			return ERR_PTR(err);
 		}
 	}
@@ -1743,13 +1740,13 @@ static void dma_tc_handle(struct d40_chan *d40c)
 	}
 
 	d40c->pending_tx += callbacks;
-	tasklet_schedule(&d40c->tasklet);
+	dmaengine_schedule_bh(&d40c->chan);
 
 }
 
-static void dma_tasklet(struct tasklet_struct *t)
+static void dma_tasklet(struct dma_chan *chan)
 {
-	struct d40_chan *d40c = from_tasklet(d40c, t, tasklet);
+	struct d40_chan *d40c = container_of(chan, struct d40_chan, chan);
 	struct d40_desc *d40d;
 	unsigned long flags;
 	bool callback_active;
@@ -1799,7 +1796,7 @@ static void dma_tasklet(struct tasklet_struct *t)
 	d40c->pending_tx--;
 
 	if (d40c->pending_tx)
-		tasklet_schedule(&d40c->tasklet);
+		dmaengine_schedule_bh(&d40c->chan);
 
 	spin_unlock_irqrestore(&d40c->lock, flags);
 
@@ -3105,14 +3102,14 @@ static void d40_chan_init(struct d40_base *base, struct dma_device *dma,
 		INIT_LIST_HEAD(&d40c->client);
 		INIT_LIST_HEAD(&d40c->prepare_queue);
 
-		tasklet_setup(&d40c->tasklet, dma_tasklet);
+		dmaengine_init_bh(&d40c->chan, dma_tasklet);
 
 		list_add_tail(&d40c->chan.device_node,
 			      &dma->channels);
 	}
 }
 
-static void d40_kill_tasklets(void *data)
+static void d40_kill_bh(void *data)
 {
 	struct dma_device *dma = data;
 	struct d40_chan *d40c;
@@ -3120,7 +3117,7 @@ static void d40_kill_tasklets(void *data)
 
 	list_for_each_entry(chan, &dma->channels, device_node) {
 		d40c = container_of(chan, struct d40_chan, chan);
-		tasklet_kill(&d40c->tasklet);
+		dmaengine_kill_bh(&d40c->chan);
 	}
 }
 
@@ -3170,7 +3167,7 @@ static int d40_dmaengine_init(struct d40_base *base,
 
 	d40_ops_init(base, &base->dma_slave);
 
-	err = devm_add_action(base->dev, d40_kill_tasklets,
+	err = devm_add_action(base->dev, d40_kill_bh,
 			      &base->dma_slave);
 	if (err)
 		goto exit;
@@ -3190,7 +3187,7 @@ static int d40_dmaengine_init(struct d40_base *base,
 
 	d40_ops_init(base, &base->dma_memcpy);
 
-	err = devm_add_action(base->dev, d40_kill_tasklets,
+	err = devm_add_action(base->dev, d40_kill_bh,
 			      &base->dma_memcpy);
 	if (err)
 		goto exit;
@@ -3213,7 +3210,7 @@ static int d40_dmaengine_init(struct d40_base *base,
 
 	d40_ops_init(base, &base->dma_both);
 
-	err = devm_add_action(base->dev, d40_kill_tasklets,
+	err = devm_add_action(base->dev, d40_kill_bh,
 			      &base->dma_both);
 	if (err)
 		goto exit;
-- 
2.43.0

