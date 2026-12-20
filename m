Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730018;
	b=G+YMrvYYB40KV9awrVwdB8YkeX9zNHIc6cSMsPCuxL0Lklg1MsFXRg8Dq2KCApUsHcCw
	 brtTGhaLGgyx7uDt35sNDOIlu8WDvmoYGnxx/pJO0+APJsKguvVrDbJUiGfMjObEYmXsz
	 lZUPLixDarFTWCjwJHZXJ8iJh1qS8VXZyFpcfjbCcKKhH4Xm7um+Jyj26ffdzI6ra97zz
	 PS5xX4Oo+BHGeKx8qbKs2ZFEAPwqEVNm75ilsR32v2l3W1GajHbvyWa3KqCZ8PDTq5B58
	 QfBAKtpLFW0VeniAUjP/FmSDJmT6dXhXFDzYezJvVVH0IX0q+qiUBXuOrbwr0kJgvqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XjAsnTglYoAPYtGAuXUjdH8QN16YxlWtzILi6I4XHfw=;
	b=D6rfZ4XgehlCI1D1LjHu4GeM7Fi502R9wHuC/F6y5wkKCW4LOgVrxILYSb9X5rJi10Yx
	 qOBs1d9SePNDwLPSJg05JiQtaq7srQkSzUZngC/6f3AescF8h0yFqNp3WSgcT5fuWqk8f
	 /3BT2gqpeuIGrnwc0e4ecnZjs2QZcporIttEz1zJlj6+hXbcwMjnnT/e97ZOM51GvPZj8
	 5obe4vtqXYudtEsn3digtulstoUrTm08KyPMW155odCO1Ev1I1iYfdvX/bcKClMbcGX/i
	 u8VrKwRQSHcoE4DCOReDUJNgXC2empxjkRRjBgV/d8pZX8qcgBB5kxUB5gTpGMEN9Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rQDyxDa;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE34606A68C
	for <dmaengine@vger.kernel.org>; Sun, 20 Dec 2026 01:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE34606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rQDyxDa
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-486f013db83so1189800fac.0
        for <dmaengine@vger.kernel.org>; Sat, 19 Dec 2026 17:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730017; x=1798334817; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XjAsnTglYoAPYtGAuXUjdH8QN16YxlWtzILi6I4XHfw=;
        b=0rQDyxDanK59njb/Kd/DtnH9hkwG2JAXQCFUa69G3pQqb4AP63nwhe3JCgWgnn9Y8d
         cVJHOyp5hmE1dB7ZT6nDCpCX7eOlTmZpfJLmHdJh2CslLJT+9ctWUyNFv4qbdS2zD5eE
         0j7Lr1UvL826+l34z3myNqiSQCuMoPyjecW29pZ+gJiarbinV+HgV3GS9SN0m/16Prpj
         /Ao5Jgtw+3TNRBuNC0gyaBKLe3gIchPCfLiBk3kniBU5k8oRRUc4pKg4T84hgsARy+VS
         mpdSa6ryPH3SB58IIU1SL2VTNm9++pP1xZfiYi6Wbba4g2gPC/SPWTem1IAETYZT21eQ
         CbqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730017; x=1798334817;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XjAsnTglYoAPYtGAuXUjdH8QN16YxlWtzILi6I4XHfw=;
        b=0koP7/lmmh2RZJ0oBeHb5sUbZmkAJ5KaFf+aETctEoLKdpcuA/DcXz5aRMKLO1THWm
         cr8+taGWTeZsBIEf62hB2L86GwBl3UO4Qc0q6KyS33BDWAPzJEb8BWRExmB0ll2P6wmd
         EpszCE2ZPaC/OvdQDRzY/quBpVyPa+chkrR4Aar7oIk+I/LYeL0RsewWol+zP84xSHSI
         j9Aw4URjMy/t5YuyAZcBu0nONWYxf8Fs+Ggfbduc0zVMZmQdB6Mt8kzRnfjOOb0IDh00
         gX+xeDbVbKNL5r6vS5smyfBFXAFsxPvNrySZiGnC4ErdZMz+GGfKGldg8hD8yNE/XIdX
         HLsg==
