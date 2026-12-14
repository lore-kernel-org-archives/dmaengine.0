Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245812;
	b=41pk0yYlNMc5zEQ0VtUkBdVFQiilVG8kniHGSqNylxD5w1EEfbcd0DDCZqxX9KuRooTI
	 5IK7pZigwNSXRE8ea/YCbr8DWI3YYxVQgNf6I4H8itGvI0sqXHB4JVmTtxce2n0jOf39T
	 TO+3lnV2fofdtLJ4sCP0JOWBzP6DNT5pxG2xdBblVL5KoWqtnzaQsZ1zXbIP8kKJRRoAW
	 Ie3ID2hnBoO2+pz3CUmJtR87GW3mK9VgOrWfwPbBrOuyW9R/C9M9c8bTrlx86lIHDo8NY
	 sRTmawlauLXtmg8FsQHR9rQz8/6vOYdYnFrXKvFgp+fImxI/W8DQg84uetL26Vwk2Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245812;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9ZGZpFQ+jxq78nzpIAXQHv8BxLjE6gQpUWNYO4Iw5HM=;
	b=H4+7ZikQmrWZ1+NMs+ulqHmWUsirDUlXJD1v47yL04VsK9oJQLYENn/y7h5F2hPPq9fA
	 ndrVE8MfyRHZiCcOsUi2JeOxv9hLXfGdiLr5nztVr64I4JF3Rn3LFtqUfTdQKzu0+wTtr
	 CHUWsUcrPKJdpVimLkB5IKWDWilnzrmhSZwhe6zZ/jkE3IV2SVHxnkJOQiUFtea/hRj9h
	 pRArd2HI5yQL3z+N7c7nYpY7ghDUOklec9lpRzUoAXXNvuqK48f625y6u2zFz+vVzV6Xf
	 oytze4YjZuwCF8SXLiKrZJLjU4OMQE8vCBU7vIXzjTiiMl2rt1BCVZkXi3piJ28B5Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=Fiax8QOG;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66061606A687;
	Mon, 14 Dec 2026 10:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66061606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=Fiax8QOG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245918;
	bh=9ZGZpFQ+jxq78nzpIAXQHv8BxLjE6gQpUWNYO4Iw5HM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Fiax8QOGXEZraq3tlslluiwI1XPsay6WHmOIkw5AAQXPBbquhLKhvb7ztBvh4V+Li
	 CTKDxhEZ4laH1js4AFszVimYqeQzZ8Mw0w3mT9nLx9ABqJgnQUj81KEyorTSziyYAG
	 TPX4WgYCdP4+jL6TafGXay05hLntcHGdWjowFZcM0fFgYDQ4FwrJS2UzsiFdIjLeNc
	 OCZLpx9EO6OctAmMmzCW37vED0ohLDQxAFcJtlNjXywMIGd9xlxPSeIys/rcGz4fpn
	 3/rl6pJZJc/cid1hOUebEq/Ti5Hl/p9payYqynadwdjPT2EbVplHaP2TZeSnhaYsUS
	 YB9yk9OBPxCZw==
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
Subject: [PATCH v8 04/15] dmaengine: arm-dma350: Initialize channel coherency
Date: Mon, 14 Dec 2026 18:56:21 +0800
Message-ID: <20261214105632.1938335-5-jelly.jia@cixtech.com>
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
index 8f1146086754..78253460d241 100644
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

