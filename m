Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981160;
	b=SkUq0CDodilPbcXbRbFw3g6IWDXm5mYcu3OG7ioQL3NUVk/eZHlTpUaR1Dpf4JI251iW
	 cDAIILiXyR8Ac35Np3IStYQbjONqgP56wVKdW4r9lWSY3+i0Ima80uI7AE6HNSGHAWFEL
	 q3eN+QPBuE9faHL9JMLYj9Y5QLbJ1IdPNgl7x6H2Xod/h+l31y7txbg8lYQNqFAYjLv6l
	 LO0uKcPBo1LMo60CJHfulA7IllbT5l5hQgY7n0VsAhhCywqYVFmfgvacsKMiLsRcM3/n/
	 p4IBre6cgy8CwA5K0h/oCgS2V6t0QjMfJX6KREMxAkGy4UcFzo18S9lpe7hw8GZ84+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DiyXfaebQ5RUyfALRnYMEWqEJlliA0178f9kO9IieBM=;
	b=jrGwurfzRLLw7zi/InGBHHE0S9Xas/DK/GYyHy3ZpTmZtu2EEcErZqHJlKQlFM9E31kq
	 LTCcHCpsKCSSs7hYlDTTf6XDlR7l0IQeaoAdCwoDdbTP3pVY4SSflXsjSyzc+T52nAv3a
	 9RglgwOjoMYjs2BGLpmZkzGhpvn6FbyUGoB5WdXsZT72oiRdtFvgnmNAuzu0m+lk3AMDy
	 OTtatcNrxYYKH0eujn7TIio+cviov5ACLFIBQPC1ypCZXBe9OphpO/JZ1hJYYSDqwLxis
	 SBp8J8x/UcFBbFWgjD0uehQC4+0e5NF4YzdIS7+iRIEQG6s2JtI6i2+5F01DUzMN3JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+Q6bXPD;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F94606A327
	for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 19:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30F94606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+Q6bXPD
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ae2fb3fe2fso90633691fa.2
        for <dmaengine@vger.kernel.org>; Sun, 29 Nov 2026 11:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981158; x=1796585958; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DiyXfaebQ5RUyfALRnYMEWqEJlliA0178f9kO9IieBM=;
        b=e+Q6bXPDV7k2Rl0seuTe6Ry5IoRYvFJlpxXEWxB50f2vVJIKnl5Ou5kXz+NfEvr1Q7
         XsRCEZJj3zIcmC/RJ4Gs8krvwe/6d5GNAaARuNscZ93pfTGNqYjAAVCeImiD+DRGHm0M
         /vEjF9BOsedKY61PMfwqQoKxUhWdOyIFaBqgXjfiBeNzboLd1k1v0cB8Z28T7tit/3h6
         HWShBMgqs0XnN7nDFPFc1pxzijJIBAsoP0NMsjhGwv0Y3bzmFfms3eOVZ39Q2XQi9jti
         THKRv1r0xaL/zESrFd/jIobAiqp4z5b/wZQTAXa/38XEcLGPAcYO+23EpV2z//XlbYjX
         qNJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981158; x=1796585958;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DiyXfaebQ5RUyfALRnYMEWqEJlliA0178f9kO9IieBM=;
        b=wtTBTAkJ+F6H00TXEcXt4SRfCJ41syOIz9236r5BsYn5la5eXKX+l++Fwc4LsJ6fGn
         X1pISivW67vsL34L4ytOSDZYr9mxc4cFGNWghUHZakX+WnHURd7x8hxlFOk7/nC3qkit
         46jICktCYjODDNxsZUk5RHtjX913PD5cReDxwCIFh8Oy+Nz3DpEtGKFl40kKRU5eJUBC
         On88QQDGG1hewbtz3Ih95QoIWXS6Ml4jB5bxHB/KuVrvIsEcv5JBYy0mz3+tZpR8U368
         +Wk1m1JRYKyisbGcXELlYRb0qBWfI+SKrBMh1HT2USGLP4/zw24ajjmC8s+gt9R+CB95
         oi2Q==
X-Forwarded-Encrypted: i=1; AL+hErHUABuAGmgjIjEZmIUg/BajSOrQHqwUQQqJn/LGacmBnbp5gMIa96z/GjwTBFk41We8vqUNQUNFDrw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9efu4crGucqJwViz4TH7A+Twh1nGc8Imfyl5VoDBlKifYI72jD
	Zve37DtLOAg2N7O/DQCPQcg3gPQVeARyfAIr26110BKR0S7/y4HYWA2X
