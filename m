Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961501;
	b=0nx3JS/EZk+9C/GlXrSaOHcIrzupOewCHJGsWp1dJrs85Ia2VU8UxTuM7xfgoJZUZkh6
	 dqysvtDDOSP5QMaUE4eNp4s02ViPdoY2ucsBChCcEg4W2aikpIs4fKkTf2Gyul9+RRykA
	 P28rMEWCH6AiXd2RrCoO1KJ8r1juqAmQuVar9s6mMp5UjjQsjAFIxfCPcZk/Pz4XRgkG/
	 cLFX53W++hNYMlRVS/EQycYohSd4sYrADDOobQ3HwhPNqMCr/P2ymPtNpZD4sFPIypn2l
	 HgVFmA76p6wsd5wIRz1VbrNZJpTg/SQlw7O6hff2olvbXGuuRDD+Xli5/JHRdDyW8ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961501;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:Date:Subject:To:Cc:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-OQ-MSGID;
	bh=FSSaPd1F1ycuS9phOTrFcEs1EgYny1FG+QhI+g+5WoQ=;
	b=s9uz8/1e96TmhMQcVtrqHRLhW7vjysVAzXAnBR57MhJdb75M484q5BGXZDrlBd/u24XE
	 oMaPkR9NaojnLG4s1QaDBIerVrmjZAAPWuzyTQFjm4ZTAGsH++2gxBYMjG804GCpt0vVB
	 scO7rmWbQZr898ZsUm6gA5In1KBg2/z9sQuFQAth+s2ELfIz2Zhoxyq8A93viWWvRB1fG
	 sU+k3qSMmHjh2F0AYi4s1SFOGkV6kiIRhDa3MrrCFuSIXWAaVmYsDOWggnr1mJHuZa4wN
	 pgovqvKWsZoLpZ9RGwERLS4u9a1MEcKgTvomUbuyfEkKo5OL0vPvk2PGgnzwhYEI3Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=X6h2EjIs;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B44F606A330;
	Sun, 29 Nov 2026 14:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B44F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=X6h2EjIs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795961495; bh=FSSaPd1F1ycuS9phOTrFcEs1EgYny1FG+QhI+g+5WoQ=;
	h=From:Date:Subject:To:Cc;
	b=X6h2EjIsy0OXWbjR3nV8zWvjsPCK+b0TdNoxiVCCQxlO/7Z+jzm5ygHk9W5anXNz9
	 JXU/3a5kEQvI9WFAvP3GNBCEl9EDhGHi2qejyFSTJXpH9LpqVL6Dyvf3EAOxHMFMk3
	 gHj2RjaGsiehoDr0bfNHA+vxZZ0vqjJHugaYpN0M=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795961432tb00og2in
Message-ID: <tencent_24E5EB338AE8217D74299CA400017E9D2A09@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJ2Rmj7y37I5Z9WL4FrjQBRdCFY1mGJ029T1WG8YhCBT9dm296Fl
	 LPPA1cM2DiLgbsroqsfJ4wkPwk/Qqu6xBT/TFnnZSBZShMQ3n7Q7M0GiSeW664m5SWQZmGQZNzxF
	 gGCR1jzqDNOTFXhsowZ3sJc+39CfVxRHSiRWdjE9XO/JNJnVH7FOJ4T5pw8jR+a0diWJ2Skur/P/
	 zOl1c4sYGjffqh2pRdz+LRXLz/ou2kVJ/v4rugdJASWbK1cchAf9WynsvGl8UscWI6PIC4A+EtFP
	 pVTeyJeKmJ0LYGEwYUdCg2XtyhmKZAu9CoIN3xUMhuCpE0ntc7LVWe3kcdnLNgfCHTyjTQ2QU/po
	 32wtp09Mt98CKKw9m5L4JmqssWSBMrcirDcXAkT/OUcB7aCULCrA2cB2hfa8hu2kTLDoYM0kpf4T
	 tmJZbXkVGgcoVnUP4YZIYifIqDUjmoe2R6lpGrzkVUwEUUhgG1sXm9GfIElp/A1mhGXqhNh9RA1G
	 zW2hOzCgCh1DNizlJiZlBabCWpb49YMOkZMgeiBVOR0PczaW/3Gi6R/HILHO//OIGsU924uvxUvY
	 DrNCCXpv96FKWPvsIE0Zjxzk/ftRcncjMLsScTp6bK6eVbuHS23U2yZ1QHykICmOejLQnjIQVCN0
	 uctY7fIP5IBCAIjS+NeQdqg+iIZMV27m4SJsI9yKUEJenvpWEIYAIqxxwIypTHt68jJT168/Vc7K
	 9lAOmxzeftS9DxYdqz5HuHnwTj4gWTksXF4GYy2rxwBrWSSlAfckJy2NgFHyXv06fH1e0OhZHFFn
	 p+7ZqpZxOtNNhv1BE/Bo4huSGi8Zj6WH277Mz8IGru+ZSjMFPlhb1bEiC5oUGKjVvVZ08Wu9Z2z+
	 pozmyIQC++B5UlQKbRgKdBM3yVtSdNnV/8cMY/nRYw0AOG+/NbVHRtbylvE1hl5Qs5aeBJxmumRF
	 JBlm2WdM+qCX6vfG72KomCpItZENaGhapZmXmuh87NqfmIaJbsaGdUxNXhXKJbr4v0w7U5sHNb/0
	 lCVUluhxa2Gjretfui+JLkHPoDbvgrgNzK4IpqSRaGgtrHZFA3STso4Zdekqb3eN3OiCkcYA==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 16:27:15 +0400
Subject: [PATCH] dmaengine: fsl-edma: avoid double-disable of channel clocks
To: Frank Li <Frank.Li@nxp.com>, Vinod Koul <vkoul@kernel.org>
Cc:
 imx@lists.linux.dev, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-OQ-MSGID: <00d921267423c8f9157f.1.20261129141032940714@1298662399.qq.com>

devm_clk_get_enabled() registers automatic clock cleanup for each
i.MX8ULP eDMA channel. The probe also manually disables the clock after
channel initialization, so devres teardown executes disable and
unprepare for the same enable a second time.

Obtain the clock with devm_clk_get(), enable it explicitly for channel
initialization, and retain the existing manual disable. Propagate an
enable failure before touching the channel registers.

Fixes: d8d4355861d8 ("dmaengine: fsl-edma: add i.MX8ULP edma support")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/dma/fsl-edma-main.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/fsl-edma-main.c b/drivers/dma/fsl-edma-main.c
index da51399114884..ecbd5b597d8d9 100644
--- a/drivers/dma/fsl-edma-main.c
+++ b/drivers/dma/fsl-edma-main.c
@@ -815,11 +815,15 @@ static int fsl_edma_probe(struct platform_device *pdev)
 
 		if (drvdata->flags & FSL_EDMA_DRV_HAS_CHCLK) {
 			snprintf(clk_name, sizeof(clk_name), "ch%02d", i);
-			fsl_chan->clk = devm_clk_get_enabled(&pdev->dev,
-							     (const char *)clk_name);
+			fsl_chan->clk = devm_clk_get(&pdev->dev, clk_name);
 
 			if (IS_ERR(fsl_chan->clk))
 				return PTR_ERR(fsl_chan->clk);
+
+			ret = clk_prepare_enable(fsl_chan->clk);
+			if (ret)
+				return dev_err_probe(&pdev->dev, ret,
+						     "Failed to enable channel clock\n");
 		}
 		fsl_chan->pdev = pdev;
 		vchan_init(&fsl_chan->vchan, &fsl_edma->dma_dev);
-- 
2.34.1

