Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798781835;
	b=LAYfKBp+ocEhMulwKtaAUuTW+a138y0wR0VWGYfp+FPISFT4x2Wz4dgy6SU+8NedfxX0
	 4yfbgRAtRQzfe5KjJSc9RfBwC9qyz0bbCp8UK2vnX1Y685y1YHsyPTOcxTC+6FXYmue7H
	 c45MuzQkSgQ78YNdfM/UNxurkK5a9OeOR7PeGu/j1dSuRzN6GaIS34wwC9BAUZM8E6olx
	 LKSpvOQWmey2MS9+zo0JzNBCTf9adxHWJiWxjE04fYyz810nQD0GK5OY4uvctkv3YV2n/
	 v+LlpBi4nm9U2E1kbVfl5taD9H9CgViabgvB2FnP24sNDKh70z6lzwuHHyr+R3E3Pmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798781835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XWFUIyGdCNXLEBZyTld1C9BUDyISG8bl/46XSzbEpbA=;
	b=MT/I0Y39pQOLveMccK/geqBK+C9QHwK9Ux5VJXS0lqIjtcbyEOk7U94zwa4RCku2AHjp
	 9IDEaSUFtRYC7NBqW/JNA4CWsts8MpPSp/PLxcCDUtovtQIsJvrYKR99jRkePYNwZjfMj
	 oecqBV7ez+wLHGHsE/sivw3d7nvXnFrN1KT89o7ZbbkjflTdiUA8LVQy/SKNYy9ec0XYA
	 LWCv8gEevtwnf9lukD490dgtd68eWOHb0itCcpYNNZMd9Na1X2yMGIbz3gBQ3KT7RUiTO
	 54z1amyNvA/TzXzG0SfamYnUdAaLcu+/mKF+FoAw7xykt7SJ4gZovqn1skIrSQPjCjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElJM84IN;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C86606A683
	for <dmaengine@vger.kernel.org>; Fri,  1 Jan 2027 05:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C86606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElJM84IN
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f23caebb97so5706418b3a.3
        for <dmaengine@vger.kernel.org>; Thu, 31 Dec 2026 21:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798781835; x=1799386635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XWFUIyGdCNXLEBZyTld1C9BUDyISG8bl/46XSzbEpbA=;
        b=ElJM84INVcoM+gW59dm43eSLTLqHG3+J9UxTJhTSl4sIZ2UjRa/LXpmjwcwP10xv6J
         iPgZ4GeIraxFARswPsQQAQFr77HC+ynfyEd1hpcGYoIhHu+gjRgZl0NsI/lWdMchXQSH
         ScbXPXvyebTjfsVb7RA1vvjO6wIMVycC82Y6dKeHhnqjv6RB/PQHmICEVoLpqT323e0B
         dS65+s3sha6d2qT/MFo88gAbQGiOmCCeyg8inxKS3DxFlgYVSWweS2hYdhN1qypIs/iV
         bSEA9QSsEBmaZNzHWSEG7WPYUQ9N/UPOjaZ8vFcfpvfBV7gsD+DySm95/NY5LgHiCTRM
         uybw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798781835; x=1799386635;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XWFUIyGdCNXLEBZyTld1C9BUDyISG8bl/46XSzbEpbA=;
        b=q2OsXqXR3mBqfUBKnZUVpAW2+YkUdF4pyZXGvOJgY3T24FT0c3cV1SxiezxkkrCUc0
         hpG3It4uUs1NEPYQ4DJ9bXXpE0iIcCDBbOvYmY3CbigYu6KXEgIdnBsQErGbT7OdiBDT
         XQC8VzcYtxE4mAu7zU2erGnHPDl9ABsBJ+MLqS2FCVW3gxAFbQkLYz9b3AAwJirXenMQ
         f73dK4MZAfq6hPv0oE0s/ahTjDrm1+sPbTnEOOQHuVgRVG+gHIqvl2e4v3gyFOT3cPIi
         xpIkeUA2Wx+OHQBuDbWqKARa6YWHU24ejGeMNZtT5YKNYC9weWA8b7t0dCle/XQKDwLK
         XbOA==
