Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962336;
	b=tYkrsm4JFlA0iVsu2QSPoj34FJOh+VhLBIwSw4LHDXRMOstCUiLRIQMh0wSs4TWOWkLe
	 JMrubZa6XAxTBW2YJvC9U48DaksoHIdZgJqj0FPuuRNVV5ipZJYtvYA5f7Z1Legm9ewSH
	 wp5XxrA+pAxIHtP4cGam0ZY+f6rvCk5vrT6lgVOI//sg6jlHlGweOHnzzMa9hRnUsZNCW
	 EGlvo3jrVSIpL7+EUy3xebDUHYq9XhsRtL+KXANkErYiGAsRxPfaI3ENdKHEhlUYunO/a
	 jKFoxqE2a8HFCrW8lvunrI74ehQx66Nt3PKn+72rzHPnbXTRyvo40G13gwGix6KGOiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WnCQZMBaWI/1Wii7/m0vF4sP2psOHc8RJiry4nsFE58=;
	b=O3ASScOpbrkwHTaFyGLPc7fcGIsORu/EEAydoXg3e/1FdoGwpPUninGjjj7URE1PJVph
	 jw4wE7YvirYGf2qK3yolGDyFZcTIsgMCSZ+RXl3L0Mzqa9z9b+hxICeJwJ2fbCMa3hlcl
	 v3+sBlGgxpQne6VsICrVG+eEUNSyOadEbPDFztBTTxMHprGjdSW/tJoWjdpI/xNRE5WXs
	 OVSodd93Wxwmd8kuMSwBXQuxBVss3PL/J8zSw9nLDfAp8lBiZfxqx6GpcZ7Fikv7hip24
	 bFROAWNEFmgF1AbBArpaxpiHim9udNW7xI1BCyozdXP1eRRSAsMkWcD4oX4ac4ElvZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D/tJwnfG";
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA6C606A31A
	for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 17:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBA6C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D/tJwnfG
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-9a35b8802d8so480773241.1
        for <dmaengine@vger.kernel.org>; Tue, 22 Dec 2026 09:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962335; x=1798567135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WnCQZMBaWI/1Wii7/m0vF4sP2psOHc8RJiry4nsFE58=;
        b=D/tJwnfGwZ6GuaJ66EKnodoLDZi70xr9n3ULFVa2QBbLHtvE7ON7WTrYIex375k2zU
         XF8FNceZeS3S9UvGhwKAmcTOlXB87lrjfWaCJLcYD86Ak2LNvAlOmyZdcWsvhjpWxOQy
         a7O2hJUscg2s/yEUdNYsSvUgF55EJENfSWUKmN+JV+Nirh6Prh3EjXieoCH6C5OX75k4
         O0QJVyftku7NcTaKP5Dj9teSRnseYV8jDYo/RA4xscf13MEwy1TUls6QNlEgiQ3XvhcI
         ot/2SeTxTimWxTWoFCdkAal/N46rNGF4yGwX4WAEQEJM11AMD3weqloGYQjSDpDT5Vm5
         VEIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962335; x=1798567135;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WnCQZMBaWI/1Wii7/m0vF4sP2psOHc8RJiry4nsFE58=;
        b=2MUHjltdhZ1ilikQ3H1K4Y+Ajt2ZslvydDIo9HxP6UThL1vGxrj+bTFH8M7/lx3s6O
         VWrvHUWwKHlEQtROpf/7PdxVtgP1Fa0b9YqYjFoosrtopVhqd/CZ7l4kjDZzSZ2m6+vp
         O6NkoWtpHOxdp4dWU3ov5QZ0Kmr29qJXvdxBLEkDYLjO0tmTEyEIKE2fNEjXrHcWuXoY
         nTRSgX8RBUj1rgaRct9l9QmNgOdOrZQUZUXHfT9e6xGqs+IrhxryFnTp9PZhz46/lGDk
         4yp0DYdf1Y8NKJio0tDasjDZLmHbtjkAK1RTdIo0kpGzDQ+o9e9LlLYOLDsyEy+qwFJp
         JypQ==
X-Forwarded-Encrypted: i=1; AL+hErESY1QkZCIePCf6QJyL0mKqCeA3FKbzpRsqfXb+x7yiZEsd5m5Cuwqd49P/XbtVMFBEiAI1fLJTrwg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnQdymQSXW739NVi/mn7Ld2peSD21FWybgQRRGxMr7V6TgM+Ew
	va9jmLuSp0tts9po4Y49QR2zsm52NSQi7igxpY86Lg6TL+Ov2e3uW3id
