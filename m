Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743290;
	b=M+2kidxKV7uorHlL9d6rshGundjbFfUwpGsF6NvVKPel38QsyqxY2X0PWm/CmrqovShJ
	 d7Nx9oD1rqMuBrEr4f1AqoD7iLXb4vgcVzV+EwFFLVO65/F8KBhi2POr6hK2zUx1qo/mz
	 4R7GXcJqPKTxft360CqcByveo3XkX5lYtIir7HO4cPKkKhrZu3n1ij3z0VDpd0Xs9iNq2
	 lL5BExO7oGCv019wprIHScIElGmo2nhsQIsgDjH40oJhPoR7DoI58xNa+YCv6FK+jgQJS
	 h13DBuB8RKurSWHYvLsDnfzqQ1UKiz1a/6N5V+Xv5PtYbHDbGOCKAr7CQpzdjzPUy8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H6nQ9wGI0TooE9Zh7k6WhTWw5KGdnUHlIhcv6c0LhxE=;
	b=bKjxxggdv/MKZQFnHFmNo3F6G9euglv27rOeBYkjkTztGAMuJclVU3jvGans60/QFl37
	 Sn5t3OpO2NC0y0aqFmOkkpgRC9/D9Wn1mebVO8uZAybui5Wi/QNLXg6sfx2pao4vdM7xY
	 sYCFyjubO6a3yOguHLguRiuncA2y+E36sLIbpq+hSuwSV5CSojmnugwE4TR1b0eIZYFqL
	 mnElXVBb10wTJGVfNyaNVEpghga6R+F9JpqbiLzYJtd3PYHCsPL6nNJ+1CLmAONRFPjaT
	 Np+OR8e87fJ3kOECCIlkDVPL0/RUwRQmWwmzpGyyrl5lbT8IAIiU0nVHZITQNBVasLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUqnxkPC;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 616E1606A33A
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 616E1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUqnxkPC
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so2741209a91.0
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743289; x=1797348089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H6nQ9wGI0TooE9Zh7k6WhTWw5KGdnUHlIhcv6c0LhxE=;
        b=uUqnxkPCTaQLATp1vDhK9pXAcQjt922greLgAP+PRX2AW2gmdzCIEoHsyR99ImrywT
         Y/xPG5zUZV/9T6qBtWAYT+dDOTtj6HPGuip4+SxwQkuxnXlmXKM4S5psZQxCoNaiGdDx
         eVMaC0ey1K1qlTVaErhsJILd9LKYKJKJ+i4u8L68FmrP49JlKsk6LFaZsoKEeF2MS4Lr
         ZDUXCLpjKtT4yeBkip3Ia36d3O3KlMQLvvmKoSO/3fTGR/To7tbgv86ZioS6f3ZCoHqd
         djX9XacuYca9rebfRez/anohP9YOtXsww/5C/IRCcr81nbefF4W9nEQUBFxNKJtrMWJT
         w40w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743289; x=1797348089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H6nQ9wGI0TooE9Zh7k6WhTWw5KGdnUHlIhcv6c0LhxE=;
        b=rvmuP0i2ktxQOjfkivMeOsbch6U0DfL+yTWCC9dWTPqjzsPZMeQUoLmXaeGDERfu+Q
         fjQmiKfqMMKx7JIjeCWr0sN7+U6VtKYsUTI86lYuXIw6XHUbVXnvMfRXULveY9TymYxR
         Y5btKK7LhNuTy3EPpSpYFjRtHKlXoo849BOzRUqC+/d22cb7FYJh5H2MWzlaxawA6Xu1
         1hNCjvJNyZUxLr+rvOs2grVDWPaSyEnso3zfrEz/tpDYapDMWXqz9lbkkp5ErvsfHXIA
         MHhFYrPVTtzx4jqqjKIw6eyshyodQpvoz6fWdqpW49ZdQQ3C+7TpPslMpmtKWe0jIKmi
         4f2w==
X-Forwarded-Encrypted: i=1; AL+hErGtehVGwo4U/iS9YzCagZpvIQRHVn6tGU2a6WDoDQdYivvZDPLBHZMmi8Ag0S8tlx78MaOJLji6aDk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjevM0bRyk3ShVM8L56STOO5jdQlLTv1/yQp1WXuZRH71Gm+Bx
	AYiDY4rObMt40GeJ0jt7Ztn1bENa0/Qt+6H4NB9ttVaD7Qtf9bweLoQf
