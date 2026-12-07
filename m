Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633971;
	b=skWrN0L3yjD9bxGI9qMBy4SbPRwrzhKhZph3PcVsBITiCGtIjE+ZK96Dr/mBrre6QzAs
	 4i3KOvHXwcfEBEsGgjfeAVEEfpCMcCXdE8kqEitmCoy+IA+U1VlF2a8w8mnn5yHNen2l3
	 m90kmmy1MB3Esorl7FYn5y/PHjSjmzo1n3O0v6xL3pQxoz/NrK7lHo7AFCfXJp3LmTC5h
	 MAfIIl0NWShV04vIjJuEE6GCWu+blCSHLJTyvbtYXZigx0wLlFs5xsq2kYnVk8963xu3C
	 KFRFdbzSh/RcWIU3gg3C23oO33jItfo+o12keLEUK0mlGnRREDuD+RjfYFFnWmh6vHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pIYZJKDytRd1swlWGfb4+FjROj1PxicrK5UFh6Fi13Q=;
	b=2dzbvlxgIPoiow25W7QkM+Ugxv1ArrqxalwjF934kNkzZ1us6VZEpUoyhEFhYTiVkvRp
	 osRxipnLg68ddCQ1elHkj8dmocymSFXxKzbUsT/kd8hp+COipWF6YSYW8wSVL/hNZbRRN
	 UHVMf7x705Mos3rIvdUsDVyICq3CYVMGTeEpbpjfgSp1ZGFIWy+VGb7DbUb/qf64FYAUJ
	 XI4HG5SYCoR8LjP4rFBtDsD4HkoGDvSpUT1zuAnOvg6P3+Y8k/xQ4xTfwgTzYbwrGTMIY
	 dedYDJkLqPweN/GqCKRJqMoD6hrKWJ5y1BKuqXK+Myp5aJIc9vsdMgxem9O3nLNgq4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcTAzNSA;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E051606A32D
	for <dmaengine@vger.kernel.org>; Mon,  7 Dec 2026 08:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E051606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcTAzNSA
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso2219132b3a.0
        for <dmaengine@vger.kernel.org>; Mon, 07 Dec 2026 00:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633970; x=1797238770; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pIYZJKDytRd1swlWGfb4+FjROj1PxicrK5UFh6Fi13Q=;
        b=UcTAzNSAtz6lCkLI5qjQ39DYJIOASlnJy5ZnKio80lw6qNxSKgS0XwIza4FZQs/Sku
         eMnL6TDv/Lhp1AryvYp+rnN3Fko9IfOOrsh9b+B/iPcNYde4OltUkv1v+kmjNgX8RbKG
         dgaplUWD5RUxMVgcNhw16OceVjk/f8TRKz1r+1+gInjz1IWqtoFLLrz85Of2Sd4rEo5m
         GcsCPi08FAARnXHVWq+x391UFsWemWfkOXeLre2jDLo56A3l16LtEq+SoHwLLd/gKU1H
         It7l2qaqZQpLLh4DA3RRZZjOjqofbjNVgHq8O03f8GLDQdb6kq5TvJ3KbtQ5AJubSZt0
         ZEZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633970; x=1797238770;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pIYZJKDytRd1swlWGfb4+FjROj1PxicrK5UFh6Fi13Q=;
        b=tp4/EFqOM2lhand7lrzi8zPaXs0Wzd/TWNzn61NTmqvazuncKCqON5WCiHY2p7QQ24
         11T+jTgDvXtB42L6Jz/Kj7tREeqZs09+a1c81UFqKMhVUypALHtoLK02yPCAnPVOxcDg
         BgXGdegO0fi2F11ano7uPaYX5nDV3dgNM7Ud/wpR1NL28Cdl53z4b3dCEGlpc34v2xP6
         AHhnjh5daGzBC/cbnPwAwW/Tkk4FxxwcHhNFr+IPDJmwI3jySQ9jFtPBInyHx23reC8g
         5Qm1KC+caCB6/Whbtv3FMe9T8ExitynksEvDSDCTbPcecVMua7OFaIN9ugKH89LrWX8D
         fNlQ==
