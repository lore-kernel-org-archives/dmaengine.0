Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743330;
	b=2K2SYchNSld9dsZFpnOWK077hjlJhXrsOuIEUbE/hpODE3qlsqA+fhOFSxX/pmKq43Xf
	 coTFPZ7lkVbKG6cb4+YwDM9026NuCSbKLAynPXk3MOzT6oBe8wbLaWxc5WTHnuz6ki2uA
	 5aGahV8jciAccNErhHPfm4FPQ+Kb6T13mWxw+uxK6U+ZyUczpZh6f5i7xV6jGExrbD8As
	 FYSlFVCcMsmc3oyTMGe5rFMYCOQIHLDhAXwpE31f7Gei3coEzO29AYXyDplhXI75Mf9N9
	 4KjHV/qLqWLWnWSqsx2qgfDUxS5dx+YkkwiXaVfq5ZpHaM9yjpVWyLcGwspppCD3hDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
	b=WnXlAoZfFGK2Wj3kpn3k9OxgyalcmgAOxD46cgWLyc5vDW/AEawKiCTdUR9DjaNS7nim
	 /IU+vYGfv02izaj8242m8wYdNcnUWeUhqPdzsafITQy7zHMDcRsvUFwdvr8zKkKaEZsD7
	 jPpF8v7njOwUt3LsmwLFYm5dkxatvk57Kzqrv6jJbceJs7XERADrYaBJPK9Kr5VVKtNeq
	 swSi2L37dmZaLqvEzQfyTi4oIFyw6FmaRLqJSurZQeBuBY0taRhN0bNOQyqoDHCt+3k2O
	 j7n2un4NYdW0NcwCHVizozmiIRn0cT0d1eYCnBJompNBVxDlE1RWV4EO7+nynYUumFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WrZ20Ejt;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA4F9606A691
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 15:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA4F9606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WrZ20Ejt
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so2163845a91.0
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 07:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743329; x=1797348129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
        b=WrZ20EjtC2AphSQPZxpT+yhRJb1YAXlXaKqr5Lb/JKdXgxIbLdrWvlpoBgkAgIXarf
         PEU9yiLdUwCvn9y4uUo0sUvc1ExdNWY2upkTNPtK3R6bMjzqb8VjZ9u7F76Jmhu7TzVr
         V0BICDAPn4FClEUBc+wcTmE8hEuWqLmz8RL8y/fbBIfv76Gm7YvDu4sHipNdOukWi0iz
         NAsoxDaAnDI9DpG474QiGGhRl2poJ6cs+bdO8n44Vy5UofXLJ5wuLL5FtGh1W3AT3GNZ
         C9AvoirEU4eZQd8xiGkSoaYfZAAaDai2vCHFiDgKkwsn7H5nNpfBKvmTMTn0+fUAqyjn
         Bpgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743329; x=1797348129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
        b=ZmSZrSYEWKAa0zad1mAaM8torn+rki65HTzYjT1/OjHdTYrfdh0I9u/QwXF75hnHxy
         vDCTLkqFTBN7KH5UnAQaVsZPzSInlAXbH8pRDopzvRcs2/jO3jiZRYKzi0auFJMtYwGd
         WN/SV8zI0LNfQUgpZa2b/9yzc+EKaTdLpiaCL0Vc31rztrbHjl6g6MvBMCXuD65Bo+jI
         Kn0KcebjtOpkWuugcbeV9XI4pG0LzvMPdtAiO0TwafZglzxzcmCjFot01BnwmBxZC/f/
         oNix90OKkhsKeWvt++cujJ4V9wEPEG97LqW4bzwdEs1GbFnUm8uerkaxq/4TJmIEGKjg
         w/PQ==
X-Forwarded-Encrypted: i=1; AL+hErHhQLBY7bTWtJlpw/hdyKymMthccJCrWDruLtzZaRU1T23Zz+jMAqjWs4IHu1foWwHmFzDYtCSWm4Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uE18enb+RdkJDoUBi3byGCCxjJBEEHZsEAP5W2XJs/pfv+XoEBQ
	8ZKFTvGwcc2qfIlPmkoyq4RhHh9GW3OWbRS1COHUjZlYw9VPW1VHqhh9
