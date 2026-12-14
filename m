Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245815;
	b=LqpGnVhB+37tpPUwVYTyfSu8vT8qqKKoiTEQtEGlSgxU15mJg1dXqW41hc1O/5ZJmZMx
	 13jiBXnHLbKx3oviy/bkUQKxOMLm7JT09PARbeiWe8noeei+UV/faX1uMQ4g8VARK8Ue4
	 WcmNJ6b4PEb9xyx4bb9MO6pW2zulSJnTtlYSFSpjwj/veGY9tRX5RBWgVSvNGrFUXROmA
	 nS4GBw5Bw7URdlc3521q7kAIHbwvzlS/dKTFeSrqPSZDIfjkD5RCgiaV0Ayzxgd/38RRI
	 5LdVgMDtY8HUs+X3XNPThUAxL9G8NoWOT4aHS9tzpktF71sboZu/T2cf/SYts0p2JJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245815;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gE6VFKwZvNnsAisA7vYtfBotWtyhLvZ0gEBpaRa1HUw=;
	b=tdpOXD+OkME/WxXuZ1AyUMG5Gr7bk7OYT7mK12/bp3LqPSxXmHoCEfTGNIxENIv8sLKL
	 0N3HM3ehFaKgdKfhCGwSVp7jHRYID0oWPNpb43vON3UkPbJACqUS7b6AZtmnOgwduy7RI
	 uOwiwxycP0wDCrZtCgAX94qIrfnfq3nzKQO+QMi6qlLS4V40uO8TFmLsyIMrqLZqqTSK3
	 pYYFI7NATD5/IuV+y0Sk25FiC3fvfJ6ih1QCZ31Go9fi3mYbvkgq5u3GPVnJ1s3XkgZl8
	 GXGictj/AWW0zx8l7rbTY7Hc9G5uJvX5IImRJA7K4XhVgiCejbkoGaS5tx/0wHdAHCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=ZYNA6pd6;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDACA606A6B7;
	Mon, 14 Dec 2026 10:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDACA606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=ZYNA6pd6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797245925;
	bh=gE6VFKwZvNnsAisA7vYtfBotWtyhLvZ0gEBpaRa1HUw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ZYNA6pd6av6EcsnOYo9KF0fz7PpvfZLVHLrjkIm8VDckxmukfinb1+g0vLZRAYwzm
	 v/oWiLfqW1BWLif+GhrTXgiNt6O0uFF1iaKPkyWKN2fpTzgVtZJiARMgHwpv4cehBc
	 TBgEwNsT7q7pUtD/VofHSZ0VS6fySRBxQpUI2VBOAGge5C7GOCElUABBmKE5gI2NYq
	 bUcjdFS1/uH3Bnji+d8cr7H2BKgjUeU7Q1G8NBY+OxmaPiXThMSduwWYvMOn5CmGw/
	 ZSgJPMAQMFYRFgxxnQa1RnUma8H3OEE6f7b3ZPLAwxhApvwt2jB0uw5m30os+EtNwZ
	 P/NTsjkIMgATA==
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
Subject: [PATCH v8 08/15] dmaengine: arm-dma350: Order includes
Date: Mon, 14 Dec 2026 18:56:25 +0800
Message-ID: <20261214105632.1938335-9-jelly.jia@cixtech.com>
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

Sort the existing includes alphabetically.

Link: https://lore.kernel.org/axMZG43wX_tu2Qu7@SMW015318/
Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
---
 drivers/dma/arm-dma350.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
index 1dae0f104a76..a273c41053ff 100644
--- a/drivers/dma/arm-dma350.c
+++ b/drivers/dma/arm-dma350.c
@@ -3,12 +3,12 @@
 // Arm DMA-350 driver
 
 #include <linux/bitfield.h>
-#include <linux/dmaengine.h>
 #include <linux/dma-mapping.h>
+#include <linux/dmaengine.h>
 #include <linux/io.h>
 #include <linux/iopoll.h>
-#include <linux/of.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
 
 #include "dmaengine.h"
-- 
2.54.0

