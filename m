Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798606554;
	b=Uwvl6SYgIDDRoA24l4h2h3LV26yOM6nBQVq9aHcVBB8UqB+JecP7lwgyVnHF1tu9pFBa
	 vwcCxSxU8ffiuoF06+MJRNXY6vwnKGlVREEFy0cfWOcjv6RNlZezPkafckSbKzSb6HV3+
	 B4jrKbAMbGhPlxWfQTrA7As4UFBO5ru/hq0tVB74VKDS6+5agODZU+CF0Wq1L9UoBhwo7
	 Fl3mogXIlCNZih1KoELZOfP6qLwJGrpWSbZT9Vw5mOEpuZeusOcJWGGo07dYWyLXBf+2A
	 2BF6AXHG7t1VhH+whGD0a0x6o31BM7c0lJjy/3rs+nNl5sacIIznpGIpq0zyAfcD7FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798606554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q+Ud4RUQ8yjIYWhuM9DRm87/JK7JlsBYuM8pNHlTiWI=;
	b=h2ivZfWMfkBfeSYfHnHqgV7p+/2aWBq0r9YSfz6x4f4SmIILSu3FDIKygd1R5OhB5Tan
	 FVrvkufOoc4Oua3V5TCHX1q8+qzAMmSy1ivjeNdzvDkyl3MBdd+YvJVRT6sSkzvsZ3gcv
	 6pquaANKV4COrGhv9ZB/UKdmMvtm6stlF/juaV+daP09YnjotAoDxsBnMUhQtH/5gQMBt
	 b0k9fe2sqh7/KuE2foz+yYpt7eFK9bAIj4DhAdBY/yDVAiBouhz4EMnF+efnt5KkLfT9h
	 RXpha6s8RSkZnQ4EbU2fof4DnrUv1uuCU1FEEVHGK6CoPrk6M2RtDP4PeO+ypgbbCGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jqBWldE+;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CC4606A31F
	for <dmaengine@vger.kernel.org>; Wed, 30 Dec 2026 04:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8CC4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jqBWldE+
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso2930923a91.2
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 20:55:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798606553; x=1799211353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q+Ud4RUQ8yjIYWhuM9DRm87/JK7JlsBYuM8pNHlTiWI=;
        b=jqBWldE+aYQW0oCWmPmkKQXhXVjJsqVyi6/kGqWxCkLuJ2VhXyKWNoHjzcUWd2DMht
         vzvww/uVPNrIt6py+nKNfM6scIY8Yb+CijQ3PkuP8Y5wVA2yhyUOUwGbGsfdAOE02dIw
         lGJAF7ER3Zuk8ojMOKi/jwctTfIi/9I7XAVfSuAJPgITrBBVbGhXaHER3ZfbvR7EPNTR
         kbjUH8sNhNrXurEG8ZY88Ea7Dq7K6AdwAjpWVQezOZ9r8iE5sN+RjWtw0J44lXJCiCDK
         8LwjS7tG4+Pe6ic7FubypsflkibDgdY/74Hhp2PFPN+68ztR8LwhBIQmiF4xjd0gM+iY
         NH4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798606553; x=1799211353;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q+Ud4RUQ8yjIYWhuM9DRm87/JK7JlsBYuM8pNHlTiWI=;
        b=X8Swl549s3duqyRszeX///mxC2OPXihJqv02eW2M6H6JDBHZpRztA1A2MVlONT3yYD
         rj0UGsjFBqVJkP4wAAu859QUTwF7n8pysGhJsKG9HNCGsNM4hv5SPev3gRDRQ3M9nTnH
         hV5FN90Ay6jaogI8b9885XTJjpsEiszH2ughFRcXBQHxt9e8/3wE4dGs56kZ7Gypj/Df
         n+/Lo0oVEiFc0zWyoDs9tiAX6JNQZ3OpYIUICs4do8EO5ZOuVxHkNiggxhMvSXvP4YF2
         92jRnAx2SGR+4b0yiR2IjVafR9tcjcyGTWCMKKwvAPF6NHL0pqomWGSuoawaKtfunwU6
         PPiw==
X-Forwarded-Encrypted: i=1; AL+hErFvq97SSvI2OjvJ2TGoPkBD3Jsrhna3r9IbQ/ERfYx1QurIHJ+Vo+sxzaxYoCZFurSVxgDFpU6u75E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFT6jvTiSOtOahIUymh0v4zx2r1InsyRx/8tEhOXHsr58RV/bym
	td/6RsaUA3pyYt/90A98W38tMduDArvr5pqUrvpBAujxuHgrN7tjGazP
