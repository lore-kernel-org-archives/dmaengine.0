Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679915;
	b=oi5V3Pu3vLEmLgGclJsGgwj+W0lIneMvVVq8SLA4Tqha5Od74Z8mB7CtWmGJBtApwm14
	 +ibAgZmt2LrlkHjxXZD0EdkBlBNqsZt7Vp/+ytNsHOKc4SJsj0vb1nAjKtn+ENCMQIbPl
	 ELz7qItNbT374yerKNUvl0RcV/Osyn5CG3tJJYmJeCADjVuFNNmsbLHptYiHTx5vGcmcX
	 jKXygusUIKfE/oe/V4k8xW3JVsBwNlTDqdBnwWNqvjfQQprQzQfUtkdfANxJz15Rdj7l9
	 rPtCHXAeXKsKHh8KUF03wZ66mrorCG+82aeUvIUyNu0CqPQclxK9UhGIJpql19gaoZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679915;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SvGIYmguTCbL8eXjG7WukrbeIIUSYNGB1aRB1fD44Xw=;
	b=cW7YDD9HCt8fYMUeXTeEUqi9CebCp3YgaZPPb7dSq1tve7ZXWEJ1/HvshBwp/FIo/bbQ
	 0yI+5SED7Q/i2IhCvxIznArap8wSP3OjMa3aqR1zaOuudRfVY+zPJG6UX4MZ0EIabd02D
	 hUTNr6K68VfsHDWrVbXA/ETeJgjDYCzbjivzTVdZVFz8EFDgu51Oy/CD4su6bWlOt4Edv
	 avn7pTuIw1MDIRqZY8cE08aYX11FRlG6y1FMq7oH1AUbw4bfo7ESQUVJdq8I3Az6Q906P
	 MOOQ4VkeXX4a6K0XxAijvXbzJlPICNRuYydWodWT0NcuWus8XPbM9Z6oPDT6QaPv/bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=b8UASrA3;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE6A606A333;
	Sat, 19 Dec 2026 11:31:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDE6A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=b8UASrA3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680029;
	bh=SvGIYmguTCbL8eXjG7WukrbeIIUSYNGB1aRB1fD44Xw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=b8UASrA3GX6trOZo5Iy0vniWYmxrQM8GwcpALYrNGNeQg4wA2ahvcGYSOuFOmkVAl
	 H6FIwG9L3yoN8Msd5L5WkUk79YxyeXb/qFutoPfMydhy8x/na+Uhr7tqpF8KvUlJ83
	 vo/9gb92rXSQLR9K28fW+a/8pxGjw7fqyyetCOREMdPLvRzz5PlNJ+qZkmhmpwcZ00
	 Aw4eY00/FGDGSoJA3+vHxllOebmI+jnbzaOAZjptBXd8+bwj5vCHO36pRZ5ghaUWom
	 FRIcLtHvvn5mVgn/WL5P0P0QnTh8p2tutewMGcIJFaxJ43vE8+FW73ihAt9+x4y42/
	 0/3Srjvb3Sc4w==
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
Subject: [PATCH v9 03/15] dmaengine: arm-dma350: Check DMA mask setup errors
Date: Sat, 19 Dec 2026 19:31:00 +0800
Message-ID: <20261219113112.2900649-4-Jelly.Jia@cixtech.com>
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
index 27c19c279901a28c88a13d9f913f1252e31faed3..8f114608675407a0ea776164d3922c33b94bb643 100644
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

