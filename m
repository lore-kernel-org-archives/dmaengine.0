Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398760;
	b=fyHIUDcHrF0N5y5ldwrwTmlSLT7QvsITVEyDwf8NLbRSApJDzr7Y2JvG8NgTEWJ4cHOy
	 ZheDYpFk9I3L/+mSAZ4HefRw8+Vd6S3ILkE3jAyp3D64V2tddpZ7gNyptvsSFk61IzsYH
	 AjGkuFRoOhqvqBZgZrx97dJfU/+sLZA64a2S9YA34lzCYee1DsNgNWfAlnsuxgEOJtQxY
	 c+L+9VTtnX4xCtnuSkQByH5kJXh9FH+on6Aua1ck5isD/8KD13VBZ/liHzCOl35UBspb0
	 ner4RkvxunS5sE/egvgCLuO3dfPfVewVCcPLwnXLSaEoy4xlH7VBU4sxl+YFvJaorTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1Cks3Ah9Uf45rHKMQsKzOuxXYQtnqySM8Or/zxOLunw=;
	b=pnV4a9cT9SNnjudxXfK29vB51zl/zq1KwSkrxuTeVOVtCODhlWr8V6tcfDk+Dw7w/kfC
	 9vwkfrndaGJxx8Sy96mfbonFT/awlvDsAPyLHRokDvavpzLgPS1LkbhWUg1IBvkGX7doE
	 ncrjdPFA+BnOCVhJD7FbQaeGIhI7nhrpTk5NMPVa971mF/LUBpeEoe7A7XCBBcQObgc1d
	 poVOibfYv9nGnaac4PQ6a2A88EX/1ledjL85K9hXqEVIRR5i8vbQhLTnEhcI5sSe1WHmn
	 15Yio0+zwH/Goae4IKusI0okXWkTIGs/ME/3GCH/Uj8OllMiexIZVUZO1rSDfPQ7HUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSdlPON6;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF8E606A31F
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 05:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DF8E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSdlPON6
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-866154e7ca4so485482a34.0
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 21:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398759; x=1798003559; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Cks3Ah9Uf45rHKMQsKzOuxXYQtnqySM8Or/zxOLunw=;
        b=NSdlPON6v5OK42pnjx+33PdnWnmFfx46DAlXKWEBqd9rtOsqr2Rm0cIX0Gt2feEhNn
         oayOYIu0A/e9r+xT/CULBSlQm9WpmOhgq8IqV9nrsTpndATSoq42uzh6hlRXXtx9BvM/
         YqFy90HKo8G6oKQaThlwA6kbH0Wez6bRxz2K+4WWBPNuLbwnmg8hOC5XG2z+MfLTyj65
         FHYdcyf34Pmn55jNCaO/lWgaK6G2jzW4UWNWLNTN0UcGG2gV7N8UgZqq+myXXp/LHf6M
         YHQ5Dugda3kthowmbcmIGm3UwaUqWFtxQqW58wYcYANY4/2/9ZHBVZGi8Z+qc2fB6I04
         1H9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398759; x=1798003559;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Cks3Ah9Uf45rHKMQsKzOuxXYQtnqySM8Or/zxOLunw=;
        b=Q9RXoeh8HEU7yHCTW9fwOj4IQxR20ooIfnQzZByaBhFKCz1lbsZL2scd6yHBisat+m
         lS92CMldY2ckQB8nibxoqrK3aTLSFO3nW9tK70fE8H0jvttIuimCZmXLX5+hI6rh20jX
         OTkIOJ2TYFLdL7GOgoGFe6PFVDJh0COp/SrF8N7z4iaFcCINFONl7SGmMXXTs9Dc100n
         lcEmlMgMLpJf57gYZY4fyzIHY2GJouLcfDeqgjP3mOXjd7NofWIuxW1MMtyI+THtGX0K
         ky+mjRHdgdpga7A3YGgjiBofHt7YLoAAxQkCgQojKHxHGSafUrdHf4w5f6b+zCXpfz7I
         VDug==
X-Forwarded-Encrypted: i=1; AL+hErFITRr0aPcnHpX5F+he+gjydNdWfnakyU4dZojJNj71Yxf9WLw7AVbiIJkTnDyEcjn4KfSY7RgOFYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/9Zu4iBCg0ioQ/8cr2ZfJ+crJsHPBlMMzy9XmtnARyfokA3G8
	hU1mCt9L6HGBfrs9UsZSlXtKh01e5lF1BdAbVjV5jk7E31Z3/rE8bxi2
