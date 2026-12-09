Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821161;
	b=OPHlCC458+4xzQSbh/EGXnlUA507sPMK8lSrvKE/5rzO3iEw/gFW7u5P+vreQh9OyxsL
	 MPkc8nwUM9pB5WUQqCDbSgSGE0VP2snkxIL3zX4Z6AaCB/FfTKIKXJgeSbc2ACilr9Elm
	 XaAB3Z3MrzTEDhTmJ9rCtCAR+9HuV73cBbt9D8Qukc1a52ACNK/LomFu83sJQK0zh67gz
	 JaxcMBFCg3HBXkAAMX+XDm4ecuuIlSnC3PWB4Wuh82XiekrxTzWxxvTs6BGzlTdMR0iHn
	 9JSfpKUaTPPcR1SZw/YCUxCYmHtJx60rwwWRUZAtIE222TJ/AJ1FeDk9DiK9xVBQZfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=kndwIWgr/cCgjqe+zxK+iuKrNlsXE3YuYuE4ZKdKTXY=;
	b=ABcTcnZKECyA1ZgEV8jOwjfFIYf5BWvbXx7fcWzo/R5RHo4/EjOqRA3wWKZPB/9UERlY
	 0Q+qpisJdfmM9gztmZsCNKljNONMe4v9GXFQz0HZ8G2BgBTH2CVusDI00UWnB+XGkChKT
	 udZsfJR9lSC7YWiGAY9EU7fTYvksLV7eADJnEHxVhOlKNIZg1QBVxaZhUtqBZ3zQTXJEE
	 9uR47Fa14AMm6t1Ej16mNBPGWjr64sU1wdan07SlewlenywKNE5XvNzXBiDG2rGMVvX94
	 DyYCXEN7GSJK8byv1UFkYPV+gIzNV4h3Ve99KuHxajC/HWxOo31f/WvL2hpqOhobBig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PCT4Dl79;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4AC606A335
	for <dmaengine@vger.kernel.org>; Wed,  9 Dec 2026 12:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E4AC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--smostafa.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PCT4Dl79
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4bcda4c853aso737355f8f.0
        for <dmaengine@vger.kernel.org>; Wed, 09 Dec 2026 04:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796821159; x=1797425959; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kndwIWgr/cCgjqe+zxK+iuKrNlsXE3YuYuE4ZKdKTXY=;
        b=PCT4Dl79xOVzUVVJoIbiw0Y5L8DliTD5Ayhuo13LROkI6Voh8bQVsHP0LNCARaNhgt
         zwaXaNscJw3iYjDv8jnIBuERUNsBCNnpmXOyetO3JUTCFYDz+IDc6CtoxTOIV2NoMVQg
         QxFhXqH9XZZDF17DH5aYZjUGfVOGnu10EB8c3oYeZg6hPsR5wME/Im3U3vaDsJ1VMjGy
         Vs8OFHm5HTsG18yG7T8dlMp77j3x0BiplcGdXJoUPqLcUBpFP7IhLS/Mk8t1LCzzAnug
         L3YQ5vND9HOrPYo0ITRiV0f/s+QfPHl9nSikedx03t6n/8odVc50BTVJO23FNOgsxo69
         YIJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821159; x=1797425959;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kndwIWgr/cCgjqe+zxK+iuKrNlsXE3YuYuE4ZKdKTXY=;
        b=QMQSNf03fZBKXaPB6RcE/7zlbF3jn7lebp1GGtrWVYumwJkPMc7D5T7U9NnC/V6u/g
         AwGDDUWeQ3Zm1H1zdFpcrQYyw4hY5CTNetAGO3qn77guYlF+291T/HNzh7WcWGKcN5pX
         sxiYlG17eTINKqpqVrBKRHOwtBnfG9un9+62N2PzojpznTaFbD5zBiWTCF1aIhQ7Ow9r
         lqn4hp/JwhAbaK7KLyOl3wReAAm/ZWN43bK37KbnTAAsUBhHRKObBX+Lf8qlaJTHKrZ0
         lC3LxNQHns3uaYBJrjuJu49pJ+YGp5vFddZvk5vALcmhmwb/ympROMmK97g1M9fSACxC
         jkMw==
X-Forwarded-Encrypted: i=1; AL+hErFzblESIB9EUt/bzsMAAKCRCkXdDrrG0uDU5vumo3AQ6nF/kz+nmRDdngwnbHXWy9aSQH0bgRmuMfA=@vger.kernel.org
X-Gm-Message-State: APuU4Z95u18FqFXJkLUGyozAiH1vm+smQh5MbAOC21rz7SgvrS0H4/tQ
	pUOeiHkuErN8fa26828kSq8Baysyb/BkxCPE19VdvSxfXcDgTsdtDmIF/dTGhpgIGq0v6BNpl7b
	JMQOOgNMsvtTImw==
X-Received: from wmwb7-n1.prod.google.com ([2002:a05:600d:4447:10b0:4a1:d0e3:1e1c])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:46d0:b0:4bb:c9f8:adc with SMTP id 5b1f17b1804b1-4bc0ecc56efmr57880905e9.1.1796821158513;
 Wed, 09 Dec 2026 04:59:18 -0800 (PST)
Date: Wed,  9 Dec 2026 12:58:38 +0000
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
Message-ID: <20261209125839.203681-2-smostafa@google.com>
Subject: [PATCH RESEND v3 1/2] dmaengine: qcom: bam_dma: Take a PM ref at remove()
From: Mostafa Saleh <smostafa@google.com>
To: linux-kernel@vger.kernel.org, dmaengine@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, vkoul@kernel.org, Frank.Li@kernel.org, 
	bartosz.golaszewski@oss.qualcomm.com, Mostafa Saleh <smostafa@google.com>, 
	Frank Li <Frank.Li@nxp.com>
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
2.56.1.987.g2ec0ab4260-goog

