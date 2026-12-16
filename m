Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398764;
	b=uxAL3ZsM2k30SGbfBwz6/YpY/PYr/293Q7QGUQL/9K6O7B+AQTaTXZl4jDqAiYjo2Jlv
	 vl3dBLp0XgDsILXHF2UAmik0KIzoJi3Dn33nESX48UEQzp78ImOoRIf7S8LvZwZ2Izmxn
	 eS07M8pOOrMyNpo9c638fVFzYyDSO321taHBP9T5b4yMuEbcvfS7CHUFYDyvyMVKGG5ii
	 FXM/K2qFAW9rqbyifLeeq9CaUbl+x12kSpBDMaZ971xBA371Mhl0indkbK/wYa0epT/8j
	 IVapp0GwtNjapxSM+YTf+2PuwpyNy3abZhwZS7LujIR6Gp6O2ormDA8tAxJlgWGB6SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=qE4UcDfJRWlKgXajJ+IHdj712XfCI+hL1bf/zEb9nek=;
	b=uMmwxXQijKbWUPZTxwS86MWDsRSTyjutgwwvWRp7YnEGLERZze84+rLCJ2dArBX2CZg3
	 5anGd7vkSYpNCsd6MGtpQvSHs34cX5lg92+YqXkJNCrFTPo3bSFBcmnituuR1Bwcmfesa
	 1qK28gm17RKc+/TIjXAMzdouYV2ME/fjshWPlBTu+X3JJieNaSXdIluy3XoM7/5DKMVrY
	 zoQxApQx0CehA3vVZpgDn3gHNay7GlFjVY99U7TdLwtvRZ2tIZ1uE0IdojgtqvByIsr0w
	 WABbwa5qvqMX5Iivqxb7satfKJ89GWtuyvBXVptuLP5boNlxVqGGTc2fQoTRApFWKxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w1k89wWJ;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9574660A262A
	for <dmaengine@vger.kernel.org>; Wed, 16 Dec 2026 05:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9574660A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w1k89wWJ
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86473d9d91eso772198a34.3
        for <dmaengine@vger.kernel.org>; Tue, 15 Dec 2026 21:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797398763; x=1798003563; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qE4UcDfJRWlKgXajJ+IHdj712XfCI+hL1bf/zEb9nek=;
        b=w1k89wWJr5iUNRlIVJFH1Eeq/VA4fLbEGHTybUC/Bx9YwAKrh4pjxawdj7glvZstFV
         +Y7u37IxXfon/p/J2YdRI7wxkdQNPkkH/vv6IPpl6FF3APAONJ4YG7Msu15w5IlpzttJ
         KC09PzgZm28Ot9qIO4izrKR0bc3UulgrbKGfRtVoLUnDBQNcpRJfE+xJgYCky0p9Yijq
         jOY9ICOed+y96vZX841SE971GGcPDfrJ25v5eVHRoHOs741xAiV7SN1ozvYEMPZV52IM
         OttUa8Sdg5Y3v2F1uaANHYMTfhWByVKasA3OyScJoUIibsnntaZDtTnA7IjUtdF9b3Nk
         x+QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398763; x=1798003563;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qE4UcDfJRWlKgXajJ+IHdj712XfCI+hL1bf/zEb9nek=;
        b=Ts7IBesuagvfVwPryM0yK6yYUeScNigydo+fBQW4jrCxSBJ0AOWSWW4UWuZClleTpT
         mCO3Ld1jOILJughtK5NULsZTC428AYA80WCe3Aij8M518VJpGbGhL+7vYV+e7+AwwZ0s
         CEIspY7qiEi7jmbbCq3UAgV2l2d3esmN4Vj9y39nl5b55cVD4mheC2hQvkza7hbXP578
         kqtibVok4lCVgHmcA8vkG+zG88LQZI+miafyz8PPENsETi62HeC7ufiHa2YU5mYuF8XG
         wUbf+BYMBf92LqQQDAR/252mLGMjI9hvR95nej7m6kmmONdJG//Ay3ubUzrdGDxUDtHR
         rCAg==
