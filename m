Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720647;
	b=xZ2Fm6P3NzJinTXGbYhKTRTQZn75pBN6fNW1Ef5lf8h75lIEQ96xldSaW76PQvKmdXO0
	 F7rmg5ERVTBBt57f6Ym7j1HlrhZ0pUB9u2p5tbv8eEnNbbT25bxsMHQT/btuaA+Qqvbaa
	 k/HDHGgqYhJPaHnKBjwpwGnlyY8KFYoDvP5257ZxHbs39vDz9GaBJLvVzMRK8Nt7f00tZ
	 80jcExKRsmtPt7TV1uVQRFT+Yggd5LuUDABvjSHTdbcTmWJGUxBTkNHlwf0sEfyBKO27Q
	 bOZf3X6Xst9aKoVtYolhfp51+ES7i/U+BvAFZu0Ej6enxzceqrnETA+tTcS9KFCY2Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=aL9i+Hl4bBFnDIlUfUv+IMbNXq/95+bH7PaxKQffAEo=;
	b=D0Cc2TJNIzcdGn8TiGZS1gt7KIsQY7+WrZLYnyfyLrrp9shXjyZjbDMiN8+AotpHh7T6
	 AIUCVA3JtDYlreLUPGz/zN0TpzawaQpEEBnCznzV3xSkj8bBHn3eyYFV/Xn7sgXP9+Sud
	 qXYqaBB0ihDW5QsMS1AZJWfLbHqPq5RI+1dMsUazVdMT5oRHbx71zwVdMxmpJ9hrLkAqf
	 N9kWmMotF7vVtuHH8sOY/U+VzqqR51A1jk2rXB0ktB0i+D+hOHw+GV42YnFJ1Iir3ZAMz
	 Ez/mLWbcQU+jkHX0jFEeT5caXJJYPURppB2B7P/Nquxdm86Un7SDMa2KA+J8L4HwKbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gLCSAF5T;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FADC606A689
	for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 12:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FADC606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gLCSAF5T
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bdb51e27f4so61817965e9.0
        for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 04:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798720645; x=1799325445; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aL9i+Hl4bBFnDIlUfUv+IMbNXq/95+bH7PaxKQffAEo=;
        b=gLCSAF5TcqgGT9GNqJPkY6QUf8xd1YFoOfx5yV/pv8WaUfx+BuUnKrNul77Fn8aAvO
         NZw53W7OUcVz/Syq4Od6Fp/dMGrUrMHSizlP2bba7Y3F2eC86iEO0wsJt2Wn/Pagokif
         IeAjrx/J/cIUNOvt60eIUa0K3eVuKoNGIlWMUU9uIfmLD0hF/uMhMjlPzQimupWGccIJ
         e97r6r/287kL2y/a3hFc4BJCPyEu17jMa5nUSvAjiOHONVc9Or237PjbU1boI4zzKyjK
         E2rn7pQ84hsM+Rut0MfTm4AM7UDs1mUeQ8ThRTlSBWCLEujGEtVAd/Un5kioA3YwfL8p
         s08A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720645; x=1799325445;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aL9i+Hl4bBFnDIlUfUv+IMbNXq/95+bH7PaxKQffAEo=;
        b=dqDZ/Jm6GUA3YDKZnIA53Qt7eqyEDFvePYdyLYQJzcoBnLmQfyABAviZAZG7HX2Fro
         fqEF69FQ4mWHwHKxmEF78QL3+R66DAPMuXdeUx3am+yqPnZORHgfSwQzoZPNZJsfzGR3
         DERkW++CrIUAPyks/Ntax+gYD5PGqzTFs/Pj9slBPjHEdYxYnjztycRzJhjwW83Vambe
         WtYAqoLOfWn0ty/aUOYHOHx7n2K70Xq3e6N8z2Dl9VJz8nD/ctpMULNJM+RVH/ykWunu
         c8cmY6wU37Qh2jygCLFj6AeCRn+pYtE164rcYhy8QG90Lh6h3mqNYqVoSAWymDCwOEqL
         4TDQ==
X-Forwarded-Encrypted: i=1; AL+hErF7GVzlRhKJg+QzpnwuYEqqJLGEVEpMVcrtGzOo7kxRyQeWqdt2fl4R6iSr6akBwIGWxBXvbj96YJ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoIrqSy62T5nGpGS5Je0FzzKnv/Y/cjKZ8ev4q7lc8y2qdva2m
	VrhzwufTCwfAlZ1Qj7iPBaNqWT2anptCly3YmYl/9FBgYWs1Py83ji/2or9aBuC1W9MrkfbYGXv
	7uhWP8ff4NSGS9A==
X-Received: from wmbz1.prod.google.com ([2002:a05:600c:c081:b0:4bd:c349:9520])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:4e91:b0:4bd:b6b5:6a33 with SMTP id 5b1f17b1804b1-4bdcf8bd5f0mr480454505e9.7.1798720645429;
 Thu, 31 Dec 2026 04:37:25 -0800 (PST)
Date: Thu, 31 Dec 2026 12:37:13 +0000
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
Message-ID: <20261231123714.2399307-3-smostafa@google.com>
Subject: [PATCH v4 2/3] dmaengine: qcom: bam_dma: Do not touch remote BAM in remove()
From: Mostafa Saleh <smostafa@google.com>
To: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, 
	bartosz.golaszewski@oss.qualcomm.com, tyler.baker@oss.qualcomm.com, 
	Mostafa Saleh <smostafa@google.com>, Frank Li <Frank.Li@nxp.com>
Content-Type: text/plain; charset="UTF-8"

Unbinding the crypto BAM through sysfs on X1P42100 resets the board.
bam_dma_remove() clears BAM_IRQ_SRCS_MSK_EE unconditionally. For a BAM
that is controlled or powered remotely the register may not be
accessible: the clock and power of the block belong to the remote side
or to the consumer of the BAM, which is why bam_init() already avoids
every register access for such a BAM when the DT provides num-channels
and qcom,num-ees.

The write is also unnecessary. On a remotely controlled BAM the driver
only ever sets per channel bits in the EE mask, in bam_chan_init_hw(),
and bam_free_chan() clears them again. Both run on behalf of a
consumer, which keeps the block clocked while they do.

Skip the write for both kinds of remotely managed BAM, using the same
condition as bam_init().

Fixes: 5172c9eb89d4 ("dmaengine: qcom: bam_dma: add controlled-remotely dt property")
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Nord Ride Embedded
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 drivers/dma/qcom/bam_dma.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index a500e518e149..ed2261b5520a 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -1407,8 +1407,15 @@ static void bam_dma_remove(struct platform_device *pdev)
 	dma_async_device_unregister(&bdev->common);
 
 	pm_runtime_get_sync(&pdev->dev);
-	/* mask all interrupts for this execution environment */
-	writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
+
+	/*
+	 * Mask all interrupts for this execution environment. A remotely
+	 * controlled or powered BAM is left alone: it may be unclocked, and
+	 * bam_free_chan() already cleared the per channel bits of its mask
+	 * and reset it if it is powered remotely.
+	 */
+	if (!bdev->controlled_remotely && !bdev->powered_remotely)
+		writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
 
 	free_irq(bdev->irq, bdev);
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