X-Gm-Gg: AZFdTZflfivjaH0vCOiua5aDVjt0fJ+4AKMg7MLXp0YaosUjLu0VcKzZ6g8LrrUBQT7
	NLoDooJVhybnHyQkHZfRgXKSMe1pTgioSME0ocBd6YXbNqk0lHjyEZ3V51aYgZMdeH/XJJByCTM
	iBTqLxh/+2EJrio9QlInXZmK22b0EAWdlQjIY4cr2XRKU8OEhLSgcFhNjcofUuw123WkL+GgsFo
	0RELOSj6C8L0OAvtls+JtSHxR9mZoOInVCHlzrvZaeGYXmhlODhO73U5GdHD1OMJsNhkRD5SDq3
	Uve0tu/te4f6DJ7jTXkx6ztlVTvTQ/TqemQK9EEi1vogZpnegbMbMqkTn2ukXH9sZM8G2bbVQuZ
	HxhzoduH1R300HzaEYZcdqru6LOoCfT9RNBt5ut2JOLJxJa4EACVTGpCYS01oRb2ordKfXCERcq
	nezcrTQc8YUxK61prEAY2vK9QL39k4fuYJNSNP/fMQT2KWWPpWLQb2s3E43c1CC66jr8CJZzMP8
	f0GUeODkzajss9j80mJq2KKB1H3TWOTVVkjieIsEuQHC0hZJaSpFA0E4B5YAxoNRAbeM6Vn1As/
	e5nNrTuc6KhCNoBsmhwENYonB6u8syNHoLDCFkgJI8XMSKtXLjF6faS9mPkUDMd+nuUjT86ozAu
	a0bgIxc43TMZcpASdLttGoHYwFj1q3krvybZxaDdBn6GfAtOWhJvRqZPPlIaSEDr1o70oNDBw9Y
	EqsYyWNDbLa/bMjxGTAfdn422UEsw7mBobcQNA6K3F4chGPBfYr+b8JMyBx7ttB1ib93pswn15D
	v5F
X-Received: by 2002:a05:6820:740e:b0:71a:de33:9236 with SMTP id 006d021491bc7-71f6da41e73mr1011723eaf.87.1797398758943;
        Tue, 15 Dec 2026 21:25:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm4367738a34.12.2026.12.15.21.25.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:25:58 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:24:56 -0700
Subject: [PATCH v10 4/9] dmaengine: dw-axi-dmac: use atomic polling for
 suspend acknowledgment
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
Message-Id: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-4-ee1f07a2d5fc@gmail.com>
References: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
In-Reply-To: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-0-ee1f07a2d5fc@gmail.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>, 
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Sergey Khimich <serghox@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Baruch Siach <baruch@tkos.co.il>
Cc: Mitch Barnett <mitch@accuratesound.ca>, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

The pause loop delays after its final status read, so an acknowledgment
that arrives during that delay is cleared without being observed and
the caller receives -EAGAIN.

Use read_poll_timeout_atomic() to check the status after the final delay.
Keep the two-microsecond polling interval, 40-microsecond timeout and
-EAGAIN return value when suspension is not acknowledged.

Fixes: 1fe20f1b8454 ("dmaengine: Introduce DW AXI DMAC driver")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 19c19fb34927..5b9c20e78751 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -1219,7 +1219,8 @@ static int dma_chan_pause(struct dma_chan *dchan)
 {
 	struct axi_dma_chan *chan = dchan_to_axi_dma_chan(dchan);
 	unsigned long flags;
-	unsigned int timeout = 20; /* timeout iterations */
+	u32 status;
+	int ret;
 	u64 val;
 
 	spin_lock_irqsave(&chan->vc.lock, flags);
@@ -1250,12 +1251,9 @@ static int dma_chan_pause(struct dma_chan *dchan)
 		}
 	}
 
-	do  {
-		if (axi_chan_irq_read(chan) & DWAXIDMAC_IRQ_SUSPENDED)
-			break;
-
-		udelay(2);
-	} while (--timeout);
+	ret = read_poll_timeout_atomic(axi_chan_irq_read, status,
+				       status & DWAXIDMAC_IRQ_SUSPENDED,
+				       2, 40, false, chan);
 
 	axi_chan_irq_clear(chan, DWAXIDMAC_IRQ_SUSPENDED);
 
@@ -1263,7 +1261,7 @@ static int dma_chan_pause(struct dma_chan *dchan)
 
 	spin_unlock_irqrestore(&chan->vc.lock, flags);
 
-	return timeout ? 0 : -EAGAIN;
+	return ret ? -EAGAIN : 0;
 }
 
 /* Called in chan locked context */

-- 
2.53.0