X-Gm-Gg: AZFdTZeBMnQWBkCftG2hamTCNbdJdDWnfgmyGnypvywzmQSrjNoHogYad7XZ/tgVMBz
	aLrOnxmUB/jwXOb0I/bs54nSbpnAFfLuUjYyDyQTGY+6Q2tOFF24ZHD13RDudTpOrTftQxyK0Dj
	sMyVIExiqvw3Ri7DFWsB6gOaIGMLUzsCOk8F+05/EjfhyZV2n/MpNpaw0sBhoKLxytp6wUlbMem
	pVHxPotKHrgEZu13+RjM8kjwqt1bWj9sXiXyYGKUSYUGOR4UVzh/c68Lmnqzm3MUglZDCumXVMj
	uDf9I98UOmt906Ny24h0CHJiPDBpd+GdTbyib5JMJm+ORbY1YVh8g8dqoGTPvC664vhF+npaRQf
	u9bJfUsDQzAtImScDntln4zkW2cY69dVklrJCQEDsu5x1f8WfBj2eNCzARwA3X1acnFbLlSxQ67
	+QouIFRon7KPHhHsQbyu2q8JDt/RZCFzBF60RaUsc8VwC6d1L5SPScl/DYwxiMgfpBnSp5ZlRHC
	b31yAm8prXqTubdPFdHK5u3S/w5jtgQarNc2zSoOyt7RHVavPhQh0qnxcAP5MZAyCzj7dSk4sit
	vb8spmf6tu2N2tU5uiQxCTih12oHOAuX5UBP7GQkL09T4bHgSzpH
X-Received: by 2002:a17:90b:1d03:b0:3b3:b5b8:1f43 with SMTP id 98e67ed59e1d1-3b5e06a49ddmr14091825a91.62.1796743288593;
        Tue, 08 Dec 2026 07:21:28 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:28 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 02/30] dmaengine: back channel BH helpers with WQ_BH
Date: Tue,  8 Dec 2026 07:19:19 -0800
Message-ID: <cf2659637c56253aff8afb6cbf2c7e33143aa3a3.1796741955.git.allen.lkml@gmail.com>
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

Replace the tasklet implementation of the channel BH helpers with a
dedicated WQ_BH | WQ_PERCPU workqueue. The public dmaengine_*_bh() API and
its softirq execution context remain unchanged.

Keep the workqueue operations internal to dmaengine.

dmaengine_kill_bh() keeps the semantics of tasklet_kill(): it waits for a
running callback, runs a callback that is still queued, and drops any
re-schedule made meanwhile. tasklet_kill() gets the last part for free,
because it holds TASKLET_STATE_SCHED while it waits. flush_work() does
not: the workqueue clears the pending bit before it runs the callback,
so a callback that re-schedules itself (ste_dma40 and mv_xor do) queues
the work behind the flush barrier, and the work can run again after
dmaengine_kill_bh() has returned and the channel has been freed.

Use disable_work_sync() instead, which cancels a queued instance, waits
for a running one and makes queue_work() a no-op until the work is
enabled again. If an instance was cancelled, run its callback from
dmaengine_kill_bh() with bottom halves disabled, so that completions
already signalled are still delivered, then enable the work again so the
channel can be reused. Being a cancel rather than a flush, this also
avoids the flush dependency warning when dmaengine_kill_bh() is called
from a WQ_MEM_RECLAIM workqueue, for instance through
dmaengine_terminate_sync() in sdhci's completion work.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
---
 drivers/dma/dmaengine.c   | 72 +++++++++++++++++++++++++++++++++------
 include/linux/dmaengine.h | 10 +++---
 2 files changed, 67 insertions(+), 15 deletions(-)

diff --git a/drivers/dma/dmaengine.c b/drivers/dma/dmaengine.c
index cbc1c9192e282..316112560a897 100644
--- a/drivers/dma/dmaengine.c
+++ b/drivers/dma/dmaengine.c
@@ -55,6 +55,7 @@
 #include <linux/rcupdate.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
+#include <linux/workqueue.h>
 
 #include "dmaengine.h"
 
@@ -62,6 +63,7 @@ static DEFINE_MUTEX(dma_list_mutex);
 static DEFINE_IDA(dma_ida);
 static LIST_HEAD(dma_device_list);
 static long dmaengine_ref_count;
+static struct workqueue_struct *dmaengine_bh_wq;
 
 /* --- debugfs implementation --- */
 #ifdef CONFIG_DEBUG_FS
@@ -1466,15 +1468,36 @@ static void dmaengine_destroy_unmap_pool(void)
 	}
 }
 
-static void dma_chan_bh_entry(struct tasklet_struct *tasklet)
+static void dmaengine_destroy_bh_wq(void)
+{
+	if (!dmaengine_bh_wq)
+		return;
+
+	destroy_workqueue(dmaengine_bh_wq);
+	dmaengine_bh_wq = NULL;
+}
+
+static bool dmaengine_queue_bh_work(struct work_struct *work)
+{
+	if (WARN_ON(!dmaengine_bh_wq))
+		return false;
+
+	return queue_work(dmaengine_bh_wq, work);
+}
+
+static void dma_chan_bh_run(struct dma_chan *chan)
 {
-	struct dma_chan *chan = from_tasklet(chan, tasklet, bh_tasklet);
 	dmaengine_bh_work_fn fn = READ_ONCE(chan->bh_work_fn);
 
 	if (fn)
 		fn(chan);
 }
 
