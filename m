Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790327;
	b=b40ISlioFOS2VtVHpl92OfvkSbuJsb37dZpbAMYzYOTtso47oDP8S1xmXtLg66V5s94K
	 bYjLo4zFC9mxHnJOtI8ge5Fe8iy5H8dDMZ7J5wZJSwe89BKaA1X+yfljjb6F6YcXRHv6r
	 U1gxcwOGLXLJVSCjD3h6lP+FgFuYmqiEACu6RfgEIj7kKIGIWGdZ7N+lz3LtoNz6VfJI4
	 MVl2P1Aw0usosFHE05ZguXyRwBUWDZ34KVgk0WpYfisq779J49jHUhfuynWDNYVRRBkjU
	 nta6Lt4Hb1fPn0EUUitLvaj7kH8p91gUrR2tcNkBg5MuKRaHI88KR+bx6l5rZQ+ccng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=isgG2TxbwLZ3FiybEqfgzduGll9Hox/hl8DfbbYzfcw=;
	b=LaXx6Vo48FCO/AhBZZ7pecN9YiPk3lEbCe1sFrs+5oacUUMVdUtOKyB/hqkDinLjpTKe
	 irGCCsRKq9BW2VrYptl8e8Z6oRG8oGvUNb6t4uLXh+x77FFfQbsvWUVvTwk7E66dPTN5w
	 1NQLtKJh2AzyWRGst3EvzUnytBFIpnYZD/ig0zTC+YetexsZW15I2QT2Lf/8/Txtajg7B
	 I+sRP/DFXVRYSW1hrLseMR5/ISfaXM6BcxszXbf279R8key8tX/LSKmB/WQaLu+PY5u/O
	 wsjtUg8D2RyeWS0kvznhQKuWOQ5JQhQXMEsRyGreOJcQkLiPF19suLfsmM1vvYLB4nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gea9bzMX;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C81606A31F
	for <dmaengine@vger.kernel.org>; Fri,  1 Jan 2027 07:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C81606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gea9bzMX
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3bf6c16c956so68505831fa.2
        for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 23:58:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790325; x=1799395125; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=isgG2TxbwLZ3FiybEqfgzduGll9Hox/hl8DfbbYzfcw=;
        b=Gea9bzMXT9fp8TrTEayicKCdKbxCW9sVphKQNZHQjmodZqShA7HGNBO53nFHFvGUFX
         HvGjE9a7uttipjs5n0qSmUzmZJPI5OcywlMKPNqBYI+0KILb9Nm3a4K3IvUHOmOEUEHz
         PkUFN3m3Iit8VgpbA8Ic9FrOePrpkKyIZAhggIyMuZTgbEgkBd93rxhdEro9WCwEBl3x
         o4FtFxIk2xqUt1KGUFry5MXow7hc8VtFQiDSUSK6OQVjzTeEUFMp5bRO/0HTcEvoReTn
         Gj23rRzNLBes2CY6wR7E5+QmX5xpwoqzK/o90xoX6lQLcwgsfeckBP+uMEx6O99IzzGr
         R39Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790325; x=1799395125;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=isgG2TxbwLZ3FiybEqfgzduGll9Hox/hl8DfbbYzfcw=;
        b=RbbNhVrxFsJSUk83LDlKLjAd7h+dA0QHN55M2838345Nr6waY0ley11jT3e6SHHGWj
         J42X++5al895r0DQ/pJNOz4MtbjExePl//Cde8LJghMo8gq9xVPiTVbTpQq/WF73FQxd
         mEjvN4yxdeX5OCKoSwV0E82ma/YJwMonDljr2OugMouD2fQ5IiAlEmYG8ccKebMH3FM1
         /Ih5QrjChXNIF3VSCE2kcP9wA5ROyVhb1s1MPnLT4wcRmPcZIPsq7EWSXNaLljGSLQL0
         UDG99lpWnwkjfQDtoF7z1MKh4Auiajk2QPnR1Qncw/OUzYdMlNyZxAPvSpuIDlyNdk60
         o/Fw==
