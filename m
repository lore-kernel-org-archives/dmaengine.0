Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743349;
	b=q87ch8Bqy7iehTm8tOgMHoU8TAmzHNL5tQFhS/Pa3DTfwuKDWfcEtKlbp1e8lkVcViU4
	 RUdxC0BELO4IXF4nfa6qyJY34Td59bdKhG3tmJtgvTXwPhWJQ/DhRhKVPw865+jgTDYJn
	 S7vAHpyRlVhVr+q7HnxOnlmAbzJYdtZwSgOZi0Prha96eZ0S3J85+fQ9gTQtsP8n7tFj1
	 RIt4hWDsnE5P6IW4bT3oESAXUvAJAKh/L2cPxAyMZf4OkkeTYtsb5lrjC9okFwN+2VyIQ
	 3YnSmlbFnRGD5UUn8rgaabUFv7RsUStcFEPeXAsmsphso11Ge8Z2IuwEvjvy5MybADA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D25KknHVjCTMw290WE0z2DOIPnFIN9fbA84aXDhBQNE=;
	b=vwfsS1rtZRYTn18Z5JynQ/lSodGEVP9EJdSzTjil1QrRqBAmMl/PzyMiflEEXOHE+1mT
	 snOq6yd5wXhJBN1kY4nS/pCcQ3UWPyUTF9oxQDq163uAHjlUDzZeVMbx8bBB1FiSj+nKj
	 93B57Hxm4dM+UV8gmPR9NwbzYJ/WWjO4nwa4c2Dzu3DjubgFbtwDAIR1UjkeSnnWDb8kV
	 HdBqLt03h3sP+fX7LMot3b15J3yjJY7BuB1POdTwqPcvHnqGQuQOvyvG6ErfJLvTIAgiB
	 e/tL+GAWDDd4/BRtORAk5XJdxDzjBvgs0/TpoPKtYMv7Fy7wwfpS5zRtlPTKRyqn3Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vaeqd0h3;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E07606A6B0
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E07606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vaeqd0h3
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cddc597d062so2609484a12.3
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743348; x=1797348148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D25KknHVjCTMw290WE0z2DOIPnFIN9fbA84aXDhBQNE=;
        b=vaeqd0h3uPkkai1QtQzyJMWapt5OFC4JDrItn5k4hCFYO2BPWGNJPN+FrjfvwmVq1h
         yY62XZXNZY38GHvGbcozWXhdBAaORb7H00XsPlMph52xRZzNGT0LDRlmhH0flnyYBuR1
         2kBcDJj4/yiP96bZyi49WqB1TPPuDrPeXFG8fUapw7NVHoDXkhOGcE2CRpsvrcQj0Pvl
         D+f+QVdhml6Xys05MifG41rKvPMFetQaediflgmddkE6P5J2xyUFPf+3Y3tY1nRZ5lIJ
         VxVAzkZ+Z4Rsg1tkpFU4dFxeMaMcCO3ar41aK0PzKPz5cFJIaV6UGoyCY+GwPRNE+0S4
         urIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743348; x=1797348148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D25KknHVjCTMw290WE0z2DOIPnFIN9fbA84aXDhBQNE=;
        b=FM9nCYSzVL/f0yKnh/ZE5CmDsgXqTdKLaJDziQR8EH6PV6xAV+GAFkqnV82TX/b8D2
         jFtWZ1YGhWhfb1Uk5oiNbVjf6U5avcD4Ar/KoqcQRl9RscQR+Ga0UqYLM3mvekqsL5yC
         SkPlddIDypmnVAzKcRCss07xh6wtCoGahyN//DRfYo4ermNiQhxXjWFXawMDbfmfNrlG
         h76n68GXbbYLw+M0DSRI7WbyXOPOx4EPPFsX5Vc9Aw61SFp/lH+K+bXoICmJ/QI7BCly
         CnWUoI40LfV5VB74eoPeIzk1NFeuYBf1HJuM0XMbtSzwC+hOEtEpPLEFTX+S+7P8LreU
         dwJg==
X-Forwarded-Encrypted: i=1; AL+hErHWIPE2xbxny0coYw6R3msKIZKE73hQRW4mAvAhE/GRUR1/HKX0Yjx/mGOO4gmAtbf7TMrZuA1CJ20=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqOnE869/0oQtw7ufV1jFcB/owSTUJr7wSTgbAqPcj10p3Xzz4
	oqdSiHPs8b0N1R2aq/bbtAG7lhzBPwJJctoqU6yB4dciPX3iOENS1MV4
