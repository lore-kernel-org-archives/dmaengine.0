Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743344;
	b=guw4djDZ8zCgGDMRRYrW271PkpMzJrAVwF1H6EfmitSG4pN4KmYHSSovRsCV8tHzpTZU
	 PGyK7NgdWno3hn4GUDlknI3IObEDiJXQ3STZdy4ZOgRuyz4pAszLrd2iscAkPyFW5nqZe
	 W0+aVoom2HOuldM2Ew3XhYGD6ElUBMBwSExjlOLxZPKzts51CxcIR9d+WkSTORmkWHChh
	 tCpm/3qLFMtTtvfb2as3TxMeEf57Du4TYvcUqRDJoQ2PoB/d6x0glRv30QVqyjpm73/Ra
	 3juYKNZ/ms0Qr0N64zOpR3uspGarnZR4l65L/jKCYULDD02EJctaPODSnohyRpp7S/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UwP+usGk9fGw9FLVdOUBZYmqL3atM/O2+JDQtQvoq7w=;
	b=mlTQYQuKIQVJgrM/AR8k+PQ+VrIsebKkAj1l98DHqMQLnM0UMXV7b/YRfGLmRxN6nnf4
	 1GTtTPY54yPR2L3NjoB9zsisSWBC6UNqBDbZSeyyF3GmpJU8ibbC/agm5XKFs/xLxrurp
	 K8nCmII5sLSZKxdvYpgL8NoSCIPTdgJPX3Ck5kPNmOXVpOWbD1PqC2JIMxSL3ghcoCGai
	 3UkK4pqrskH8zUZ4basNx3GQ9TSLC5YeoEUK2CHiJrKE0FOblHq5yhpaWdsRjUlzDCXpn
	 vu3rTfCC6sXZH/djFi1JTOz8baEkoBVOp4MZjjJMfHA+6HcUyBGXXGOUZe2bIfs9DXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QkzbIkbX;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A956606A690
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A956606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QkzbIkbX
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cd69954c755so3840588a12.3
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743343; x=1797348143; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UwP+usGk9fGw9FLVdOUBZYmqL3atM/O2+JDQtQvoq7w=;
        b=QkzbIkbXybNhkvqcSLytpJKNc9ijh1cIw7a1fOIFkqIbqMUySA/XuXGxj5WLS4uQkE
         l2whDDTUstN0Wo1jhLuxhmPgIPn6yjCG73wu6zRGfw+jjh4S65u5yYVIO8cDH9HvT1Qi
         ewjiheISs+vbsk6sMiI6KY1xYz8ZQR9PELUqZtmcxLXHPYMPJPkowyTo7cSI10kF8gqP
         NJOAXiHikUTMFbTiFRVusPSeCwkts/EeVj4w+YIcGsFwZRd9enPW6H+4EG2db6fwGopu
         g2qygqheOPoEeqnknQ3dfQ6LE/gvjuC4T/tvdt7tzQrGE97oY6l0I9j2Et/X8tttoZdJ
         swow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743343; x=1797348143;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UwP+usGk9fGw9FLVdOUBZYmqL3atM/O2+JDQtQvoq7w=;
        b=Pp8u1HNCQPEo0hbdSk0RDhtYdSPqjli/weaN/wnjlH5wAygdyjSgaKFGfeQK+hridZ
         7KzYeqDy8AVwnu1GqEeBIgCHkq3+i5eBB/ZRkc3h7ktxzi1wDC87EQHPF0DNsqNBgIOr
         QExvFnhHOf7j7qb/sJWUnL9obSVVcFiNIDVrVonU1kDoIBqtv9iA74ENenBK+Kjpal4N
         tjydsBJEg2B9G8bZN7xir3TbqNgEs8jchuDma/4FpPhjMzIERTZQrQjCgvFTFV+RXJYT
         v+jvyNcYiOpdGJrSQVtrI5RVOZbtd5vC58eVqULZfqcmIbaV3lipocRVU0KmdhsGqSCn
         X0kw==
X-Forwarded-Encrypted: i=1; AL+hErH1BvHmplIVMdwFjIwBi5eF52ZljMT3xFSLlEWHqZv4MxLlknw6QMotrP1wbWvQvSiBP1rrmyT1yEE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9tt9VWAm/znJHUFLnPNH03lY0WnIi8XWVTFqwOUI+NhDkqF6O
	/Y44i4fNTUWerHJZjwewVQ2Bvm645E41XUeC1WvW+wmas434WurET/yivW+RAA==
