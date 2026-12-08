Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721606;
	b=GeHotVcwdIijQVmQ0MFWf+f7n1Q8hc+HU31a/T76KxfarFwNfJcYuq5mz66Z5ERzTB/q
	 m112fgD2ot0VFhed4RtZBOon0F7HFKchOMwQcoTehVsisEYGh1l9bxNloJpthlAxJBe6U
	 BCfeFptcYkqx8lLdgZ272sZjyfXosv/ItDFWn10irGCrVLD9csC4+dFIy0h96haNzghdm
	 4V0Z0ppC2iE6Axxczr+VqS//Vjstmab+pzsqgkciW9K1vTzSj8ifEV6d0jEh6byt6gRYG
	 nDv+vEeuvpA39lHi142MV8+c6Qb3UY1MEXyJ/VVBzCzbhbcAIt/DhTITwBeicgL9aiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zgO4JRghqliRBNmemTzL7kbeKsBQRYEfi0Ht+5I9Jgo=;
	b=iWJh462AhGn7+J9zefui+1VO0wXvt47lNE9oj7qlivUEcQdAevqPoNB464MpIM2uRbHT
	 lejuRzgrCMzvG3DFZXRBP/5Sz2wcLRua2Iona1cJjUNo8cDvu2N3wt3GOHVN3VuSXuFjp
	 U/bmCAizCatgR07W+elUOEy08UzVzXFL5HZKgGNnJiMFS9dGXMya7KqeE2Afg41lbX8rN
	 Z66L+0S9m+5NAcwb8Guw97EL/aHwUOvd/lpktaTctKQzXFlAkp9IVwAhoEfmD5wt8i7oE
	 8sAMmeq+pxT3qXN008Oc1zKcUlxmbgeLwDNVlqzuAPQ+82fVGlsAtrK8sZ2jg/4YMkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Sa/XGUPS";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 983A1606A32D
	for <dmaengine@vger.kernel.org>; Tue,  8 Dec 2026 09:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 983A1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sa/XGUPS
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04f61282dso25628075ad.1
        for <dmaengine@vger.kernel.org>; Tue, 08 Dec 2026 01:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721605; x=1797326405; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zgO4JRghqliRBNmemTzL7kbeKsBQRYEfi0Ht+5I9Jgo=;
        b=Sa/XGUPSwkb/rtRfibxF+nKNP2GM69aqRVKgytqKNxlniA2VU1moIuCzOcMkL2QJ/B
         hHOjzmQUIgxzzGR3RK/+bGslcYL1avEK+53H2V+VY9Ye3Ma8CcrHS91JSe6Egumhp0o8
         KApGh7EpiFwazJvZpsKNmUhPDd0jQgCAXUo/O8rwBZtGo9EZOnvk7RErqjLtKssX4XlV
         z16IF+JwBI2Unze8iDEE77hUxXNAZ1kTdmo/Saxcei2082CE3NDfn0S+X+zWRT58DKGx
         LsNLlegGJAYx+tiCOeNE3P7KYb/tGosAv68WN4cqAeUR63bIG0HZI25FZLVdFbMuYLA+
         UtHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721605; x=1797326405;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zgO4JRghqliRBNmemTzL7kbeKsBQRYEfi0Ht+5I9Jgo=;
        b=pUc71KWPmLt/cTYzkI/XTzIjsocKx2VaF2veb1AlH7Q1JzRPGphZL7o6xgnAJySJWQ
         /Q4IcMZYMQf4jh7NtAaKQ8TQt9fU5JD2ubM3kRE17i44XWdCZ+aTSXC7TRe8eInn5CPQ
         QV+bLgyPeFWuXOFDe4S3WRRQGdHiOD2xX2Yyu08TRPmHwBQpzfmGiHO9NfuEYu8eF3PW
         jWS0J3qViq3B41LRWfhxqAX9nUthKgAqRTJi0yVa3KtNzA+U//Lqi4nprisunaa5LCSv
         lErOnakQfuJi14syzh1ccBdGBc9lQ5lNp2tR8mMwvQv047GUUTybRUFO4FsmeSqGKZO5
         6zEA==
X-Forwarded-Encrypted: i=1; AL+hErG0mTCC9qcLc+/523NzCSL/n9gyJxPgI/c7QpYRxUZn+VaMZupy3hEf7lhJmYWWotfsNBI0d967EXc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjLT8Su1tOqHocxGErmwleHhOu2PHSDLARg8pwvpoOI+VALwHz
	HqMGc9WECv3MhSH2LEGltgPZWpXv4Lmll1gt/wvs4Tud6XNfyi/LKRRxeIInVg==
