Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654542;
	b=H52N+Gss4a8cnnSRTj5WRIIZ1k1eDOe0QfM5vyWBsXEo5nDgYaoAmmFVJDmYSH7zFT0O
	 8yp7fvE9TUeOOWWqf/Y0iI/udchpty3mS1WRTqd62EQMxqUrdJs9gWJ4evr7lUhKBea4O
	 dY8uqfdC3mF1xahJK8toygxN933A+arCdDRyQiH866fEhYGjX9B7kD5dXzi+Qyy7xgys1
	 sQO2oPTIWZbVisLRokNtClXw5dcHzN0NVRbWKyMAv6H1xd8xnkFGjAxry7lMA5U52hf2u
	 76Un8ZOz5RFASIhOLdmdwbOKCVhl1oqUxEsCANJeLsK9/fcjsOwvQIevNQcfqOzozBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654542;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=CZ9lz81OeBpUe7bLPTPcLULxKm91RhtkPRGfWpH+uvo=;
	b=3EbisKtEtDesAZt+wFDmhmKpvEtr6b0i6FH5TOdCAyyK+RIXlxkaa31hp7nO8qrv0/v4
	 as9/xg+cQUVlsIMxm7/AVQ4puZ+jFkaAHs9zJHoK77MVOMlh7VjYyELdb8Xd+WSMweRwV
	 zPb/VskO1fNgeEbJ9i6+IjYWmVnGCkEX5C4niPxVPvRcM5+dnTImer+CbUEst95TkPrsi
	 Ibss8q810tWdgHt23Cr8LLLFw5Ecdmxl5U0W8kqSBuxTMIi9Mg+bYyBrnMVy4xjdoTmnW
	 4iGZq+Indk5ochVWqRT25WdaUSriZXd/0maInEWX3rNT1I/Fd99d8QqyAgNKRFChaCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=OiJiGW0W;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4A9606A326
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 14:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF4A9606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=OiJiGW0W
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700584276;
	Mon, 7 Dec 2026 22:42:14 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	amelie.delaunay@foss.st.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	cedric.madianga@gmail.com,
	pierre-yves.mordret@st.com,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v4] dmaengine: stm32: Disable manual bind and unbind
Date: Mon,  7 Dec 2026 22:42:14 +0800
Message-Id: <20261207144214.935626-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa250f490f403a2kunm0b6462a0f6bf9
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGR0dVk9PSxoZGE4ZQkpKHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=OiJiGW0Wj0w1Q8Q8yqwiwP3gy6H4u14MVE0bNejzORulj9Rpd0Wip259q/vOktEgUAQASqphUR86hKoK4X/D6wg/fPODtsDNUAZ4Qy7H0fNNL+I/YIPAzMOo0a/BCBUGL7L8+rWrZY69//4LiM1DFANqvcq/5iYv6hxUU6DD+BQ=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=CZ9lz81OeBpUe7bLPTPcLULxKm91RhtkPRGfWpH+uvo=;
	h=date:mime-version:subject:message-id:from;

STM32 DMAMUX routes peripheral requests to the STM32 DMA controller,
and STM32 DMA and MDMA channels can be chained. The three built-in
drivers are not designed to be unbound while those paths are in use.

Set suppress_bind_attrs on all three platform drivers to disable
manual bind and unbind through sysfs.

Suggested-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Link: https://lore.kernel.org/r/f2a156ee-55d4-4a00-ac75-bb51f1785a9d@foss.st.com
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
Changes in v4:
  - Send separately as suggested by Frank.
  - Add Frank's Reviewed-by. No code changes.

Previously posted as v3 5/7: https://lore.kernel.org/r/20261204121630.1720746-6-202300460064@mail.sdu.edu.cn
Review: https://lore.kernel.org/r/axL-1Vi6ze3ZM5K1@SMW015318

 drivers/dma/stm32/stm32-dma.c    | 1 +
 drivers/dma/stm32/stm32-dmamux.c | 1 +
 drivers/dma/stm32/stm32-mdma.c   | 1 +
 3 files changed, 3 insertions(+)

diff --git a/drivers/dma/stm32/stm32-dma.c b/drivers/dma/stm32/stm32-dma.c
index 4688cebaf7f7..f34e5e36fb5e 100644
--- a/drivers/dma/stm32/stm32-dma.c
+++ b/drivers/dma/stm32/stm32-dma.c
@@ -1764,6 +1764,7 @@ static const struct dev_pm_ops stm32_dma_pm_ops = {
 static struct platform_driver stm32_dma_driver = {
 	.driver = {
 		.name = "stm32-dma",
+		.suppress_bind_attrs = true,
 		.of_match_table = stm32_dma_of_match,
 		.pm = &stm32_dma_pm_ops,
 	},
diff --git a/drivers/dma/stm32/stm32-dmamux.c b/drivers/dma/stm32/stm32-dmamux.c
index 57318715d9f3..b3cacd57b1c0 100644
--- a/drivers/dma/stm32/stm32-dmamux.c
+++ b/drivers/dma/stm32/stm32-dmamux.c
@@ -393,6 +393,7 @@ static struct platform_driver stm32_dmamux_driver = {
 	.probe	= stm32_dmamux_probe,
 	.driver = {
 		.name = "stm32-dmamux",
+		.suppress_bind_attrs = true,
 		.of_match_table = stm32_dmamux_match,
 		.pm = &stm32_dmamux_pm_ops,
 	},
diff --git a/drivers/dma/stm32/stm32-mdma.c b/drivers/dma/stm32/stm32-mdma.c
index 04639e4b554e..e2e638a1f6c5 100644
--- a/drivers/dma/stm32/stm32-mdma.c
+++ b/drivers/dma/stm32/stm32-mdma.c
@@ -1806,6 +1806,7 @@ static struct platform_driver stm32_mdma_driver = {
 	.probe = stm32_mdma_probe,
 	.driver = {
 		.name = "stm32-mdma",
+		.suppress_bind_attrs = true,
 		.of_match_table = stm32_mdma_of_match,
 		.pm = &stm32_mdma_pm_ops,
 	},

base-commit: 2e02fb103be058cf8b2fb24112a74a2715e090f0
