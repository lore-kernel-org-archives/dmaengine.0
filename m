Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903586;
	b=k4ODJGeqQcDTQuAlDkuEMk18FjJfZMHRh+ukeb/Sj6JWna4y4wZMGDt8Ml7T9NDDNLVw
	 NyTA/2XWto+3eEwZRYK7EOgdqu5KvYfcAfgIOKFBmWYnq4xO2jW6Q5DvAvuZJ4uONsi1o
	 c5P1l5mHqhGRY2XBMQNIUebplkW69kp1N0plwEbVclaWOAFmuFAkgpfuiH0Iy0cU595xP
	 vUpHA0hpss1r5m2Ql/NCK9r0Vd7uNkgNBZnRm4ye5KJklxuw3iM9BUMMpT/cD598/+wsb
	 M39UB/GAjiHOhU4NskKlJ1nnw6bfdP67BHfslMbPVxiwVuogL1HcN6wH7Lr5uolZ3Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903586;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=12NsDW/4LOAZsfenk6ZnC4TVSDJyJpNRKzs1uEfhB0s=;
	b=qXw7xCaM2UrFaA3J9EXLisFJ5wyCurk3EkMEqOdb0vfs++6oRwIJzPfQ7dvwqpYuWwKM
	 lyuVEoWxWwPh2Mh6fVjgBbOOGYiODeP0ivt/sJ/y1bVyjt6Dt/GixoZ7i0laNj9iufqYy
	 MenNLnHvDBt9jGfcgHIPOa+JUv6s5Q2rx0gKNbKx2S+yCmlyVnUSm2i5F2p3CwAZq9wI6
	 6gigaKJ8PckRJfiRp5PHRMged4oludrUXo4EEpCTlzdqo6nY1j0L7spQdV1kUfOH5+3pi
	 4HOt7W21AtYnwyG+SNdMwoQeJphlS//4Unfx5BjyV/WTZ5oME5MfYy4+2NUix5jqmhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=dBtj2adM;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D11606A31A
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 11:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9D11606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=dBtj2adM
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707578d22;
	Thu, 10 Dec 2026 19:52:59 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	ray.jui@broadcom.com,
	scott.branden@broadcom.com,
	daniel@zonque.org,
	haojian.zhuang@gmail.com,
	robert.jarzmik@free.fr,
	amelie.delaunay@foss.st.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	dmaengine@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com
Subject: [PATCH 0/3] dmaengine: Unregister OF DMA controllers on teardown
Date: Thu, 10 Dec 2026 19:52:53 +0800
Message-Id: <20261210115256.122293-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa25fccb09d03a2kunm06f844f5805f7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSEpMVk4eGUkYH01MSh0YSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=dBtj2adMQrmeS0Hlv0XnBNLhJI88v1o1JJw5kzr/IvZ5lEY/8p+kW2fNUUJztRpJ8LqY6/UzYKjyEvOPMtmFcg/LECzYqjfGWckyiLJ7iPpslGsCk25woTogUr2bAxIXwDG4N6ea13mqhHZ40QOnvuVD74iuzgZcO54HyyVhRLQ=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=12NsDW/4LOAZsfenk6ZnC4TVSDJyJpNRKzs1uEfhB0s=;
	h=date:mime-version:subject:message-id:from;

Withdraw the BCM2835, PXA and STM32 DMA3 OF controllers before releasing
the channel data used by their callbacks.

Guangshuo Li (3):
  dmaengine: bcm2835: Unregister the OF DMA controller on teardown
  dmaengine: pxa: Fix potential stale OF controller on unbind
  dmaengine: stm32-dma3: Unregister the OF DMA controller on removal

 drivers/dma/bcm2835-dma.c      | 5 ++++-
 drivers/dma/pxa_dma.c          | 3 +++
 drivers/dma/stm32/stm32-dma3.c | 1 +
 3 files changed, 8 insertions(+), 1 deletion(-)


base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