X-Gm-Gg: AZFdTZeHEcqbEI3QlRxNS+MwxedmkukVOrejNLW2LD5H68DxdzaKod55fjF3mKaow5n
	efs3e3GOpPgm1PZbiqDRlAM9ajl/T9sXAkHpKXHGQA4i1Milw7WCoH8ne40zFfSFMCZHBFa1O2I
	Fm77GwNaUbQKyePJJkhzEsk3uIg4nl3H/xwGUMOPuOTZejFnY8oHIKcbouaEto1jAsOqkKnNmuV
	52LfCfSERhiQRzxxJtIAjwTkT5VrHjZF1HFnHj8dlQmNpMGg6ChvMbhrvIwfUCB2byU2o87CoLX
	qSpwEJcDBlRPdr2svxhJCra0yjeoNAZgNJgumkX81pk1mXkQaEemRA2A+73hI2cIUqHpto8aeJu
	JoK2p2Hzioz5yOS9R6zoJVLUKUNd+u6BDFixfbJh9WiJT5p0CzQ1Io+KnRC0uc8T/Wx43FCQEJq
	oS0uqHI9FDT5s/FrXcLuJbycBPPL7KoCYGmPCc9y32DZxroOepNbHgfEAOf1AsqvJGMuiGyqKoq
	9YPCJM6jZk4LNZ0LakMP30BD3+dDAujwN6pdUrVZNYS5M28H4Klg8kp6rKr599s7r4T78tb+9MR
	bCnn6qtxbZHu+rY6W1z94dh6ify82rU=
X-Received: by 2002:a17:90b:54c3:b0:3b0:ae41:2706 with SMTP id 98e67ed59e1d1-3b5e0553c02mr12571194a91.4.1796743343490;
        Tue, 08 Dec 2026 07:22:23 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:23 -0800 (PST)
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
Subject: [PATCH v5 18/30] dmaengine: ste_dma40: convert per-channel tasklet to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:35 -0800
Message-ID: <faa72e707ef94830f227b898bcfdce81fe5e391c.1796741956.git.allen.lkml@gmail.com>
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
Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/ste_dma40.c | 29 +++++++++++++----------------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/drivers/dma/ste_dma40.c b/drivers/dma/ste_dma40.c
index 74dd4cbdc3c0e..b246878d1834a 100644
--- a/drivers/dma/ste_dma40.c
+++ b/drivers/dma/ste_dma40.c
@@ -461,13 +461,11 @@ struct d40_base;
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
@@ -494,7 +492,6 @@ struct d40_chan {
 	bool				 busy;
 	struct d40_phy_res		*phy_chan;
 	struct dma_chan			 chan;
-	struct tasklet_struct		 tasklet;
 	struct list_head		 client;
 	struct list_head		 pending_queue;
 	struct list_head		 active;
@@ -1646,7 +1643,7 @@ static struct d40_desc *d40_queue_start(struct d40_chan *d40c)
 					d40c->pending_tx++;
 					d40d = d40_first_queued(d40c);
 				} while (d40d);
-				tasklet_schedule(&d40c->tasklet);
+				dmaengine_schedule_bh(&d40c->chan);
 				return ERR_PTR(err);
 			}
 			d40c->busy = true;
@@ -1670,7 +1667,7 @@ static struct d40_desc *d40_queue_start(struct d40_chan *d40c)
 			d40c->pending_tx++;
 			d40c->busy = false;
 			pm_runtime_put_autosuspend(d40c->base->dev);
-			tasklet_schedule(&d40c->tasklet);
+			dmaengine_schedule_bh(&d40c->chan);
 			return ERR_PTR(err);
 		}
 	}
@@ -1730,13 +1727,13 @@ static void dma_tc_handle(struct d40_chan *d40c)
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
@@ -1786,7 +1783,7 @@ static void dma_tasklet(struct tasklet_struct *t)
 	d40c->pending_tx--;
 
 	if (d40c->pending_tx)
-		tasklet_schedule(&d40c->tasklet);
+		dmaengine_schedule_bh(&d40c->chan);
 
 	spin_unlock_irqrestore(&d40c->lock, flags);
 
@@ -3076,14 +3073,14 @@ static void __init d40_chan_init(struct d40_base *base, struct dma_device *dma,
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
@@ -3091,7 +3088,7 @@ static void d40_kill_tasklets(void *data)
 
 	list_for_each_entry(chan, &dma->channels, device_node) {
 		d40c = container_of(chan, struct d40_chan, chan);
-		tasklet_kill(&d40c->tasklet);
+		dmaengine_kill_bh(&d40c->chan);
 	}
 }
 
@@ -3141,7 +3138,7 @@ static int __init d40_dmaengine_init(struct d40_base *base,
 
 	d40_ops_init(base, &base->dma_slave);
 
-	err = devm_add_action(base->dev, d40_kill_tasklets,
+	err = devm_add_action(base->dev, d40_kill_bh,
 			      &base->dma_slave);
 	if (err)
 		goto exit;
@@ -3161,7 +3158,7 @@ static int __init d40_dmaengine_init(struct d40_base *base,
 
 	d40_ops_init(base, &base->dma_memcpy);
 
-	err = devm_add_action(base->dev, d40_kill_tasklets,
+	err = devm_add_action(base->dev, d40_kill_bh,
 			      &base->dma_memcpy);
 	if (err)
 		goto exit;
@@ -3184,7 +3181,7 @@ static int __init d40_dmaengine_init(struct d40_base *base,
 
 	d40_ops_init(base, &base->dma_both);
 
-	err = devm_add_action(base->dev, d40_kill_tasklets,
+	err = devm_add_action(base->dev, d40_kill_bh,
 			      &base->dma_both);
 	if (err)
 		goto exit;
-- 
2.43.0