X-Gm-Gg: AZFdTZf1CwZe5JcEB1xXA9oBaPY2+iJ78ABCC8iB6m/T1Ds5E4z9/NtaKC+qlIF9TJg
	KQ5m96SA7wcbd27dhtoNSfplIlleNcBY1IeVBk6qEH6oCkriT9XcUE02VQsx7Gk6xVsIuCIkeGu
	BvOBhP13m0OipAAccMJWHWdFNs8dbFzUSZlMssL+g5ulDY6j9kIFHUdzEFeoUayqDtqshyn97Ny
	Gfl9At9K/xo5iM7CG4tENzneFo5qgVmCHPPi+CAMI2XU0XG/P90knOgnjg4xmYTKzvvufT8/JUc
	cY/JZaj9tLA3JP6EYPvl642zpQoX2Aw2+brRK1bDsLNI4/wY+CM8/kSgB18PLjY04Cv9NCo/0cw
	YHFBQj7aw2kS4Kohcsr4nvMT7Hk8GhmX0cGOydtN0LWSZOXVXR7nofflfHux8/F1Fcp4l7Czc5d
	5i56iQ4pIstUyo7y2DYBDIFQC0txid9rz+LX7bxjX+FldDRhAvLhW885DtHI3kmsZzKwbyrr/sN
	wVdBt+e/1OrTkwVEsp0hjPY3rpBMxk3DUksg25I8MFlvDmrKz8/xdB7ltqoYgefl0nsXGtgVNW6
	hP4Jax50LV2isfCLYyAYItZo6luUr7M=
X-Received: by 2002:a17:90b:2804:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b5e063ecadmr13882889a91.56.1796743328905;
        Tue, 08 Dec 2026 07:22:08 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:08 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v5 14/30] dmaengine: mxs-dma: use dmaengine BH scheduling
Date: Tue,  8 Dec 2026 07:19:31 -0800
Message-ID: <c80122efcf0da16b2941db350ee52a94874728fe.1796741956.git.allen.lkml@gmail.com>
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
 drivers/dma/mxs-dma.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/dma/mxs-dma.c b/drivers/dma/mxs-dma.c
index 7acb3d29dad30..149ac402f7b4b 100644
--- a/drivers/dma/mxs-dma.c
+++ b/drivers/dma/mxs-dma.c
@@ -109,7 +109,6 @@ struct mxs_dma_chan {
 	struct mxs_dma_engine		*mxs_dma;
 	struct dma_chan			chan;
 	struct dma_async_tx_descriptor	desc;
-	struct tasklet_struct		tasklet;
 	unsigned int			chan_irq;
 	struct mxs_dma_ccw		*ccw;
 	dma_addr_t			ccw_phys;
@@ -300,9 +299,9 @@ static dma_cookie_t mxs_dma_tx_submit(struct dma_async_tx_descriptor *tx)
 	return dma_cookie_assign(tx);
 }
 
-static void mxs_dma_tasklet(struct tasklet_struct *t)
+static void mxs_dma_tasklet(struct dma_chan *chan)
 {
-	struct mxs_dma_chan *mxs_chan = from_tasklet(mxs_chan, t, tasklet);
+	struct mxs_dma_chan *mxs_chan = to_mxs_dma_chan(chan);
 
 	dmaengine_desc_get_callback_invoke(&mxs_chan->desc, NULL);
 }
@@ -386,8 +385,8 @@ static irqreturn_t mxs_dma_int_handler(int irq, void *dev_id)
 		dma_cookie_complete(&mxs_chan->desc);
 	}
 
-	/* schedule tasklet on this channel */
-	tasklet_schedule(&mxs_chan->tasklet);
+	/* schedule BH on this channel */
+	dmaengine_schedule_bh(&mxs_chan->chan);
 
 	return IRQ_HANDLED;
 }
@@ -781,7 +780,7 @@ static int mxs_dma_probe(struct platform_device *pdev)
 		mxs_chan->chan.device = &mxs_dma->dma_device;
 		dma_cookie_init(&mxs_chan->chan);
 
-		tasklet_setup(&mxs_chan->tasklet, mxs_dma_tasklet);
+		dmaengine_init_bh(&mxs_chan->chan, mxs_dma_tasklet);
 
 
 		/* Add the channel to mxs_chan list */
-- 
2.43.0

