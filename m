Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556758;
	b=k0bHdCB/pUqMoumZgEgir7tQAkJuIK5OzW8bl4Q0lbj6E37em7QZs/JBX834G/KJmJHC
	 PaxnQRCyPNxntqball/4plD9ClWL6Ln5m1iHYf5mY0VcJ9M16ySx8H+tI/3xI3LWQrcZy
	 vcrQFcjSxqHeAu9AhQzJ9qI8ajYbpyj3EK1j7O7/xufgQFotiNaQE7rlaXCQ6s9MLSq6R
	 +54FXsUTZ4KP5aTw188h17bVwwAwEExILVS7mpCg3Hu/0J2FmGRk1XmfwIb8nFsJG5k0S
	 aitYAoJ9objZYodB4N7yjLgJAS4WVqAaWsRbJUExq3AqOb9qChYsUBIHNpjQAuMOaYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qBjFtoFvo7NMnmXMjCdK8j0Bn1EMfoqIj9CDMz7q5l8=;
	b=gCmJ1yf+dAm8A4H2ZY9m3PUMxO+Q3IuTB7lgSDklIOpdLAFGvP33GZ6nGP3wqrMqkpbN
	 Mh29Kn86bHd8AXHq8iutN1ny0uZ7lVxubSWWZdtqg9eN8RVs4c4FFOfvpTvJo6V0pstiL
	 9tVaEl9zhWEqrecnCDkXZycUXByuokLoKFX5jdX8zE0pGuoJ7cFTxDo/KfejpKqZdDZzM
	 r+h+idxBXWYlL/cfSAOT/Y4jIKbH4zRPU2mbqkWCgflF1Dp0aLxwHYqxSHmfmSK0q460r
	 hVHQ3BAW2TeeKhMSIdyJw2T/9yb2vOEmKtGF+y6sdoxst04attQFdLOFp0W0smicDGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GPV3e80C;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5FE606A682
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A5FE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GPV3e80C
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f262056765so3084046b3a.0
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556758; x=1799161558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qBjFtoFvo7NMnmXMjCdK8j0Bn1EMfoqIj9CDMz7q5l8=;
        b=GPV3e80CyCqjzKRTe0y6VP0yWLi4bXy4SM7XpLWyY11mJog76oVcGZG0is/EXEdyTz
         XnqZkZqtNcSPEX5e30rkQkfK5IG8wCMiKhfLJTfNA6pqdhIRDagxhFo9KKPkv6S/mBL7
         OmODmt9FjxR3ax8sczZ+m4yx9cN8w6YRJpZxtyKlXdZWbBT+wHGIipFT37/n5+vNdVLZ
         5I1EToNu357+fZqR2wM+yYtnTACNXUi2IwCGuTdPiToF8Bph6fxKVQzZhT/wYsaEBxmx
         vY8sPCLL0n3RWhN7bX1AKnYDs+IHWLOQ2n+JV1hr00WJfQr2d1fKVwMaP83Z5Ct2M5F2
         Vgxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556758; x=1799161558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qBjFtoFvo7NMnmXMjCdK8j0Bn1EMfoqIj9CDMz7q5l8=;
        b=NCrSjf+ljh6CPGSYq/YDNbbVha9+LxxUL5KA5OtIBW8WNvErrTgynfpjd8SFS+oBz3
         A1HhvEmbIPCo66FbAUsFzNUkDtgy6ZDC3DxvMcAIBua47pOkKsKAsDrJAYmVQHFupuu0
         8F9+JU6tMx4F33tj6CeplmDlNyGYOlWkrkqc2i5hClTzH1BtLFemBYUCEdW36bGaTGfN
         E39i4E1sU8fJYUJMEHXRmGa+Cy1B2xlqH1PXs6vwG0+Oti+Pfnzle1Pra1YSdD6pMPOA
         fKhbXWi+DGwYnTZhxez6A9Wm01YzlX41u5tWBAG5wnayGXZ5WHqRuQGeRcBbEOGADp+o
         sDNg==
X-Forwarded-Encrypted: i=1; AL+hErG5WL13FbcK94L6lsslv+enyCNPllTnsYjW8MvPPfHrQ8ToBhV0ag/Amek2Fcu2FkO30N6wXsslOMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiDY5FF2xocMRCEvajBBOzOfcaJT8T0Rd5e7RfzvoVd5jLQn/7
	miA9cFr1bMJ0piebu1IvYoYmw/A9CzgQ1aI++v5IIv3QnAr6DVxyR5mk
X-Gm-Gg: AZFdTZf9VaEHpCCNxzc5Os2Yfm2mJ0yl3N+BBu+TIi3oHLHS4kNIhQryi1rGdbHQiYw
	I6+RGBnOuWzTXRMxVWqBPb31Pgn3f0BaTN4NnTnCgJdyiVMZmlOq0OP9khU8v+zYhiopIA2slo4
	abh1LNo29PbO8s7MlE5F+WnmTFbMQt/1bo+qVVSJQMYzpsza5OHcz4HYldSwhHwrrdwoLC7odjG
	dBZKQNcw93xfvu8AX1xuLM7Sp+779ahrlni441EBCmHxNuKq5LZyc8E/MKEUNY5piIkJst8084+
	gjMiItyxCuPbGHahPpasEshuH8Pqr++as4DeQJXOX0q1xb0zL/wXu545gefg+CZFJ8VFw1cYa/T
	e6XcjkKD3HipuYt1ryhprn4l1GD35tN9S1WVYMWaOD3MrHMq7papERQ1y3ftAxIDIokm5spGSCN
	HJ4isQ95bH3gxfBYWmgYmqF0X/prlhLRPo2UO0sIRL2HOaPmIMFvFqm7uClXmTpPHhl71JOjISt
	B47zXWdpXcD1U3T8rGmeXbpMe5pRksPDP5uFe/F/nRScLP13RDFJtbwReOWIwj3mlD7aF2F2DzZ
	mOwQ1ZYEz1fLQWx79OsV4MWyP2WecR/8YZThb2oRSG3tnNvEiDrSRfwoMapZqvkB7QAEk9g7Kw=
	=
X-Received: by 2002:a17:90b:3d8f:b0:3bb:8f26:8890 with SMTP id 98e67ed59e1d1-3bbbaeb488dmr14976214a91.4.1798556757934;
        Tue, 29 Dec 2026 07:05:57 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:05:57 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>
Subject: [PATCH v6 13/29] dmaengine: mv_xor: convert irq tasklet to dmaengine BH
Date: Tue, 29 Dec 2026 07:03:45 -0800
Message-ID: <5416a996286fe56b2237c2edea9143b604f1c946.1798555165.git.allen.lkml@gmail.com>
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
 drivers/dma/mv_xor.c | 14 +++++++-------
 drivers/dma/mv_xor.h |  2 --
 2 files changed, 7 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/mv_xor.c b/drivers/dma/mv_xor.c
index dec01b6264d7a..d50dc65248aba 100644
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

