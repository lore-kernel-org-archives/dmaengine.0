Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679920;
	b=0zB9twcvOsGRcFusmp1GQ7mfGTRcUk/SqNqSGI+pMetDZ+KAeV2CtNKyobX2aIPkJHFU
	 /yPSAHhiRbyPEpD5XLreWF6B6rHYeCmK2N+7H5Eyoxs73PAYLXd5N+N/tjbn95l79Y7zT
	 yop2SSAuolcpe8FSfe6MXao4kZkWb6pMSN7F4kd/EH+Zgm2D3x16yyCtACKJZeRRThA+I
	 aWLrvwpmESIOxQBmi/q9NRExySSz+HY2tPf57pLrr9jHZglei8LukQbBZZb8UHGng2UmR
	 aL+fBSowy3g8sU+RI75F5ZfNbxeWOWzbu7arcK3Mgpv+jhrUfTc4EhxZi6feZ7pcpOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679920;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WlNFPNSEztVMhTwfun99eLiJHnNee1rmB4BGXcAx5aM=;
	b=tLnF0XbFC31gltCozxhUlUYFh/PuFMdx4Y11ebEGyJPX+8XPFpMthFjcZisCrHn6wL6u
	 dKzNkxDdTOcOLAAYdm2sk1GW256ZBCRFdMQ/unbcu0WLkgOHFwg/27jzrVr5inoXwsWUm
	 jqvenmKkLG+5Dp+MJWK1gzGHq80rsViNEMvUCkzFC5Hll0hF+bqfWnXebHr1fLRGIMowo
	 u+cSp6ql+UcmWY+PxZrjXNDABd5drWwq+UOAmUP4sOHEG673j8RfKMUnaSMYmbDRQEabY
	 YKSVOJWYEp7yyzyQDtUB7zEsFs5+W+AA3MEVHx8TQ7tRYWyFUISOG8LCYcufpzktAjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=l0V60FtN;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14966606A32F;
	Sat, 19 Dec 2026 11:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14966606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=l0V60FtN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797680036;
	bh=WlNFPNSEztVMhTwfun99eLiJHnNee1rmB4BGXcAx5aM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=l0V60FtNZJkmN/cU7o4Apixjg7NdERboKEAHlIFfYjeuF2Ey1KNfx29aOpmHjO4CT
	 CuKVkl9gGplV/GRoOBCIhIfDt+WA0u+zk1U7jnHajslTsv/bNKS6ngqU4rFs3qEnA4
	 zKJcqYNglX3ZeUKKAEqFoTutofsS9PAWtDo1brkIEICjVkevUXWPLFtDrYkfvJZLc1
	 QySDPD4R6FoMdXALn27H87baRUvleFMvAfwjuw2ozmd8AqVMlYybA9wjsb1BqfqVgx
	 QLe5snWLhoXvMm3gq9TFaPyy+1EuyzJSrvJtcrwrPGIDdJ6BewkjhBULMr/unFC/Le
	 Sb5QEVEjUwbvA==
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
Subject: [PATCH v9 04/15] dmaengine: arm-dma350: Initialize channel coherency
Date: Sat, 19 Dec 2026 19:31:01 +0800
Message-ID: <20261219113112.2900649-5-Jelly.Jia@cixtech.com>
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

Command preparation chooses memory attributes from dch->coherent, but probe
only uses the device's coherency for the command-link attributes. The zero-
initialized channel field therefore selects noncoherent memory attributes
even for a coherent controller.

Initialize each usable channel's coherency from the DMA device attribute.

Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 8f114608675407a0ea776164d3922c33b94bb643..78253460d2419ac3db598e50481b911cdebe3cc9 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -625,6 +625,7 @@ static int d350_probe(struct platform_device *pdev)
 		reg |= FIELD_PREP(CH_LINK_MEMATTR, coherent ? MEMATTR_WB : MEMATTR_NC);
 		writel_relaxed(reg, dch->base + CH_LINKATTR);
 
+		dch->coherent = coherent;
 		dch->vc.desc_free = d350_desc_free;
 		vchan_init(&dch->vc, &dmac->dma);
 	}
-- 
2.54.0

