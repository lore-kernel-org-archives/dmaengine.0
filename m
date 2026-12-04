Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386623;
	b=AAZCW55PXxj9k93Wr5zrt4gJuMijyafm18mdtp7dZM+JKsvoU1Bz3gCTQU6usukb0PV9
	 hwOhTk0y3LcgKU7r+JpZ0Mem4kZmhJIVtRd+gMaC9GOyWYXyuVRpUDbQd/DG8kme1e3fj
	 ubaMOqU4fMUQAhtaDnlxp+8wVfL5YPSezEKBGPboToFa0C1qMb4KeLVmU8DXrCu8CuJQd
	 NUyvK44lj10idJkBbmJSfpYjlQenh7bNRCQPBWCkxZMBMt6Z0R7DyUBzeCJEGkEGdq/SS
	 qBM46bVY+1wzkMDj+YrkvluIkuH1iwg0gZAU3uY3/hYId54Kxs6HRwfhKGzJ0Sd17bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386623;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=Oam6EX75Vw2nimUx09bORo3QKcGy906myNLX+hztDMk=;
	b=Li9MSIsl2EBQhhydD4LEt2ctf0qlPPIeoJgRIVuKFO1rH9dVNom4PISlnsLQNXfVYv1n
	 ITyH60gY8XtOyU7fuF9hHAJfoCyCvTfUERYtYHtj5iezPeNqLG0YztBTXt5H7C246bUUh
	 omGDo9aB8/8OhKsy+/enp508WiDuf1K3e3AbXx3krNeauRmglnwWZlH0ohMDWHpMHPanc
	 w0m2aL+JKZ1W7NsxwMpHm0Y+4A67qFT7Iv7J8cYtYTOj7I9IJC59iQlcOmMFIYT6NE7LD
	 IZQdBY2OuqNXCVRhEIg4/1Vp/C8nHhzee21q/AaUNghTqmJPOnBC+tS7OmroF/Sb4VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=eTVGAC+y;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34366606A32C
	for <dmaengine@vger.kernel.org>; Fri,  4 Dec 2026 12:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34366606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=eTVGAC+y
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 572225168;
	Fri, 4 Dec 2026 20:16:58 +0800 (GMT+08:00)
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
Subject: [PATCH v3 6/7] dmaengine: stm32-dmamux: Use managed DMA router registration
Date: Fri,  4 Dec 2026 20:16:29 +0800
Message-Id: <20261204121630.1720746-7-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204121630.1720746-1-202300460064@mail.sdu.edu.cn>
References: <20261204121630.1720746-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa240fc7e2203a2kunm1884b721418aa
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDThhIVktCGU5JH0tJSkwdHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=eTVGAC+ybZt9Cd3DsX+OHX35aVuKFZW/hhz4QMZ8+Vyt4RvvfTg0rjjB2YwB4SOiXzuuv9X5JRY4yhLwEL8NQv43yak44vHb6kf4uVd0Ig1uaGpe72kJQXuEztZp8WblGHZ/UImt3uQbN3cfd/JFM8twQRyShGEyVzHXjZXSDhc=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=Oam6EX75Vw2nimUx09bORo3QKcGy906myNLX+hztDMk=;
	h=date:mime-version:subject:message-id:from;

The STM32 DMAMUX registers an OF DMA router backed by managed driver
data. The router entry can outlive that data when the device is
detached.

Use devm_of_dma_router_register() to remove the entry before devres
releases the router data. Keep the probe error unwind for runtime PM
and clocks when registration fails.

Fixes: df7e762db5f6 ("dmaengine: Add STM32 DMAMUX driver")
Cc: stable+noautosel@kernel.org # relies on new API
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/dma/stm32/stm32-dmamux.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/stm32/stm32-dmamux.c b/drivers/dma/stm32/stm32-dmamux.c
index b3cacd57b..3cb9d4051 100644
--- a/drivers/dma/stm32/stm32-dmamux.c
+++ b/drivers/dma/stm32/stm32-dmamux.c
@@ -290,8 +290,9 @@ static int stm32_dmamux_probe(struct platform_device *pdev)
 
 	pm_runtime_put(&pdev->dev);
 
-	ret = of_dma_router_register(node, stm32_dmamux_route_allocate,
-				     &stm32_dmamux->dmarouter);
+	ret = devm_of_dma_router_register(&pdev->dev, node,
+					  stm32_dmamux_route_allocate,
+					  &stm32_dmamux->dmarouter);
 	if (ret)
 		goto pm_disable;
 
