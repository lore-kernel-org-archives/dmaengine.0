Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618880;
	b=LirDQOUkNOA2CQwTtewrrreAyqAnOgX6nKtJvBQi2NgsjnCGvSXsYeotkqQnE/puaPJe
	 cHxTHTIkfOpQm/kJtB7fZ+HfNIsESeQhrjpgkqilIwt1nrglrdJYWWYVdnkvgDgP+kTpQ
	 jK/JWcmh+tg4An4xRCtJtwuOe8j6EvVwdubyMzvtf4XUMOhmWIuYqhrwN8VZ8A1XN4bzU
	 lYjkr1O0M+4xPhaYwlpTE0u4BpeDRvHnTIJUzOPd54qkoXBBaoumpIvUNlBLS9HqIpK0l
	 j452f9N0Cy7oiYZop9rk3DVx+LgAAj6b/xhhTxe70fD/4jsouxdAOLJEMo+QAbqKtzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Kg8opq5ZpT357imEkCLM+Sy0wOJlXeJ/FMqyqg2R8+E=;
	b=eS5G+qPMQO3BHqQnBdRjBsttHxmo9vUrUI5xe4Nqfw0DdwSo60K3O4vq/Vv15tSUbeL/
	 45bBuYCthkRuQ2WZ+8Z7PRUdWHC8Ygun3wUwd5j8BNdKm8SxrPiMQ+VkcosuIxQuCIebf
	 NVDDYbyPf8qJrCm0huliil3dnw8eJ1t1U+xN3X+6BF3hYQoW0jffmMQKAwb18e8kFV+lt
	 ic2fvvJhfzG8ZgrLvyGx2GAVEMmkUw3MMzK3ziyvzWDfQTwQOM7nLjxYyUT8y6OIoX58O
	 ilTAOCt/BwWG3iQdQR3b32dXNMRtvnhbLuX3sRZsnT70JMMqPrxVYG7u3BAJ8CilJyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNMahj2M;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC392606A31F
	for <dmaengine@vger.kernel.org>; Wed, 30 Dec 2026 08:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC392606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNMahj2M
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f47a86637fso35730945ad.1
        for <dmaengine@vger.kernel.org>; Wed, 30 Dec 2026 00:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798618879; x=1799223679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kg8opq5ZpT357imEkCLM+Sy0wOJlXeJ/FMqyqg2R8+E=;
        b=LNMahj2MZtHlcZmKobZmqm08Pt0bSry2xlXQGVrOgJK8TwcirKq+ooq3S9+D6KjJBZ
         bejUbXTavCIgt2ZFb6Fz/vZSG8I92RYoA3LdswqnPDVNa2KDRpbqeZkjTE4JQLuMYHPr
         vFJ84BqA96wX8Mmwua2peGVa7F5idnNseUXyzwIfLkP8p5fnC4DBbMGACiLz73plUCtK
         9DyDZaOvbO0i/iK9Ms8zzTZpZqeck1MP9FvXKcYK49luVlWL3ECqTBBNJB37aw761D6O
         rf3f3pNX3+rGpPisX9KV+NyDPHuiau/rwkFZXAHoVOPYqswP7dYWxbu7qpnKLpZWI0jz
         kVDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798618879; x=1799223679;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kg8opq5ZpT357imEkCLM+Sy0wOJlXeJ/FMqyqg2R8+E=;
        b=iMSS8Q0GuLz8d657D+P3bAcNAwKO69pwIyfrCtvDAwWBH5YO1fZNv1TOUKKgEDi51P
         Y6iVmc7y2oFdPNhhma7i1YXug9ifhYVEIZYqTp/fqXz3ZQ11ucKTicXNVy8FKP4qiYoC
         cMfLOmUu2vfnel/Fv9RqYDSqSJBbYGGpzV+l8HDE9nppEmowOw5sWjmfsa9U8d5pw+lF
         oXOlDu7zlCAvjLYDNufF4bEkzBv7xU8PM7hAw3nAfr0CZjdBXQs021H8ATrHnj4sGzJC
         tmjakheWLrYTDCDBcpMKxnTHp+799WEL8mmoFrAo/rZiczqvEOKqapsJHe+H78eiyuDE
         a9iQ==
X-Forwarded-Encrypted: i=1; AL+hErF9PNfJG7re5K3hqmUWzREHy1s5XfEQYqTcJ0SZmTS/iImJ52x4QeRYu565gSFpevATXF/vS8UVQQw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWRIvuoyEZ4pVzBxssOazb26cGndJlFzeamxcWj4Gfw8gVMRqV
	pyWlaohuBUwaPKTTS/K3YtuvGPa/aqf6zDC+zkY1/IVoeQFWs1+WKA09