X-Gm-Gg: AZFdTZe7K5vOQcwwZ9D6nL0P2u+oEeyCPKfUM2BcL7QvA9uLgDqklx/ltF+1PY3cdMO
	gMcBO/CT6H2ZWAgx/mBxsAU59bNbi9ICE7qabzd6yymAcFlUboGm1Qwolvf97hWZ/A3Ps0dGXZN
	tuW7VkVX1iXR661rKZgWFuHrCfKXcIhSO0GoAoGOyzZP4J3NMco/I09Q5DKRonQKj2aVpz8MgU5
	9nDT/UXpoH0bFwRia0BtiJjfIzgpWu02/b59grCslCsH/W2o5XFehJcNWheuO6F4yxVGxFZWSbo
	HSvL7zn1uozOTsxGhExRkNfzi9QEhQjN28/TFQbMatuVbJDrlaQ9GlUjTM/aaDK99Ij4gVj+Oje
	uXFiP8ZngMRMYLzoBrArNO/EaXxGht8Olx1MZF+6ctkQojBViZWcJKx7y7njcaHM7B+jQnfFATZ
	hdC9cL7HOOBwfEZx8mCq5neDLqQvjNSC6n3l98YIVKUWav5wzu+i8B8+Uzd46Z0DWBsfUz1H5Di
	Ab7ctjc9NeHFXrk/qoSKCElsSK0rwGfJXkEzukfxkCxTnS7q1Hd2YBzuhWV3J9eQBeXmxbR0FLx
	S19RDi82OAimQ+s/4d5T8StuHb47XWawjnmevxZj9xM8Djz9465QzNParIYGnduCu7NJ+BggYLa
	i
X-Received: by 2002:a17:90b:4a50:b0:3b9:5c7c:d492 with SMTP id 98e67ed59e1d1-3bbbb7c28d2mr20908855a91.49.1798606552993;
        Tue, 29 Dec 2026 20:55:52 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm29612425a91.1.2026.12.29.20.55.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:55:52 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>
Cc: linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org
Subject: [PATCH] dmaengine: arm-dma350: Look up the descriptor under vc.lock in d350_irq
Date: Wed, 30 Dec 2026 12:55:48 +0800
Message-Id: <20261230045548.449338-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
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

d350_irq() takes the address of dch->desc->vd before it takes vc.lock,
while d350_terminate_all() moves the descriptor to desc_terminated and
clears dch->desc under the lock:

  CPU0						CPU1
  d350_irq()                d350_terminate_all()
  vd = &dch->desc->vd
							spin_lock_irqsave(&dch->vc.lock, flags);
							vchan_terminate_vdesc(&dch->desc->vd)
							 -> first list_add of the descriptor
							dch->desc = NULL
							spin_unlock_irqrestore(&dch->vc.lock, flags);
  spin_lock(&dch->vc.lock)
  vchan_cookie_complete(vd)
	-> second list_add of the descriptor

Take the lock first. If there is no descriptor any more, only clear the
status.

Found by an experimental static analyzer for concurrency bugs. The patch
is manually written, with partial textual assistance from Claude. The
bug was examined through source-code inspection.

Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/dma/arm-dma350.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -470,13 +470,21 @@ static irqreturn_t d350_irq(int irq, void *data)
 {
 	struct d350_chan *dch = data;
 	struct device *dev = dch->vc.chan.device->dev;
-	struct virt_dma_desc *vd = &dch->desc->vd;
+	struct virt_dma_desc *vd;
 	u32 ch_status;

 	ch_status = readl(dch->base + CH_STATUS);
 	if (!ch_status)
 		return IRQ_NONE;

+	spin_lock(&dch->vc.lock);
+	if (!dch->desc) {	/* d350_terminate_all() was faster */
+		writel_relaxed(ch_status, dch->base + CH_STATUS);
+		spin_unlock(&dch->vc.lock);
+		return IRQ_HANDLED;
+	}
+
+	vd = &dch->desc->vd;
 	if (ch_status & CH_STAT_INTR_ERR) {
 		u32 errinfo = readl_relaxed(dch->base + CH_ERRINFO);

@@ -493,7 +501,6 @@ static irqreturn_t d350_irq(int irq, void *data)
 	}
 	writel_relaxed(ch_status, dch->base + CH_STATUS);

-	spin_lock(&dch->vc.lock);
 	vchan_cookie_complete(vd);
 	if (ch_status & CH_STAT_INTR_DONE) {
 		dch->status = DMA_COMPLETE;
--
2.46.0