X-Gm-Gg: AZFdTZd8fgWpA4fJBkWmV3JPIrBKOvRWuX9h6b+rcSxtPI4T3w6OnZznZWkp6UWX6lj
	sWG5ltzztMNqb8VKTBHp+8bolJ+fvpIDoxOHoQGhFZQ1kXF8jVfQ6srIusu0ATWjzBAcGzeU0V3
	O2nRrR+MJUWcb9X6ldvmJLPJY9a2hAbLKeFmUsW4cNdljZ33j1QawyJqN51EA5spaorLUnXJ0zq
	UW+Ox4qj2mIO3fIrOfouLcfmx1Te0QH0tH1s7ydCpRVIEiNpZ/ILv4xgMEnGQzMeE9f2nwuX6rZ
	jKjidwvEa0DQxYbZDGycpUdULU3rQL8/MkEtary/RfR+OM1WMRqHA10oaBsI5P/16i+5iP9Knou
	2hNUYylP7OodFYyispHYKZYgSi0wgWfCIVvysGyN1q/FiDpRpJZJmyclGxbSqrJmSHBASSCfBba
	qw4bIoo1lKmvgZyF8wMWPtlbo1zKx844irZsp5LBwVEqba325eveV9wpCIAwLNIZUqAjNvn3FNu
	S+nHOSsJubq9060HNYHpkuubP8XRYfjJ5NOfnnNR/lgky8UmDzHzvfyaf+QkRYdvp0HkU0GG98w
	fgtMGyMTmRgsrOBRRy3V0SJJx/TlebJmpE1ImUSk+XE0/S6uWRg=
X-Received: by 2002:a05:6512:39d1:b0:5bf:b22f:19af with SMTP id 2adb3069b0e04-5c1bc7c4514mr10707585e87.18.1795981158299;
        Sun, 29 Nov 2026 11:39:18 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.39.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:39:17 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>, linux-arm-msm@vger.kernel.org,
 dmaengine@vger.kernel.org
Subject: [PATCH] dmaengine: qcom: adm: Propagate reset errors from probe
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034305.2.8178651388048278541.pattern-ext-136.24@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

With fw_devlink=off on IPQ8064, GCC can unbind while ADM is probing.
If GCC unregisters its reset controller after ADM asserts reset, the
reset core invalidates the held handles. Deassertion then returns
-ENODEV. ADM ignores the error and can program its registers and
register a DMA provider while the block is still in reset. A NAND
client can then time out waiting for DMA completion.

Check each reset assertion and deassertion and return the first error
through the existing clock cleanup path, before programming ADM
registers, requesting the IRQ or registering the DMA provider.
Keep the reset order and the 2 us delay.

Verification included a source trace of the reset and clock unwind
paths, a 32-bit ARM qcom_adm.o build with QCOM_ADM, IPQ_GCC_806X and
RESET_CONTROLLER enabled, git diff --check and checkpatch.
Runtime and hardware reproduction were not performed.

Fixes: 78ebbff6d1a0 ("reset: handle removing supplier before consumers")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/dma/qcom/qcom_adm.c | 32 ++++++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/qcom/qcom_adm.c b/drivers/dma/qcom/qcom_adm.c
index b38ee75a96378..2c6896b71a780 100644
--- a/drivers/dma/qcom/qcom_adm.c
+++ b/drivers/dma/qcom/qcom_adm.c
@@ -812,17 +812,33 @@ static int adm_dma_probe(struct platform_device *pdev)
 		goto err_disable_core_clk;
 	}
 
-	reset_control_assert(adev->clk_reset);
-	reset_control_assert(adev->c0_reset);
-	reset_control_assert(adev->c1_reset);
-	reset_control_assert(adev->c2_reset);
+	ret = reset_control_assert(adev->clk_reset);
+	if (ret)
+		goto err_disable_clks;
+	ret = reset_control_assert(adev->c0_reset);
+	if (ret)
+		goto err_disable_clks;
+	ret = reset_control_assert(adev->c1_reset);
+	if (ret)
+		goto err_disable_clks;
+	ret = reset_control_assert(adev->c2_reset);
+	if (ret)
+		goto err_disable_clks;
 
 	udelay(2);
 
-	reset_control_deassert(adev->clk_reset);
-	reset_control_deassert(adev->c0_reset);
-	reset_control_deassert(adev->c1_reset);
-	reset_control_deassert(adev->c2_reset);
+	ret = reset_control_deassert(adev->clk_reset);
+	if (ret)
+		goto err_disable_clks;
+	ret = reset_control_deassert(adev->c0_reset);
+	if (ret)
+		goto err_disable_clks;
+	ret = reset_control_deassert(adev->c1_reset);
+	if (ret)
+		goto err_disable_clks;
+	ret = reset_control_deassert(adev->c2_reset);
+	if (ret)
+		goto err_disable_clks;
 
 	adev->channels = devm_kzalloc_objs(adev->dev, *adev->channels,
 					   ADM_MAX_CHANNELS);
-- 
2.34.1
