Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379413;
	b=ApK/nzjtdV8PihIYSugF/zOclC1mY5Alh3S975f56/irie56H6EJgT0sjrYyL/1RkyMQ
	 2Y1/tHY0dw9nzctv2sqsFgQwGF925yiEOaFpBA5cEw29Fh0fIzAVzWVBgBKzsUV1bhdNU
	 HLTOq2b4t4PmXrQ8tgxcuJYRF1zgXV7PSZ16IneZGsKux4hvYXLqfuf2lfl/yGRzKKbMN
	 er1dgt4GLqJJaTm/bvEl2ErAUZ5VkznDNR2JeVNGXYUtCFScWeLLKCjc/BJx1lQU/fpgA
	 qjoD1Qn0neU/4y7JGwWUwzmtHtPrs9i9/jTU4MmwpkJOcHGLscS0BgR1WN7h4Ztzf0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=qyrsvqODyhWRlX2Z3/5QzA4KV9CLQ3QeMIzFPp4jcQs=;
	b=xaOQRb078JbeYm8BD1FBetNbh1tZnjUgJaRElbJKqSYfWer8dLLLfXVpRipd1gZyUmp6
	 dwmiU7BmAigUejzHwVu3fYnOKwapwTPP0qifdRJD33WRaMLs+cdZrySDSjk9DKP/g9TEX
	 zft/Ql+IwXNVYtE2sFHtnRYd2AbPxKGsKFEU7KjQqt/dqUeuj5fUlNtl+gB6AorVnqUOS
	 IJlRo+uAaHY/IyKdVju4S39mk06y68k339iqKegP/hIR66dlvWUz9u3U6nQqOav2cyU2I
	 ca8x1LkGFa83tajnsdc8TmCd0RF5iOihcWH2vK6cHgFHQY0lJknPA1euZ1t0NtwsM9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M03OhEZ7;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E24D606A338
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 00:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E24D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M03OhEZ7
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8649a16b503so730961a34.1
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 16:03:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379412; x=1797984212; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qyrsvqODyhWRlX2Z3/5QzA4KV9CLQ3QeMIzFPp4jcQs=;
        b=M03OhEZ7fxRQTvXJ7TwmPisBmx6Lp+xcsMpof7DdzMvMVK2Y4xAe5akv3z/GtceIbc
         4CTQWE2uZd1Fy9SdDZfSXzJPpztC05LF+KiVLYHlsS3pTnFAXOSsVUYTultEMbEdKe52
         j1Xuy/8hFvglnu7DccTAQUG5aAuWWHoiNGHFaapZEBqylo1F5CjfgN4IDI4FfK0FHQVL
         pmHrACgmfaxMOPCfYD2dAw4gRfav+AymaphMyUDVMRvEO38hSL98eaxNmfe9GNnGFy2/
         HjZ23tmO6kfXSwPd9ABbsFMYADdMcnrCW8ZVljj8XwFMmjNxj04ISVsJdwSCJZLzY2tc
         HAtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379412; x=1797984212;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qyrsvqODyhWRlX2Z3/5QzA4KV9CLQ3QeMIzFPp4jcQs=;
        b=DGyNwSicLzDAkOnkm66mHQ4511qUf9KTaEAjUIFWn2z+zewG2y8o9r0ju/Gh1f12mD
         PJqS7OCHPGTyV1jGDEtOppbtm3NNLu5Jo8zZ85HUOOt9XOQFM+OtKEomstIebQR/0VeB
         Xx3y/Mp8FiTQKoIltJPsd7/rZuxbo4aOMY/oIBQYwKnnYNAxd2MU0tfDG2EpMb16cH1v
         7Nz4FsMX8OQHSvM50Uut/Ar7Y+8sBpxj8ny4dMl7bzh4xEHD17SmZhl8Sl+96dEmU8gv
         IyIQKaQ9sv9XBbQmkVSPhMHn+a5nv83gd8Ckxo5Cqa2LzhV0QH4ln0plZbAYFelGhAwG
         ZQtw==