X-Gm-Gg: AZFdTZcuyBxhCd3iqlqjy1M6fax1hMJIJgpkdEAB2HaEsZjZyrfzokj3Gd4gJh1AO2s
	mT4qmqjcmFGCuPMhmvNj3XG2PWG5T654Nydr+v+AIVQmbTZ71Sa9pyR7haa6ReqA78ROs4ZjPNe
	WaXSB3QXE9ubzCkzL0t/y6jawe0zajWeiLmdWm6wb8fK67KxIYYJevcPh52rQdU/SXkNSc9Zw4f
	72zuHqjt1oLsPpWQB9ovT7ukLAEZoHLSheTrbTfpMsBNoSYwE1VkE2a4Sl8cbkqac+TxvKXV647
	dMcJwghAJXw0S0lOBcFXCmINe0UgfNIB7SbOH4xBJAhvy9hhxI5+uwKnyfXJ0ZclxtIKtMSoBId
	7y0TPyjcorKo/yf2Bf3G3CgbUsfPgMwT43aeTovANze9UULEdhXYR/u8oxU1XEw24vFUiR3BTbm
	0l6/REU1BlJvNEC0Ybexzxfgr8dgM4xVywEmUUuh0Uo0FdYPKjVdgCZesAnJ3MUnNbEbqSxGbAI
	aaeK7bT6Ql3Mel4QTLX25CVRh21Bw63cl4qJTiQAgR9UqMo3XXY2wPW1kgCOUB4hbeAwk+bfzjd
	lf5RaXZmPZtl0axU9AMHVfjF1vHnQM854WBgKhitf1jntRGLdqvdFHA=
X-Received: by 2002:a17:903:46c8:b0:2f5:3f6f:128 with SMTP id d9443c01a7336-2f7722fcdcfmr179581455ad.13.1798618878657;
        Wed, 30 Dec 2026 00:21:18 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f840ffc8aasm41352695ad.58.2026.12.30.00.21.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:21:18 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Paul Walmsley <pjw@kernel.org>,
	Samuel Holland <samuel.holland@sifive.com>
Cc: linux-riscv@lists.infradead.org,
	dmaengine@vger.kernel.org
Subject: [PATCH] dmaengine: sf-pdma: Fix terminating a transfer while it completes
Date: Wed, 30 Dec 2026 16:21:14 +0800
Message-Id: <20261230082114.554267-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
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

sf_pdma_terminate_all() frees chan->desc and clears it under
vchan.lock, yet sf_pdma_errbh_tasklet() reads the field without
holding the vchan.lock. This can lead to potential UAF issues.

  CPU0						CPU1
  sf_pdma_errbh_tasklet()   sf_pdma_terminate_all()
  desc = chan->desc
								spin_lock(&chan->vchan.lock);
								kfree(chan->desc)
								chan->desc = NULL
								spin_unlock(&chan->vchan.lock);
  spin_lock(&chan->lock);
  use desc->async_tx
  	-> use after free
  spin_unlock(&chan->lock);

Check chan->desc under the vchan->lock in sf_pdma_errbh_tasklet, and
copy the callback before the lock gets dropped.

Found by an experimental static analyzer for concurrency bugs. The patch
is manually written, with partial textual assistance from Claude. The
bug was examined through source-code inspection.

Fixes: 6973886ad58e ("dmaengine: sf-pdma: add platform DMA support for HiFive Unleashed A00")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
diff --git a/drivers/dma/sf-pdma/sf-pdma.c b/drivers/dma/sf-pdma/sf-pdma.c
index f8ab79923e44..7eeacee06a4e 100644
--- a/drivers/dma/sf-pdma/sf-pdma.c
+++ b/drivers/dma/sf-pdma/sf-pdma.c
@@ -321,14 +321,22 @@ static void sf_pdma_donebh_tasklet(struct tasklet_struct *t)
 static void sf_pdma_errbh_tasklet(struct tasklet_struct *t)
 {
        struct sf_pdma_chan *chan = from_tasklet(chan, t, err_tasklet);
-       struct sf_pdma_desc *desc = chan->desc;
+       struct dmaengine_desc_callback cb;
        unsigned long flags;

+       spin_lock_irqsave(&chan->vchan.lock, flags);
+       if (!chan->desc) {
+               spin_unlock_irqrestore(&chan->vchan.lock, flags);
+               return;
+       }
+       dmaengine_desc_get_callback(chan->desc->async_tx, &cb);
+       spin_unlock_irqrestore(&chan->vchan.lock, flags);
+
        spin_lock_irqsave(&chan->lock, flags);
        if (chan->retries <= 0) {
                /* fail to recover */
                spin_unlock_irqrestore(&chan->lock, flags);
-               dmaengine_desc_get_callback_invoke(desc->async_tx, NULL);
+               dmaengine_desc_callback_invoke(&cb, NULL);
        } else {
                /* retry */
                chan->retries--;
--
2.46.0
