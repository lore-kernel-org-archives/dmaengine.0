Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556780;
	b=R2HK0Vf/BNvEyy7cSLkPEEz4w+u35zZ211zHnp+ioXRp3j48QQnKYorLmu0pg0utAi/K
	 RrzKB2RTCD/hAd50C1j0zK/35VeAk43ysuLTBTq1gM2kTm96L27x4skCnE0WrRLDtidBS
	 lmHKY3+rwalDWFep0aq047rPg+28x0A0Xj8P+gnYHk52B5ZNzFU9nw6uqR/0yXgZz1RVm
	 tyQRSPr42LfFXpeHE50HK+l8WQ/1xS4nuLjqpFH9hcRhLLAad8F7gjhRdW6NgPaMEgyej
	 rIYtkH/ma7LGnLegQsBoEeWzGs0kxHtma0jL5ie2S7aXv/eXD40xibZylnMtTQz2kng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Or9nEmv4U8qCc/67spTLjqTrKROBbVjRx8worMhDRSM=;
	b=fVfkK0ySjNJbh/HI8r1Z6rhSrJ36rwU78xlGeVszpuJp/juO62FF5KFSKKdz/rfnMW5y
	 sxA0hu8ylUslmZ/xGeet84hJoKWdmAqXlLyCW6u3HqL3c5NbRqSVOQpZf+gbNgET3LepV
	 uousraWXW+kn3Qa6M864mflPjEk7HQ5VSs0cOQ+AQI6ACoGTPBdCTafj1H6/pXWf5mt12
	 U6wGBYGJ7iz+idcXWOYJXqHX6G4SYBGBv0708U+bTOqhzK14+ZCQ7uMnAkm6/sdRip+xw
	 ixPICE3+FMry2jI3mwEGd/OJzzRhP373YUSXvM9wv/Q+wUFcCY++/6M/wvyVXkrmb9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7wu43Ut;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63871606A31F
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63871606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7wu43Ut
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f712c0186cso36789825ad.3
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:06:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556780; x=1799161580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Or9nEmv4U8qCc/67spTLjqTrKROBbVjRx8worMhDRSM=;
        b=l7wu43Ut2Jw6qVjaKJVXiiZ7CR32lc+KC2oxtuyBJBLHhllkIsEsKV7wPStPvB2Agh
         1s1VMg32ItnoSRlvmmzDBJekHG7jf63mbWEF7DcCP4ZM2XF8WO5Q9F+ZG1vCwsb+6GcK
         6Gfg4nqtvVxknsVWSE5jZsVXJPv9+row9gkpR38aPq0zN7DTnuc/pKqADMPDX4NYQaKX
         KtypkAYUZkeFhShD1uvPU0lH5yjLs4Py/Kjdr8YKajPxQ2QeJMbOI6GKTpa6C/iu65Sy
         tVmXqqdpOqmmkb7qJs/L2w4T8Bt+14A2/UucZZQiBAPNoNv64brCUtIuM/3YDVVP0/QU
         NiQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556780; x=1799161580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Or9nEmv4U8qCc/67spTLjqTrKROBbVjRx8worMhDRSM=;
        b=ElPUHp8Gi9TV8wP7MUYrW8O9gp1tqqrNES4iEkPk3puaMTbR9teBKn++jiPM6ak11R
         H23jqU/HYm42ATFNfc0Mn6uCxhJlFFEyeFpz3xP58jGdjw3yR5oc8pME/3y0y7BZYL8o
         oyqdc7U8+LIXynCqH8pNoyVDGIjkO3S+NXty/HyhL7RkTcZa8i9lsDt9hZKYQY9j+J7a
         a4eb9XYD/UjXqA4tg44KzRqg5s4lOinXJhBvjaoUobcfEKmVs3//i+BqHKlskXxyn/jb
         cNGxm1nvtfU89wJQJ7vCd4rbcYLWfBEj8LZ/DAANW16zwKzTOvqmp5WNV/B6DqkPbFWF
         J3pw==
X-Forwarded-Encrypted: i=1; AL+hErEYsXo4Zy4df16bm3VrKT9NpPQftN0Cp75VfhdbOFcgTz8i3QQOMWcQ1fy6IUzCaCVD6U+drRixynM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKoG5JqMbvESzUwhNlp8ZbJhHywwCHHK3e53StyTZH/5vSZlNt
	EhpHGa4/YauhQ5vyNS3gAnrJP8O2IjQvRBp2kMxPmobc9DtlBcm1T1CT
