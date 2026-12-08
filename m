Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.38.245.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762128;
	b=I84F+EaI1JaF9y2TGGjGFct4IY/ip+5rCelKJlc6SGVKCIJ+7qtQduPLapfG6iMRG2jo
	 pYsGYQjmlHi85cjR5DS3Vu/BiRpfiEaMQ8J/bbe0Tr7d6L80HdfglQQ4/l9GEHL1x3Za2
	 YN++SNHdMd5gMriJfIdCxBVwl3b44Wm2xOpi33aOlV+U5z5wxnYfvvvPYBlv3gfOxbnwQ
	 UW9RE/eRXVy0kEyg2cCyXZ0LpWwCyh7Yb0MXyVxKctbbRdhM8OaasptVJ8W0QrVCS5Bg+
	 m/WxVNlu03Fs7CXZjJY7DroG1tf5DYccNhm0uwV+tQNMsY3uo2yBQAhCn1sQnN6qSZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762128;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=S/45Q28z2E/EEKXA76ykE7t5XupZzsW2VxcSYdPUiL0=;
	b=iiWkPIHeQf9PrvgDTjNf0F6emdduhESOAeMK4VVOJ4T8Igcvx56zWwG7sBqHkeDvsF9x
	 K0LLMTgQxapz8GEkH/G1OJtG8QVUVWNNDOzSyM5I/lTGYcaaevoY3LUwP4vEft5l7JEn2
	 b2jzNkrKnd+/tjPB7CnJ8x+kK7TTltJfkQMDheoNCdlzjmuNEHHcDYbomWQyn7VueA+tC
	 plP0/sSYlDqSxhg3WYwKp5QU7fjMZdEFsynDt1BsQ5sDTXgkjS9olWs2C0b95DTOM4EiF
	 QG3+65P8sMwzk+BcUV1l+O7e8Z5ZVR55k0XQNyiE4lexnTjT7C7HmCEkJaazWnW8zxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel-space.org;
	spf=pass smtp.mailfrom=kernel-space.org;
	dkim=pass header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=G6vPe8vI;
	arc=none smtp.remote-ip=46.38.245.6
Received: from mail.kernel-space.org (v2202511311555398556.powersrv.de [46.38.245.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD9A606A6BC;
	Tue,  8 Dec 2026 20:35:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABD9A606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel-space.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kernel-space.org header.i=@kernel-space.org header.a=rsa-sha256 header.s=s1 header.b=G6vPe8vI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel-space.org;
	s=s1; t=1796762116;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=S/45Q28z2E/EEKXA76ykE7t5XupZzsW2VxcSYdPUiL0=;
	b=G6vPe8vIBheQowLIk3ipCOFWCZajoq8LFfQIkxVzwG0R0VW8Urz7+m6FFjJlboMY9bYCe2
	9aozWGl+GUf3qzhILPtxrzsE81bT2qoR6PdQlgTldCnclAuSM3H66jIaZAUfHssmlauX9O
	XBXkeoJrfEb4O8/v/PSs5sLGu2GON90=
Received: from [192.168.0.2] (host93-7-32-195.dimensionesrl.eu [195.32.7.93])
	by oreshnik (OpenSMTPD) with ESMTPSA id db44d772 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 20:35:16 +0000 (UTC)
From: Angelo Dureghello <angelo@kernel-space.org>
Date: Tue, 08 Dec 2026 21:35:11 +0100
Subject: [PATCH v2 07/11] dmaengine: mcf-edma: add platform device id_table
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-wip-ks-stmark2-dma-fix-v2-7-0256b3500e53@kernel-space.org>
References: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
In-Reply-To: <20261208-wip-ks-stmark2-dma-fix-v2-0-0256b3500e53@kernel-space.org>
To: Geert Uytterhoeven <geert@linux-m68k.org>, 
 Greg Ungerer <gerg@linux-m68k.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, Angelo Dureghello <angelo@kernel-space.org>, 
 Frank Li <Frank.Li@nxp.com>
Cc: linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org, 
 dmaengine@vger.kernel.org, imx@lists.linux.dev
X-Mailer: b4 0.15.2

Add platform device id_table to match arch device name.

Signed-off-by: Angelo Dureghello <angelo@kernel-space.org>
---
 drivers/dma/mcf-edma-main.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/dma/mcf-edma-main.c b/drivers/dma/mcf-edma-main.c
index 4efd1a27d371..b5844a8d765c 100644
--- a/drivers/dma/mcf-edma-main.c
+++ b/drivers/dma/mcf-edma-main.c
@@ -261,12 +261,19 @@ static void mcf_edma_remove(struct platform_device *pdev)
 	dma_async_device_unregister(&mcf_edma->dma_dev);
 }
 
+static const struct platform_device_id mcf_edma_ids[] = {
+	{ .name = "mcfedma" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, mcf_edma_ids);
+
 static struct platform_driver mcf_edma_driver = {
 	.driver		= {
 		.name	= "mcf-edma",
 	},
 	.probe		= mcf_edma_probe,
 	.remove		= mcf_edma_remove,
+	.id_table	= mcf_edma_ids,
 };
 
 bool mcf_edma_filter_fn(struct dma_chan *chan, void *param)

-- 
2.56.1

