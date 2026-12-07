Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654542;
	b=rojA4Lz5u/XFLIVeiymWFVLwnD+WEO/PyiGPLoDEPgjeWMAE/40TvUifuMG0TkwySLKi
	 PEuCioDQs9AsLjLXb9FYiPhYrZaEyWJn4vMyEE2bwsQEU1ItUwQIky15DIPQSI8URA08o
	 iuuW9wxsjjDrTvBXPHGfjsgtwFIrAOK9+mzwSgdqQ5GyRijBqKrqtD7xhFLQa1JgywOIK
	 s7y0UJsx07Briqv7mLCa5y8xwhm1G+9vHVYGBsQG3z+AAjYvS+QDttJLrttfkSQmxo3XQ
	 2HE5tq7nkXDxY4M6p6KNggFLTbuCkGb4InqoBWvadDo88v5d6Vkf8TnGNKJ9i7DOW+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654542;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=R8z/BquPtki0gejqmRg8VAequZ74wiDbshIvooYcoA4=;
	b=uRlQ9Wm7JDnnDgIkdZOSIR6MufGZVqKshOB25To6aal/IA/m1SVW15fkQbmU3ONhAkn2
	 aEVrTK9Lbg8D9aBjlJJJnnX7oc6ZHpOK52V6r594CmqQJaSe5MWd6VMvXtDeS14sfURBn
	 nTWwYs7av2CV7+TwK/Y7FTuqzrTYsMoQmJll6fOf0IAgJlwAZ8YoIxeRybcFqAONWJaSg
	 4iOz3weR59ovewAB2Rj176vh8CmlpGQipb+O4YjuDC9kIUEwe6AUraOdMQoNYbcjy+XC7
	 nRQFWoC8RNNgjLGaKF9EEQIsrRQIdk4tbcPoTKzGAQAGAMc1g4dO4xDHaVlVCAJQ3Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Q+7zxSgN;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF525606A32D
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 14:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF525606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Q+7zxSgN
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700584aa3;
	Mon, 7 Dec 2026 22:42:16 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	amelie.delaunay@foss.st.com,
	vz@mleia.com,
	vireshk@kernel.org,
	vigneshr@ti.com
Subject: [PATCH v4 0/6] dmaengine: Manage OF DMA router registration
Date: Mon,  7 Dec 2026 22:42:10 +0800
Message-Id: <20261207144216.935649-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa250f497ca03a2kunmad5d328bf6bfd
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQxpMVh9JHx4dSB8YTkMdH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=Q+7zxSgNsq/SGYAXOzxkYR9oLRshEC/UJRsl8RGdzG+MMwyhef9EEbZGpzff+JMtVG1lyQXlULZ7MuKrsXYJLNcvWrmm85qCEMijYoPFGjzGpnIdTDTQV8kAM7owPm94k0kHa9w6MFWbvVWUsXnx1rach99vF1m/sSi+5TrGTmg=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=R8z/BquPtki0gejqmRg8VAequZ74wiDbshIvooYcoA4=;
	h=date:mime-version:subject:message-id:from;

Add devm_of_dma_router_register() and convert LPC18xx, LPC32xx,
RZ/N1, STM32 DMAMUX and both TI DMA crossbar probe paths. The helper
removes an OF DMA router entry before devres releases the backing data.

Changes in v4:
  - Split the STM32 sysfs bind/unbind patch into a separate submission,
    as Frank Li and Amelie Delaunay suggested. Keep the STM32 DMAMUX
    router conversion here.
  - Add Frank's v3 Reviewed-by tags and Amelie's Reviewed-by for
    the STM32 DMAMUX conversion. Carry both reviews on the unchanged
    LPC conversions.
  - Keep the router code unchanged from v3. The helper installs its
    devres action before registering the router, unlike v2. Carry
    Frank's review of v3 for that helper. Vladimir's v2 helper tag
    applies to the earlier failure path.

v3: https://lore.kernel.org/r/20261204121630.1720746-1-202300460064@mail.sdu.edu.cn
v2: https://lore.kernel.org/r/20261127110400.379397-1-202300460064@mail.sdu.edu.cn

The combined v3 passed an ARM object build with Clang 21.1.8 and W=1.
For v4, checked each submission independently against the base and
verified that applying both in either order gives the v3 tree.

A coding assistant helped prepare the router conversions and helper
failure path in v3, and separate and check the submissions in v4.

Tian Xuechen (6):
  dmaengine: of: Add managed DMA router registration
  dmaengine: lpc18xx-dmamux: Use managed DMA router registration
  dmaengine: lpc32xx-dmamux: Use managed DMA router registration
  dmaengine: dw: dmamux: Use managed DMA router registration
  dmaengine: stm32-dmamux: Use managed DMA router registration
  dmaengine: ti-dma-crossbar: Use managed DMA router registration

 drivers/dma/dw/rzn1-dmamux.c     |  5 +++--
 drivers/dma/lpc18xx-dmamux.c     |  5 +++--
 drivers/dma/lpc32xx-dmamux.c     |  5 +++--
 drivers/dma/stm32/stm32-dmamux.c |  5 +++--
 drivers/dma/ti/dma-crossbar.c    | 10 ++++++----
 include/linux/of_dma.h           | 28 ++++++++++++++++++++++++++++
 6 files changed, 46 insertions(+), 12 deletions(-)


base-commit: 2e02fb103be058cf8b2fb24112a74a2715e090f0
