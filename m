Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099059;
	b=S5RCa2uXMq9q0nBSbk0UVDccHxpdf3IiDNjeTDR+mmyv7feaLpLpO8fRB6e7GjvOQn8H
	 CLYFwVV6j01SZs7hd5E1PL1uEL2WsgiiP5XM+MsJHvANKhLXEnzcYU/JN3lvU8Xm6D3Ey
	 NnKePudw83iAM5i0Tjar0tKfp/c0o9ZhhR8sqTS97zmcZCqy503UGKNi7wzfPqEQK7YMZ
	 v4YbX4Jvh/xgT5dFOm8/li/17ki7z21SwT8ZlgH7WGbeF/p6UMJL8rENXv5Ty1Ukl0Ixr
	 a1To3BFz3m1c3MgI4fwZUX4VRJTDd/rkOPdQhgoqIvLYpV37yPB6TdBkG/zKAYkiECg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XLywscuwXyvMIRH8hdckAEO5/9K70Puxiet5otkPKCI=;
	b=PLOmYCWsaqmblrXh8AUOf9uKCe3x0GEfzQ6k8tPRW+BVNZD38aEFI2g1+yZx82TaJlQO
	 M0JxoeFpzRZMxTpzuvnD0mqOmuehO9giC5K2vxvqttlOSGZGvBdy7EMirb3yyONyK/Snh
	 yC0n3OrMCUPp1ptP7Rl3jY5cr39xYzojowINGer+fX4bV6DYTTR0NGhdZsJZ+IiukMMRP
	 ytQUYMhXyWq4naB/Tzt+fUBYPh+XUSKywh43wLZShy+AY4RQTjvyiRIBQne8fFEeDRRPv
	 QWKAEcc4IWbZbh/LRCBBf9fhMv8DCn2HqFHV8FHVYLGkiamQk588PXdKMpWEazvrO+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZjP25NYg;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F457606A31A
	for <dmaengine@vger.kernel.org>; Thu, 24 Dec 2026 07:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F457606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZjP25NYg
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1329726b3a.3
        for <dmaengine@vger.kernel.org>; Wed, 23 Dec 2026 23:57:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798099059; x=1798703859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XLywscuwXyvMIRH8hdckAEO5/9K70Puxiet5otkPKCI=;
        b=ZjP25NYgm+XX+T2/b1y5NBTfDWYr6lx59BGWHBEqKYD7UwslqMa/9/Qg4PLoVfCMEG
         tUfu06geRH2Uj7UXEHMpGhERTVx5icnBY4cf7MTXjLli/vPd81qUqewIYtdzNsyVpAF/
         LQAMIbulZGusMdZWo4uwIAiCcgfsz+eMczQ4oLREu3JZTdP+OLC1Lc4K4dvdx+SfVGv9
         JEk0L6EfTL5SluK4QaMW4ofQ3xe1L1Vh85oXTEYa4GrnhVguDW01CkQu5VNnReho8fVZ
         gAaRlBFSyAFj/S5ZmM2eQzu6B2N0SmNb5mND/NlwFeOVVPm9nGMuxVzkIwMI1Lj9UPw+
         W4Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798099059; x=1798703859;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XLywscuwXyvMIRH8hdckAEO5/9K70Puxiet5otkPKCI=;
        b=0RRZV0WNNNaz0MMTgGTOaDnLxqS3aURMJprZqyfeUCExClVh4e5WXP0sPLI8pFbs0D
         awu3EFi3FVlB2hnnM2bCdg8yqPFTn08y361jfDMbLs+G9QDg9QBjdTJR6Y7OeJNZImpM
         X7Nep/a7gFatTe636Dtqcp9QNKrm+wT6OST63Yvw+n9GNdPp4Vp14cW7YqNLvv8PTd0I
         BZ5zxDJtgY5uXA8uY0yO2HKUZRlRs4KWgoF/gs3CygFeHx0p69z8/gn8BXWwtRMnZKYW
         ZBCqxtm6XesfHLCRGNveqcRJcqBM0luKfbcOZLaDToJUZUMiMP5yzeoynlXMY0QkNr09
         aT9A==
X-Forwarded-Encrypted: i=1; AL+hErF8B/xPaLw0hO6fJqETCUUxcygm7WlvlhAC75jCWFzat6z0OUsrRQXYOhCXQv9Rp+5LnRAa0MCk9p0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVFSqxPKILN81fS5WW9GGiC9iJVgD84SfF7CC2WRnJZW6HbSHH
	Zj0JhbyuSfpkWQrG6tu9gbc4QLKT2ITReN/JbrFTnVwDBqijSKhwdQ6i
