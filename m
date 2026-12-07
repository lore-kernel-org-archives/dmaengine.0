Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663906;
	b=i7KWl90SeByfgqbhO2Ai4D6dlPp3CEDDb6bQGVXiBwZH7mYN7Dwduf66HJ4yxKq9S8Sc
	 +4C64wrkejsHYlos7z4GHY8jKkQefoaxI9bZLiifbrv98dF3F//qsKb25JGNDMJdVH2GW
	 cldomk6hJElcgjOCIWCZybx3kWmz3YhKCajU9PF9BauJ4e0oPmybbjHH5cjCAxgJkbgWc
	 XIvdnGZcqQEu7/nXlQbk0A4QAwm8QwpQuanZ7hThmRSO15lbOVZG0JiybUlOekxi4CAH/
	 xp6FR2Lh7P+OvzBcxlVgUZb0x+iKJHlrbDCIcqiElV6Q6VnVoaK/07FvU/TPWuDWYIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U3emBp6wPr+bmOBFlMlXagVY+yRfKnbG128e2JZDG1Y=;
	b=0mlDQeqvTsq49a/dAAozxSCpF4AXr6+ql+HPbqjGsLjjWWNQ7V2AtClHwTAbiAaTdzO7
	 wCVqXrI8TCbg03Y5rIFPmYAeeficqj4cIOsz5t9STia9Q1QmBhk0NzH57oB8cXyuomFe3
	 8x4SaziP9ZQBvBgvGLaZWXwtn89LOhBGUfw8+Hh/xj7ahjWzqiPyf/p/7XEac3X02cxZj
	 KaUG/PtL6j1kJeU7mxfWxZaH/K0RJjnL8K42GdfsxVPlTiGMM+cdv4BSYOgk1aPQq1thd
	 p2phEnJ6vM+e/oBl1tP+eiILjckOZTFdWBClDIILeS8ZDFZJUrHJBXGE+WetUbNJTew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNJAA8Sg;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1EB606A31D
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 17:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C1EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNJAA8Sg
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8dff56e9033so1056060b3a.0
        for <dmaengine@vger.kernel.org>; Mon, 07 Dec 2026 09:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663906; x=1797268706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U3emBp6wPr+bmOBFlMlXagVY+yRfKnbG128e2JZDG1Y=;
        b=pNJAA8SgxDvKb9FJE9K7dWHxudfpqp9d2hhiocNA3NGDjxY9Xe/A8h8k4B8Kn53elh
         h1c9WYJPtW6vyr+25LBqfIY5qbAt2WJvJAknnQt38kB8H1UnpY1NaeRiWfjyKCuruM1F
         NUvPekQ+qP9ewqg36v7+ROiPR4h0MoaPGeV+cxPkX/j6Fi4qY8uEzuQ9+Sg3oDk40t6m
         lkrkISNuYAR8vq5yaL9GJfduBRcP5O/VhoWDA32T0BqZupOSfdS/nk3GdYXl6fMQhTUF
         EqNgIMBOVR/sFCfX5nTSh0Qkjc4OprDJcy+DXHzFi+jQJGoDof5gNzLfi0WHWdhvKM0T
         pMAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663906; x=1797268706;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U3emBp6wPr+bmOBFlMlXagVY+yRfKnbG128e2JZDG1Y=;
        b=oxam0mxrNq2rFOyuZTmLaKaOlGiujaGszfHRBqhXtijav/i/BKRfKmd3wD7DxaR5Nj
         J+3uMngV2OgPFjBTVF8H52tT36HBp68xwH+G6es8FiXwCx4bqJDmTyyqhMrR6edf8ats
         s7aECi6LSUqFMxXOea2hua5DPQ1dsZk6z8QQUhROthvN6ztao73pFFdp0Q3lzKIpcifA
         HEQ9WmNi06SdfJ7rO7/R36e5+dJo2XUGEBbUQCfEH0TpHylyDaaTeC/Iynx6TOA2+Ggi
         Ioi01El/mA7q6abWj2bh40v2Mhn1mHV07PUpiemco1z3snntBwvfbrzpRapqdqLtrZZw
         L+wg==
X-Forwarded-Encrypted: i=1; AL+hErFzCTuBH1t4YJihM5ZtUh/4HYnjQT36hc2RghnwIJLzbwWYPWBNDUYh7scCD7aU8KqT9jfmlDVPFAM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OI5KOE10NKZYey2KmdNbLVR4ifS8jriUELw8CtIaHrPm5BavE
	taCmikiv8U8XOgObFrq+773W23JLfG7jmuS3MzsNLkAneJnYjlmdpQ+k