X-Forwarded-Encrypted: i=1; AL+hErEa60YIlG/sfFqJnW/a+0kQ3UeBZU8Q7NM3Imkl7TzjyeE0ZEleecS9/2bi8SJk/zV6byl7mOBon8Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbQA4zEanIE/5j14Hatu9EhSdUinz/tPI4UUvK31o99Rfc7Bif
	FP+1E7db7A2t1+kFXhZwnQvBznW5tjGtCbjJjqUa+YtQKrXZwCGdrLgs
X-Gm-Gg: AZFdTZfjUJ69A5yx9eRfI6JPhWbAUP66Lx3ZOdRz8nY6O57XP5Zmf5Fq/cd0dwvn5SH
	JyY18L3rrf0MgBZ+ueJazzyvuuRyWWSdBbb0T4Eohn16T2M6qdyXTCXahmboALfC6E+Wywl8ZXp
	AEerq0bWRs6ZOnuFKSMYV6RMEx98S4dxwXmdvifrG+eg8Flu7rugVFKPp4mSzVSN4+FQizHi7ar
	1E2ypc3p94T6JxTQ9lAT2FnMCu5IeKy7XOtGbDop84rAwDbrQ+yZ3CEjAeignwVf4Qe62PZ59Po
	1lpxX7PseexAZM0zfLQQFLUo72LHCQbA+Ye5jF0qbqpy/E2+kH9p8iMrUHQzOyvEyFjI+NI1+Bn
	Pw+MjpXujQx7MBKfcLIwHLtYOKH4h0IJeHnItNt+lbuyL+dPjx2oCw+0ttgWkNGhOy3DWOjnCua
	4SgCg1NL4I2Uw4XKfbrJSNdsUWyZgoPQ3NprgG5He5N8QLiyGn0FuK8lJHBQfNYJaUZTpw19HcZ
	JWHA7/1qS+OYps7Dje08gJH83cWukGbtePz5lNQmU4ujEb7m9sZzJdQZAxP9FUoqtYtloPP0MXN
	vSrm/FIBVsSZDm3Cwf3FB9k3eb2ywMXz0L9RqACemNIgMDBMzscDJcqCaWxhKidERtx4h4YhSXL
	x5XooBJ50uRAg4PgGa6THDk4Xt1i0rRpIJNIBbPUoYRU77r8YGRHPFUTmmCrZMfgf4Fqv6mHg8C
	LTtG9Sl79k8KEb1JnAKzcnWiax9RAGiMyuFy+nXWAlh5HqPPCmtKAfMwMyOJELT++aVlbftkRoZ
	tms
X-Received: by 2002:a05:6820:188e:b0:726:96af:b8d with SMTP id 006d021491bc7-72ee2be37fbmr1629063eaf.85.1797730016675;
        Sat, 19 Dec 2026 17:26:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 18:26:11 -0700
Subject: [PATCH v6 02/16] dmaengine: sun6i: fix physical channel index in
 interrupt handler
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-2-46216713522a@gmail.com>
References: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
In-Reply-To: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

From: Hongling Zeng <zenghongling@kylinos.cn>

The interrupt handler iterates over register banks in the outer loop,
but the physical channel lookup uses only the inner loop index. It
therefore handles every bank as if it belonged to the first channels.

For controllers with eight channels per bank, interrupts from channels
8 and above are routed to channels 0-7. On A733, each bank covers one
channel, so every interrupt is routed to channel 0. This can falsely
complete descriptors for unrelated channels and corrupt their data.

Use the absolute channel index, calculated from the bank number and the
controller's configured number of channels per bank.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Cc: stable@vger.kernel.org
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
[james: use the configured bank size and describe the A733 case]
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 495bf2e239de..6fc3a587d622 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -605,7 +605,7 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 		sun6i_write_irq_stat(sdev, i, status);
 
 		for (j = 0; (j < sdev->cfg->num_channels_per_reg) && status; j++) {
-			pchan = sdev->pchans + j;
+			pchan = sdev->pchans + i * sdev->cfg->num_channels_per_reg + j;
 			vchan = pchan->vchan;
 			if (vchan && (status & vchan->irq_type)) {
 				if (vchan->cyclic) {

-- 
2.53.0

