Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743379;
	b=oh86UW8ji6R0y+3PdVPWXLUxLLiewOaNfKCqB0KM7+xp+WgHRwKJ60+zt+2lrohmaslO
	 79+O44Ezy+IuJR7OwoHenlHahRQh3JU4AEOrw6+9rMygliKVkkTMEO9uCz00MLUxhVLfz
	 Za9Yhj0yZRBr3P4ZPL/ll0o2e6L34sxOwZvKf7yXB4vnXr78jxgAq2AlCwdfm2MjZKhyh
	 YYnguLX1zzCtpNQuIWn5qilnwMe/DkPBsXd3cv2acktJJPJycsmVmXtwkAdeYYLMXJjTc
	 I5PC586EMNm3zxb1eLD5nu8V8tannzTunq5ap3kamK6BY/UQFMF/VvbIuCVjeNbANxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wm9tlIqy4kz02JQJo6W4avcVu/j1NPClUoxvzhwp8SU=;
	b=xicQG06jfdOdXXT9MbV/ZiyJpm/hb1zNCGhKJednFAZ/3mR09nkU/3/ugI+HqV1tvm7U
	 DRNgMBKSDQRrFPuTw1t00/4HqgAhDFB8BzfgMjqfG4RSivkBxjtPNoEdQaGpbZiAVTRL8
	 BtlNA/3n3DetA0a2FIkWScWsCeusXHamS7QfqIXc1LDqoEMKJWaQbWYNi7Sv55ejl/Xp/
	 HVm4N7hQnfLBcPOEDHa3PZ8Majn4DoBe6U3Ao7KzLgMIZT+iNl810qB2L/hoEaXdbFIqn
	 /9Jj4bI7tBArgg7lmGp1gFaYa0R8XenxGyqnGLpX1qkOQmuyVf+Fp/SSIGOCLvBGpYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P2MRSej8;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0822860A3813
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0822860A3813
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P2MRSej8
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso1765060a12.3
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743378; x=1797348178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wm9tlIqy4kz02JQJo6W4avcVu/j1NPClUoxvzhwp8SU=;
        b=P2MRSej8mFfxnao/h470/be6BE9gdLGyxNz85nX5Lsj41m38xYrwtGB5oh6Ky8E069
         +Xfh1FGuK5kECQi32zM9wlEW0mrtpUvRlmJIeCV6+NyJYONss3hY5bLGVQ8ZIu5KKazk
         m75c3B+bxogOGT7o5NK4GExfOohUO25mh6S8XI03pNhITUd6XahcYYa9TsNMnPyeXKap
         koidJOKHESaZRQQTz0qBl+BGuWEZylVVilRjDl3+1evIprkRhszAIKveIMS/VsmiAE1x
         uZaDnGu2Xdb3Eb5ZsSe55OzV3ciptNYYiRubw1GtDk3g0LMuy1dctL5p/6mLq3Rg11l/
         0yZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743378; x=1797348178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wm9tlIqy4kz02JQJo6W4avcVu/j1NPClUoxvzhwp8SU=;
        b=f2qR+YiVAtie50Gdys3ScwwKdIXGWBWnYbVO+IqnxYiJ1THqFS4Gejw/PJpXdg9zmy
         H5wksJaKgrWWpl5WfK1YnzJggjpFpcJvbWvLRcyEVJv5jg1kDnhG+ZLvfH97uPg/dIAg
         mgdj/tWjadDbALeIDpu2QDVwT6zp5KBiJjIcrI1Thy5+EbulseoppBLBEflh+v5nQTrO
         /QxHHYsEAuZYy5zm1AwamRlgXK2IrpX8RBW91NbjzpurWMiwyh/ekHKWgkNZ2fLMLd2H
         t15QGFrJW4zu4KFp/sl6Oygc6f6UO9VH8hL2N1yql5v7dHzNvotFe0mgachyQckfU2sG
         oDsg==
X-Forwarded-Encrypted: i=1; AL+hErEQGa3ZLSa68UXscFYpJ4R6kirk+xfhMDPVZLrSMWp5MJZ11S5EH9Wq1lxAYbOBp4yI9Q86ILR+hVc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/dsheuhMAseKOC6/uwY//iNUuq674DqzG/qSra4VeS53vi1WS
	DYcJCSTo5P+KIpZMgZHwnmQDpyhronGJif3UXiPJxhcoosk4YjKcnwv4
X-Gm-Gg: AZFdTZeFo6ACzACCgVJ3glgTPmPfyyYw6exmdh6nbFtq1aOTcSezrSdDHhOI5TkV/rr
	2VpDpgM8e58jgK9uoTFAS46vJwbYAe1joP6Bh6B2GArDsWezq0xcDqdCq04gYm/5UNaZqbwNQSM
	fRUND7sU4QUrlgFlwsstuEAaAiWpqcJ5GzZ3G77Q5ga47M8p6V5RCXAgWAMiWJpPRaVQtmsfiZx
	oFIRGnjZqqmLJRoW8dVEqPbao5ZJPhOU52YBUmE6mWnxa9EGxYGtPWo+pI2VbUS1unCxhTWjwIw
	nmEcNdjl523w+/wcoIl1dfm63/wnaRmFkwUr9uJDo26fHYlu0CPSQ+RpF/f/o9tgBAhxz8k0F+K
	6pWR2BN4xWAb0j8nPJ+TExelmqGYJXnhJz40IPDMmvGffmXfbcsv+Ih7U1pJCuzfwIp7YD4uoL2
	Cn/yDGIChTzJEBU1U9/CwDD247qpYjfeCxMZ4bWvvuH/+BmvGd+ppQDFWkasG6eeA8tV9HLsRlz
	EG0IACspFE+3i2In7Ouu5e8K+r+xhS8yMXXj7wRvXFmbjvERVpCCZRvYwf5iYPFsJyI//d422xr
	2N4Vm3EBr15Yy15suSt6NzGUkbMtDRY=