X-Gm-Gg: AZFdTZfADVJ8hLAUutVtXdW7KRA4D9TO2R1fbkhHDYOVNAOTeUMg27hydX7GXQdfC4Q
	fMlYNcrghdvsUL42lOqbYrPg95O51b6K7uInhbii7acUT7GvdHsgQ4jxZUYnrfEEOylFGYNuTAW
	fEpOpZOQQree7HFe9sHB3qXMLMH+BK2IkU8A2NZkOwCQIDoxunXbAzPO3H+tyqEyZKojcGpDpus
	ePURjfxYblXaaCvf1ATOG+uZAPLST5dTB79vz2OGpjxMOIA1Pc3mki3ODJdEbZcS4iTfucC7pW+
	Ew9Ub+ivEskdJlbqtHyMJEZrdxSa456fpIhbcihsH2L1sDGPAYSjp8ISqtguUvydMaFEGNgducP
	zxD3/yNnSJqjBIRsoiyHs9v9xVVfUhPzlb7j690Kd5nmYQQM+MqTIapOo1c1wbaFsjrI6R51nZA
	g+HzAo8b44oBvzJ2OiU0a/2rvnZMDwkkF9u3nVQ1tSj7PED5USc9oBGNO/bjU0nm52wHy6YZ/qs
	V5VVWt5DNwAMWm3N4VR+NWrCKCnnZPBRsOf7p8IYPw9Mtxc5sqetbHg4HT51tBIxw4q1+QpUzzY
	PqvEsVuDop6osKacdwjdVpROuwWAjGzIjapSL3y4NIkho10ULkbgsxjE2EoQC5nVQcnML9GBVAZ
	4NQo6Et3EYH0NvvPWRTzS+1oNWxkCEjQSXCGG7Y1pf8U=
X-Received: by 2002:a05:6a00:929d:b0:8e1:c350:dc87 with SMTP id d2e1a72fcca58-8e1c350ded5mr3532559b3a.55.1796663905730;
        Mon, 07 Dec 2026 09:18:25 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net. [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c407asm6326554b3a.30.2026.12.07.09.18.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:18:25 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	dmaengine@vger.kernel.org
Subject: [PATCH] dmaengine: qcom: bam_dma: Fix runtime PM usage counter leak
Date: Tue,  8 Dec 2026 01:17:40 +0800
Message-Id: <20261207171741.58862-1-s921975628@gmail.com>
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

pm_runtime_get_sync() increments the usage counter even when it fails,
and the error path here does not drop it. Use pm_runtime_resume_and_get()
instead, which leaves the counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
Found with a Coccinelle script that checks runtime PM get/put balance on
error paths. The patch was prepared with the help of an AI coding
assistant (Claude).

 drivers/dma/qcom/bam_dma.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index e62e411dc8f8b..20fa16dfe76f0 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -602,7 +602,7 @@ static void bam_free_chan(struct dma_chan *chan)
 	u32 val;
 	int ret;
 
-	ret = pm_runtime_get_sync(bdev->dev);
+	ret = pm_runtime_resume_and_get(bdev->dev);
 	if (ret < 0)
 		return;
 
@@ -795,7 +795,7 @@ static int bam_pause(struct dma_chan *chan)
 	struct bam_device *bdev = bchan->bdev;
 	int ret;
 
-	ret = pm_runtime_get_sync(bdev->dev);
+	ret = pm_runtime_resume_and_get(bdev->dev);
 	if (ret < 0)
 		return ret;
 
@@ -820,7 +820,7 @@ static int bam_resume(struct dma_chan *chan)
 	struct bam_device *bdev = bchan->bdev;
 	int ret;
 
-	ret = pm_runtime_get_sync(bdev->dev);
+	ret = pm_runtime_resume_and_get(bdev->dev);
 	if (ret < 0)
 		return ret;
 
@@ -926,7 +926,7 @@ static irqreturn_t bam_dma_irq(int irq, void *data)
 	if (srcs & P_IRQ)
 		tasklet_schedule(&bdev->task);
 
-	ret = pm_runtime_get_sync(bdev->dev);
+	ret = pm_runtime_resume_and_get(bdev->dev);
 	if (ret < 0)
 		return IRQ_NONE;
 
@@ -1042,7 +1042,7 @@ static void bam_start_dma(struct bam_chan *bchan)
 	if (!vd)
 		return;
 
-	ret = pm_runtime_get_sync(bdev->dev);
+	ret = pm_runtime_resume_and_get(bdev->dev);
 	if (ret < 0)
 		return;
 
-- 
2.34.1