X-Forwarded-Encrypted: i=1; AL+hErEfe6Sl03FVIepRliIpLYg1/72s5YOeGu54G/JRiRPGlav/5BNyL+IqHOFt3CEzneu3qgTMUsAo6do=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfqQa2qHlFBUELyKWVWfgHAfBlt5mxARjzNpMZbvN8Y0WqDANl
	o4/B1Ftyvryd+mDlluGWXf6VMNo1yRaTJjO6n8mEBBhnbBnyiep4aOeV
X-Gm-Gg: AZFdTZeLkUvT9+8IdT/jZjZNBzD6MAeKTSr4A75E3BXVrxxtW/Zmvjj23BXAA9ewhg/
	Cplba17lY4Yce2XM9VmKBfwcXBn+WWmeDQQwqBQomXZnjvC3ulJP3bMDy4FXNw3ljhydOi1pwmc
	/mecQmC6LVwhnVs/A+L1DcZe68GlX6S5vCnBY/abKIaSq4z8hJILsmn3xo/eWzlxCcj6ZfwUXjj
	Ph2lztrooN9IW0Q39lYJ091CdbhZLGL2yCu1uw91/2mXmmc1wB2HZnhZiY27ZlWe82gs0TSSQ8w
	XiEinP87SfIG4xzKNAopJHPSDFbgfTbtJ1RlbKEQDA9nQ5dYLyAVpEF1QRhUDxHJJuhSYVxOBuU
	vfEJG+OSlhR1cxfGmYmBasgG3Y1XwWUrFvUJstPAE9gE21YpRb/19IK/YSrY04vioMgVbpI8Pbu
	oT7OlEV8aLogjpVQEPOcIaRguRYO6JE2T5O3NSGcTYgsXQYjMN28UdbuQsZzG8ARRZ9xxu6XQEc
	f10WbX51YPJ2qFIZVGeM6JFT2Xseu5nuAhNE1sJC0Vlpz6057ClY0AFDrV7pQYoK0FT6Siaqtfz
	+RxhLv0GK0xI7iaOq6GGF9PUd+x284Y0M8yeHwuo0V5gczuspJGPRDfGsm3rnw3gcpu+dP7K
X-Received: by 2002:a05:6512:1251:b0:5c5:cf39:44d4 with SMTP id 2adb3069b0e04-5c5cf488806mr5537593e87.17.1798790324886;
        Thu, 31 Dec 2026 23:58:44 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.58.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:58:44 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Vignesh Raghavendra <vigneshr@ti.com>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org
Subject: [PATCH] dmaengine: ti: k3-udma: Propagate RX flow configuration errors
Date: Fri,  1 Jan 2027 11:45:56 +0400
Message-Id: <20270101074556.254-1-liu1298662399@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

udma_tisci_rx_channel_config() logs a failed TI-SCI rx_flow_cfg() call
but returns success. The caller then skips cleanup and can use the RX
channel despite the failed setup request. The J7200 MCU CPSW uses these
MCU UDMA RX flows.

Return the flow configuration error so the caller takes its existing
resource cleanup path.

AI helped review and draft the changes. QEMU/KUnit injected a TI-SCI
callback error into the helper.

Fixes: 25dcb5dd7b7c ("dmaengine: ti: New driver for K3 UDMA")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM64 object and J7200 common processor DTB; QEMU/KUnit
synthetic TI-SCI callback error. No J7200 firmware/hardware test.

diff --git a/drivers/dma/ti/k3-udma.c b/drivers/dma/ti/k3-udma.c
index 75bd1977fb42..f547abb8b7c0 100644
--- a/drivers/dma/ti/k3-udma.c
+++ b/drivers/dma/ti/k3-udma.c
@@ -2111,7 +2111,7 @@ static int udma_tisci_rx_channel_config(struct udma_chan *uc)
 	if (ret)
 		dev_err(ud->dev, "flow%d config failed: %d\n", rchan->id, ret);
 
-	return 0;
+	return ret;
 }
 
 static int bcdma_tisci_rx_channel_config(struct udma_chan *uc)

