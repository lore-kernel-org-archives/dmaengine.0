Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386601;
	b=L2re06hIcXhxUsDSlpkZNy4/vwTBSgV9XTCewIzQ0TPJ8isUBiaDht++HF8RF2QcQJv6
	 3kJLyDRT+JC+FmsoyoZCyiQfL3tV1HcBFICDE9n7wNvhtrg2Dn/2Dqp7BWuDkqyazd4Ds
	 CEhIi32Or9QQFCyKnLlcHb2SfCWrx3Cf1j9Vr5MPfLyYAT9JyGGez5idFSRLZlK4moJjH
	 PVa1O5PINUOkNLme87gI/SGplgzc8lOA61D4cByqCCgQo7bDXgKt7GjpyAcnY48WAfxFQ
	 NPWdHIzIryx/zHYRfih5G9cMzxtTfDvPl4Efj+8g30lINRMisTcSKKNHTPPemPSBb7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386601;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=ppFoHRaeUTcKWH7Axqqt3yDmJwNNxRfds+sP5D0r0CU=;
	b=cEyyNpCcQUJFv2E0CMvO15GikKqSj4T1PX9jzuqSiLMr4b7T3XCQ39FvEMlU0QKcsB8Y
	 n2H0CpvRhLQhda+1lEn+fEwnQ64k5BSreUtDviYvd+IISang34uD4hEAg9OULSbvSyA74
	 5liX4ugH3IHHIsOAf4E/smZ9I7ifaT398IUjyx+0VxkYhPsMM/UzaEskoCucQP11E1kp/
	 FQDrqAGX7DPoqlq4G4Hx6rvCntBhAnWzBhSpFAX2GWbhKJ7aufkChisO2YkQygwFVLwc4
	 YCVliKJiqUZtlHNP9n5jId3WwgPj4Nn48rpl+lzpCk2yPWIl6lleYfFKQSBcUskesig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=hRKzxqqp;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E022C606A32D
	for <dmaengine@vger.kernel.org>; Fri,  4 Dec 2026 12:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E022C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=hRKzxqqp
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 57222515f;
	Fri, 4 Dec 2026 20:16:34 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	amelie.delaunay@foss.st.com,
	vz@mleia.com,
	vireshk@kernel.org,
	vigneshr@ti.com
Subject: [PATCH v3 0/7] dmaengine: Manage OF DMA routers and disable STM32 unbind
Date: Fri,  4 Dec 2026 20:16:23 +0800
Message-Id: <20261204121630.1720746-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa240fc1d6803a2kunm1884b7214186d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSUMfVk5LSENPH0waHR9PTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=hRKzxqqpqlEMfzqtGA0HIUbK5xQoaUVWsM6+mtU0BMxMH7DccwJQH09I2tFJa6L3+wacnHjKEszIYTC3ZNTLOBSfNi7k1ZtjjB7KWjFfFGzyFvpUGkYBDP+zqgGdyt1hfzPhYb+PqqAH4D/2qYn7YwBt0mI4gqbpdHpn5yGhqEY=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=ppFoHRaeUTcKWH7Axqqt3yDmJwNNxRfds+sP5D0r0CU=;
	h=date:mime-version:subject:message-id:from;

Add devm_of_dma_router_register() and convert the LPC18xx, LPC32xx,
RZ/N1, STM32 DMAMUX and TI DMA crossbar drivers. On device detach the
helper withdraws the router entry before devres frees its backing
data. The TI conversion covers both probe paths.

Following Amelie's feedback on the STM32 series, disable manual sysfs
bind and unbind on the built-in STM32 DMAMUX, DMA and MDMA drivers in
a separate patch. The flag also opts these drivers out of the driver
core's debug probe/remove test. The DMAMUX conversion keeps the existing
probe error unwind for runtime PM and clocks.

Cross-compiled the OF DMA core and seven driver objects with ARM
allmodconfig, Clang 21.1.8 and W=1. No runtime tests were performed.

Changes in v3:
  - Combine the RZ/N1, STM32 DMAMUX and TI router changes with the
    LPC series at Frank's request.
  - Add the separate STM32 sysfs bind/unbind patch suggested by Amelie.
  - Install the release action before publishing the router and
    remove the action if registration fails.
  - Mark driver fixes that depend on the new API as stable+noautosel.
  - Retain the review tags for the unchanged LPC driver diffs.

v2: https://lore.kernel.org/r/20261127110400.379397-1-202300460064@mail.sdu.edu.cn
RZ/N1 review: https://lore.kernel.org/r/axGZwK_S5bdGRwpO@SMW015318
STM32 router review: https://lore.kernel.org/r/awmem4rf9yPfggMa@SMW015318
STM32 sysfs discussion: https://lore.kernel.org/r/f2a156ee-55d4-4a00-ac75-bb51f1785a9d@foss.st.com
TI router patch: https://lore.kernel.org/r/20261128110224.875369-3-202300460064@mail.sdu.edu.cn

A coding assistant helped prepare the router conversions, helper
failure path, STM32 sysfs change and cover letter.

Tian Xuechen (7):
  dmaengine: of: Add managed DMA router registration
  dmaengine: lpc18xx-dmamux: Use managed DMA router registration
  dmaengine: lpc32xx-dmamux: Use managed DMA router registration
  dmaengine: dw: dmamux: Use managed DMA router registration
  dmaengine: stm32: Disable manual bind and unbind
  dmaengine: stm32-dmamux: Use managed DMA router registration
  dmaengine: ti-dma-crossbar: Use managed DMA router registration

 drivers/dma/dw/rzn1-dmamux.c     |  5 +++--
 drivers/dma/lpc18xx-dmamux.c     |  5 +++--
 drivers/dma/lpc32xx-dmamux.c     |  5 +++--
 drivers/dma/stm32/stm32-dma.c    |  1 +
 drivers/dma/stm32/stm32-dmamux.c |  6 ++++--
 drivers/dma/stm32/stm32-mdma.c   |  1 +
 drivers/dma/ti/dma-crossbar.c    | 10 ++++++----
 include/linux/of_dma.h           | 28 ++++++++++++++++++++++++++++
 8 files changed, 49 insertions(+), 12 deletions(-)

base-commit: 2e02fb103be058cf8b2fb24112a74a2715e090f0
