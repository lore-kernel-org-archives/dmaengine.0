Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743319;
	b=bsiC+01k2nkNuNjdiFSOIQ/esr43OgRch8juUTu1Of49EHh5/ZSYjLyBgazwSUMibZ6G
	 ImFw6b7P/xyVnMPsRxBrs2xk5B8TSFTyGs/BYaNaB7mQofy60n+rGSTzyEGDnFlDQ739Y
	 K4OX1pJCpHEOyErgo5+tHQMnI/ECrxRx7vWSaXO3gI7ME/d9qFUCJbcN60Acac+cXwK0P
	 0R/4GXDz4cSZKrOhKGDkzi9INe44htpG20ujhBp89wblzjr6mLlvDDn65wlXnyX1AJNa1
	 0Hi7ukNNKBLfqpZ9b/NDKAeBo+Uzip8GsJ30pX817aqq46hFgWUgEnNUm5bwSRNZAjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWZVYXMJ24i6HitkrhsBkzSEC4LQIfBF+/2p5i6QI2M=;
	b=m/VVTlifsOLTKe5vMdRjgVX73aSV9dzlyG+iPE3SpOeNmfQb0uIE76MIoPI9jHq2mi0F
	 3kj/XafzdPbg/8jDUfjsbQxdKUKZQU6tZOYfn79P0ZBBljDxjaNAtkE8JOj2gYc9xoW17
	 Fy/eyNkxewkIJTWR8Ev+mYW3xW/YyRJTithjTqFp0IXnTzI4jcDxyv5b0kbZOI682Hq93
	 1URQnfLdqkAre/djFQRx5v0xGLn03CKWLTpDg/3oES6D2XT1SFLk6nt7jgFhNaGsYUc7T
	 JOGaWCKNfwvGIqWCTC15STz2NqLR3sB5d2UIwQhLr5aHKopygJuvDURU1qYNg49RAUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lu5hkQ7g;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B559606A330
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B559606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lu5hkQ7g
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cc751eddf25so2629502a12.3
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:21:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743318; x=1797348118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWZVYXMJ24i6HitkrhsBkzSEC4LQIfBF+/2p5i6QI2M=;
        b=Lu5hkQ7g/boCkazJlO7gSpA1/rAm/CBFV9EZBZj8IAXoqjYTFnih2S/C2fyOkxoK6o
         r87zLpxDkuM8y4gq7YE+uYhZ5gcsanaOxiVRFfWQRs1yKLgG4i4NBWryXZ7+KvibQcOX
         GVXdnvKuLnnQiVhr7c9K9vvLnfzcqjuf8sNSpMkoXT42P1XiK1oTqIaf77rok2Xp3VNa
         7ZzLL80rgT/Zj/B7reOjdNHtRRi9TCMpgKrTft7j9zcwa9rT1aKNz67N+UZ1u/rZ+N2d
         26VqO023b0iT8gQEqsBvgLb7ZQgP+KITEfGZCRnyv3hYDmK/yLpt02dQJchDd/rkhV16
         Qf2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743318; x=1797348118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWZVYXMJ24i6HitkrhsBkzSEC4LQIfBF+/2p5i6QI2M=;
        b=V9iks7luWi7h+Oq0cKIiKHTIWzmYqe0dGa8BliepkqFHZCgFwzgu1N9DYo9UCt7Xmj
         UCGeIKNtOWY3GwVNXuwg1bR1vDEy0sXUJjnMR0/zyGh8Ndx1AHCCpGlWiBril5THYEpU
         dX0avF5MIzEuqgdDwQi25HSz/fHwcKCv29o/G4tdowK/uw5DJaqYeukt4AVMlEEpigyv
         qsM5hrqfL/oZaPL19awp4ZRo1UG1qKnapf9F2iV5HO19kb5TtV04tOKGoP1/SlGZT5vm
         JDqc/QVZpsCaTPnC9REUeIduZBP00qTbsULDZ5um3asSwn2EQkL+2/nFL3o7K5AH8EO0
         p/dw==
