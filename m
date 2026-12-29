Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556761;
	b=IQAA67SFp2wPuALVkYhqG8JJKQSMeEBXhgYolNHBjN6zCtNnoctoA2mDq/kzdNjN2cUm
	 ce90HQoh46Lj5hYIeUcARLyXc5qLNUksWG47Va1ZqZTabw7kfCkDvoP1VmWV3CK95RuGd
	 80mpiQmn9Rhi6t3DM1B4gDSwvBjUkkGqshzZfE7FGjyFAbWhKT+21+UfAUGsU3QdAhYHS
	 cNSK+xHHQR+f3G3D8X0tZ92VPWqmCkZTdu3uVUW4FFxb9QFtKuqNkB0pl6vZGnsVFkxd0
	 WPZv4uzvdf1rTheJup/8NEVDpV9Mgn/3WsZ1f0UkuxD/jSv1MFkzTvr903MM5/WYYNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
	b=4h/0LC8Rvgz0ZqQuEBDqNNNLtstgzkVQB9gYKousG8GW4JsRGEbbSSCh1qkhe20jw5aX
	 Xv5L5vcaCU9jCVH3S9swHB8XU6DdypOiLPfeVkwyRIQalQNKD1fbFSrL0sFk01vQXCfm3
	 A+84MYPZ45AXKmRtPpCrgGabYroGc3FHOwm6O9qK4Z/byp/FBCQPAlhzHh9XAhGOtE22O
	 zj3FuxddRRSrO5fj9QFqhZwD3RW7der9IL0/7APGs6QOXoMwYPbbGO82pxMbn9Ef5UgON
	 ZkcssZNv2xwVc+WAEGaqHrLYipFssQbN9ArGB7bmk+gmV/Ic3Do1L3VL5xuuLxEXFMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SpGbecMl;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017CC606A68D
	for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 15:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 017CC606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SpGbecMl
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso4014198a91.2
        for <dmaengine@vger.kernel.org>; Tue, 29 Dec 2026 07:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798556760; x=1799161560; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
        b=SpGbecMlSEpgyLtcj45no5taS7oolcFUs4AtnvdIovhIJl/QKnzmKccwU4qOJXHQsg
         ilct7k0Va81mQZK8/NMBpGWCvMMJa27AtHAXUmJF010lhIiDU6I3273LjZANw3cbL2xq
         yECkHlYsWgXhrVklAegbK2pGF8HuazN9eZmoxW/Bcj4GkKJhCKcWreqcmCkfMtRXgLN6
         khF+u6SuUZ3UAOc2bWXXjGJElmX2fU2D3VHTNFe2UtL67fEJbBCbyrDo/xjeIaip5rTD
         y3qWPlWOBZ3P4DppT0ixdtYTtl+MME2cNGDiC92p/kmVHdme/NqJbas28WzZlRaX9CMg
         r0hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798556760; x=1799161560;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=maoOcSKP22gJgWEexyiXieci6Yp9S68qNolnVXjVeD4=;
        b=b3Fwzu1pfxdeni39ra8A6gLlt1oXSyNxi9Nb2x9FMR62/MNMuItbqGqPbzKZy3B4lI
         W76L7EsjjZs5KbCFs6gYwdIXq1sF0a5dFGtjc+LhXZGP/BR6nxw3QNkRW6KWRYxjnvNe
         z4GaLRCcS4hFSMe4dMaBPPg3fIsbwWdX40SGceEJYweNkLIvPsiEsV+iP9S62v3ksf6z
         gJdk04frjHqgu/bxDXbzy3MWwq2Wb5gT2NGWGctlWTgwETsY+U6i4WPV4InDO5mb2e/0
         aJY/pSo09WCxiyDfFCiYOo4wnVghuliTk2m/53p+gmfbX+PM3YhUgr4L7rIalwUZmDZ6
         yENA==
X-Forwarded-Encrypted: i=1; AL+hErGeD4HP7TORFJBaaizdS83lKrhgz9DoPCeB8nYoJe8iwSeFqRQf4b0eoIUsgbZcYcZ09MZtX08RwrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMiCTxmgUnBDjPkqWJarKjjWil9G6phHxz/7K4e/CcmAnV4u3R
	rxTddNXhTmkgmLSqLzvB3PLEOHXLvJ5mSvKE/yvuoG3g1Tkn8HpX0IUFeU7IXQ==
X-Gm-Gg: AZFdTZcw/d8L3sx8+ARWh94J90ABa+Z4Ac95w0jaNe5eJ42sIhApkPd+mZpT79wtcI7
	WorLJzhkvgme/R+JjDVFgl+19xX71H01Rc9epySzVy6lF/bqgjyjaGn5g0m/N4gmd8g83Zn18dV
	jiR9G6g7aBjqp6NNEVEpvtk2FOOwixsNnu0uuE7hx5v74kykkQdAe3k4ACUvR21PnVPJdYnV++f
	jt1JCAD3I5KMxoCcjalEI1ogZ+Bguy+SX80b6wBTv0rCIpPC+yTwRWO9uk3tG7ygg6UNDIHjfdJ
	ZJecER5/r208Zrg95TDmhWSFoxlh/jw/2HfNUGpRlsBjaIVJOHwP0qlR4dVL/4NX7eG1VTQE/PK
	pCkGf8qSkY/v9biMF96Bhanr0OmGgy0Di3exZTHIA94SUjRPG3Ah3FEaLLbg/e9NqX4+D+TdBgR
	CMKYqaiqaLOVvsHkqHQR6TPCgbz1YPNaCaPgyxY2M0PcQR1u/JwnX4Abd6ptBSlKGnkQoK+PNoe
	oxcyEq4xzfTem2q+VFwQCpJwdGp3cRkloAb12mYiq7E1qsrBN4C3dEkFJCx08HnhEMcIi3rNfAh
	eas9hN9mQs6zCyeZiRTVzuKXUhs7Avsy/GUX2Wce/FV94QMCSek=
X-Received: by 2002:a17:90b:52cc:b0:3bb:74d4:63fe with SMTP id 98e67ed59e1d1-3bbbbad09b3mr19033414a91.62.1798556760295;
        Tue, 29 Dec 2026 07:06:00 -0800 (PST)
Received: from cryptic.lan ([2001:569:5a81:cc00:d75:7e8c:4d66:f804])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm46017319a91.3.2026.12.29.07.05.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:06:00 -0800 (PST)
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
Subject: [PATCH v6 14/29] dmaengine: mxs-dma: use dmaengine BH scheduling
Date: Tue, 29 Dec 2026 07:03:46 -0800
Message-ID: <ecf7ea38ea5f2129da858fa19b5ecef7984c918a.1798555165.git.allen.lkml@gmail.com>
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