+static void dma_chan_bh_entry(struct work_struct *work)
+{
+	dma_chan_bh_run(container_of(work, struct dma_chan, bh_work));
+}
+
 void dmaengine_init_bh(struct dma_chan *chan, dmaengine_bh_work_fn fn)
 {
 	if (WARN_ON(!fn))
@@ -1484,7 +1507,7 @@ void dmaengine_init_bh(struct dma_chan *chan, dmaengine_bh_work_fn fn)
 		return;
 
 	chan->bh_work_fn = fn;
-	tasklet_setup(&chan->bh_tasklet, dma_chan_bh_entry);
+	INIT_WORK(&chan->bh_work, dma_chan_bh_entry);
 	chan->bh_work_initialized = true;
 }
 EXPORT_SYMBOL_GPL(dmaengine_init_bh);
@@ -1494,8 +1517,7 @@ bool dmaengine_schedule_bh(struct dma_chan *chan)
 	if (WARN_ON(!chan->bh_work_initialized))
 		return false;
 
-	tasklet_schedule(&chan->bh_tasklet);
-	return true;
+	return dmaengine_queue_bh_work(&chan->bh_work);
 }
 EXPORT_SYMBOL_GPL(dmaengine_schedule_bh);
 
@@ -1504,7 +1526,24 @@ void dmaengine_kill_bh(struct dma_chan *chan)
 	if (!chan->bh_work_initialized)
 		return;
 
-	tasklet_kill(&chan->bh_tasklet);
+	/*
+	 * Keep the tasklet_kill() semantics: wait for a running instance,
+	 * run an instance that is still queued, and drop any re-schedule
+	 * made meanwhile, including one from the callback itself.
+	 *
+	 * flush_work() is not enough here: a callback that re-schedules
+	 * itself queues the work behind the flush barrier, so the work can
+	 * still run after this function returns. Disabling the work makes
+	 * dmaengine_schedule_bh() a no-op until it is enabled again, and
+	 * also keeps flush dependency checks quiet for callers running on
+	 * WQ_MEM_RECLAIM workqueues.
+	 */
+	if (disable_work_sync(&chan->bh_work)) {
+		local_bh_disable();
+		dma_chan_bh_run(chan);
+		local_bh_enable();
+	}
+	enable_work(&chan->bh_work);
 }
 EXPORT_SYMBOL_GPL(dmaengine_kill_bh);
 
@@ -1704,15 +1743,28 @@ EXPORT_SYMBOL_GPL(dma_run_dependencies);
 
 static int __init dma_bus_init(void)
 {
-	int err = dmaengine_init_unmap_pool();
+	int err;
 
+	dmaengine_bh_wq = alloc_workqueue("dmaengine_bh",
+					  WQ_BH | WQ_PERCPU, 0);
+	if (!dmaengine_bh_wq)
+		return -ENOMEM;
+
+	err = dmaengine_init_unmap_pool();
 	if (err)
-		return err;
+		goto err_destroy_wq;
 
 	err = class_register(&dma_devclass);
-	if (!err)
-		dmaengine_debugfs_init();
+	if (err)
+		goto err_destroy_pool;
 
+	dmaengine_debugfs_init();
+	return 0;
+
+err_destroy_pool:
+	dmaengine_destroy_unmap_pool();
+err_destroy_wq:
+	dmaengine_destroy_bh_wq();
 	return err;
 }
 arch_initcall(dma_bus_init);
diff --git a/include/linux/dmaengine.h b/include/linux/dmaengine.h
index b0d69e3083d6f..a3f3dad8b91c4 100644
--- a/include/linux/dmaengine.h
+++ b/include/linux/dmaengine.h
@@ -12,7 +12,7 @@
 #include <linux/scatterlist.h>
 #include <linux/bitmap.h>
 #include <linux/types.h>
-#include <linux/interrupt.h>
+#include <linux/workqueue.h>
 #include <asm/page.h>
 
 /**
@@ -342,9 +342,9 @@ struct dma_router {
  * @router: pointer to the DMA router structure
  * @route_data: channel specific data for the router
  * @private: private data for certain client-channel associations
- * @bh_tasklet: bottom-half tasklet stored per-channel
- * @bh_work_fn: callback executed when @bh_tasklet runs
- * @bh_work_initialized: indicates whether @bh_tasklet has been initialized
+ * @bh_work: bottom-half work item stored per-channel
+ * @bh_work_fn: callback executed when @bh_work runs
+ * @bh_work_initialized: indicates whether @bh_work has been initialized
  */
 struct dma_chan {
 	struct dma_device *device;
@@ -383,7 +383,7 @@ struct dma_chan {
 	void *route_data;
 
 	void *private;
-	struct tasklet_struct bh_tasklet;
+	struct work_struct bh_work;
 	dmaengine_bh_work_fn bh_work_fn;
 	bool bh_work_initialized;
 };
-- 
2.43.0