X-Gm-Gg: AZFdTZf5ECbY4XLrqb+um5B1kqGPIULYktfmGFgXkwUJf0vPooqTYI31TFPYEOcxsng
	3wQZ+GGKXu7n/S9r9UYDUeVMZVQT7bLXpmfGXZky+9efTz6JGrbDH3i4ASb442VBvIJut4/nrhx
	yHcsiRlIXsxWom01jTN5jvVgul0kmu80MQJQrlVB9LqUUJ8Tue4p24eCxRO2IyPlW2WTN79g4c7
	aNG6GRyPnWF5Jq4QGD2JZEtIBWsiJSt8aG9QAIFE9bZ60CY3NYTTMv9auVb5NizslaCt5ZrtCNH
	VRGW2ezfQZEmtFQvDFXiF5GddtdKpLRcm548eZahgO8GnxbFhZS6Y3yTzTukeF/Jgq70oisdZqV
	hem+qZq//WOfqHvpepaW50VbhlArsinUdomkM4zptfEGWvnOWVzT3riJnQx7hKjJ2vGGaIptg3u
	EKI9uWx5sF3BL/73C8BkfhRW6odpOsxXIMTI1h7cqrqnlRZ+7x5rMH4KFctkZTm9QXCQ2SvMFdF
	tX3z+dMz1LNifyc0auKnm8Deb54N9+RLVHTzJA6iceljnsKHtomJJzkn0bFMe941Qdze/icTpzS
	OiLv9Qus9nAaqmAKSQnQDGdKlpw5nXU8ozwF55ak0bQTayiqYQ==
X-Received: by 2002:a17:90b:562b:b0:3ba:58f3:531d with SMTP id 98e67ed59e1d1-3bbbb4ab315mr5979831a91.43.1798099058575;
        Wed, 23 Dec 2026 23:57:38 -0800 (PST)
Received: from hs-server ([125.251.198.55])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd5be0efcsm10120754a91.11.2026.12.23.23.57.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:57:38 -0800 (PST)
From: Hyeonseok Seong <gustjr7297@gmail.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org
Cc: djbw@kernel.org,
	andriy.shevchenko@linux.intel.com,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hyeonseok Seong <gustjr7297@gmail.com>
Subject: [PATCH v2] dmaengine: dmatest: Fix rate calculation for long runtimes
Date: Thu, 24 Dec 2026 07:51:23 +0000
Message-ID: <20261224075123.546994-1-gustjr7297@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When runtime exceeds UINT_MAX microseconds, dmatest_persec()
halves the runtime while doubling the numerator, inflating the
calculated rate by approximately a factor of four per iteration.

For example, 4300000 tests over 4300000000 microseconds are
reported as 4000 IOPS instead of 1000 IOPS.

Remove the scaling loop and use div64_u64() with the original
64-bit runtime. The fixed-point numerator fits in u64 for all
possible unsigned int values.

The calculation is performed only when reporting the test
summary, rather than for each DMA transfer.

Verified the arithmetic with 14 userspace test cases and
compiled dmatest.o for both arm64 and arm. No DMA hardware
runtime testing was performed.

Fixes: 86727443a04f ("dmatest: add basic performance metrics")
Signed-off-by: Hyeonseok Seong <gustjr7297@gmail.com>
---
Changes in v2:
- Remove the blank line between the Fixes and Signed-off-by tags.
- Move the math64.h inclusion before module.h.
- Rebuild dmatest.o for both arm64 and arm.

v1: https://lore.kernel.org/r/20261222165213.534173-1-gustjr7297@gmail.com/

 drivers/dma/dmatest.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/dmatest.c b/drivers/dma/dmatest.c
index 59001e833aa2..79e5b208b4ee 100644
--- a/drivers/dma/dmatest.c
+++ b/drivers/dma/dmatest.c
@@ -15,6 +15,7 @@
 #include <linux/init.h>
 #include <linux/kthread.h>
 #include <linux/sched/task.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/moduleparam.h>
 #include <linux/random.h>
@@ -494,17 +495,10 @@ static unsigned long long dmatest_persec(s64 runtime, unsigned int val)
 	if (runtime <= 0)
 		return 0;
 
-	/* drop precision until runtime is 32-bits */
-	while (runtime > UINT_MAX) {
-		runtime >>= 1;
-		per_sec <<= 1;
-	}
-
 	per_sec *= val;
 	per_sec = INT_TO_FIXPT(per_sec);
-	do_div(per_sec, (u32)runtime);
 
-	return per_sec;
+	return div64_u64(per_sec, runtime);
 }
 
 static unsigned long long dmatest_KBs(s64 runtime, unsigned long long len)
-- 
2.53.0

