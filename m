Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743327;
	b=keLNKgagN73XxEC6qZkM6DaKFrLzpswMHHAIRo77+NGa4yUH8cOYxT7I/KIGiShuX2Ia
	 lSiZ/mh6435IVvf+/vlVyJkLhW1r0TaY0gPqK8EZnsj2vHIOuc+U6C+youinSrT0U5zzW
	 IlQy2s9teW6P6CSxYQ4MnexJBjgNyT10bWyBnCj83BiSdiEq5yut0KLliGBOUzhpTMGz/
	 9BzkSXW+qsCgv0Xg5ThF9n+Cfy5AAcnV+DAAD2BNw06ojguhBCJIzeit/13pcsaNzVDNa
	 01uZgFPr5XQV29XO7H5VZhA+K2klmzjZJCFCU0dwxJO6skztBK5TvGu2WJyrrWo/hnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VBpnHO6uFj+LXjF56vvG1Ac7tjr8GCyq2hSSCKAkGC8=;
	b=14Iw/GyzeEOj4zZJbCTB+/+/MquUDfPqswhFljAYsXE4+Le2BXzHaRhr4f7KDxnHaeeS
	 pHM0xqbMjG8wpQNmD4noHQJNVOJJ3RrN4BDkKJvgwzbFbS2csv9ACQWdtgpa6cnFLtXq9
	 Ylb4SBtWxDskCQqU+kutd9StaJLXGYJP3inFaFXoWkIwbBRscS2zd+AXHLr9k25VSA1Nj
	 /GjFd4bx6JaFTNCdCTShA1+9nz3gC6ktweYv3UlPEwpeoZgCW2kgk3nWtiquSjt6FXrQn
	 0ZTgmuqpz73Rlny2wurtReqCePADffvXZ0QRflVsUeJ/c6vVYwCwLSVxNsgsIDpAr+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RlPcEeM0;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F035606A68F
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F035606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RlPcEeM0
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b439e37813so3165220a91.3
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743326; x=1797348126; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VBpnHO6uFj+LXjF56vvG1Ac7tjr8GCyq2hSSCKAkGC8=;
        b=RlPcEeM065thd4fZMBzgTh7GJxzBJqjK6E+kYXLelcte/VChIdd6G7x6MuOoHdKM9c
         y6I2zlZeGZlGTAds2jbtdCtaG0hxN+J2M8PmURH8VNxrw7Ypd9kJv4uUO6sEJWb6h0yI
         E+obBfCM1dQQfLGb8p4mZSfcWVHxasRRdzXKKJ2bEmuWaeam2ZowYEjI7r7OvtxAywLZ
         r8gQsJ5kXOSgWPmp/1KB27vrtpNKm7Dxku9it2v89R+spXv8eZQjkgu84rzOOlDkNdZs
         3K7kZa1bH2o4fazvsniZI0NeQAOIZnlbjvq/7KnEHv+BPyxmZ5sbJ+Lgcl+EK2W2UL4W
         MWxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743326; x=1797348126;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VBpnHO6uFj+LXjF56vvG1Ac7tjr8GCyq2hSSCKAkGC8=;
        b=kEMIuNUO1m1E6gmnP9CLlZy3TREGBQKberp8ZWziQ/RKXmawjZ+1XEeqh4GcUNdkn0
         Q85Iy0+GZCWVNX/ZwdFbvMoj/iv8jCnRZ+XnpqxExDNDNryj2fQUDBGxX3YNs5YPSC27
         r5kzuURgrm20THMnp8gqGnIgJZB/TWYvqZ1MjEjLVHYpoac3QLV4BwFquLQrMVvbqVWA
         Cp0vdeVmLSQpQ6t28oN8CN9KdGtl8stXo8JiOpXxfwTVHPotMjiU0+xyMGIRnQhmRvs1
         imwWmn/s9WG5dpQiULj8CDqADAY/uw5DYQpCYuUXOWs/7STBrfUAuf6xPwEY8Vg8+9T7
         MnLQ==
X-Forwarded-Encrypted: i=1; AL+hErGj96P4oGGd5BgEbimLVbruh/0WBJXmuvvKEoM5QqfHd+cB5Ij1rULPpaT2gw1zkHdy3ZHVsvTQYX0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGygV3W4fDSEKuBVBAzDeFnzYICagN5BiBDgRuOb7jXhh3BokUC
	wwhljLRXKdG0OqfCPa0FVTSvF97XZlfpacg44uDkmMBhkGIhG1qkjeTdUgdUuA==
X-Gm-Gg: AZFdTZdjrYXOf9OQdpJWq9vds85KxjE70Dhlb/jdMxk7JI7fDrDVWd8/wAdtWF7uk7h
	dZUPyU9KMuWrnY+FEa2bg0+nyCmSjGBDN3a4LNMkurp/V3u3HDnmCXdHG3PND9gK56fSvzNftfd
	feVyc92XeUmMG5rPaQ6LIrKtiJvrXo7UtDU5MP1Cx50WO3lW1LCxv0GCBn+nLNtxLtdN+tMSvQN
	nCEkE8M3dM1xG/mY98qzSNrfDQWHPCPc678uh3ktMx3YtI5QlNZRr/Ek1oGbvHDzy9hd0apLZes
	9DsdoiTVFjN6u0ioqfdQyMCVOnTq2XhY6/7Wb65nWg5imM+OfzJJK3wcv821by9/+1G9SUO8IrB
	PycJyYvTYchSoV8lOg2F2tKektHTTtquWFssvb3QCSOXYHmNxlSXL6shizMWJjpmW7kO7J9vQ3j
	3hP7z5qASyqFV6oS6g4b6w5tiq/z/pZMdCYretTCYpaqnunnn1EmLF/uqWIJEs4gKD3IV23WzmK
	u2hlrw3HwiqMEeGdh153j9l41NLDhEhi/Ye7+9IT7O4F5lNi3oqOwGNHit7KolSg2HIOVjAcP3g
	mChVz7SP1g9G4mtyfmYYGJJD0vbgoS7W8f9NgAXadA+NKcSc2xMt