X-Forwarded-Encrypted: i=1; AL+hErEJZTMET9YF6zM4PV4BDaaJU89cSI1AJjEvNSbu9RaZk+tjW913mqH58nzvyIYTl4sgb5bmZoEg9O0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8RgKPZjhFqUyYm0k3qSvvEj8/DYSP04ntJGGdNsBeR7N3WKD3
	rPLuFZXECELY4s9OYPYZ9ZBkYkhpDsSN9Y3cEbuh2ATR0YsihPNo+AWA
X-Gm-Gg: AZFdTZd0D9Fl04zQXd8eEk2sEnhEtE1Zm9zX+Ap4EtHJPoHBKtlm2fkpEELw8PHLmlJ
	cFQov64LwyL4G+WBmxnepND9yOKIcZeCGI9esxfnYiPusf+0nVJwUmvDeku1IQfeJc1R1z5rZWO
	X7rPe3LwQGcNZ2+xqhBJ3EpfbQpKY1hAbWNFV+x8N2qCQlpdlGbMYXIdKGF5iKDpftIpomZSXis
	lwBzd4PtVhxadSUSqvfyYc1kHty3IsfLTdy3wA0hHGt+viZk1rIQ3bcaLDlH8ZjkLMTsbPPz8Y1
	l7V6Vdm2YDwr5gGTpE9TWRAEd+r1T7I9jNTJcFsEipaHwJF6DJzWAkd7i8akSO+BFwuzJDbbqBv
	YYVeG5shNOBlg70LOIfuMTwvHWgzY2QhTDkc9JHCpuQNvqHOR+xC+CqagSZGy9is9Z5eb0vKJ3z
	aYd3SwUZ42VeHeRfz241q9W69WdNDGdDyeeXrrYtUqOQQbzAUtUQ0tHpOYYUfnq76RsefGJOQ0c
	rh8iwys/nxM7CsreFyMgKBg/Tyqrqc5+6U8ZOlun5bye6D4A2HEZqv28TKZtOr8AbCIY5Qcv+Ak
	sOiolaSr4/pIF0bZI79HmeEl/utOgkRg
X-Received: by 2002:a17:90b:590f:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b5e06846a0mr12956760a91.39.1796743318538;
        Tue, 08 Dec 2026 07:21:58 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.21.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:21:58 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Frank Li <Frank.Li@kernel.org>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Logan Gunthorpe <logang@deltatee.com>
Subject: [PATCH v5 10/30] dmaengine: ioat: convert cleanup tasklet to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:27 -0800
Message-ID: <2d633014278b3e45aaa108b47c962d6aa2fd3775.1796741956.git.allen.lkml@gmail.com>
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
Acked-by: Dave Jiang <dave.jiang@intel.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/dma/ioat/dma.c  | 14 +++++++-------
 drivers/dma/ioat/dma.h  |  3 +--
 drivers/dma/ioat/init.c |  2 +-
 3 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/drivers/dma/ioat/dma.c b/drivers/dma/ioat/dma.c
index ee93b029f9e3d..c7a63dbac6e21 100644
--- a/drivers/dma/ioat/dma.c
+++ b/drivers/dma/ioat/dma.c
@@ -110,7 +110,7 @@ irqreturn_t ioat_dma_do_interrupt(int irq, void *data)
 	for_each_set_bit(bit, &attnstatus, BITS_PER_LONG) {
 		ioat_chan = ioat_chan_by_index(instance, bit);
 		if (test_bit(IOAT_RUN, &ioat_chan->state))
-			tasklet_schedule(&ioat_chan->cleanup_task);
+			dmaengine_schedule_bh(&ioat_chan->dma_chan);
 	}
 
 	writeb(intrctrl, instance->reg_base + IOAT_INTRCTRL_OFFSET);
