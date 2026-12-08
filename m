Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743322;
	b=p0EXKdb3mLcgKlFaXej0Aa9MC5eZTfsQzgEfsw47YGARXG0wC0YS265HjvlZEOuC4zLN
	 44K44ssasB9uqaVxylZHxAh+nd19TRc9MOgo+g1LEC4o3UAg5M1ZuVKoAn8iBqQGbUSyZ
	 Mv9VWdIxp8HrQljCZ65I9Eohyl4lYxdAmWO712pvMygoOTMaM9+u4IAf22Pf5A97PDiRQ
	 gRzqygTWkSEofnCDMnHd/1+5LV45P55M+Klqhe+jxirkQd5HHk4PqvZV4nnFNwuSldxYi
	 cG//339THggdqJwQbOIT1yU7TxaYhWRzxDHE/LPVDO5OjyzxugFtCM+/bRLTF6TrKPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gn3fZ/Fit59GCri65KecTPpyX9y3v6NWJ5WqIeU+iN8=;
	b=InsNeEJQc6m5mCeLnsI2/YyPJeMkIXbawFO3dYCku10Jtxg+CRY2dQpnoP4b9gPhtmO0
	 y1QFYdljk0PYrE6nwSFt90qL/MoEGK7VdIY2pIW39mNMadui2RPKhdfwQEmaBH5dea2GC
	 fcIpsVjKDnbEoMTGLOUy4EzMwfEBjVH+cp37LLOTBjWpcu7x9ez6jf3YFzR3M5AtslzOh
	 9grZ/k3JK2DADvAOlbVR85rJ9O6+LxSue51+6qDQe1OD9Ras5CcdeqEAdxQF5xtsxo5cB
	 zAsWn/208qgzTCcYQvObudqgPW217NkG2OsVlYNzL59Z6s422haAnUqp4gDgRWIihYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="egCr1/2l";
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A60606A338
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A60606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=egCr1/2l
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so2469084a91.1
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743321; x=1797348121; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gn3fZ/Fit59GCri65KecTPpyX9y3v6NWJ5WqIeU+iN8=;
        b=egCr1/2lUc6pWGLTIk/poFqOtgjxKCmULdljduGXQgxMN735Ulhm0u27bGLcM9gN7C
         ggUC008LV+SdCN6rdI4WaTfKzzsySRxY4/RtzYOkWtsaMUSCI82QokinBvcaN40jA74B
         X711eddGx1Z4S4oCPDjd22u6nzf3b50VhqI+6uR967OxjXmIWzTsxHlp5zuHhJZ156XN
         l/biG1DpX+JKmT1S2a0CJ1w+klSw3N0dQpJTg2LZqRm38cs9kNVjtGWuL9PHWEIJxJql
         3S4N1b3OoI2zg+efy9BlJS6a4XBNcwst82BZkCR/ihecY73xeAaqtLKWm8vQIo9nX3ZY
         VFyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743321; x=1797348121;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gn3fZ/Fit59GCri65KecTPpyX9y3v6NWJ5WqIeU+iN8=;
        b=azgNrZdp/HsCU9LJJP+UqgEyElCT5EyW2Vi7Gz/ab1gqhNCfjL/QO6vtugWZojLVnx
         L6FlmE0JHVsFvMo8JJ7bgiM1+mvbf8tS97T0vC8hTOiTPa6hsjiuZRtBeLpxIWYQ9zh2
         G+m3gJ37hq5X11LoAO2C1ob219iE+9/59SetZNzymycLwTQh78I4TvS8xve5A5wzWrOH
         /7Bu5teSmM0ra56rGQFN8zxk41yNZvZilFbsehWm2/62HCw5JTBEB+mNvw6vjTNIynNw
         Iu/6dWDZR6OjvBkKFpmfzeIWbLykWZMI2A5mnhWJrn2vNmqTiv8L3eZcRNwk6I28vLLl
         d11A==
X-Forwarded-Encrypted: i=1; AL+hErFlHlYNn2RLRxlPjix8ppIuG5NNHUjhYfrDez/Zc6gAoG5MsA+lmw+5xjmrA9+riG6M+d6gOXPzKag=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0qIZ+/2fGRG9CDjQvy05n71uK7BNgf37j89fiUiO1HfmRDyaB
	OcBit0ep8Epbg5ovoqXuayeJWHQBSbqhYgcJsr7QDIHa1u7Uj3RPv4ag
X-Gm-Gg: AZFdTZflaFcR1xEGtsKIKLIqoctUC89P0nSvwgg6TfU/zmjTrkXJrITyG3vClsKIwpa
	8X+bcdny2yslGEUqvEjXBZ/Crs7Wdow+X5V4sV0Oz1FEBpi+0d571XydvQIYQLq/ylutSVBJ4Ab
	gyKrIqmxc/O4OWADyrCpT92iEI4+MB4g8XJ9tpy/8e+qhhoHNkyFcJ677NWEtZjYJGOLGgziE7t
	fGsCDKjG3n6dgyuPforHqUC9/at5pvEBFhmvfdXg/oHX9gVg0Ab+Uu0NSNhg+huPaoq1OPshO4I
	4IGxRZs6se10gvi++/cqhXbm8EJxqk6fVhGIdwv0VY4XDdGHuk89lkGo+AQF9lshjHRDGZmdLL+
	i8heTabhUyA6H+BeBlV0Xt5VW671gh/WsGlMToJQS0dq2t7u+ABr9bbv1+y+TUXuyYtWJaD9GlQ
	Rw+5U6lmcsGtjaFvwGwepaHhP1unNR3amaQWTgvJoHPRfP1st2ArpUDZVDNblDjq82RJFS2Xyrr
	/0CGxNU2TJRqkzMFCq2Q3xlGV1YSnBfAizNhDVNcuVGHps/a2Zr47LATklRgaBYmkFQCtxHRYMn
	a8R52eVOPm+T1SfpZcbggD/P9M/L/7U=
X-Received: by 2002:a17:90b:4c4f:b0:3ab:2d17:51c5 with SMTP id 98e67ed59e1d1-3b5e054af0fmr12985530a91.6.1796743320992;
        Tue, 08 Dec 2026 07:22:00 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:00 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v5 11/30] dmaengine: mmp_pdma: replace per-chan tasklet with dmaengine BH
Date: Tue,  8 Dec 2026 07:19:28 -0800
Message-ID: <51f362a80d20063622790900d6679e6f4b754b4b.1796741956.git.allen.lkml@gmail.com>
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
 drivers/dma/mmp_pdma.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/mmp_pdma.c b/drivers/dma/mmp_pdma.c
index 8abd24e2ffc74..a5fbe403dfb38 100644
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
+	struct mmp_pdma_chan *chan = container_of(c, struct mmp_pdma_chan, chan);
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