X-Gm-Gg: AZFdTZdaM8iWiGXNz/K21i2hHRuxyAr5i34eMq0aKtryR2mwYINpg8NqbnLS3HwxjSS
	QJBQ6NAb2ObmzNqFVAD7B636xDIMzfD+2ifxQfCZisAl6kzBfYT+s2U+iQKtcjl19v1ZajbpXL6
	Et4OR6W7hcihpVZ3qqsKUG430lKEUBYd/iDCFYjfojzsx2BDot5r22uBBGje19vE+rxDPdwLY2F
	VlYmGantoegDeLbCKR+Qv+m2qsDLrTBI3XKMh7FSVpb4xJK9WDh95oI6avJ+4jz3Zida2gz2imA
	LQgGwX/0ThZSHOr/haUTqMgecxFx3cAVXLi7ksRQ8zjYGFaEhE/MrGVPBjg037tksiqgSZIW/RO
	4NToMU3QwHh57tC/Jc/FiROCUAMa3sq2dQ9/UotOxLBnvVC4qjDaWQSDMubMTqWCIG1SxLfaqV8
	DUJisr2FAMVyprsxl9F5DX+OItTu0yPTl1vm9HIJ2IgcMQst6cURph2iLqXRA2jEaj9iHfaeMR3
	fW3DWz3jbmYZSKLOhP6odbl4HLzMwugS6sTFVMF4SPo6Hz4mvRDhI93jcQUT3VMMH2Y/CP06klj
	xAFiNeZ4o3QlCJ7huI9bY4+PLN91czfvR38BMm0U4Haorv0mqWgevKgwGM23JjFHT4jhGh8IgrN
	V+a3qzBQqK+6+72b+q6/zOwVVL7DBGct0985j65v4V2pELnXKO9tpx6MAjIlqTRPL0nxcuySaru
	0=
X-Received: by 2002:a05:6102:38ce:b0:7cc:9a7:7b83 with SMTP id ada2fe7eead31-7ddc0007f3cmr1298594137.15.1797962334597;
        Tue, 22 Dec 2026 09:58:54 -0800 (PST)
Received: from kernel-test.us-east1-b.c.kerneles-bugger-518311.internal (83.151.23.34.bc.googleusercontent.com. [34.23.151.83])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9089d0a1sm3261201137.5.2026.12.22.09.58.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:58:54 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: kelvin.cao@microchip.com,
	logang@deltatee.com,
	vkoul@kernel.org
Cc: Frank.Li@kernel.org,
	george.ge@microchip.com,
	Markus.Elfring@web.de,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [RESEND PATCH v5] dmaengine: switchtec_dma: check ioremap() return value
Date: Tue, 22 Dec 2026 17:58:37 +0000
Message-ID: <20261222175837.8022-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CADy8qZhLv0iF16-qLUo45-_uwmt87WEVa9ce35Bd9sYLJDRGdg@mail.gmail.com>
References: <CADy8qZhLv0iF16-qLUo45-_uwmt87WEVa9ce35Bd9sYLJDRGdg@mail.gmail.com>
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

The initial driver skeleton does not check whether ioremap() returns
NULL. Subsequent accesses to device registers can fault if the
mapping failed.

Return -ENOMEM on mapping failure and reuse the existing memory
cleanup path without attempting to unmap an invalid address.

Fixes: d9587042b50f ("dmaengine: switchtec-dma: Introduce Switchtec DMA engine skeleton")
Reviewed-by: Logan Gunthorpe <logang@deltatee.com>
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Resend to correct email formatting. No code changes from v5.

Changes in v5:
- Restore the v3 error handling.
- Keep the formatting adjustments from v4.
- Correct the Fixes tag.

Compile-tested on x86-64, Linux v7.4-rc4, with W=1.
No runtime testing on Switchtec hardware.

 drivers/dma/switchtec_dma.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/dma/switchtec_dma.c b/drivers/dma/switchtec_dma.c
index a386c3a28..4104c7694 100644
--- a/drivers/dma/switchtec_dma.c
+++ b/drivers/dma/switchtec_dma.c
@@ -1262,6 +1262,10 @@ static int switchtec_dma_create(struct pci_dev *pdev)
 
 	swdma_dev->bar = ioremap(pci_resource_start(pdev, 0),
 				 pci_resource_len(pdev, 0));
+	if (!swdma_dev->bar) {
+		rc = -ENOMEM;
+		goto err_free;
+	}
 
 	RCU_INIT_POINTER(swdma_dev->pdev, pdev);
 
@@ -1339,6 +1343,7 @@ static int switchtec_dma_create(struct pci_dev *pdev)
 		pci_free_irq(pdev, swdma_dev->chan_status_irq, swdma_dev);
 
 	iounmap(swdma_dev->bar);
+err_free:
 	kfree(swdma_dev);
 	return rc;
 }
-- 
2.43.0

