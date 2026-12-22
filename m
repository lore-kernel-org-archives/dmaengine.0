Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958350;
	b=VeGm42tV2EQE+JCnarwq5hYDwVZxmWt8QYd5wcc1siMWPOBJkBItw30mmJz+X4RqwDhQ
	 22x3vRRJ7qP/aN7dRSgnfLKdJ+8ORiSdHncKjst12hA1PXzz/2aI53FyIwt3hHvX03SGa
	 eL3T3QL6yGHDMtL2JLdkGPs10ZTDL3YSHnqiA56POKssLdc9tDrKlFrDZjk6alVdJ0FJs
	 jLywBAhPODbkNJMtJ2vtzoDGR9XjDAoSN8O0TYtVKyhAktbEOOHGtmfjYeV3T9c5OiSF7
	 rnJtqBoWh8IwHmcmN150tYRQSphMNEe6nX74y8mEoJ7JpQmQ5l97aU/jMFYqml05qzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CBMkHTygaUzJ9AaNegpkU2I/ulXSAvLBAMo+YqUvCZs=;
	b=bVqBpPrdHofT/J99bkHLvlroU49BQw6UsoBxc+2R9gZkHF6k6zGH0fbflWxXB2SN6FBM
	 dDm5Kkpo8dfNiQ5fjGoenGmbfQ2/LEdbX61YeUyQYR1ZQZ9gQcANwjCdwOX5lldbLs+Zu
	 29XSDdsra2ULANTrUgA670Wdl6fCn6jRYVXP0tEFuv3XqxpaCZQBXooisakQ6K+ejRcq6
	 kVdblXvT3KvlIB42tfn1dAFTBu5N64mTRsIu87ktktKrRLJcLWQ4dXu1FJMuwZzlJZTk2
	 xzU1SSCRG3zr5Pph7jp2qH2zh1BEi7iQ0lFf9qrl2xXXFlsGvcjBY1BpQ49h9fEChnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVrv+LIB;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6065606A333
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 16:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6065606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVrv+LIB
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7470ce351so9959385ad.1
        for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 08:52:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958349; x=1798563149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CBMkHTygaUzJ9AaNegpkU2I/ulXSAvLBAMo+YqUvCZs=;
        b=rVrv+LIBPsLhfJrDlE4St9wMjftF6d4NsaQMihuW7JyuLgF5pw1PxKO0WZnE2sEaH7
         Znz8KhE4w3fDAeSCRbx+1FAwW8eqhIsvMiywZ7wBvRTDiRYkOIMJkJMvawcpq2y6xwsE
         THrj5z9Qy3tKrcuFYmBtihTf6iGsMHdGIAZtz738DTuvNrSo5kBpi63Wzs+EEmeJ61oN
         y4zrGM/Uv4Erf6RXsr+fHF27nA4aSSWCY2hPV/Bm/3HOnzbhIJrO1KWGrCAa/9fr3UgV
         y0krcHkqmHt11TEloZwsh98Q3VRUWMFlJtDzHoJ8rn6CmgQU8nUptXdiVk2KjMBx/iwM
         dTrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958349; x=1798563149;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CBMkHTygaUzJ9AaNegpkU2I/ulXSAvLBAMo+YqUvCZs=;
        b=dQl226NloksslOi7/Z9lCg+HCYXh3zfw5jPxY8caS/fE7ysAfnwnQsuyFDVhgp2ydy
         ju0ZRc3tZ/orgcPcy7cBSxUXmaYE1TWZXMpz+74L6hkqRYWpgQUNjl90vK2DJ0kGgtkf
         E12VAYsAjSreRiJ58vuAIeUCvdvzOw6v40GzrHOKewPtrEPaWKyeFGaWd2a0lAGzfjmZ
         482bzSD6K8HV1BDAiDWHseWVjhAIZZ+10kE4gnuzTQYrVYi+p/v7yOyq/quDHYJ58eY3
         I5cEg3P3H8nrP1Af5M3sUtr+Jjj1KJBJGaa1ACJfjx5SRbgbI+w2/W8E73T4ULxYRcB5
         BpZQ==
X-Forwarded-Encrypted: i=1; AL+hErGEFGhY1Rq92YvcCPDyZryuXmiABtjLa83EafHmltq6L2dMCGpOuUuebkQad5HvhEDEjh4cVXlP6V8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaq7OV/Re4ht8h5JLKkQztVGMRYoEA+s0Pvt4IKpI+ihW+H9YN
	7pLgxkrs4qPUWGxorIjZsPCdV1dOl4er3pZgBQT/ig3q5WNm4/umBL5K
X-Gm-Gg: AZFdTZfIYTIdGvumnXkgfVm3d/pXQWcvtgwnfz+uMvWrewchB2APfhfHkvZCmW2sZod
	jNXZSp/z7Ug4XL9Ivd6gFEOCTnHLqjo+LWwyPXTWXPVJlVqL/SC6YjUfC9O611/Rnb4wtpcFcdS
	Uu/s8KZpaTRj+E6JUSRvDMIU2x5ikeb878YrmD/sZXqmfTi60YfdlaK25USujV62NS6mvZ8FEul
	O8GVP5Lc8YixJxXS3tOYELsp8C/3l2KvlQSKukJ12pF8LPUNsmeayQkHl0+z57bxv1Nvr19qo3B
	7GEYMlXzneP6ooZXlsMbaaHZyIk1oKUMRapzwSoBrovYEs3VaAaugr52jFY8gecYq2u2b4OUELQ
	C0D1w5LhL+ppEklYeC1xLKRXZw4A5blA1TlFtRMv3yGECknyt71St7vE3rxaTttA8XMDWvUZIPv
	S8Rc3KAqM5LEhch/mh1bBWDJJZMf8xnXe2R5RjXu5NBHR75PcvXajPynq6fhozd+LaESOpZWiPW
	50BMjO4go8VHhTUxTdE7bEuVCCgMta83ZgjAOBP6WFRlz/Sj5LLpCnd094QDNNgjz7/Ucm1n5kB
	L15KF6HmHeHI1WmVu31T1or7M/+UIprq6dlChlHSvRyPjye+bg==
X-Received: by 2002:a17:902:ce01:b0:2f7:5d3d:43c2 with SMTP id d9443c01a7336-2f7722ffbf7mr24942355ad.13.1797958349141;
        Tue, 22 Dec 2026 08:52:29 -0800 (PST)
Received: from hs-server ([125.251.198.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72aa4b2aesm50757535ad.36.2026.12.22.08.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:52:28 -0800 (PST)
From: Hyeonseok Seong <gustjr7297@gmail.com>
To: vkoul@kernel.org,
	Frank.Li@kernel.org
Cc: djbw@kernel.org,
	andriy.shevchenko@linux.intel.com,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hyeonseok Seong <gustjr7297@gmail.com>
Subject: [PATCH] dmaengine: dmatest: Fix rate calculation for long runtimes
Date: Tue, 22 Dec 2026 16:52:13 +0000
Message-ID: <20261222165213.534173-1-gustjr7297@gmail.com>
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
 drivers/dma/dmatest.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/dmatest.c b/drivers/dma/dmatest.c
index 59001e833aa2..b6059f437a44 100644
--- a/drivers/dma/dmatest.c
+++ b/drivers/dma/dmatest.c
@@ -20,6 +20,7 @@
 #include <linux/random.h>
 #include <linux/slab.h>
 #include <linux/wait.h>
+#include <linux/math64.h>
 
 static bool nobounce;
 module_param(nobounce, bool, 0644);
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

