Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386619;
	b=WfnRroH0DeO48Y8BkZ4qp+FxvtNOHnADnzbkD/nnVzCpgJT3LLgwZ4UlpZKjheF69ZZL
	 Hd+GIAu0OTohNpF3G2u0DorTz8BoBYiwBsuFBswhe99TzEHtt+szFEwWMXkjaoC4QMu0A
	 h9oPzTN2akSlBmQqirGryStueYyHkWNW7GDK8pajmdAFpgZCkSaJJvyE8sBTTh9BbaF1f
	 fUT9GLqv6iaOHRwNUwdvTyaapczSaxElwrnYzeCtogS1ho/m7jvky6HKpyXilDqQHiRzm
	 EK4qwE24d97cWDRNY/2Je6WgHPxNHPB35YD2RyxyGYTZYzov8jlXg4U5aFEYCZxIgnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386619;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=kt3lMOy84OQ70RmsuboeyD3QINGfcI9uhyseik2gO7M=;
	b=1spdmfJODpU6go87qiFcZZb8UmOIBcvCdGES/PRmcEgpB6SLmgjMm6ZP4byxYP3TrFzT
	 N2vIWxZpJUjsPB6R7pVAmnXPOvG6tPAMgdb9zvQIAxkzkFNew3Sn4w+M/gvFFn4yrjQZh
	 xz+ERDKUOouYHV7WIw+mbik9QS8h3lEhUiIQdLXjv8n5cxqiliyd8iRSdXOgCseGL+K/H
	 fhIRxcM6HsnMeSeDxDlMn5LiFEdSqBiuDYEs66KZlTbzjEPBnOHGVZ53rwSQFHzQdE7fU
	 qIx+rvwhLkncfrqM2fCuj3dMLNpiNcSC1LrV788O7U58j65UKdARP0ac57Uu6YXcY5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Bsyb7JDg;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12FE6606A32C
	for <dmaengine@vger.kernel.org>; Fri,  4 Dec 2026 12:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12FE6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Bsyb7JDg
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 572225167;
	Fri, 4 Dec 2026 20:16:53 +0800 (GMT+08:00)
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
Subject: [PATCH v3 5/7] dmaengine: stm32: Disable manual bind and unbind
Date: Fri,  4 Dec 2026 20:16:28 +0800
Message-Id: <20261204121630.1720746-6-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa240fc69ff03a2kunm1884b721418a1
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGktOVkJMSU8fQ0tNS01ITVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=Bsyb7JDgEeABqTPi56OSeg0cro0Urujpy2R1P+5d9t/ayjjsNt4ox3nCO5kjaH770xE+MDIK0GdYC30cXt7PbmErGlCQNOmjhU6lMWx6u9Q5oYZ7jy1+EtkZ6qKY6n/Er9POY0uFzuvKNDyYN/FclxGBZ4lDtW1dvnKF1sxFifQ=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=kt3lMOy84OQ70RmsuboeyD3QINGfcI9uhyseik2gO7M=;
	h=date:mime-version:subject:message-id:from;

STM32 DMAMUX routes peripheral requests to the STM32 DMA controller,
and STM32 DMA and MDMA channels can be chained. The three built-in
drivers are not designed to be unbound while those paths are in use.

Set suppress_bind_attrs on all three platform drivers to disable
manual bind and unbind through sysfs.

Suggested-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
Link: https://lore.kernel.org/r/f2a156ee-55d4-4a00-ac75-bb51f1785a9d@foss.st.com
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/dma/stm32/stm32-dma.c    | 1 +
 drivers/dma/stm32/stm32-dmamux.c | 1 +
 drivers/dma/stm32/stm32-mdma.c   | 1 +
 3 files changed, 3 insertions(+)

diff --git a/drivers/dma/stm32/stm32-dma.c b/drivers/dma/stm32/stm32-dma.c
index 4688cebaf..f34e5e36f 100644
--- a/drivers/dma/stm32/stm32-dma.c
+++ b/drivers/dma/stm32/stm32-dma.c
@@ -1764,6 +1764,7 @@ static const struct dev_pm_ops stm32_dma_pm_ops = {
 static struct platform_driver stm32_dma_driver = {
 	.driver = {
 		.name = "stm32-dma",
+		.suppress_bind_attrs = true,
 		.of_match_table = stm32_dma_of_match,
 		.pm = &stm32_dma_pm_ops,
 	},
diff --git a/drivers/dma/stm32/stm32-dmamux.c b/drivers/dma/stm32/stm32-dmamux.c
index 57318715d..b3cacd57b 100644
--- a/drivers/dma/stm32/stm32-dmamux.c
+++ b/drivers/dma/stm32/stm32-dmamux.c
@@ -393,6 +393,7 @@ static struct platform_driver stm32_dmamux_driver = {
 	.probe	= stm32_dmamux_probe,
 	.driver = {
 		.name = "stm32-dmamux",
+		.suppress_bind_attrs = true,
 		.of_match_table = stm32_dmamux_match,
 		.pm = &stm32_dmamux_pm_ops,
 	},
diff --git a/drivers/dma/stm32/stm32-mdma.c b/drivers/dma/stm32/stm32-mdma.c
index 04639e4b5..e2e638a1f 100644
--- a/drivers/dma/stm32/stm32-mdma.c
+++ b/drivers/dma/stm32/stm32-mdma.c
@@ -1806,6 +1806,7 @@ static struct platform_driver stm32_mdma_driver = {
 	.probe = stm32_mdma_probe,
 	.driver = {
 		.name = "stm32-mdma",
+		.suppress_bind_attrs = true,
 		.of_match_table = stm32_mdma_of_match,
 		.pm = &stm32_mdma_pm_ops,
 	},