X-Gm-Gg: AZFdTZfyD+ZclN0/WvhdkwrW0047MVa8iepTp7zH0KADn6CsbenO+em5cwFViyctcCo
	sWDRgm1pC5DbtNafuo544+w9WsEdnYzGyvfwrNoV75flQ+SoGMlk0Kh2v4heMmFAuNN+5Qcb5fC
	Bgr/7ml6JTKCJApKoWpJr5LNL26gkjtNtPNbyT8+jnPHH0xZkrVitOvRf1FTAlXlO434go4L9a6
	fAlEYtmOhaffKV5yuVXQBYAkIPYhkzcbE28GIUNtC4ZWA4FQBgUuX4tXFCjEWTXj++8RmEUTGiT
	OWKgWsfK+uxewHzDxzyx/kijapZcpqZ00Pt/9BWEO0Kd7y7KU79VohExKWuAoIKwcQiaL3IKDoc
	0/kpWc8hUx2qfPAqBiQXkczFM2ABdDM/xB5VTL6R1fSxDcy3DK1zG1FJyRQydvEGIB48b1D4fCi
	AjzGkd//z5sx+RCrvYElzkWJg04+zgI5W3nBC8iQ3QZps2GnsgpXfjxaindMDY/e664S0uIAb8c
	tJKio+1bl5YX+8S9rm9RCQa4TR89cuPXjq0Ti5VgkWDYHxweAsTlFMQeAvioYLu8ctj48yni97s
	9g6ZbGegDQAsHVIjbqVahCrKdKTRpTCGVNbb
X-Received: by 2002:a17:902:e54b:b0:2f0:4168:fb35 with SMTP id d9443c01a7336-2f1ba1457bfmr139204345ad.11.1796721604951;
        Tue, 08 Dec 2026 01:20:04 -0800 (PST)
Received: from [58.206.202.11] ([104.28.215.69])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3b362d622sm30943015ad.17.2026.12.08.01.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:20:04 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4] dmaengine: reject zero-length scatterlists in prep_slave_sg()
Date: Tue, 08 Dec 2026 17:20:03 +0800
Message-ID: <179672160323.22232.1845051240010677820@whr>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

dmaengine_prep_slave_sg() forwards an sg_len of 0 to the driver's
device_prep_slave_sg() callback unmodified. Drivers that build their
descriptors in a for_each_sg() loop without checking sg_len then create
a descriptor with an empty transfer list, which is queued as if it were
a valid transfer.

A zero-length scatterlist is meaningless, so reject it centrally in
dmaengine_prep_config_sg(), the common funnel for
dmaengine_prep_slave_sg() and dmaengine_prep_config_sg_safe(). This
avoids having to add the same check to each driver individually.

This issue was found by static analysis.

Fixes: 16052827d98f ("dmaengine/dma_slave: introduce inline wrappers")
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
---
v1: https://lore.kernel.org/r/20261026115113.3359939-1-lixicaicai@gmail.com

Changes in v2:
- Split the two independent fixes into separate patches, as Frank Li
  requested. No code change.

Changes in v3:
- Drop patch 2/2, the issue_pending() guard. Sashiko's review noted that
  rejecting zero-length requests here already makes the empty lli_list
  unreachable, and that the guard's early return would wedge the channel
  by skipping ls1x_dma_start() without completing the descriptor.

Changes in v4:
- Move the zero-length check from the driver to the core
  dmaengine_prep_config_sg(), as Frank Li requested, instead of adding
  the same check to each driver. Drop Frank's Reviewed-by since the
  approach changed.

 include/linux/dmaengine.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/linux/dmaengine.h b/include/linux/dmaengine.h
index 805668fbe437..b29b86124924 100644
--- a/include/linux/dmaengine.h
+++ b/include/linux/dmaengine.h
@@ -1075,6 +1075,9 @@ dmaengine_prep_config_sg(struct dma_chan *chan, struct scatterlist *sgl,
 	if (!chan || !chan->device)
 		return NULL;

+	if (!sg_len)
+		return NULL;
+
 	if (chan->device->device_prep_config_sg)
 		return chan->device->device_prep_config_sg(chan, sgl, sg_len,
 				dir, flags, config);
--
2.53.0
