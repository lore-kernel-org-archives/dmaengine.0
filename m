Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654548;
	b=JWt6184w4omT+i0VHHa4J7G5RiqKeUFrBzIja+2KaqUfrkqRNyq/NVNaqJ2gGXLY8yc2
	 /ma1EkhWR+P9FW/nFwqwOOcA+v2QKlv6pdScr+KBwbbt4VsdGjsTywmeJuhomIUafYiwI
	 rSfybc5zena7duZPGLWpOSCGwmLufai9txVoc0DqWRlmcnT25l8RkujFuCjEclJzW+RdV
	 s4CD9JHFQGG3FNmeUxvwX7Lk0dS7H+Cvg0t9BGjOAaSmNFDD7ou3Uzz45CBp4tMPTXLm9
	 Pr3mqJZHvL2GcOjIeENapM2Xp/8U6+DVZ+pj6ulTSTEBvgYQA5b4yWFiH1sk7w+4brQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654548;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=ialPKZr/iX7mMDMLWXdtvsln+dszFdGeWXmzRKeaQX0=;
	b=chPwOnBRmzRZIjLyU4p+cnVodMokKcJ7kjgbOd6ks4K4SUTmVUQhKRVi8l/mHKgZCsE6
	 5c9dZ3gQq2OGXodC01VNZYf5VFZXCF+73sxFUJ2leSBmQpjPoAvkZ2e68AhGWU1L5Cu4Q
	 fF0mqat+3GJfdFfuAV+k/piaDc3ReOuoVOmC+Zq0iLjzrRd+yCgOypwSYUug+ZdqhglFL
	 DZZ7KJrDvjnAsoU4KEcl+0SmBj1FzrlUS3tpopztjZ6EF5zM/M+R0N0o/jGY2fRMq2csp
	 rf4FBbNJMuWd+R2/iMUffZonhhNJBKavkmpO0ft1S8HmTEubD1HWMzec/vLFrkntQ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=d0bWXXdd;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01EEE606A333;
	Mon,  7 Dec 2026 14:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01EEE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=d0bWXXdd
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700584da1;
	Mon, 7 Dec 2026 22:42:17 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	vz@mleia.com,
	robh@kernel.org,
	saravanak@kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v4 1/6] dmaengine: of: Add managed DMA router registration
Date: Mon,  7 Dec 2026 22:42:11 +0800
Message-Id: <20261207144216.935649-2-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207144216.935649-1-202300460064@mail.sdu.edu.cn>
References: <20261207144216.935649-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa250f49b1203a2kunmad5d328bf6bff
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGBofVkJLGU1CSEgYTkwfT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=d0bWXXddYYzBCj2U8RJGJcNY+4nDymxim/Z5/z3qpr0Nd0WIw61yCfE2oaR6rhczCDKEPImZRgkz+diyMZBooGg4tkX8hyxiQJX6bPJ+1A+ZL8P0474wM086lvB8Pnh1ANqhObm/7GuqOZHeMC3oIPefLyi1KBperqwxMjz5CHc=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=ialPKZr/iX7mMDMLWXdtvsln+dszFdGeWXmzRKeaQX0=;
	h=date:mime-version:subject:message-id:from;

Add devm_of_dma_router_register() to unregister an OF DMA router
when its device is detached. Reuse the controller release action
because controllers and routers share the same registry.

Install the release action before publishing the router so allocating
the action cannot fail after publication. If router registration
fails, remove the unused action.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 include/linux/of_dma.h | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/include/linux/of_dma.h b/include/linux/of_dma.h
index 16b08234d03b..df200c0cb170 100644
--- a/include/linux/of_dma.h
+++ b/include/linux/of_dma.h
@@ -64,6 +64,25 @@ extern int of_dma_router_register(struct device_node *np,
 		struct dma_router *dma_router);
 #define of_dma_router_free of_dma_controller_free
 
+static inline int
+devm_of_dma_router_register(struct device *dev, struct device_node *np,
+			    void *(*of_dma_route_allocate)
+			    (struct of_phandle_args *, struct of_dma *),
+			    struct dma_router *dma_router)
+{
+	int ret;
+
+	ret = devm_add_action(dev, __of_dma_controller_free, np);
+	if (ret)
+		return ret;
+
+	ret = of_dma_router_register(np, of_dma_route_allocate, dma_router);
+	if (ret)
+		devm_remove_action(dev, __of_dma_controller_free, np);
+
+	return ret;
+}
+
 extern struct dma_chan *of_dma_request_slave_channel(struct device_node *np,
 						     const char *name);
 extern struct dma_chan *of_dma_simple_xlate(struct of_phandle_args *dma_spec,
@@ -103,6 +122,15 @@ static inline int of_dma_router_register(struct device_node *np,
 
 #define of_dma_router_free of_dma_controller_free
 
+static inline int
+devm_of_dma_router_register(struct device *dev, struct device_node *np,
+			    void *(*of_dma_route_allocate)
+			    (struct of_phandle_args *, struct of_dma *),
+			    struct dma_router *dma_router)
+{
+	return -ENODEV;
+}
+
 static inline struct dma_chan *of_dma_request_slave_channel(struct device_node *np,
 						     const char *name)
 {