X-Forwarded-Encrypted: i=1; AL+hErHKpxWTdLqUAfOuUYhHdzY/H68DJ7fPeZfmMGVmsuzJaJSe6/s/vQdYDzcuKsEmnteHaaeZv+N3xus=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/voStCPm+fxGiYcBReGRqw5lg2gUUYegNthlMaCOCuxF8Z6Gm
	FUuJRq/4+XiJRprJ94nN4P4oKY7ICJSpRDaYO+3o9vI7cTlKF2c7IeCm01+ekw==
X-Gm-Gg: AZFdTZeBPWibbHEHw4E+/oQn6zcd7whRUwRsVK06vwihVhjfL93YPNRwkvqd7btXokK
	iUXTo9mVz3bQ/hq65+yxrebFRxAIULnJAxZUwvALwdw8cEZXAfiNWPH/NzKlBkdQJaUZ6u0K7Uc
	MeJeMJX14o7RTmpeo1K2TSNF5MTrVyfBoS+uMNBmLcmYYe7YuqpjnJ12SwD5WP+KVtvF1P+VIfF
	ctI3yJKF/XXZ/OP9Us0D79dQ5j9kLqgCI4RHRQlE/dyCJTVdLKoyiVHAEzeO8DMi98V2U2gjL0z
	fP5x/WKMH9vvHWfWbbVwQOzJIkG4Z5u2ihD7ebbeuGJZ8BQEC86Vv1CvwssXfe6LiBLhyDEf4SR
	X7h3PNbDXbx4aXj5UvJKDaN4nYPDPMsUzxUlRuFUpyhY9Gl9J0tYAm/W3KMcaBzBJgqyYqavFC3
	RqFXlUyyfeyHdP7nigfdBtVuT76rJ67R1s0N8sJCFxUkRLNATl2lXV3hR98yd7OejlElz2wd+GL
	0DowamF55V1Pll9Pyrmz5c+WurcSepqKN3StKdhjOvz8YWs2Hqvy/oioDYPEU9T2uJ69wVSoEmZ
	dZDerO+45G9D3/qJP4N5VDf2Klz0haSa3KYQ7pQ1V8b87WA=
X-Received: by 2002:a05:6a00:3385:b0:8e4:6372:e239 with SMTP id d2e1a72fcca58-8f274dd33dbmr23162128b3a.9.1798781834669;
        Thu, 31 Dec 2026 21:37:14 -0800 (PST)
Received: from hs-server ([211.174.93.93])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098215sm28165374b3a.8.2026.12.31.21.37.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:37:14 -0800 (PST)
From: Hyeonseok Seong <gustjr7297@gmail.com>
To: vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	andriy.shevchenko@linux.intel.com,
	djbw@kernel.org,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hyeonseok Seong <gustjr7297@gmail.com>
Subject: [PATCH v3] dmaengine: dmatest: Fix rate calculation for long runtimes
Date: Sat, 26 Dec 2026 14:40:16 +0000
Message-ID: <20261226144016.558096-1-gustjr7297@gmail.com>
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

Fixes: 86727443a04f ("dmatest: add basic performance metrics")
Signed-off-by: Hyeonseok Seong <gustjr7297@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
Verified the arithmetic with 14 userspace test cases and
compiled dmatest.o for both arm64 and arm. No DMA hardware
runtime testing was performed.

Changes in v3:
- Move the verification paragraph below the separator.
- Add Reviewed-by tag from Andy Shevchenko.

Changes in v2:
- Remove the blank line between the Fixes and Signed-off-by tags.
- Move the math64.h inclusion before module.h.
- Rebuild dmatest.o for both arm64 and arm.

v2: https://lore.kernel.org/r/20261224075123.546994-1-gustjr7297@gmail.com/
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