X-Gm-Gg: AZFdTZcHXFq54RgwFd+iGUm6VfZly86tT+ORFC3zNQLuJI0AVN+memjKJfh4DpLiViY
	TbinT+yMsa4eUMmHBtqXU3PsRIM4dnqzAt7EIYOvcsoN/9qNdvezIBAi8IRfWlDe8dFwpUJCvZ2
	IIj0Z/xZm30LX+3g7vtmbzGA+5ijSl362VBONKNQv3j/f55F/bAa9+czlR1M8Gv6xX8XXxLH6Tu
	WzPOBBwkaz6rmYUmpkewaoGjw4XtIEL5UR1H0BwZgjqd27PpT/m1FcsXUCWEnnyct9JxASv7KQy
	Xn85DeZEE8phh603Ry4oi1+/nGp+4V3v3xEvtZfq/ooiDeoh1v46qDFBKQ6mcqG/6ibqKvEByI3
	56nlkEvzqvFrw3A4EKDuiQCMDKyQxKNCBccUNyrLgJQl0Rc/Gaxhj101KdcfSvnbwvLXg3l9RKb
	pgexiXua5199PuDled4UF/P9HI13R4AnSisABtfMptyc3FhWRX1/G+bSFCa6HLTy3lBLor/Ky5z
	6Z4LbERRVNZfMEse2vgJr6g+1Hv3RBSxbt09nqYtJf9mmz1qzqw/m9f0qN5pHxBB7H+GbsCZNg8
	ZZ4sAm5CUTp/Kw30gpTpROI/qpVpXtw=
X-Received: by 2002:a17:90b:2241:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3b5e067825dmr13836484a91.34.1796743348437;
        Tue, 08 Dec 2026 07:22:28 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:28 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Suraj Gupta <suraj.gupta2@amd.com>,
	Srinivas Neeli <srinivas.neeli@amd.com>,
	Frank Li <Frank.Li@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v5 20/30] dmaengine: xilinx-dma: use dmaengine BH instead of tasklets
Date: Tue,  8 Dec 2026 07:19:37 -0800
Message-ID: <f3063f537308e316cdeace9b85f2835cc9735c53.1796741956.git.allen.lkml@gmail.com>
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

The MCDMA interrupt handler scheduled the tasklet with
tasklet_hi_schedule() since commit c77d4c5081aa ("dmaengine: xilinx_dma:
Use tasklet_hi_schedule for timing critical usecase"). Use
dmaengine_schedule_bh_hi() there to keep that priority.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
---
 drivers/dma/xilinx/xilinx_dma.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/drivers/dma/xilinx/xilinx_dma.c b/drivers/dma/xilinx/xilinx_dma.c
index 0336941d40958..0834a167124bf 100644
--- a/drivers/dma/xilinx/xilinx_dma.c
+++ b/drivers/dma/xilinx/xilinx_dma.c
@@ -414,7 +414,6 @@ struct xilinx_dma_tx_descriptor {
  * @err: Channel has errors
  * @idle: Check for channel idle
  * @terminating: Check for channel being synchronized by user
- * @tasklet: Cleanup work after irq
  * @config: Device configuration info
  * @flush_on_fsync: Flush on Frame sync
  * @desc_pendingcount: Descriptor pending count
@@ -453,7 +452,6 @@ struct xilinx_dma_chan {
 	bool err;
 	bool idle;
 	bool terminating;
-	struct tasklet_struct tasklet;
 	struct xilinx_vdma_config config;
 	bool flush_on_fsync;
 	u32 desc_pendingcount;
@@ -1173,11 +1171,12 @@ static void xilinx_dma_chan_desc_cleanup(struct xilinx_dma_chan *chan)
 
 /**
  * xilinx_dma_do_tasklet - Schedule completion tasklet
- * @t: Pointer to the Xilinx DMA channel structure
+ * @c: Pointer to the Xilinx DMA channel structure
  */
-static void xilinx_dma_do_tasklet(struct tasklet_struct *t)
+static void xilinx_dma_do_tasklet(struct dma_chan *c)
 {
-	struct xilinx_dma_chan *chan = from_tasklet(chan, t, tasklet);
+	struct xilinx_dma_chan *chan = container_of(c,
+			struct xilinx_dma_chan, common);
 
 	xilinx_dma_chan_desc_cleanup(chan);
 }
@@ -1979,7 +1978,7 @@ static irqreturn_t xilinx_mcdma_irq_handler(int irq, void *data)
 		spin_unlock(&chan->lock);
 	}
 
-	tasklet_hi_schedule(&chan->tasklet);
+	dmaengine_schedule_bh_hi(&chan->common);
 	return IRQ_HANDLED;
 }
 
@@ -2038,7 +2037,7 @@ static irqreturn_t xilinx_dma_irq_handler(int irq, void *data)
 		spin_unlock(&chan->lock);
 	}
 
-	tasklet_schedule(&chan->tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	return IRQ_HANDLED;
 }
 
@@ -2740,7 +2739,7 @@ static void xilinx_dma_synchronize(struct dma_chan *dchan)
 {
 	struct xilinx_dma_chan *chan = to_xilinx_chan(dchan);
 
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 }
 
 /**
@@ -2831,7 +2830,7 @@ static void xilinx_dma_chan_remove(struct xilinx_dma_chan *chan)
 	if (chan->irq > 0)
 		free_irq(chan->irq, chan);
 
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 
 	list_del(&chan->common.device_node);
 }
@@ -3161,8 +3160,7 @@ static int xilinx_dma_chan_probe(struct xilinx_dma_device *xdev,
 			str_enabled_disabled(chan->has_sg));
 	}
 
-	/* Initialize the tasklet */
-	tasklet_setup(&chan->tasklet, xilinx_dma_do_tasklet);
+	dmaengine_init_bh(&chan->common, xilinx_dma_do_tasklet);
 
 	/*
 	 * Initialize the DMA channel and add it to the DMA engine channels
-- 
2.43.0

