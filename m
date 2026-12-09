Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821161;
	b=anSVNThFXE0+QAnLJojie+hBD6rhh5O0xzU/GZJcmRdWdt1RUSm/szz6/0+tCP8Gy7jx
	 b5O2T3iHBgiZF7V2yVU6qwOKemuZbx3AY2uvErpa9Y2lo42gi2G40STv38QxmcuAv3BDJ
	 bc3QZYO+wnDFHD392d9BfQ7JlTFDhI6mz1HVV46LsWzASReo5+Qhr3Zsat02FTQrHD1xf
	 rjkok6ST1kP2mrkHEsewew0v0boJidw3WIhE7cup20aNYvE7zd2pjuWjfe4Zejmzreqh7
	 ahXcvM+qyHoSMKyV7PbJDKDZbCKn9f9TgORTWq+cHAfd+rToiS0OMGvbLcd3rBYaIhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=466VBMLufopA+NemMzVbujQs2Ak8DiG6oJkvjO3dTtI=;
	b=CMbo4MbXYslBlHb7xlGUwK3GxQ9XqDlXlKWH4RgueZtATI3GGCRQOkbYwhJGhuyslHXX
	 Yk1bGknbBeALIa7zZ+uHJx9NsdsebpG6738rKEbRnTDw2T+kLfxkTzQXpWONokpquQZRe
	 EQTCOH2GQ5Pww00GmhUnzrS6spbjX2PUI8n/JkGIYfXLtgebZ2roDKQ/uN1KhR3V103+Q
	 CB9Zw/yzILHgj2mWaC+45ztnYeUZeMJp8rMgtv7h9dVTZKN3QUijtkV5bfsD3s8xjc9Of
	 X5HuQujfkLNRwZpWmmOq1SEAL/JsqujpcoZny9owm0Jfa/l4uNAROZZA3FOfqsz0obw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G4rI5iPQ;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38043606A682
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 12:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38043606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G4rI5iPQ
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bbb2a62535so5947395e9.2
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 04:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796821159; x=1797425959; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=466VBMLufopA+NemMzVbujQs2Ak8DiG6oJkvjO3dTtI=;
        b=G4rI5iPQlXesLbpp4+UkpnFCOBDcahEH8WLgzGprTUvEvnHiJV5r6K+NnrU3LpWxPi
         dxQ/Nlmy+WuakxsmPFmv/GhdITlnbQEfMIqDWmNZE8wrFD+kSIhwMPEX5kG4uZm3nxzY
         Hz/dshYpj/Pu7jtCbckn3w4yUBv596QNg0aPgXq4atwVCjYOitzJ1tnDOvMxPL97xVL7
         oo9L8BNUcGMZ2ruSCU2+t5BlkxA/TC7ixkLWu9DFPB7+oDfEyJmzf+w7YBcB8B4uRZy/
         rR/YfxRU8bLrAcmBGGGRGt72SIIu3L2mKp/WB1qbLLcuJwZolfSdxBrtm3aW1C7yLbIQ
         PwTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821159; x=1797425959;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=466VBMLufopA+NemMzVbujQs2Ak8DiG6oJkvjO3dTtI=;
        b=a9OX7fKZ6PweI53ePX5QbK64UK5QskMu3Bv7UqveDYcZaGKOzvdqfkue2wzeDqHhJT
         kq7AqQT7/YplkA9FnD++CvrE1cbbjGSbOYsCPOInm4aFnP0lln5/Vu7mJq5SrO64aJYS
         i7axf1osHe2cAIXUqOuAq2x/2CKrfBLD7DJZMM+cR12u95z5E2V7GNRlfq7TX5akoZQz
         tjET98bWA5QHmb0aUHLsErsJQEVQBHD6HdU2Xu1MrLU+nufPL+grKE6G1IgNibEL61Tn
         Nu2PmbDxR6neXnN0kf2RUnnm+gvhUEVYTcSkiJOimHGxJ2AxjZ37fKr+qRENOM6z5jkl
         oWLA==
X-Forwarded-Encrypted: i=1; AL+hErG5f/RTv2fIWVOuFwT8R7xh7QMO918P2vEEAnI/xIevJp+4gUmvjf1vRh0l/EE+8zmf2BzTWo8dWZw=@vger.kernel.org
X-Gm-Message-State: APuU4Z98nTswVF7MoDyczE+HYGVB865UOL9s6NzuZnHq0xg+CbPSuKcE
	qW3gZz9cZ29hJEm/qiBv198QB+sPvMRs32eMm4yAU3w3kGNBULUPKR8IH8ubA8XpBlPN7z3WkrT
	bCJBsPsOThinKlg==
X-Received: from wmbel23.prod.google.com ([2002:a05:600c:3e17:b0:4bb:5e69:8177])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:8b17:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bc0ed2ef02mr51435135e9.22.1796821159472;
 Wed, 09 Dec 2026 04:59:19 -0800 (PST)
Date: Wed,  9 Dec 2026 12:58:39 +0000
In-Reply-To: <20261209125839.203681-1-smostafa@google.com>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209125839.203681-1-smostafa@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209125839.203681-3-smostafa@google.com>
Subject: [PATCH RESEND v3 2/2] dmaengine: qcom: bam_dma: Do not touch remote
 BAM in remove()
From: Mostafa Saleh <smostafa@google.com>
To: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, 
	bartosz.golaszewski@oss.qualcomm.com, Mostafa Saleh <smostafa@google.com>, 
	Frank Li <Frank.Li@nxp.com>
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
Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 drivers/dma/qcom/bam_dma.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index a500e518e149..3056fa20d29d 100644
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
+	 * the only bits this driver sets in its mask are the per channel
+	 * ones that bam_free_chan() cleared.
+	 */
+	if (!bdev->controlled_remotely && !bdev->powered_remotely)
+		writel_relaxed(0, bam_addr(bdev, 0,  BAM_IRQ_SRCS_MSK_EE));
 
 	free_irq(bdev->irq, bdev);
 
-- 
2.56.1.987.g2ec0ab4260-goog

