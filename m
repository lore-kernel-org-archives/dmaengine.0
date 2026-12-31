Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720648;
	b=PPBgbNGNgtfZqAE7ZJwcl9hQqWdHohzZ9p6f2AEQNFQYn+usJrh6UBqFPVDduNgJUyPy
	 /pRWYtkaYXUpFQA3Fu+fo+K7+G/zcP/+H44Lqq75IkSsgNll+ZKjgE1p5A3S66VgQfPlX
	 jf/IFFPwHR5FO7YUudKz09fBcNSvGESgGeKSU/ybUN0eCYvF7ymSMRcsnKAdnSC1YIih3
	 uCRP8HUksbsepjnz/u7QJ+hH474RGmJHNPwZW53N1vkB74Sl2W2hfBZB6DIoVqZJByCIk
	 xfhhSPzISGbLevgLKQC1EqFVPne18bgaBWLLeDDJDIHr0RyWPEcYBygyOSiBHtU4dnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wdJM10WZSGx1wR1Pjwzp/RjDfbs9sHt0n9fTrvgEkpo=;
	b=17z+kn55foY1aeskZEDnBGmrHKaZ1qBSm6amwQI51P0jOKImTP8uNJ3l+8flqZH35vjD
	 KGKAsKQLVBNTcl3NpLmOOnPXUj5DY3hTRbv+CwqHzzSYsf4xlS4MXHzOTNqsEK6Qk6lxN
	 WAIszu1n4K/ELrAKMoy7Rsx2m3EdeEfDup1FBy9ng6mLZXNqxlnkB+sX6JWRQkd6DMIy7
	 xEgLWrEYvDdWBS6qDoXElyW3Zxbrwk4rwuwrW8iLPs/ZhPw59ZS4TuoG9tVxgy5yM27Or
	 JEm5gjb40RAwHy6PVBa8006RGAI8kYiQ0f6pNGFyDok9yoStJo4jWNgJ8uSm9/v+bWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vt0vBmAc;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544B0606A699
	for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 12:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 544B0606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vt0vBmAc
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4f1378d7ad7so5046597f8f.2
        for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 04:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798720647; x=1799325447; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wdJM10WZSGx1wR1Pjwzp/RjDfbs9sHt0n9fTrvgEkpo=;
        b=Vt0vBmAc+QFtyHhAXazbx8FEeNxc8gJ9UvhT7eTIpPNY+PXWWdvoqRjcfFlWJKCEGn
         Zvl4HIfJCT7RqCkVrIjM/pTMzDVfrT3efdl1oA2Ykffagu5lUQWlTDCBjgSMtaWCLqNZ
         5axRY9k2IelmSCZmoBIvJsAVTP8RV1z0j6lk9QV6NcUbtJseQG0jlgJnFSei7HyRb18i
         YlCCtT8EYz0+s7+S0DZJwpfCYVEAa4YapFa/yPDZj+hlgT4j8NmyoRiWm78SgkRyiOvW
         nqsLRK5XBasS6/KLtqPx6PJlhQpTY4rVj6Hf2lZ5lcm6rvsivxZ44hXdFOxZL7b9uW3j
         cffA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720647; x=1799325447;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wdJM10WZSGx1wR1Pjwzp/RjDfbs9sHt0n9fTrvgEkpo=;
        b=CnK9I6LNNXYG91E+3U98TPZgiLddmOBNMHa8D2rddqtJOl3LZLqjuCCCRJGFyrfNVR
         D6MXgPZO6Qtx0rWBsldfvd3jKJDvpWrj//Xi4wFNfxpLi36tuPmBMRDnwNwh1Wyncyke
         fJhtE50a8+9KF8U5ooX7n958pjt4wnJpsyXCu/YDQ2r1QEB3iP83AbpehzsYBuuFHn8A
         U6F+UPUXht+Sq4kg6qVo2ASC0CEYpn6+85oB7es/cqO3fmTwW957pKlcMMfC5lNjIaUw
         bKVgqHLxOv3O3OzHagAjxjUXjENpnT9GK9kcKEPDAgaZL/v1cTeb02YMF4QvqrQp41mn
         2riQ==
