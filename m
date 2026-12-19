Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679908;
	b=AM4TZxgih9Qoyl9ipcRr6mIxjAL4Io9tA25htnqjmwM2Jvh2P+3TDyi8Y8nZw/NVOFR4
	 kprYW7PklBkPuubx6K4O3/PKonhYN+AXidDTSOQb+1Ke/LrpBTtzmffufD3pPR8E9nJCl
	 OAfrgHEC4leWUmK2xuisEslxhE51gxguREDY9JkmtRgKbqMWmSZbvLcdEZinO2FV4jjNw
	 +kVDZGEMoeNBLH0JalowOCjv4qZIHShlAyzjb/z69Bn+FB1y7BtGCHdqFWUQ69AqkBAD8
	 SvkfpswkLqC92uGeq7zpyAsQ69yrXagOvDikfXKrhaE4s99HorOKA4vLmW0CoZWIUAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679908;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UQ0ZVJVwPpsBvF5pykZ9OIjI9gGLoaXjnliIhX2pVlA=;
	b=oJIQr1j7sBzYsggXTBFMJ9m57Ym37mU2rPwH35SjdtMEDEft8+YnsbrRXJ0AT5+xnByc
	 EhrpGhx8BOrhVWQ3SJxEbP8ywBT6XYp/4qkOXBEelcdNIsbak6m+xqeMLgbQ2ZvElflnw
	 5hahHVFkeOqRkRTMKG/gIe/RZ88re72kV6Jr6pqc1l8tyRNKVNkQheV0kHrvgKFGbnzXm
	 Lb6vXPyF1mPuBi2JrNv/lm4JEJWMbb7nBOlhgnkUogA5NmGPWobsum30X0pcmeEDwxjIJ
	 wGGZdyGEYgDNmYiwLkqlyMmGcD0bLzM+66gdsQ7eTQUzNur8dk2e/5lmNfpiylwxfKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=iXQW0UvM;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881B4606A32F;
	Sat, 19 Dec 2026 11:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 881B4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=iXQW0UvM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680021;
	bh=UQ0ZVJVwPpsBvF5pykZ9OIjI9gGLoaXjnliIhX2pVlA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=iXQW0UvMF7LArZN5x6OU1EO7dfhaGit2VfX3aXdIln57S9bkDtjLtuKOzxTFj6PsZ
	 wSvIqj89MnK6w26qSOK13IUf/Yfbhq6qAVQlSKWzdaElIbjr/j8J4xmyK4ZJUlPUUq
	 RLTC7+XmZUXHfo9MFE81K+93SvCUwr66db/H9VHFlNujRi7XCzaRBLnEP5E40vUQtu
	 Gn8R8ZbTzGs7sfZTjLgVIgE7EZnWaBbxnEAzGElZqV096SItcdrX7MfjNLXQQOtZH6
	 o8xo4TqwUjtPREJKMWG0tVaieSYs3rutF+I78/t3fRM9IsVeKntBijnjb006XFJCgq
	 zLLHKFv4opcOg==
From: Jelly Jia <Jelly.Jia@cixtech.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	robin.murphy@arm.com
Cc: devicetree@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	jelly.jia@cixtech.com,
	joakim.zhang@cixtech.com
Subject: [PATCH v9 02/15] dmaengine: arm-dma350: Fix source trigger bit
Date: Sat, 19 Dec 2026 19:30:59 +0800
Message-ID: <20261219113112.2900649-3-Jelly.Jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
References: <20261219113112.2900649-1-Jelly.Jia@cixtech.com>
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

CH_CTRL_USESRCTRIGIN is the source trigger enable bit in CH_CTRL and must
use bit 25, not bit 26 which is the destination trigger enable bit
(CH_CTRL_USEDESTRIGIN).

The constant has no users yet, but enabling the source trigger input
would silently enable the destination trigger input instead, breaking
any transfer that waits for a peripheral request. Fix it before the
first user arrives.

Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index ef305a61de3628eb617b2ff584317c65c50426dd..27c19c279901a28c88a13d9f913f1252e31faed3 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -63,7 +63,7 @@
 
 #define CH_CTRL			0x0c
 #define CH_CTRL_USEDESTRIGIN	BIT(26)
-#define CH_CTRL_USESRCTRIGIN	BIT(26)
+#define CH_CTRL_USESRCTRIGIN	BIT(25)
 #define CH_CTRL_DONETYPE	GENMASK(23, 21)
 #define CH_CTRL_REGRELOADTYPE	GENMASK(20, 18)
 #define CH_CTRL_XTYPE		GENMASK(11, 9)
-- 
2.54.0