@@ -127,7 +127,7 @@ irqreturn_t ioat_dma_do_interrupt_msix(int irq, void *data)
 	struct ioatdma_chan *ioat_chan = data;
 
 	if (test_bit(IOAT_RUN, &ioat_chan->state))
-		tasklet_schedule(&ioat_chan->cleanup_task);
+		dmaengine_schedule_bh(&ioat_chan->dma_chan);
 
 	return IRQ_HANDLED;
 }
@@ -161,11 +161,11 @@ void ioat_stop(struct ioatdma_chan *ioat_chan)
 	/* flush inflight timers */
 	timer_delete_sync(&ioat_chan->timer);
 
-	/* flush inflight tasklet runs */
-	tasklet_kill(&ioat_chan->cleanup_task);
+	/* flush inflight BH runs */
+	dmaengine_kill_bh(&ioat_chan->dma_chan);
 
 	/* final cleanup now that everything is quiesced and can't re-arm */
-	ioat_cleanup_event(&ioat_chan->cleanup_task);
+	ioat_cleanup_event(&ioat_chan->dma_chan);
 }
 
 static void __ioat_issue_pending(struct ioatdma_chan *ioat_chan)
@@ -690,9 +690,9 @@ static void ioat_cleanup(struct ioatdma_chan *ioat_chan)
 	spin_unlock_bh(&ioat_chan->cleanup_lock);
 }
 
-void ioat_cleanup_event(struct tasklet_struct *t)
+void ioat_cleanup_event(struct dma_chan *c)
 {
-	struct ioatdma_chan *ioat_chan = from_tasklet(ioat_chan, t, cleanup_task);
+	struct ioatdma_chan *ioat_chan = to_ioat_chan(c);
 
 	ioat_cleanup(ioat_chan);
 	if (!test_bit(IOAT_RUN, &ioat_chan->state))
diff --git a/drivers/dma/ioat/dma.h b/drivers/dma/ioat/dma.h
index e8a880f338c65..4bdb1ae937e44 100644
--- a/drivers/dma/ioat/dma.h
+++ b/drivers/dma/ioat/dma.h
@@ -111,7 +111,6 @@ struct ioatdma_chan {
 	struct ioatdma_device *ioat_dma;
 	dma_addr_t completion_dma;
 	u64 *completion;
-	struct tasklet_struct cleanup_task;
 	struct kobject kobj;
 
 /* ioat v2 / v3 channel attributes
@@ -385,7 +384,7 @@ int ioat_reset_hw(struct ioatdma_chan *ioat_chan);
 enum dma_status
 ioat_tx_status(struct dma_chan *c, dma_cookie_t cookie,
 		struct dma_tx_state *txstate);
-void ioat_cleanup_event(struct tasklet_struct *t);
+void ioat_cleanup_event(struct dma_chan *c);
 void ioat_timer_event(struct timer_list *t);
 int ioat_check_space_lock(struct ioatdma_chan *ioat_chan, int num_descs);
 void ioat_issue_pending(struct dma_chan *chan);
diff --git a/drivers/dma/ioat/init.c b/drivers/dma/ioat/init.c
index a57024c4b066e..ab5068d601104 100644
--- a/drivers/dma/ioat/init.c
+++ b/drivers/dma/ioat/init.c
@@ -765,7 +765,7 @@ ioat_init_channel(struct ioatdma_device *ioat_dma,
 	list_add_tail(&ioat_chan->dma_chan.device_node, &dma->channels);
 	ioat_dma->idx[idx] = ioat_chan;
 	timer_setup(&ioat_chan->timer, ioat_timer_event, 0);
-	tasklet_setup(&ioat_chan->cleanup_task, ioat_cleanup_event);
+	dmaengine_init_bh(&ioat_chan->dma_chan, ioat_cleanup_event);
 }
 
 #define IOAT_NUM_SRC_TEST 6 /* must be <= 8 */
-- 
2.43.0

