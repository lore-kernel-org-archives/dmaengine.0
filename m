Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379415;
	b=xF9ubtURA7uJqMabNUuQWF14m1vg31Ada8zYfErWOTH+hyeIhjUZDBLT14lXGvEcGjZB
	 6Y5bfdMZw/WaCnzzhCXIOowKk9ZVRsewat7LRIkJQ0m04bztVHemQ7Kr0WsU/V4ZgxMhd
	 YpCQiat8AQCRMgOH/fQ0LFoBDXtkcplGiF32N2y6LcR+JepJqkYxLLsI93KZuCfXeamcQ
	 w9ITcUxWnyssoF+YHTNZjgFh56BX75tPfEzfrcxxZra7Beb25Bs9RAfLxipH9g1oCo/an
	 LBGAahbtJKsOFsvN7XwTlaZ6FyhvrtKZYMXGxJj0oQyzdShkJD82kLwX4wf10zBXlbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=R2O9ixsjiKLUJuRb29OcTSyZsQI1rKD89T0Os+kzNHA=;
	b=mOxUb+//a8GJpLtEI5kuMgS/Z05JbIDiduB7o/Ns7fyjDoZRK3VHyudYRl2fy44ZN2ZM
	 tRUnlxD7FPEGcDunYVL0eqxOjWdsJ9IMy+CKjZnxlDQCXnkV592gQtSQno6TgiKSUWb/j
	 QzDHLwqQrcCGXdae+MM1sCPPQ36ipA5HUYPc3TohaD7WN18UD69e6vPKtzkXINeczMdL+
	 ul+QPOD3troY4poxkFKEhAE61EEps6nJFXEnTyxYiZyHMMMmrAGRSeuhtRkHow9RPgRx5
	 SnmD+TVXJblWPYynu4gbJk13vxN+2CYrlQMM3OC8dVxJC/tXFWDsJo/PKhuiXpC4bIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMClgPiE;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFED0606A69D
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 00:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFED0606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DMClgPiE
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8652e4a214bso1125954a34.0
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 16:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379414; x=1797984214; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R2O9ixsjiKLUJuRb29OcTSyZsQI1rKD89T0Os+kzNHA=;
        b=DMClgPiEWd91+PaQ1eVFQwbv+T79z3zvcrWUxs9cohDbTTfx9uaUUKFeJCeIc4SyvP
         PWKoE3uUFcstthr5VaZz78JGg2CSvKs1z379zSLyO3qr1y2RyoD+IGR9uB/45w17aW0z
         XkN00G4aczEhmZuNaM6QjLzyvOetjmOsFbenS5iuBR3LhK+b6x1vWLf4/WyZZB9Rl80z
         3pLWC5PvmLwfLOcpNsG74HUWF3el69djemC3DiOPPDatVmf7R9n/vvCxJ/oIgN8nZqX9
         H18NV9Q6xZc25Dca5WS/jig/+xrtqJkW3835NWUE0YWMFSCGy1UYw4tDM5kIN3iZ9SPk
         G1NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379414; x=1797984214;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R2O9ixsjiKLUJuRb29OcTSyZsQI1rKD89T0Os+kzNHA=;
        b=LVl/woA7QZ0CYlDd2h3NJ3gRUaAxrCJXD0+qQTK3Et8lh/uzjG+xZtkqCaoT2GS6CR
         v1HDC3bPFN6hXBA5PfGTs0RD9GSwW+zeIKdP/JkUAtUmZf8Lagf87U2RPSG879qHFoSd
         wwLpJXrxyLGXO5xj+e4a3u8e4Qgbf6wQaITZV3uphZkKkHCcb8a/glx05uY9PUfOwSig
         HW6owRW8iEVPWkUe8JaB2tNVoUp9bBFAHvs+SvDB+4VqnWzqZccM7gncuhuDJdD2oDki
         FIwdRcTdOAu1hOYWdEQypmJDOmMG+LCtDjX9LwFkBt8PfOHlXIHSiMZbKNp8eUaV3bSr
         H9eQ==
X-Forwarded-Encrypted: i=1; AL+hErE8aFgODShRaeUKAalSrgLoEGm5/rhF6MxMK1znVHYZhW9byOxmi5ZqLrOZjm28qUl6NW//drXhFHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGL3BcQUMcroX5HLn0iabZf6d5i8G126qjkyqK3uJI7Bnr+LAr1
	k6tgWFfVJy+A5nvumgMBE7HOHWXJnefkHWxITMXTICqd2mGkGuF7I+3LSxIolvghH24=
X-Gm-Gg: AZFdTZehU8X1LA4r2ar/by/5KyVHJdP0zUldmFbSG0NIJHvPXHBNlVXUwSbDZs+OEDq
	CzU8ct0o6aFLb/tdMvhW9N2dpLO++gAOMpFt6SluI5r3yz3gfB6qTqv59AMjQzQIfqN/to5od59
	ybgCSqNqusZoD5gt/5UAwvN462v7WuGVefR2y7nL0KmHbb+rmcdYrV3EpQi7CfvkWyiyFvEDHGX
	2HFMhPjU+zjBeXjLZxjRciugGSTaF4wP+KvQ0XoptaORgUqebRvhgf4Jed3wFS7Nmw5skupaChK
	Ko3I3lEOkQ5MIBGFxVjI1GJI3q1q42M+ui6mdMqHqyTyzsv5bH0qX+w1ZHyEDTJPmLNy/Mq3OQL
	FdWAxEyoGqFKD6BYzwRoFE6mRQhieDFQRGtVJYPb20kJhNIt3vwtqcx64w6T+e7fqPOAg1IRQNg
	di1K6qt5D3mKokqwd/j+Rq4zW8YyifZ6+w09HPbIKxH6byakY4l/0Tr9Cgscwj0Gae66s0K4Yrl
	weFcAkfjB6oEkilGAx7/B4v0NFVSm18SN7ry5RdI1KI51xjwl0YdybkIMR7+4YQk6yAppGUwXWZ
	epl7WUyXkcdRZcWqHusgNWyxUkgcZ5SI27NfS4WcmpJ2MMyu9w47aFDFEzTPxsZbxmHcqFeaBxv
	GeiDa+cQVgYaSXdWh0mL7wy/Q7zcjK1d8Fy0rQ5hU3rQlO3HX1gsT1TbTLoarxLUnHHufkRCaHN
	0/OTbqHGa+Ka1n70Z0jj4+uYB2uIX2SiKAQjjNjAbPIiuiWgV3PzLGQUi9qOHPauUfHf+TjXZjL
	VCf1spAMB/ETCK4RG7LsF6W
X-Received: by 2002:a05:6830:1e6e:b0:866:1c56:2e3b with SMTP id 46e09a7af769-8661cdf729bmr182377a34.17.1797379413559;
        Tue, 15 Dec 2026 16:03:33 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:02 -0700
Subject: [PATCH v5 03/16] dmaengine: sun6i: fix physical channel index in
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-3-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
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
index a57f530c6f70..885cb237b2b9 100644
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

