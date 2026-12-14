Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245812;
	b=t+dkTsCXROUIutcvfqm1twX/eEaImwhrltr9nGWxHmQWdBvHFIptfFVXaS9urDKupLl3
	 m2Ci663uvOxEcSMjK+zZbxurn5qGzrOUTAtcr0eQw1EV8Go4RICcYh122b+Bhp3lBBk8u
	 wWP4Rq5ViGpWkFA5isso3CcHY0lslhCtbz2i08WjEERkoqWtNozSGb//fPkBGpidhdSLh
	 txF1ljgSee0v7qFQCTRaN51xuP3zfEU9MTCypc3hqDkC/TAhWr0yKo4gOW5mwX+myX5t/
	 DIzSl3Ux9/BJndcDKVhHHq3L+glL4BNhXbIvp6ermLA9mSklM7lr7XzrJvDbUE8M1uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245812;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mbKjKGTtTchx2BCgpqT+vmXJBuTokIUTPWQUUhB5Fjg=;
	b=gIwQAVah/KR6eJUNwlhRWqWyTUyVid43OTdZR/DoYXmdyxtkULMxrKlbjbEQIeHFudav
	 VWVI3KaXKNAFsxSELdC5aNNsv9iAt5i4hoJK4vluMvQbX4Ffpc/jb5EKkkSALlCPIAqag
	 O+bqxuAHnmHnEW6P7zGiJISb6VX2naXX1S70MAf+yedZHTPO1du/avMwuN0C6ukUrCvMT
	 fI4ZQQvUDWpUSpp4oIql/aRi+l8o/3+6tQVpHd3sbElugd1VnLYHB8v9ZC1NWwshexBCH
	 Qn0DGw4N1X3uN0m3L+Dky8kHmDqTOu7y3hiEcALj7t/N9tEqMOMyYcGHHJTW3w+Zwqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=hBu97LA6;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6607C606A688;
	Mon, 14 Dec 2026 10:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6607C606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=hBu97LA6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245917;
	bh=mbKjKGTtTchx2BCgpqT+vmXJBuTokIUTPWQUUhB5Fjg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hBu97LA6JBkExJc19vZOwpBPkXfQGQdVsUIaeToE+Ex1N8k70cQNQWOiB5oa4oLEz
	 A5mbBVm71+u7pJ7v3bWbHqmRfsVyf/T/MRW11Z8dqj/Yw9fJXsLTZUzIVV1+nnVdzs
	 woItKPLdAB6wCXI8IS81yj7U/BYqVAFrq2yo9CLa+1BbDWXfLvGztXlzYE5/xjmQ/F
	 enlNyy5VZDHfdgeporZcg5+NTZL12L5wpdU3omqgRsG9iR9XQB84D9xc2qH4EUPtzS
	 ajH+jHKDdklUiKRmuZeY4Tk9Ar4Xp+UG+IAlXKZ9GjXU4Am+j51kXSvG9S5CT4oIgy
	 cksc3nUJaVOtg==
From: Jelly Jia <jelly.jia@cixtech.com>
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
	jelly.jia@cixtech.com
Subject: [PATCH v8 03/15] dmaengine: arm-dma350: Check DMA mask setup errors
Date: Mon, 14 Dec 2026 18:56:20 +0800
Message-ID: <20261214105632.1938335-4-jelly.jia@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214105632.1938335-1-jelly.jia@cixtech.com>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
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

From: Jelly Jia <Jelly.Jia@cixtech.com>

The controller's address width is used to configure its DMA mask. If
dma_set_mask_and_coherent() fails, continuing probe leaves the device
registered with an unsupported DMA address configuration.

Check the return value and fail probe before allocating DMA resources.

Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 27c19c279901..8f1146086754 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -553,7 +553,9 @@ static int d350_probe(struct platform_device *pdev)
 	dw = 1 << FIELD_GET(DMA_CFG_DATA_WIDTH, reg);
 	aw = FIELD_GET(DMA_CFG_ADDR_WIDTH, reg) + 1;
 
-	dma_set_mask_and_coherent(dev, DMA_BIT_MASK(aw));
+	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(aw));
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to set DMA mask\n");
 	coherent = device_get_dma_attr(dev) == DEV_DMA_COHERENT;
 
 	dmac = devm_kzalloc(dev, struct_size(dmac, channels, nchan), GFP_KERNEL);
-- 
2.54.0