X-Received: by 2002:a17:90b:4c4f:b0:3ac:c005:cf07 with SMTP id 98e67ed59e1d1-3b5e064ebbcmr13493818a91.42.1796743378201;
        Tue, 08 Dec 2026 07:22:58 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:57 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Logan Gunthorpe <logang@deltatee.com>,
	Kelvin Cao <kelvin.cao@microchip.com>,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 30/30] dmaengine: switchtec: use channel BH helpers
Date: Tue,  8 Dec 2026 07:19:47 -0800
Message-ID: <991d5e275b8924c008bd0624a768130cb322c477.1796741956.git.allen.lkml@gmail.com>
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

Replace the per-channel descriptor completion tasklet with the shared
dmaengine BH helpers. Client callbacks remain in softirq context while
using the common scheduling and teardown mechanism.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
Reviewed-by: Logan Gunthorpe <logang@deltatee.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/switchtec_dma.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/switchtec_dma.c b/drivers/dma/switchtec_dma.c
index a386c3a284e6e..21b281ea7cd75 100644
--- a/drivers/dma/switchtec_dma.c
+++ b/drivers/dma/switchtec_dma.c
@@ -133,8 +133,6 @@ struct switchtec_dma_chan {
 	/* Serialize hardware control register access */
 	spinlock_t hw_ctrl_lock;
 
-	struct tasklet_struct desc_task;
-
 	/* Serialize descriptor preparation */
 	spinlock_t submit_lock;
 	bool ring_active;
@@ -584,6 +582,7 @@ static void switchtec_dma_synchronize(struct dma_chan *chan)
 
 	int rc;
 
+	dmaengine_kill_bh(chan);
 	switchtec_dma_abort_desc(swdma_chan, 1);
 
 	rc = enable_channel(swdma_chan);
@@ -820,9 +819,10 @@ static int switchtec_dma_resume(struct dma_chan *chan)
 	return ret;
 }
 
-static void switchtec_dma_desc_task(unsigned long data)
+static void switchtec_dma_desc_task(struct dma_chan *chan)
 {
-	struct switchtec_dma_chan *swdma_chan = (void *)data;
+	struct switchtec_dma_chan *swdma_chan =
+		container_of(chan, struct switchtec_dma_chan, dma_chan);
 
 	switchtec_dma_cleanup_completed(swdma_chan);
 }
@@ -832,7 +832,7 @@ static irqreturn_t switchtec_dma_isr(int irq, void *chan)
 	struct switchtec_dma_chan *swdma_chan = chan;
 
 	if (swdma_chan->comp_ring_active)
-		tasklet_schedule(&swdma_chan->desc_task);
+		dmaengine_schedule_bh(&swdma_chan->dma_chan);
 
 	return IRQ_HANDLED;
 }
@@ -1060,6 +1060,7 @@ static void switchtec_dma_free_chan_resources(struct dma_chan *chan)
 	spin_unlock_bh(&swdma_chan->complete_lock);
 
 	switchtec_dma_chan_stop(swdma_chan);
+	dmaengine_kill_bh(chan);
 	switchtec_dma_abort_desc(swdma_chan, 0);
 	switchtec_dma_free_desc(swdma_chan);
 
@@ -1086,8 +1087,6 @@ static int switchtec_dma_chan_init(struct switchtec_dma_dev *swdma_dev,
 	spin_lock_init(&swdma_chan->hw_ctrl_lock);
 	spin_lock_init(&swdma_chan->submit_lock);
 	spin_lock_init(&swdma_chan->complete_lock);
-	tasklet_init(&swdma_chan->desc_task, switchtec_dma_desc_task,
-		     (unsigned long)swdma_chan);
 
 	swdma_chan->mmio_chan_fw =
 		swdma_dev->bar + SWITCHTEC_DMAC_CHAN_CFG_STS_OFFSET +
@@ -1135,6 +1134,7 @@ static int switchtec_dma_chan_init(struct switchtec_dma_dev *swdma_dev,
 	chan = &swdma_chan->dma_chan;
 	chan->device = dma;
 	dma_cookie_init(chan);
+	dmaengine_init_bh(chan, switchtec_dma_desc_task);
 
 	list_add_tail(&chan->device_node, &dma->channels);
 
@@ -1157,7 +1157,7 @@ static int switchtec_dma_chan_free(struct pci_dev *pdev,
 	spin_unlock_bh(&swdma_chan->complete_lock);
 
 	pci_free_irq(pdev, swdma_chan->irq, swdma_chan);
-	tasklet_kill(&swdma_chan->desc_task);
+	dmaengine_kill_bh(&swdma_chan->dma_chan);
 
 	switchtec_dma_chan_stop(swdma_chan);
 
-- 
2.43.0

