Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720646;
	b=r1guSpCUgWWGQlJSQnZpyJXoTZ5KwzF9EJNAGj47RSfQ7IwfLRwDrhmlCT1MyVdL45J3
	 QYvIzrwZab6NNwJa9ZbYmTyEEqmd9uMd2ZJTwB//nAHJAm5aadmGdxGy74xH9yvuSFNnc
	 fKdd6K0BdWXU/kluS4hKgF69LuXee45WZDh0acukqRUN9bVKxg11uqmVE9Xdus85Pumv0
	 i2B3J+Ux8L8vHmXz3F8xhcB779Cq9YsUGpBWjwcYyh3dkf8YVwCjnqNoKFDMZiZltkZH6
	 mrReQO6y2vQtgtoChwmV9evNkRhkB79qOyDXYFb9zw2soFjcbQcP6zafovPc9GSUxWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6IiQtdDxtT/Y3BQPdGXnF/fsmoegpLLtl7VW4OPrNws=;
	b=y2iybO5Asy3v7I9UCXs1B7rT5jvd66FE2aMiOxAQpXqrxu86eiFzJC4F0v1UXjT1arvV
	 7o/v6RM16l5lFqXsBx0JLihc7K/TrCYnB2cqJC1pCepD1Fd2IpI+33IthvqoQMRYHissR
	 jm2sntpeGQYJsaxSSVPSJSEess9agv0b/hNPhA2r9vejij+h0wFjUGHyeRw/wYyVOcaA5
	 TdioHlHwDmua18/xjFgF9lN7r7usEkp+JCYZ++W6GS9xgW5pw5Z3Vrg0BPnrn1f6XyHwo
	 HWIP5xY+TDINcw131XPxeWqeEQq3hORkQpcJAoREerMxL+Xa6DWAZGnUEaI3x72rZCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n8RkbCNM;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44695606A68B
	for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 12:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44695606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n8RkbCNM
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc0743d26bso71072295e9.3
        for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 04:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798720645; x=1799325445; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6IiQtdDxtT/Y3BQPdGXnF/fsmoegpLLtl7VW4OPrNws=;
        b=n8RkbCNMNX9ad/szMGXjfFsmrPDIy5wxeBaYS4bJX686uTTY7XBPGIKPOzFdzDNIe/
         Y0ocVSs59o5IjXXt44JA/B7nG0smjUaUwbvp4L4Foz+QrRALkjkNV2dZxg1djpBhqffM
         gZ1vVrZLsHkGuiqRtYfuK/uiKF9CU2LsgEVdWf0Y4tS0I52KZDduDxEzDA8RArEBb+zg
         C7hwPD/mr7Y0Of/8Rg56swIz48WWybyJkvNq3uHYf1r49Sghn23MbT00tNKFuHzoEBEr
         ulWELQbLnkXFj7PMjvWBzC/+s1ce2DpQTtkCZiH5r+gqhw0DjvGry2Hxr/ZxDReoF1vB
         X4TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720645; x=1799325445;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6IiQtdDxtT/Y3BQPdGXnF/fsmoegpLLtl7VW4OPrNws=;
        b=qcakGuxnLcTZAB+Kd3jyBp9h4XEyJrhCmDZxooksXhEhWil2WfYQE3ENWqGHc2fVpW
         aozHCmZP5nqBLlv6dbmfIrr0OaSqcNQwQsuE9D7Uar+c7ads1YJ6C7JDnVsN2cHpFFoj
         7Fo/Wa9bEHuDrMRovR5+7xyDe39/2nGl5ct4sxOolsN8w32BSQ0ExXzgUMkuTSzz9/GW
         DzAbZ5eAlLjxVq73TmT7ZFrOix9QUWwTYt63KkxmYfJBNLNlFyhmwh5hzLDygOJ7GWcR
         ZM8Fvs7K7EPgsjJ23n2vcgS03F92N8BJXMSXkvdT9Y/ko6eIoRB7iXSWcGPUSRyR1Zmk
         xtew==
X-Forwarded-Encrypted: i=1; AL+hErEYZUzGCXk6fkl/NHjVa8Z2ZmcZ2Wy7pbMo0iKpZhg2YKzguw+hcDrahJ7aNPggjJktDfOqqW+I/8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAD1AWRBCUxSrk1Ld93/8MNMLBNxVNSrdxcFMlD7m2SHguDB2s
	cwzFatsBfnqPgmS6KgovSSdziLrQO1K0v5+d47uA9Y8MBiSwNtHCPsBTuEJzjb55GZorU9ca0bE
	SXopGxrSLC2hFWQ==
X-Received: from wmsl6.prod.google.com ([2002:a05:600c:1d06:b0:4bd:c0c0:2cd0])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:8b74:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bdcf8958e3mr424777485e9.5.1798720644449;
 Thu, 31 Dec 2026 04:37:24 -0800 (PST)
Date: Thu, 31 Dec 2026 12:37:12 +0000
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
Message-ID: <20261231123714.2399307-2-smostafa@google.com>
Subject: [PATCH v4 1/3] dmaengine: qcom: bam_dma: Take a PM ref at remove()
From: Mostafa Saleh <smostafa@google.com>
To: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, 
	bartosz.golaszewski@oss.qualcomm.com, tyler.baker@oss.qualcomm.com, 
	Mostafa Saleh <smostafa@google.com>, Frank Li <Frank.Li@nxp.com>
Content-Type: text/plain; charset="UTF-8"

bam_dma_remove() calls pm_runtime_dont_use_autosuspend() and
pm_runtime_force_suspend(), which on a BAM with its own clock disables
bam_clk, and only then writes BAM_IRQ_SRCS_MSK_EE and terminates the
channels, touching registers of a block whose clock has just been
removed, causing the board to reset.

Sashiko(Locally) also reports, it then calls clk_disable_unprepare()
on a clock that runtime suspend already disabled, which can trigger
"already disabled" warning in clk_core_disable().

Hold a runtime PM reference across the register accesses and the
channel teardown. Once the hardware is quiet, disable runtime PM with
the device still active and drop the clock exactly once, balancing the
clk_prepare_enable() in probe.

Fixes: 7d2545599f5b ("dmaengine: qcom-bam-dma: Add pm_runtime support")
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Nord Ride Embedded
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 drivers/dma/qcom/bam_dma.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index e62e411dc8f8..a500e518e149 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -1403,12 +1403,10 @@ static void bam_dma_remove(struct platform_device *pdev)
 	struct bam_device *bdev = platform_get_drvdata(pdev);
 	u32 i;
 
-	pm_runtime_dont_use_autosuspend(&pdev->dev);
-	pm_runtime_force_suspend(&pdev->dev);
-
 	of_dma_controller_free(pdev->dev.of_node);
 	dma_async_device_unregister(&bdev->common);
 
+	pm_runtime_get_sync(&pdev->dev);
 	/* mask all interrupts for this execution environment */
 	writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
 
@@ -1428,6 +1426,8 @@ static void bam_dma_remove(struct platform_device *pdev)
 
 	tasklet_kill(&bdev->task);
 
+	pm_runtime_disable(&pdev->dev);
+	pm_runtime_put_noidle(&pdev->dev);
 	clk_disable_unprepare(bdev->bamclk);
 }
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