X-Forwarded-Encrypted: i=1; AL+hErE9vV/URrM1RJHJDSv/yr6mVLKu6WFIXaZsOL6j8AT+rucoiMNVtUBoKDcRJPbx/Wkk4VCnJ7spt6E=@vger.kernel.org
X-Gm-Message-State: AB4q+uESf/7xWIMf/GAi+pPH6753RIIyysVjpHJyHiVp5ilGfcrPqea+
	UlkNXS/UqVP5ABoFS0pMB2pD4/P1bmh6PjEIYV2nFD8Wrteu5geW3tPw
X-Gm-Gg: AZFdTZes7Epp/VLYW7Gll12r81XrN2Bk7jaSGKnvKNZbfgO3bPF4vw95dT3xazq8A/b
	DRACgQRj6n/oB23A56SlONHVGvk9xcDkL/Nm6z2Jv+ubL/vBDxS3DP8j8vcgVYc++KHECbWAxdP
	bNhnkmuscm73odWw+JNpSNbtXSMzfH9wtIkF9uCXbNj7NaeP+Fn6+j549o649ZL/5GDQX+ZtJ46
	b4Z5IOrnZPIOdFIa5LrhtlOpkkpKwnby3c44omWzyguzL2Ppy7EUWPQEmSueqDO0NQVcyN45X3Z
	Mx4WiiIagVmbaeqBfTcKIR68G5jmLxVS1DzmGYaGjWGTStBFIHdH2/W32G05XHF6WqAoSc2UY9j
	Uso4iX5hIP28PSsU9V3oJSXv5WLPcwG6Cl6HKdj/BXiUwxqaBFVCCIegLmfrSh0/0ITc2eyi+Or
	e39okOdnAfgI2/ZT6w3NA7RHS63GhMTYcoN0bkYqYE8uGnsvuVXA0ddqPIDpLfT1RnkCRjC0fbG
	+QmMKKhtnl/vWjF+x8g5doMugtoutaD9J62D0YMtunf2KEBOU0sN4NRgrlt3WCcyTqSAebqduuV
	FtvbqSnWvBIfV/7+TI0EL75L0x1UDZ0/+JWrPHPEU37cFB6Ysg1ipcnzdsaKnQf/cO8ECIf/Drf
	HZpYzIsgwNyOgMUu+5BGnnHZnCAxOtff9f3x45Q1/4WjYm7oUAxPWQBfIYZr7EqpZ3aolue667n
	K4cnp/EASEq54tDfcQguGZx2L+W/Avpo0E+ZQ0iYqfWlqOR0/JJZTRvyss/jKf95XDrDFNs3JJv
	xU=
X-Received: by 2002:a05:6830:4c02:b0:7fa:ab72:9e01 with SMTP id 46e09a7af769-8661cc8d4fcmr249457a34.25.1797379411947;
        Tue, 15 Dec 2026 16:03:31 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:01 -0700
Subject: [PATCH v5 02/16] dmaengine: sun6i: use the channel pause enable
 bit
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
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-2-71b695390a7b@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

The channel pause register uses bit 0 to suspend DMA requests. Bit 1 is
reserved, but sun6i_dma_pause() writes only that bit and returns success.
An active peripheral transfer can therefore continue while its client
expects it to be paused, for example while the 8250 driver reads RX
residue and copies a partially filled receive buffer.

Use bit 0, as specified by the H616 DMA channel pause register.
This fixes the pause request itself; it does not add paused-state
reporting or change the handling of transactions already on the bus.

Fixes: 555859308723 ("dmaengine: sun6i: Add driver for the Allwinner A31 DMA controller")
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 495bf2e239de..a57f530c6f70 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -71,7 +71,7 @@
 #define DMA_CHAN_ENABLE_STOP		0
 
 #define DMA_CHAN_PAUSE		0x04
-#define DMA_CHAN_PAUSE_PAUSE		BIT(1)
+#define DMA_CHAN_PAUSE_PAUSE		BIT(0)
 #define DMA_CHAN_PAUSE_RESUME		0
 
 #define DMA_CHAN_LLI_ADDR	0x08

-- 
2.53.0