X-Forwarded-Encrypted: i=1; AL+hErGSCdVGOm3AQZx7c5aceLJBa+mn8Lki2+zisVz/+3F64Lo8UlfcEyml22z8XKNvPDqvWXdq3ETPT7Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMrYfmVOQOMLZAFfL3rpLfJ6uOsrqLqhsadsz2oR7ZWv/7mV7H
	iHIseHoLNKaH2m/pEDP0csfIJ/zN01J+Et3TqBarDfoV5JHSuHvKtbws
X-Gm-Gg: AZFdTZeDm7gXXzK9yKRFKentZ4xRpg3EdLAc4PggF5yvK8KTX+H4pWjlNjwEOrLPEo1
	hOpF67+zJNhGzTQFiLufHcUM+H1lwTTyBGtcD8UFvztn00zryF361jBLrecs50qGtrKbiFxQ4WW
	WPFY+VSmZEt581S7/aaJwM4+5QfBA6ayrOMFCmXmaNvLZVqJ611JKrWKB0wwVU6kqhM6wAthuNp
	kte3hjAcfOq4ZUBqV05zT3H+15wiA998kvem9Da0xE4vpyxEYZji2L1h82WQFeR2TcxkQfs3gGC
	o3eSlGWaLJbT6S8qvZxw/+agiScIW3k7eGyDHIRzPmdOZhJ6RlV6TcHkqLunN623Y9R8tzpUaSu
	P4ivDIhT0DSuWVpmlv0JMWcYEaCaKHeePitxa3R/W9r+cP2POEx8KClIwB9On91utmdbCX8G92+
	4WssOOacQ1QhwYwGLKcMRgS2BJ88BQz8ifMwHv+5T78ZFYmc3y1hXYN5XzZ0G8yB3fNMixFuV3v
	JVlEdeqkAeMb9rnZwpksPhkahxt0GsBOe6FfGXLj5cTriWXF8fnB0/ABT4FGmkRpGjzmN+W+19h
	EtykC0z44JXg45nvElmoKGUL6rloav3SAqSFOFIRwY+xfpGRIHbd
X-Received: by 2002:a17:90b:35d2:b0:3b4:3d75:3acc with SMTP id 98e67ed59e1d1-3b5cbd25cdfmr9787457a91.52.1796633970369;
        Mon, 07 Dec 2026 00:59:30 -0800 (PST)
Received: from loongson_v3_patch2_final.eml ([177.2.22.192])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm21366790a91.12.2026.12.07.00.59.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:59:30 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: Keguang Zhang <keguang.zhang@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, linux-mips@vger.kernel.org, dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] dmaengine: loongson1: guard issue_pending against empty lli_list
Date: Mon, 07 Dec 2026 16:59:12 +0800
Message-ID: <179663395238.19732.16259198951903543691@gmail.com>
In-Reply-To: <<179663395238.19732.4617208337571372786@gmail.com>>
References: <<179663395238.19732.4617208337571372786@gmail.com>>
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

ls1x_dma_issue_pending() calls list_first_entry() on desc->lli_list, which
can be empty and returns a wild pointer instead of NULL.

Use list_first_entry_or_null() and skip the transfer when the list is
empty.

Fixes: e06c432312148 ("dmaengine: Loongson1: Add Loongson-1 APB DMA driver")
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
---
 drivers/dma/loongson/loongson1-apb-dma.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/loongson/loongson1-apb-dma.c b/drivers/dma/loongson/loongson1-apb-dma.c
index d24331292d49..b0cf307631d4 100644
--- a/drivers/dma/loongson/loongson1-apb-dma.c
+++ b/drivers/dma/loongson/loongson1-apb-dma.c
@@ -476,8 +476,11 @@ static void ls1x_dma_issue_pending(struct dma_chan *dchan)
 			struct ls1x_dma_desc *desc = to_ls1x_dma_desc(vd);
 			struct ls1x_dma_lli *lli;
 
-			lli = list_first_entry(&desc->lli_list,
-					       struct ls1x_dma_lli, node);
+			lli = list_first_entry_or_null(&desc->lli_list,
+						       struct ls1x_dma_lli, node);
+			if (!lli)
+				return;
+
 			ls1x_dma_start(chan, &lli->phys);
 		}
 	}
