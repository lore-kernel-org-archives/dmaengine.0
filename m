Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533846;
	b=pkkjxIGsTn6as7h4IC8JhgTePvghTc3LYnVOx3RbDkiGJCxmQYC7TJufE8knbpxA/mzb
	 1QvXyRkG6NUeGe7U5Z35YalNWQ+BFhw5bCB6qUVlyAXIaQl6rV91sDfEDBQnRLfHF+s+v
	 qDKnshoyeVANJY5nJ0ORig6kUGL4j8DjFUxl1WAGtB0DoFFO0J4OIxn0cYlZEmzYUkWun
	 3YSTkB+fphwDQHhRd3YyimNvIiK9tDoZNqUpdEMNHzTsQ8eCUfHmiREetD0KaU/aFZNU5
	 WtZR8Odgb2b9/Jdbod6uwXMpGH8T9QbG+mOIXsQ+Ii1IMzjMfjjA16Ah4jjxEG2NoQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=me5G/zF4HGIDE2mILmG9XKYI0us8dPSYXCUQnKcKKjA=;
	b=iql7axvjCRz2aUhDRN+fD58n/Ha6eGQd5F3sxS42Adp4vOgiYvH3rXVwz7kfW3KpZYlz
	 kLlYiqerGMFsdfjRoAmAj+96k+zZqL3bjHD7c247W3w5bdT67Eaghd9ZS9SWWyZWOFAxZ
	 Jm/A6MGJJXyuMf4p/gpnnfFTcAAp5nwk74lFB4caneXb6vO2506HwC9Za24l5R7HQDrrO
	 W/T4S8l5OAnMLUZjIKRxcXbuexXy5rrI5gbqiva6M6p/A48chuVn6WYx4Z6OEMx5OpCJ6
	 gp7kaUmZXaW68Z8BEZgXeEaxS08HomNRDsSj42jAy++n6lwEOQC5Qv/jVk8OFqbu4Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gbgk8XY6;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CDE606A31F
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 08:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3CDE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gbgk8XY6
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f715e64388so36584255ad.0
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 00:44:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798533845; x=1799138645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=me5G/zF4HGIDE2mILmG9XKYI0us8dPSYXCUQnKcKKjA=;
        b=Gbgk8XY6n6ESqy3EEP1JIxyuF75X8SOsGrQrGjCcr+qc+WO/POAGjTTNMaVz60o416
         mnztgArT6s6GMA5Bu5AaxQ7bBzpD8xw8CBkMclB6XAJvjwSyVNO+ZKLg2ccfZyFVw7Py
         A9JBEkgJ4hCfxN72me1XNlP072No32P0t2uhYeDZB7cbumyfHX+JL7xrflXFNH+txeOf
         edvAELq3EW0MLlgjncC8CjB3A+xjVAHuO2hwEEoQj1kCgsTxGk7D9jLhbApVA6f+eZFl
         vjrvT0PwdJZd8TFRPLoD7J+TB098tfpID3zJgeq90zkd8dlCIJpXdyFtJL5BtG6MhQK1
         vZuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533845; x=1799138645;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=me5G/zF4HGIDE2mILmG9XKYI0us8dPSYXCUQnKcKKjA=;
        b=UGr4qRQUUcEUld9pbP1MPN4JkAk1XPe0N3sI7RhK3UtYAtFDTEk7AEhft3IUlFQ2Wf
         sJgboONiAOnUVhpVed65dAdPSZ9OR7i8Ws20gC/yZr3+y0reZFzOggaVsfTPe35UOZbS
         OToWH+A7WcJgHAOimHZj2nvdH/qBMoTou9bE72AvAa/CzpP6IQxHhLoTohGEB2m923Co
         CKv3rbNsRDgkglw+gqNm3IkcR9frmYmTtLPDsF/lGU3Nq6V3MtU//mTS6qjoNco+FFlV
         q46KZW502cWIXNLgjByJqEGYlBwYo5/setZCQTNvUAvqYKuio1pdanzhk/RI6raIsDxq
         z/Jg==
X-Gm-Message-State: AB4q+uHh4WJNDtYfDC1kRcPqAggKsVrL0QYMNBkPB5Dx38wLMgYsHCCr
	z/5dgRmfdwmgEdjsB42wPcLj1yA1aulFvY7Ord1qXYd+1riWyOpsBIwzYC8H97kRo3I=