X-Received: by 2002:a17:90b:2ccd:b0:3b0:9cc6:62ba with SMTP id 98e67ed59e1d1-3b5e06395fbmr11836652a91.38.1796743326253;
        Tue, 08 Dec 2026 07:22:06 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:05 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 13/30] dmaengine: mv_xor: convert irq tasklet to dmaengine BH
Date: Tue,  8 Dec 2026 07:19:30 -0800
Message-ID: <5693837572e605aaf97fef47fe436ed75345d31a.1796741956.git.allen.lkml@gmail.com>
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
 drivers/dma/mv_xor.c | 14 +++++++-------
 drivers/dma/mv_xor.h |  2 --
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/mv_xor.c b/drivers/dma/mv_xor.c
index c4e0dce3ca64e..854be667f3f76 100644
--- a/drivers/dma/mv_xor.c
+++ b/drivers/dma/mv_xor.c
@@ -327,7 +327,7 @@ static void mv_chan_slot_cleanup(struct mv_xor_chan *mv_chan)
 				 * some descriptors are still waiting
 				 * to be cleaned
 				 */
-				tasklet_schedule(&mv_chan->irq_tasklet);
+				dmaengine_schedule_bh(&mv_chan->dmachan);
 			}
 		}
 	}
@@ -336,9 +336,9 @@ static void mv_chan_slot_cleanup(struct mv_xor_chan *mv_chan)
 		mv_chan->dmachan.completed_cookie = cookie;
 }
 
-static void mv_xor_tasklet(struct tasklet_struct *t)
+static void mv_xor_tasklet(struct dma_chan *c)
 {
-	struct mv_xor_chan *chan = from_tasklet(chan, t, irq_tasklet);
+	struct mv_xor_chan *chan = to_mv_xor_chan(c);
 
 	spin_lock(&chan->lock);
 	mv_chan_slot_cleanup(chan);
@@ -372,7 +372,7 @@ mv_chan_alloc_slot(struct mv_xor_chan *mv_chan)
 	spin_unlock_bh(&mv_chan->lock);
 
 	/* try to free some slots if the allocation fails */
-	tasklet_schedule(&mv_chan->irq_tasklet);
+	dmaengine_schedule_bh(&mv_chan->dmachan);
 
 	return NULL;
 }
@@ -742,7 +742,7 @@ static irqreturn_t mv_xor_interrupt_handler(int irq, void *data)
 	if (intr_cause & XOR_INTR_ERRORS)
 		mv_chan_err_interrupt_handler(chan, intr_cause);
 
-	tasklet_schedule(&chan->irq_tasklet);
+	dmaengine_schedule_bh(&chan->dmachan);
 
 	mv_chan_clear_eoc_cause(chan);
 
@@ -1112,7 +1112,7 @@ mv_xor_channel_add(struct mv_xor_device *xordev,
 
 	mv_chan->mmr_base = xordev->xor_base;
 	mv_chan->mmr_high_base = xordev->xor_high_base;
-	tasklet_setup(&mv_chan->irq_tasklet, mv_xor_tasklet);
+	dmaengine_init_bh(&mv_chan->dmachan, mv_xor_tasklet);
 
 	/* clear errors before enabling interrupts */
 	mv_chan_clear_err_status(mv_chan);
@@ -1167,7 +1167,7 @@ mv_xor_channel_add(struct mv_xor_device *xordev,
 
 err_free_irq:
 	free_irq(mv_chan->irq, mv_chan);
-	tasklet_kill(&mv_chan->irq_tasklet);
+	dmaengine_kill_bh(&mv_chan->dmachan);
 err_free_dma:
 	dma_free_wc(&pdev->dev, MV_XOR_POOL_SIZE,
 			  mv_chan->dma_desc_pool_virt, mv_chan->dma_desc_pool);
diff --git a/drivers/dma/mv_xor.h b/drivers/dma/mv_xor.h
index c87cefd38a07a..27774abe34a67 100644
--- a/drivers/dma/mv_xor.h
+++ b/drivers/dma/mv_xor.h
@@ -98,7 +98,6 @@ struct mv_xor_device {
  * @device: parent device
  * @common: common dmaengine channel object members
  * @slots_allocated: records the actual size of the descriptor slot pool
- * @irq_tasklet: bottom half where mv_xor_slot_cleanup runs
  * @op_in_desc: new mode of driver, each op is written to descriptor.
  */
 struct mv_xor_chan {
@@ -118,7 +117,6 @@ struct mv_xor_chan {
 	struct dma_device	dmadev;
 	struct dma_chan		dmachan;
 	int			slots_allocated;
-	struct tasklet_struct	irq_tasklet;
 	int                     op_in_desc;
 	char			dummy_src[MV_XOR_MIN_BYTE_COUNT];
 	char			dummy_dst[MV_XOR_MIN_BYTE_COUNT];
-- 
2.43.0

