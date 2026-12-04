Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386607;
	b=iUmCltZ+sDg72WDhobw6qAb7iQsu/mhllnNKNrwWyxwy0OpH66Ysc/xbq4P/wqjyJh9L
	 NhmwNulyiBx06GgkMF4PZnP/aXPTUAuDJQoA+71r6LkqEVgzLmJS4h9gYVUWBwDAYgfEU
	 tJr8mcgtq4727nZ6F9CTfU3zGcOwWuSISiP4kERrZd2ShWSi783GRIrtmVDks6lWtIx+r
	 WXi5mYYIXJobAl2dl5OUYQV6j3BDywaHPGaiWn0E3aoay5+m8o3SV9hIUTIywxJOaZ/FN
	 p4Ph8hvWaE6SMNVY7yGhscbyErxaZ6TsyRs7cHSwkLYlh05sOK5Nc+2ISEVDATOEh1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386607;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=NWSDhf6T7mvunbh+qnChCVQKVTq0oMEIlM4bG4WPm3E=;
	b=fAlhi4eg54dr5GcGTqqyyVEGdh8mxmCnTMzo2TfW/rB4uuCxVqWqZpe5+PbBM0gyYP3Y
	 wK59B2BuRY8GytZ4hp/h6igPunsGtkFp6v+RfymozGu8rVEzXhgScutMj0nSKp2JoXvFP
	 k20RnR1/opXrPEbnVzWicuP4o4ZG/Kv23IXJWXWctI+xdbsx7wPfNt6YZIdtx8cJkKrfO
	 S0KIhNTzgJh0Zs9fHd0eoOtw07JToMOUXED2Dc3+TzZH62BWDJ234Mh5Qbnk/ERWFGCiv
	 ECDc1zK6ZY+MPBPlj66h62wog9GqLQcufr33/xoHoxOd1K60VZcRJvaDMelJZHAuAyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=F1CPhRra;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A0A8606A32C;
	Fri,  4 Dec 2026 12:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A0A8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=F1CPhRra
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 572225161;
	Fri, 4 Dec 2026 20:16:43 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	robh@kernel.org,
	saravanak@kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v3 1/7] dmaengine: of: Add managed DMA router registration
Date: Fri,  4 Dec 2026 20:16:24 +0800
Message-Id: <20261204121630.1720746-2-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa240fc405f03a2kunm1884b72141885
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGU4YVksaTUJMQh1OQ01LHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=F1CPhRra7OSM0HmQuN3tugiWuDW9CXDM1rBMJwPDmuEHp7yFnH/oaOoqKSb8ECNyzW7mo/UX3ei1tXLkS6rP0Iaio1/LvduFRrCvzRQRZYeEumMbnePdh9WJUt3ZxibvRHHQ1onossLXFCnR2R+rRpVQacmzVvJ6mSmySouerGk=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=NWSDhf6T7mvunbh+qnChCVQKVTq0oMEIlM4bG4WPm3E=;
	h=date:mime-version:subject:message-id:from;

Add devm_of_dma_router_register() to unregister an OF DMA router
when its device is detached. Reuse the controller release action
because controllers and routers share the same registry.

Install the release action before publishing the router so allocating
the action cannot fail after publication. If router registration
fails, remove the unused action.

Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 include/linux/of_dma.h | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/include/linux/of_dma.h b/include/linux/of_dma.h
index 16b08234d..df200c0cb 100644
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