X-Gm-Gg: AZFdTZciu6YDWFSZULUk+M8XfAEWPni9wwv/8vNdulMraGKGnnXvmuQ887Kl+xQjCo0
	1jb24lgjSsDIND6gYeyzFlA+/3kv0n+SUMeuaS+WmYsK5s0Xd0OHKx5AjG80zkUtnJRbg9YAQzA
	UysNNXneAJ6GiHEIgVCYnkzxXK4TZaePC+wx7J2QyXLp9T1RZuWgMOeH+KK6V4ibhgRyluZZDlo
	B2BdDgrpiKsqo+EkQ0/mkd0wMZBjOg9JGFkqxOklizx6YUbK86INWls/QfQgiFBzPsm8gmNb+Gy
	JE+jxwKBCxdLLFWOqxPpRmobQK1TyRmZg6xyFWsO4ds3NZUuFHrW6RJRJOO3iPYi7tJMRJ295Rn
	MwPn0zi6xwhavJYRReezXeyOi/skZ6X1W9oGU6zxoajlzEImxxMn5EwkIimODh573LhtFgXgOpS
	/jU79Ld3yV9uF7PRCq9Criwceixc5m+acdNj+FGNv4Ig/1LhA74jieJ/Axo8dNFpiFXKo8M5EGC
	yAUSJN3xhPDsJqxgaeTYYC6DxqGVzSYSs8vZQuSzVfeQWeFJRJ8ASHbKpM7yvjAhnW/NeN4fNcw
	Re9KNAsvUPfEcgMhPZaH6SMDbBNF+QV8ennlMT/yehGBOUJmvbaSAL/gpse7dyvDpf/TXehmYHm
	a9y+qaMw=
X-Received: by 2002:a17:903:98f:b0:2f7:20ac:dc77 with SMTP id d9443c01a7336-2f7722fee26mr194693915ad.50.1798533845365;
        Tue, 29 Dec 2026 00:44:05 -0800 (PST)
Received: from localhost.localdomain ([175.159.215.58])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm188446465ad.53.2026.12.29.00.44.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 00:44:04 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] dmaengine: sun6i: Fix a race on vchan descriptor that terminate_all() released
Date: Tue, 29 Dec 2026 16:43:59 +0800
Message-ID: <20261229084359.18876-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.46.0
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

sun6i_dma_interrupt() reads pchan->vchan without a lock and then uses
pchan->desc, for cyclic transfers without vc.lock at all and for the
others without checking it again after taking the lock.
sun6i_dma_terminate_all() clears both under vc.lock:

  CPU0 sun6i_dma_interrupt()        CPU1 sun6i_dma_terminate_all()
  vchan = pchan->vchan
                                    spin_lock_irqsave(&vchan->vc.lock)
									vchan->cyclic = false
									pchan->vchan = NULL
                                    pchan->desc = NULL
                                    spin_unlock_irqrestore()
  vchan_cyclic_callback(&pchan->desc->vd)   -> NULL pointer dereference

The root cause is that the time-of-check (pchan->vchan) and time-of-use 
(pchan->desc) are not atomic in sun6i_dma_interrupt(). This patches
fixes this by doing all the checks and uses under vc.lock. The same 
pattern is also observed in sun6i_dma_terminate_all() and 
sun6i_dma_tx_status(), which read vchan->phy before they take vc.lock. 
The patch adopts the same approach to ensure consistency for them.

Found by an experimental static analyzer for concurrency bugs. The patch
is manually written, with partial textual assistance from Claude. The 
bug was examined through source-code inspection.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Fixes: a90e173f3faf ("dmaengine: sun6i: Add cyclic capability")
Fixes: 826b15a7a8ed ("dmaengine: sun6i: Split device_control")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/dma/sun6i-dma.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -608,14 +608,17 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 			pchan = sdev->pchans + j;
 			vchan = pchan->vchan;
 			if (vchan && (status & vchan->irq_type)) {
-				if (vchan->cyclic) {
+				spin_lock(&vchan->vc.lock);
+				/* terminate_all() may have released it */
+				if (pchan->vchan != vchan || !pchan->desc) {
+					/* nothing to complete */
+				} else if (vchan->cyclic) {
 					vchan_cyclic_callback(&pchan->desc->vd);
 				} else {
-					spin_lock(&vchan->vc.lock);
 					vchan_cookie_complete(&pchan->desc->vd);
 					pchan->done = pchan->desc;
-					spin_unlock(&vchan->vc.lock);
 				}
+				spin_unlock(&vchan->vc.lock);
 			}
 
 			status = status >> DMA_IRQ_CHAN_WIDTH;
@@ -976,7 +979,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 {
 	struct sun6i_dma_dev *sdev = to_sun6i_dma_dev(chan->device);
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	struct sun6i_pchan *pchan = vchan->phy;
+	struct sun6i_pchan *pchan;
 	unsigned long flags;
 	LIST_HEAD(head);
 
@@ -986,6 +989,7 @@ static int sun6i_dma_terminate_all(struct dma_chan *chan)
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
 
+	pchan = vchan->phy;
 	if (pchan && pchan->desc && pchan->desc != pchan->done) {
 		struct virt_dma_desc *vd = &pchan->desc->vd;
 
@@ -1017,7 +1021,7 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 					   struct dma_tx_state *state)
 {
 	struct sun6i_vchan *vchan = to_sun6i_vchan(chan);
-	struct sun6i_pchan *pchan = vchan->phy;
+	struct sun6i_pchan *pchan;
 	struct sun6i_dma_lli *lli;
 	struct virt_dma_desc *vd;
 	enum dma_status ret;
@@ -1030,6 +1034,7 @@ static enum dma_status sun6i_dma_tx_status(struct dma_chan *chan,
 
 	spin_lock_irqsave(&vchan->vc.lock, flags);
 
+	pchan = vchan->phy;
 	vd = vchan_find_desc(&vchan->vc, cookie);
 
 	if (vd) {

-- 
2.46.0