X-Forwarded-Encrypted: i=1; AL+hErHeHC6PH8kLS2MILkSUPEZmbMVv5axqm84o4achSpoHXWc2gIZyAX+1XyZqA+ZAJD/MlMQRdiZ/3ms=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMSpmUcjud/I++Ydm7iD5ojzBa6TcPv7r+/BJJgQxUcYyw3U3N
	WFsupaCknBUivVqofU6BzeKlrkq+LOur3z+hyPeZxtvPIo8cdLmvD16lZWSM/hXr3KL2hiIiMyV
	8UgaFKD/OvWUFTA==
X-Received: from wrxk12.prod.google.com ([2002:a05:6000:4c:b0:4f1:67cf:6573])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:4549:b0:4f1:4d43:28fa with SMTP id ffacd0b85a97d-4f14d432a7fmr21491131f8f.16.1798720646235;
 Thu, 31 Dec 2026 04:37:26 -0800 (PST)
Date: Thu, 31 Dec 2026 12:37:14 +0000
In-Reply-To: <20261231123714.2399307-1-smostafa@google.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261231123714.2399307-1-smostafa@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261231123714.2399307-4-smostafa@google.com>
Subject: [PATCH v4 3/3] dmaengine: qcom: bam_dma: Handle a failed resume in remove()
From: Mostafa Saleh <smostafa@google.com>
To: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, 
	bartosz.golaszewski@oss.qualcomm.com, tyler.baker@oss.qualcomm.com, 
	Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"

If pm_runtime_get_sync() fails in bam_dma_remove(), bam_clk is still
disabled when remove() writes BAM_IRQ_SRCS_MSK_EE and resets the busy
channels, which can reset the board, and clk_disable_unprepare() warns
about a clock that is already disabled. This has not been observed.

Skip the register accesses in that case and only unprepare the clock.
The channels cannot be reset then, so leak their descriptors and FIFOs.
Free the interrupt and kill the tasklets before the resume, so that
they cannot resume the device after the result is known.

Fixes: 7d2545599f5b ("dmaengine: qcom-bam-dma: Add pm_runtime support")
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 drivers/dma/qcom/bam_dma.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index ed2261b5520a..fb4befaf896f 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -1401,12 +1401,24 @@ static int bam_dma_probe(struct platform_device *pdev)
 static void bam_dma_remove(struct platform_device *pdev)
 {
 	struct bam_device *bdev = platform_get_drvdata(pdev);
+	int ret;
 	u32 i;
 
 	of_dma_controller_free(pdev->dev.of_node);
 	dma_async_device_unregister(&bdev->common);
 
-	pm_runtime_get_sync(&pdev->dev);
+	free_irq(bdev->irq, bdev);
+	tasklet_kill(&bdev->task);
+	for (i = 0; i < bdev->num_channels; i++)
+		tasklet_kill(&bdev->channels[i].vc.task);
+
+	/*
+	 * If the resume failed the channels cannot be reset. Leak their
+	 * descriptors and FIFOs, the BAM may still use the FIFOs.
+	 */
+	ret = pm_runtime_get_sync(&pdev->dev);
+	if (ret < 0)
+		goto out_disable_pm;
 
 	/*
 	 * Mask all interrupts for this execution environment. A remotely
@@ -1417,11 +1429,8 @@ static void bam_dma_remove(struct platform_device *pdev)
 	if (!bdev->controlled_remotely && !bdev->powered_remotely)
 		writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
 
-	free_irq(bdev->irq, bdev);
-
 	for (i = 0; i < bdev->num_channels; i++) {
 		bam_dma_terminate_all(&bdev->channels[i].vc.chan);
-		tasklet_kill(&bdev->channels[i].vc.task);
 
 		if (!bdev->channels[i].fifo_virt)
 			continue;
@@ -1431,11 +1440,12 @@ static void bam_dma_remove(struct platform_device *pdev)
 			    bdev->channels[i].fifo_phys);
 	}
 
-	tasklet_kill(&bdev->task);
-
+out_disable_pm:
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_put_noidle(&pdev->dev);
-	clk_disable_unprepare(bdev->bamclk);
+	if (ret >= 0)
+		clk_disable(bdev->bamclk);
+	clk_unprepare(bdev->bamclk);
 }
 
 static int __maybe_unused bam_dma_runtime_suspend(struct device *dev)
-- 
2.98.0.rc2.307.g244b56dba8-goog