X-Forwarded-Encrypted: i=1; AL+hErGyMo2hfyG7ViXENXbUpOlpQxJlkNPc3kshT83XuSKKsx61+NBBzUD6fdI4OUP+c4bAsOAil6tT21E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHITEKAVIs+1RPSMyqAtbYkg3Io8frt8D+2W4KyZwW+lFY+NldI
	gNfBS8Exu/hdIZb8gjXmMlZfY83+wex+adPco3UZkG8VSwAA4sipHDwG
X-Gm-Gg: AZFdTZckYNY4fQBqvOQ98raNrZ0Gy7b0BtQMkVp7C5CSlEvFsWACHKHD3fuCY5U5kvM
	V7+roPeAO58r+UPEd8Jx2BB2G6OwGcih6MUOc+3leBbpl/NFOCMTY7Vdk+VQpAsW8uYocWWTwzX
	KJ+KYhqKVvKEtGgQQ/HQYnPMdvfsSecbKfxps/v+Rwqb26//IRVj2v+ycjeu6WRUCl7tIBZKf9e
	N85u1xnGZ397bm2zZDHyt81nzC73F06PVNpMJrx1wOsMSNnZux5MTIC/dTlqvPOYxgavjs/VTHt
	Fk0uOVZeoOJlgh5dktuJqEwJ6jBhRLt0NewwjfnamLF89xckMsluCb/RjucpDvoJFlplqTGM5Pt
	UCC5wQrIbEpGZpGenqkCyCkLL3JELQkd0US5A5zPeXJ6RC8LS9miuJiWbHYgufOVsBgfyX2Goni
	hmKJOkHUxGtNhsyHr1VgGUqtVse/69c4CFKqf2ONn0oPaX5/wozuZcrQK1ArxzSlNEr3K4u3q7k
	NXXAn/2XWx2ZjBnz+AOe80UqU8y0gbL7cu2gF9e3dUW4+pqmKpdpHOc4P0yuRLORmeb2ZelKmij
	fCBSB3r/fbC+St3/wF6AdVISv7m0rEismx4A686vTJQoM8/C/7tEXeLwlsFO64/MM1krlQxZsCa
	eLjB4kw7akbSsYP4zDhytXn6VFJHeG1e83bJ3w4atq2my5MI+Jr+ylgDYIzsldbl/pSsQVU0JTu
	85ce15gubSxz2P0KwgukxcoaKbqN5hqivBERZJufw8DIGJ/krf6tNAETGQwyHUmXTI08sUvcNRC
	1gN
X-Received: by 2002:a05:6830:270a:b0:864:4466:cd0b with SMTP id 46e09a7af769-8661cc896c6mr865705a34.22.1797398763612;
        Tue, 15 Dec 2026 21:26:03 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596180b11sm4367738a34.12.2026.12.15.21.26.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:26:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:25:00 -0700
Subject: [PATCH v10 8/9] dmaengine: dw-axi-dmac: require an IRQ before
 registering the controller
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
Message-Id: <20261215-submit-dw-axi-dma-stop-pause-v1-v10-8-ee1f07a2d5fc@gmail.com>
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

If the interrupt controller is not ready, the DMA driver can bind
without an IRQ handler. Clients can then submit transfers but never
receive completion callbacks. platform_irq_count() returns -EPROBE_DEFER
in this case, which skips the IRQ request loop just like a zero count.

Propagate the error so the driver core retries probe when the IRQ
provider is ready. Return -ENXIO if there are no IRQs.

Fixes: e32634f466a9 ("dma: dw-axi-dmac: support per channel interrupt")
Cc: stable@vger.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 61880143468a..676b6a277600 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -1524,6 +1524,10 @@ static int axi_req_irqs(struct platform_device *pdev, struct axi_dma_chip *chip)
 	int irq_count = platform_irq_count(pdev);
 	int ret;
 
+	if (irq_count <= 0)
+		return dev_err_probe(chip->dev, irq_count ?: -ENXIO,
+				     "failed to get controller IRQs\n");
+
 	for (int i = 0; i < irq_count; i++) {
 		chip->irq[i] = platform_get_irq(pdev, i);
 		if (chip->irq[i] < 0)

-- 
2.53.0