X-Gm-Gg: AZFdTZef+CXvuFStgvKi+DkXPyqkPvqATzDSsWrGpitf5ibC1gBNfcNZzB9d8DifDnl
	GvDNo1vb9voI7BwypIX1R1/Hhop6/W9uST7pUNwbL1mx5W8YQZ/JA+uR6Hrx0RHY/0zHhjq7gqM
	Ekrh+F4y9y156Rof5EYQS2YWTCw3L9vRapzOmt7MIcxwwYdbO3Qgz8vo5CdDEgkmGH9ZiWB8hV8
	QIHDIPdHMRztFO4IHaL+jokF18Ws+wz3/4ztKCGKDg73nyzDm7qPe7ExznFPYRd4bQJ/CQ3FGNx
	/2sDYpKU9lDiKnCwAsICD/oq6cqgPrr6PqTEthjS3PyWLXJRyGFTjxtDF+nsclaTMzYzbSgGTxO
	UF2bOlmZmv6TCPetIcg8Ftj95Zvs3AUOKaRz9P4SaIF5pg9Z5qLywqhSTgAMQmvz3E74bvD0djd
	HiWhbJBtfFAo4JDLGUht4FtaDycWuNaq3aXdYWozAMYBLZXCQG2UaeVRf3EPTIALYdXjwxz2oWl
	3XgUSlhw475rtrv0YcecKJo8FY2YvVmMz/LdgVI5JfKxYYkTajACFFcDzwAzKw4aeiaUuVJ/mA+
	gjycgwFHGm9l+wJpVSvkAGbOH7hy75QKD8JHK9ip+kO04/q81OLS8U5CBczTXYCvMCIb4Zb4
X-Received: by 2002:a17:90b:3d92:b0:3b9:58d1:660 with SMTP id 98e67ed59e1d1-3bbbb7c3b3dmr16844858a91.37.1798556779741;
        Tue, 29 Dec 2026 07:06:19 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:19 -0800 (PST)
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
Subject: [PATCH v6 20/29] dmaengine: xilinx-dma: use dmaengine BH instead of tasklets
Date: Tue, 29 Dec 2026 07:03:52 -0800
Message-ID: <cd1fe4ede79495a14a5612d68db150ed09ebec8d.1798555165.git.allen.lkml@gmail.com>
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

The MCDMA interrupt handler scheduled the tasklet with
tasklet_hi_schedule() since commit c77d4c5081aa ("dmaengine: xilinx_dma:
Use tasklet_hi_schedule for timing critical usecase"). Set up the
channel BHs of MCDMA devices with dmaengine_init_bh_hi() to keep that
priority; the MCDMA handler is the only one that schedules them.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
---
 drivers/dma/xilinx/xilinx_dma.c | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/drivers/dma/xilinx/xilinx_dma.c b/drivers/dma/xilinx/xilinx_dma.c
index 69f61ba1652bd..5cc15b9d06b0b 100644
--- a/drivers/dma/xilinx/xilinx_dma.c
+++ b/drivers/dma/xilinx/xilinx_dma.c
@@ -417,7 +417,6 @@ struct xilinx_dma_tx_descriptor {
  * @err: Channel has errors
  * @idle: Check for channel idle
  * @terminating: Check for channel being synchronized by user
- * @tasklet: Cleanup work after irq
  * @config: Device configuration info
  * @flush_on_fsync: Flush on Frame sync
  * @desc_pendingcount: Descriptor pending count
@@ -458,7 +457,6 @@ struct xilinx_dma_chan {
 	bool err;
 	bool idle;
 	bool terminating;
-	struct tasklet_struct tasklet;
 	struct xilinx_vdma_config config;
 	bool flush_on_fsync;
 	u32 desc_pendingcount;
@@ -1230,11 +1228,12 @@ static void xilinx_dma_chan_desc_cleanup(struct xilinx_dma_chan *chan)
 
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
@@ -2128,7 +2127,7 @@ static irqreturn_t xilinx_mcdma_irq_handler(int irq, void *data)
 		spin_unlock(&chan->lock);
 	}
 
-	tasklet_hi_schedule(&chan->tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	return IRQ_HANDLED;
 }
 
@@ -2187,7 +2186,7 @@ static irqreturn_t xilinx_dma_irq_handler(int irq, void *data)
 		spin_unlock(&chan->lock);
 	}
 
-	tasklet_schedule(&chan->tasklet);
+	dmaengine_schedule_bh(&chan->common);
 	return IRQ_HANDLED;
 }
 
@@ -2919,7 +2918,7 @@ static void xilinx_dma_synchronize(struct dma_chan *dchan)
 {
 	struct xilinx_dma_chan *chan = to_xilinx_chan(dchan);
 
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 }
 
 /**
@@ -3010,7 +3009,7 @@ static void xilinx_dma_chan_remove(struct xilinx_dma_chan *chan)
 	if (chan->irq > 0)
 		free_irq(chan->irq, chan);
 
-	tasklet_kill(&chan->tasklet);
+	dmaengine_kill_bh(&chan->common);
 
 	list_del(&chan->common.device_node);
 }
@@ -3340,8 +3339,11 @@ static int xilinx_dma_chan_probe(struct xilinx_dma_device *xdev,
 			str_enabled_disabled(chan->has_sg));
 	}
 
-	/* Initialize the tasklet */
-	tasklet_setup(&chan->tasklet, xilinx_dma_do_tasklet);
+	/* MCDMA completions are timing critical, keep them in HI_SOFTIRQ */
+	if (xdev->dma_config->dmatype == XDMA_TYPE_AXIMCDMA)
+		dmaengine_init_bh_hi(&chan->common, xilinx_dma_do_tasklet);
+	else
+		dmaengine_init_bh(&chan->common, xilinx_dma_do_tasklet);
 
 	/*
 	 * Initialize the DMA channel and add it to the DMA engine channels
-- 
2.43.0

